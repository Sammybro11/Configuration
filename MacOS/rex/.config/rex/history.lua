-- ~/.config/rex/history.lua

local shell_flavor = "com.superlogical.terminal.shell"
local terminal = "com.superlogical.terminal"

-- True when the focused pane is running a shell.
local function at_shell_prompt()
  local p = rex.block.call(terminal, "process", {})
  if p == nil or p.foreground == nil then return false end
  local name = p.foreground.name
  return name == "zsh" or name == "bash" or name == "fish" or name == "sh"
end

rex.action{
  name     = "history_pick",
  title    = "History: Pick Command…",
  category = "Shell",
  keywords = "history command recent ctrl-r",
  run      = function()
    local state = os.getenv("XDG_STATE_HOME") or (os.getenv("HOME") .. "/.local/state")
    local path = state .. "/zsh/history"
    local f = io.open(path, "r")
    if f == nil then error("cannot read " .. path, 0) end

    local lines = {}
    for line in f:lines() do lines[#lines + 1] = line end
    f:close()

    -- Newest first, up to 500. Only the newest occurrence of each command.
    -- The id is the line number so it stays unique even with odd input.
    local items, by_id, seen = {}, {}, {}
    for i = #lines, math.max(1, #lines - 499), -1 do
      local cmd = lines[i]
      if cmd ~= "" and not seen[cmd] then
        seen[cmd] = true
        local id = tostring(i)
        by_id[id] = cmd
        items[#items + 1] = { id = id, title = cmd, icon = "terminal" }
      end
    end

    local picked = rex.ui.pick{
      title       = "Run from history",
      placeholder = "Filter commands",
      items       = items,
    }
    local cmd = by_id[picked]
    if cmd == nil then return end

    -- At current shell otherwise in floating block
    if at_shell_prompt() then
      rex.block.call(terminal, "write", { data = cmd })
      return
    end

    local w, err = rex.session.new_layer{
      bounds = { 0.1, 0.1, 0.8, 0.7 },
      focus  = true,
      layout = rex.layout.block{
        flavor  = shell_flavor,
        options = { initial_input = cmd },
      },
    }
    if err ~= nil then error(err, 0) end
    return { layer_id = w.layer_id, block_id = w.block_ids[1] }
  end,
}
