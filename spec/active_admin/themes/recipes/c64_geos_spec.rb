# spec/active_admin/themes/recipes/c64_geos_spec.rb
# frozen_string_literal: true

require "spec_helper"
require "activeadmin-themes"

RSpec.describe ActiveAdmin::Themes::Recipes::C64Geos do
  subject(:theme) { ActiveAdmin::Themes.registry.fetch(:c64_geos) }

  it "assembles the registered theme in manifest order" do
    expect(theme.source).to eq(described_class.source)
    expect(described_class::PARTS).to eq(described_class::SKIN_PARTS + described_class::COMPOSITION_PARTS)
  end

  it "provides each heritage role with its own class" do
    slots = theme.composition.slots
    expect(slots.keys).to match_array(ActiveAdmin::Themes::HaikuBeta6::SLOTS.keys)
    expect(slots.values.uniq.size).to eq(24)
    slots.each_value { |name| expect(theme.source).to include(".#{name}") }
  end

  it "keeps the fixed palette and desktop geometry inside the opt-in workspace" do
    expect(theme.source).to include('body[data-activeadmin-theme="c64_geos"]', "#34327c", "color-scheme: light")
    expect(theme.source).not_to match(/prefers-color-scheme|url\(|@import|@font-face/)
  end

  it "supports browser preferences and a local keyboard scroll region" do
    expect(theme.source).to include("overflow-x: auto", "forced-colors", "prefers-reduced-motion", ":focus-visible")
  end
end
