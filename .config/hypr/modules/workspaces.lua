-- Workspace Rules (Workspaces 1-10)
for i = 1, 4 do
    hl.workspace_rule({
        workspace  = tostring(i),
        persistent = true,
    })
end

hl.workspace_rule({
    workspace  = "special:scratchpad",
    gaps_in    = 8,
    gaps_out   = 24,
})
