-- ╔═══════════════════════════════════════════════════════════════════════════╗
-- ║                                                                           ║
-- ║                      ██╗  ██╗██████╗ ██╗     ██████╗                      ║
-- ║                      ╚██╗██╔╝██╔══██╗██║     ██╔══██╗                     ║
-- ║                       ╚███╔╝ ██████╔╝██║     ██████╔╝                     ║
-- ║                       ██╔██╗ ██╔═══╝ ██║     ██╔══██╗                     ║
-- ║                      ██╔╝ ██╗██║     ███████╗██║  ██║                     ║
-- ║                      ╚═╝  ╚═╝╚═╝     ╚══════╝╚═╝  ╚═╝                     ║
-- ║                                                                           ║
-- ╚═══════════════════════════════════════════════════════════════════════════╝

version = "1.2.2"

local general = xplr.config.general
local modes = xplr.config.modes.builtin
local keys = modes.default.key_bindings.on_key

-- =============================================================================
-- Layout & Appearance
-- =============================================================================

-- Give filenames the full pane width. Ctrl+W 1 restores the side panels.
general.initial_layout = "no_help_no_selection"
general.show_hidden = true
general.enable_mouse = true
general.enforce_bounded_index_navigation = true
general.scroll_padding = 4

-- Use the terminal's Tokyo Night palette in both light and dark mode.
local nodes = xplr.config.node_types
nodes.directory.meta.icon = ""
nodes.directory.style = { fg = "Blue", add_modifiers = { "Bold" } }
nodes.file.meta.icon = ""
nodes.symlink.meta.icon = ""
nodes.symlink.style = { fg = "Cyan" }

general.focus_ui.prefix = "❯ "
general.focus_ui.suffix = ""
general.focus_ui.style = { add_modifiers = { "Bold", "Reversed" } }
general.selection_ui.prefix = "✓ "
general.selection_ui.suffix = ""
general.selection_ui.style = { fg = "Green", add_modifiers = { "Bold" } }
general.focus_selection_ui.prefix = "❯✓"
general.focus_selection_ui.suffix = ""
general.focus_selection_ui.style = {
	fg = "Green",
	add_modifiers = { "Bold", "Reversed" },
}

-- Keep relative jumps and the same date format as `ll`.
xplr.fn.custom.index = function(node)
	return tostring(node.relative_index)
end

xplr.fn.custom.modified = function(node)
	return os.date("%Y-%m-%d %H:%M", node.last_modified / 1e9)
end

local listing = general.table
listing.header.style = { fg = "Cyan", add_modifiers = { "Bold" } }
listing.header.cols = {
	{ format = "#" },
	{ format = "Name" },
	{ format = "Size" },
	{ format = "Modified" },
}
listing.row.cols = {
	{ format = "custom.index" },
	listing.row.cols[2],
	listing.row.cols[4],
	{ format = "custom.modified" },
}
listing.col_widths = {
	{ Length = 4 },
	{ Min = 10 },
	{ Length = 7 },
	{ Length = 16 },
}

-- =============================================================================
-- Navigation & File Actions
-- =============================================================================

-- Preserve both original actions when adopting Vim's half-page motions.
keys.D = keys["ctrl-d"]
keys.u = keys["ctrl-u"]
keys["ctrl-d"] = keys["}"]
keys["ctrl-u"] = keys["{"]
keys["."].help = "toggle hidden files"
keys.e = modes.action.key_bindings.on_key.e

-- Preview the focused file in place and return to xplr with q.
keys.p = {
	help = "preview file",
	messages = {
		{
			BashExec0 = [=[
        file="${XPLR_FOCUS_PATH:?}"
        if [[ ! -f "$file" ]]; then
          "$XPLR" -m 'LogWarning: "Focus a regular file to preview it"'
          exit 0
        fi
        shopt -s nocasematch
        case "$file" in
          *.md|*.markdown) exec mdd -- "$file" ;;
          *) exec bat --paging=always --pager='less -R' -- "$file" ;;
        esac
      ]=],
		},
	},
}

keys.y = {
	help = "copy absolute path",
	messages = {
		{
			BashExecSilently0 = [[
        [ -n "$XPLR_FOCUS_PATH" ] || exit 0
        printf '%s' "$XPLR_FOCUS_PATH" | pbcopy &&
          "$XPLR" -m 'LogSuccess: "Path copied"'
      ]],
		},
	},
}

-- =============================================================================
-- macOS Trash
-- =============================================================================

-- Show the entire selection, including files selected in other directories.
-- Replace both permanent delete actions. Only an explicit y moves files.
modes.delete.key_bindings.on_key = {
	d = {
		help = "move to Trash",
		messages = {
			"PopMode",
			{
				BashExec0 = [=[
          paths=()
          while IFS= read -r -d '' file; do
            paths+=("$file")
          done < "${XPLR_PIPE_RESULT_OUT:?}"
          (( ${#paths[@]} )) || exit 0
          printf '%q\n' "${paths[@]}"
          read -r -p 'Move to Trash? [y/N] ' answer
          [[ "$answer" == [yY] ]] || exit 0
          if /usr/bin/trash -s "${paths[@]}"; then
            "$XPLR" -m ClearSelection
            "$XPLR" -m 'LogSuccess: "Moved to Trash"'
          else
            "$XPLR" -m 'LogError: "Could not trash all items"'
          fi
        ]=],
			},
			"ExplorePwdAsync",
		},
	},
}
