# lib/active_admin/themes/c64_geos.rb
# frozen_string_literal: true

require "active_admin/themes/composition"
require "active_admin/themes/recipes/c64_geos"
require "active_admin/themes/skin"
require "active_admin/themes/theme"

module ActiveAdmin
  module Themes
    module C64Geos
      SLOTS = {
        actions: "c64-geos-actions",
        data_region: "c64-geos-data-region",
        data_table: "c64-geos-data-table",
        footer: "c64-geos-footer",
        form: "c64-geos-form",
        help: "c64-geos-help",
        launcher: "c64-geos-launcher",
        launcher_art: "c64-geos-launcher-art",
        launcher_group: "c64-geos-launcher-group",
        navigation: "c64-geos-navigation",
        primary_action: "c64-geos-primary-action",
        primary_window: "c64-geos-primary-window",
        screen_header: "c64-geos-screen-header",
        secondary_action: "c64-geos-secondary-action",
        side_window: "c64-geos-side-window",
        status: "c64-geos-status",
        status_tag: "c64-geos-status-tag",
        wide_window: "c64-geos-wide-window",
        window: "c64-geos-window",
        window_actions: "c64-geos-window-actions",
        window_content: "c64-geos-window-content",
        window_header: "c64-geos-window-header",
        workspace: "c64-geos-workspace",
        workspace_grid: "c64-geos-workspace-grid"
      }.freeze
      SKIN = Skin.new(
        key: "c64_geos",
        name: "Commodore 64 GEOS",
        description: "A blue and cyan disk notepad with a folded paper directory.",
        manifest: Recipes::C64Geos::SKIN_MANIFEST
      )
      COMPOSITION = Composition.new(
        key: "c64_geos",
        name: "Commodore 64 GEOS Disk Notepad",
        description: "Disk Notepad with local scrolling and native controls.",
        manifest: Recipes::C64Geos::COMPOSITION_MANIFEST,
        slots: SLOTS
      )

      module_function

      def theme
        Theme.new(
          key: "c64_geos",
          name: "Commodore 64 GEOS",
          description: "Commodore 64 GEOS desktop study for ActiveAdmin 4.",
          active_admin_requirement: [">= 4.0.0.beta22", "< 5"],
          recipe_version: "1",
          skin: SKIN,
          composition: COMPOSITION
        )
      end
    end
  end
end
