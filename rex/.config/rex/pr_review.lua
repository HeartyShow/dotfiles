local lib = require("lib")

local function tab_for(session_id, number)
  local prefix = "PR-" .. number
  for _, window in ipairs(lib.windows(session_id)) do
    local label = window.label or ""
    if label == prefix or label:sub(1, #prefix + 1) == prefix .. " " then return window.window_id end
  end
end

local function label(number, title)
  if title == nil or title == "" then return "PR-" .. number end
  if #title > 40 then title = title:sub(1, 39) .. "…" end
  return "PR-" .. number .. " " .. title
end

-- Opens in the background so several reviews can start from gh-dash; rex-status flags each when OpenCode is done.
-- OpenCode pre-reviews the PR beside tuicr on it. Without a local clone (gh-dash's repoPaths) the agent only has the diff.
local function open(session_id, repo, number, path, title)
  if tab_for(session_id, number) then return end

  local cwd = (path or ""):gsub("^~", lib.home)
  if cwd == "" or not rex.exec({ "test", "-d", cwd }).ok then cwd = lib.home end
  local target = repo .. "#" .. number
  local function block(command)
    return rex.layout.block{ flavor = lib.shell, options = { cwd = cwd, command = command } }
  end
  return rex.session.new_window{
    session_id = session_id,
    window_label = label(number, title),
    focus = false,
    layout = rex.layout.horizontal(0.6,
      block({ "tuicr", "pr", target }),
      block({ "opencode", "--prompt", "/pr-prereview " .. target })),
  }
end

rex.action{
  name = "open_pr_review",
  title = "Open PR Review",
  args = { repo = "string", number = "string", path = "string?", title = "string?" },
  run = function(ctx, args) return open(ctx.session_id, args.repo, args.number, args.path, args.title) end,
}
