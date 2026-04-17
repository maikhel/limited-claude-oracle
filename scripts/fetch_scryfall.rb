#!/usr/bin/env ruby
# frozen_string_literal: true

# Fetches all cards for a given MTG set from Scryfall API
# and saves them as JSON files organized by color.
#
# Usage:
#   ruby scripts/fetch_scryfall.rb <set_code> [output_dir]
#
# Examples:
#   ruby scripts/fetch_scryfall.rb sos
#   ruby scripts/fetch_scryfall.rb sos sources/secrets-of-strixhaven

require "net/http"
require "json"
require "fileutils"

SET_CODE = ARGV[0] || abort("Usage: ruby #{$PROGRAM_NAME} <set_code> [output_dir]")
OUTPUT_DIR = ARGV[1] || "sources/#{SET_CODE}"

COLOR_MAP = {
  "W" => "white",
  "U" => "blue",
  "B" => "black",
  "R" => "red",
  "G" => "green"
}.freeze

def color_bucket(card)
  colors = card["colors"] || card["color_identity"] || []
  return "multicolor" if colors.length > 1
  return "colorless" if colors.empty?

  COLOR_MAP[colors.first] || "colorless"
end

def oracle_text(card)
  text = card["oracle_text"]
  if text.nil? || text.empty?
    faces = card["card_faces"]
    text = faces&.map { |f| f["oracle_text"] }&.compact&.join(" // ") || ""
  end
  text.gsub("\n", " // ")
end

def fetch_json(url)
  uri = URI(url)
  response = Net::HTTP.get_response(uri)
  abort "HTTP #{response.code}: #{response.body[0..200]}" unless response.is_a?(Net::HTTPSuccess)
  JSON.parse(response.body)
end

def fetch_all_cards
  all_cards = []
  url = "https://api.scryfall.com/cards/search?q=set%3A#{SET_CODE}&order=color&unique=cards"

  loop do
    puts "Fetching #{url[0..80]}..."
    data = fetch_json(url)
    all_cards.concat(data["data"])
    puts "  Got #{data['data'].length} cards (total: #{all_cards.length})"

    break unless data["has_more"]

    url = data["next_page"]
    sleep 0.1 # Scryfall asks for 50-100ms between requests
  end

  all_cards
end

def build_card_entry(card)
  {
    name: card["name"],
    mana_cost: card["mana_cost"] || "",
    cmc: card["cmc"] || 0,
    type_line: card["type_line"] || "",
    rarity: card["rarity"],
    power: card["power"],
    toughness: card["toughness"],
    oracle_text: oracle_text(card),
    keywords: card["keywords"] || []
  }
end

# --- Main ---

puts "Fetching cards for set: #{SET_CODE}"
cards = fetch_all_cards

cards_by_color = Hash.new { |h, k| h[k] = [] }
cards.each do |card|
  bucket = color_bucket(card)
  cards_by_color[bucket] << build_card_entry(card)
end

FileUtils.mkdir_p(OUTPUT_DIR)

cards_by_color.each do |color, color_cards|
  path = File.join(OUTPUT_DIR, "#{color}_cards.json")
  File.write(path, JSON.pretty_generate(color_cards))
  puts "#{color}: #{color_cards.length} cards -> #{path}"
end

puts "\nDone! #{cards.length} cards total saved to #{OUTPUT_DIR}/"
