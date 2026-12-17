-- ~/.config/rex/projects.lua

local shell_flavor = "com.superlogical.terminal.shell"

rex.action{
  name     = "jump_project",
  title    = "Jump to Project…",
  category = "Shell",
  keywords = "zoxide directory project cd jump",
  run      = function()
    -- The Rex server is started by launchd with PATH=/usr/bin:/bin:/usr/sbin:/sbin,
    -- so Homebrew tools are not on it. Call zoxide by absolute path.
    local r, err = rex.exec({ "/opt/homebrew/bin/zoxide", "query", "--list" }, { timeout = 10 })
    if r == nil then error(err, 0) end
    if not r.ok then error("zoxide query failed: " .. r.stderr, 0) end

    local items = {}
    for dir in r.stdout:gmatch("[^\n]+") do
      items[#items + 1] = {
        id       = dir,
        title    = dir:match("([^/]+)$") or dir,
        subtitle = dir,
        icon     = "folder",
      }
    end

    local dir = rex.ui.pick{
      title       = "Open project",
      placeholder = "Filter projects",
      items       = items,
    }
    if dir == nil then return end

    local w, werr = rex.session.new_window{
      layout = rex.layout.block{
        flavor  = shell_flavor,
        options = { cwd = dir },
      },
    }
    if werr ~= nil then error(werr, 0) end
    return { window_id = w.window_id, cwd = dir }
  end,
}
