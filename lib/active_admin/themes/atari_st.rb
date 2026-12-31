# lib/active_admin/themes/atari_st.rb
# frozen_string_literal: true

require "active_admin/themes/composition"
require "active_admin/themes/recipes/atari_st"
require "active_admin/themes/skin"
require "active_admin/themes/theme"

module ActiveAdmin
  module Themes
    module AtariSt
      SLOTS = {
        actions: "atari-st-actions",
        data_region: "atari-st-data-region",
        data_table: "atari-st-data-table",
        footer: "atari-st-footer",
        form: "atari-st-form",
        help: "atari-st-help",
        launcher: "atari-st-launcher",
        launcher_art: "atari-st-launcher-art",
        launcher_group: "atari-st-launcher-group",
        navigation: "atari-st-navigation",
        primary_action: "atari-st-primary-action",
        primary_window: "atari-st-primary-window",
        screen_header: "atari-st-screen-header",
        secondary_action: "atari-st-secondary-action",
        side_window: "atari-st-side-window",
        status: "atari-st-status",
        status_tag: "atari-st-status-tag",
        wide_window: "atari-st-wide-window",
        window: "atari-st-window",
        window_actions: "atari-st-window-actions",
        window_content: "atari-st-window-content",
        window_header: "atari-st-window-header",
        workspace: "atari-st-workspace",
        workspace_grid: "atari-st-workspace-grid"
      }.freeze
      SKIN = Skin.new(
        key: "atari_st",
        name: "Atari ST GEM",
        description: "A green desktop with monochrome directory windows and diamond title rails.",
        manifest: Recipes::AtariSt::SKIN_MANIFEST
      )
      COMPOSITION = Composition.new(
        key: "atari_st",
        name: "Atari ST GEM Drive Directory",
        description: "Drive Directory with local scrolling and native controls.",
        manifest: Recipes::AtariSt::COMPOSITION_MANIFEST,
        slots: SLOTS
      )

      module_function

      def theme
        Theme.new(
          key: "atari_st",
          name: "Atari ST GEM",
          description: "Atari ST GEM desktop study for ActiveAdmin 4.",
          active_admin_requirement: [">= 4.0.0.beta22", "< 5"],
          recipe_version: "1",
          skin: SKIN,
          composition: COMPOSITION
        )
      end
    end
  end
end
