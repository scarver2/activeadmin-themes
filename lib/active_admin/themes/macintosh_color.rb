# lib/active_admin/themes/macintosh_color.rb
# frozen_string_literal: true

require "active_admin/themes/composition"
require "active_admin/themes/recipes/macintosh_color"
require "active_admin/themes/skin"
require "active_admin/themes/theme"

module ActiveAdmin
  module Themes
    module MacintoshColor
      SLOTS = {
        actions: "macintosh-color-actions",
        data_region: "macintosh-color-data-region",
        data_table: "macintosh-color-data-table",
        footer: "macintosh-color-footer",
        form: "macintosh-color-form",
        help: "macintosh-color-help",
        launcher: "macintosh-color-launcher",
        launcher_art: "macintosh-color-launcher-art",
        launcher_group: "macintosh-color-launcher-group",
        navigation: "macintosh-color-navigation",
        primary_action: "macintosh-color-primary-action",
        primary_window: "macintosh-color-primary-window",
        screen_header: "macintosh-color-screen-header",
        secondary_action: "macintosh-color-secondary-action",
        side_window: "macintosh-color-side-window",
        status: "macintosh-color-status",
        status_tag: "macintosh-color-status-tag",
        wide_window: "macintosh-color-wide-window",
        window: "macintosh-color-window",
        window_actions: "macintosh-color-window-actions",
        window_content: "macintosh-color-window-content",
        window_header: "macintosh-color-window-header",
        workspace: "macintosh-color-workspace",
        workspace_grid: "macintosh-color-workspace-grid"
      }.freeze
      SKIN = Skin.new(
        key: "macintosh_color",
        name: "Macintosh Color",
        description: "Cool gray titles, recessed wells and blue selection bands.",
        manifest: Recipes::MacintoshColor::SKIN_MANIFEST
      )
      COMPOSITION = Composition.new(
        key: "macintosh_color",
        name: "Macintosh Color Workspace",
        description: "Compact account windows inspired by System 7.5 (1994).",
        manifest: Recipes::MacintoshColor::COMPOSITION_MANIFEST,
        slots: SLOTS
      )

      module_function

      def theme
        Theme.new(
          key: "macintosh_color",
          name: "Macintosh Color",
          description: "System 7.5 (1994) desktop study for ActiveAdmin 4.",
          active_admin_requirement: [">= 4.0.0.beta22", "< 5"],
          recipe_version: "1",
          skin: SKIN,
          composition: COMPOSITION
        )
      end
    end
  end
end
