-- Workspaces: nur 1 ist fix und klebt am Laptop-Screen, alle weiteren entstehen
-- dynamisch (Super+N) und verschwinden wieder, sobald sie leer sind.
-- Workspace 2 wandert automatisch auf einen externen Monitor, sobald einer dran ist.
-- Wird der Monitor abgesteckt, holt Hyprland den Workspace von selbst zurück.

local internal          = "eDP-1"
local externalWorkspace = 2

hl.workspace_rule({ workspace = "1", monitor = internal, persistent = true, default = true })

-- Beim Start / Anstecken existieren die Workspaces noch nicht sofort,
-- darum leicht verzögert verschieben.
local function moveToExternal(m)
    if m == nil or m.name == internal then return end
    local name = m.name
    hl.timer(function()
        local current = hl.get_active_workspace()
        hl.dispatch(hl.dsp.workspace.move({ workspace = externalWorkspace, monitor = name }))
        -- Workspace auf dem externen Monitor auch anzeigen (sonst bleibt der leere Auto-Workspace),
        -- danach Fokus zurück auf den vorherigen Workspace.
        hl.dispatch(hl.dsp.focus({ workspace = externalWorkspace }))
        if current ~= nil and current.id ~= externalWorkspace then
            hl.dispatch(hl.dsp.focus({ workspace = current.id }))
        end
    end, { timeout = 500, type = "oneshot" })
end

local function moveAll()
    hl.timer(function()
        for _, m in ipairs(hl.get_monitors()) do moveToExternal(m) end
    end, { timeout = 1000, type = "oneshot" })
end

hl.on("monitor.added",    moveToExternal)
hl.on("hyprland.start",   moveAll)
hl.on("config.reloaded",  moveAll) -- Reload zieht Workspaces sonst zurück auf den Laptop
