-- ~/.config/rex/keys.lua
--
-- Deliberately Ctrl+Cmd chords: plain Ctrl+T / Ctrl+F would be stolen from
-- nvim and other full-screen programs. Rex's own defaults still apply:
--   Ctrl+Cmd+I  pane.insert_path      (file picker, types the path)
--   Shift+Cmd+G pane.go_to_directory  (directory picker)
--   Cmd+P       pane.go_to            (anything)

rex.bind("ctrl+cmd+h", "history_pick")
rex.bind("ctrl+cmd+j", "jump_project")
