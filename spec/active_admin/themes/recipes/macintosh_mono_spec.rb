# spec/active_admin/themes/recipes/macintosh_mono_spec.rb
# frozen_string_literal: true

require "spec_helper"
require "activeadmin-themes"

RSpec.describe ActiveAdmin::Themes::Recipes::MacintoshMono do
  [ActiveAdmin::Themes::MacintoshMono, ActiveAdmin::Themes::MacintoshColor].each do |study|
    context study.name do
      subject(:theme) { study.theme }

      it "maps each heritage role to a unique scoped class" do
        expect(theme.composition.slots.keys).to match_array(ActiveAdmin::Themes::HaikuBeta6::SLOTS.keys)
        expect(theme.composition.slots.values.uniq.size).to eq(24)
        theme.composition.slots.each_value { |name| expect(theme.source).to include(".#{name}") }
      end

      it "uses a fixed palette, local overflow and accessible preferences" do
        expect(theme.source).to include("color-scheme: light", "overflow-x: auto", "forced-colors",
                                        "prefers-reduced-motion", ":focus-visible")
        expect(theme.source).not_to match(/prefers-color-scheme|url\(|@import|@font-face/)
      end
    end
  end

  it "matches the independent recipe manifests" do
    expect(ActiveAdmin::Themes::MacintoshMono.theme.source).to eq(described_class.source)
    expect(ActiveAdmin::Themes::MacintoshColor.theme.source).to eq(ActiveAdmin::Themes::Recipes::MacintoshColor.source)
  end

  it "keeps stippling and color chrome in separate recipes" do
    expect(ActiveAdmin::Themes::MacintoshMono.theme.source).to include("repeating-conic-gradient")
    expect(ActiveAdmin::Themes::MacintoshColor.theme.source).not_to include("repeating-conic-gradient")
  end
end
