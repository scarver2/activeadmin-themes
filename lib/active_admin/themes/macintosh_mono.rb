# lib/active_admin/themes/macintosh_mono.rb
# frozen_string_literal: true

require "active_admin/themes/composition"
require "active_admin/themes/recipes/macintosh_mono"
require "active_admin/themes/skin"
require "active_admin/themes/theme"

module ActiveAdmin
  module Themes
    module MacintoshMono
      SLOTS = {
        actions: "macintosh-mono-actions",
        data_region: "macintosh-mono-data-region",
        data_table: "macintosh-mono-data-table",
        footer: "macintosh-mono-footer",
        form: "macintosh-mono-form",
        help: "macintosh-mono-help",
        launcher: "macintosh-mono-launcher",
        launcher_art: "macintosh-mono-launcher-art",
        launcher_group: "macintosh-mono-launcher-group",
        navigation: "macintosh-mono-navigation",
        primary_action: "macintosh-mono-primary-action",
        primary_window: "macintosh-mono-primary-window",
        screen_header: "macintosh-mono-screen-header",
        secondary_action: "macintosh-mono-secondary-action",
        side_window: "macintosh-mono-side-window",
        status: "macintosh-mono-status",
        status_tag: "macintosh-mono-status-tag",
        wide_window: "macintosh-mono-wide-window",
        window: "macintosh-mono-window",
        window_actions: "macintosh-mono-window-actions",
        window_content: "macintosh-mono-window-content",
        window_header: "macintosh-mono-window-header",
        workspace: "macintosh-mono-workspace",
        workspace_grid: "macintosh-mono-workspace-grid"
      }.freeze
      SKIN = Skin.new(
        key: "macintosh_mono",
        name: "Macintosh Mono",
        description: "Stippled desktop, ruled titles and inverse selections.",
        manifest: Recipes::MacintoshMono::SKIN_MANIFEST
      )
      COMPOSITION = Composition.new(
        key: "macintosh_mono",
        name: "Macintosh Mono Workspace",
        description: "Compact account windows inspired by Finder 1.1g (1984).",
        manifest: Recipes::MacintoshMono::COMPOSITION_MANIFEST,
        slots: SLOTS
      )

      module_function

      def theme
        Theme.new(
          key: "macintosh_mono",
          name: "Macintosh Mono",
          description: "Finder 1.1g (1984) desktop study for ActiveAdmin 4.",
          active_admin_requirement: [">= 4.0.0.beta22", "< 5"],
          recipe_version: "1",
          skin: SKIN,
          composition: COMPOSITION
        )
      end
    end
  end
end
