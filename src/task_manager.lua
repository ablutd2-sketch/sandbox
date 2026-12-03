-- Prosty menedzer zadan (Task Manager) w Lua
local TaskManager = { tasks = {} }

function TaskManager:add(title)
    local id = #self.tasks + 1
    table.insert(self.tasks, {
        id = id,
        title = title,
        done = false
    })
    return id
end

function TaskManager:complete(id)
    if self.tasks[id] then
        self.tasks[id].done = true
        return true
    end
    return false
end

function TaskManager:list()
    print("=== LISTA ZADAN ===")
    for _, t in ipairs(self.tasks) do
        local status = t.done and "[X]" or "[ ]"
        print(string.format("%s #%d: %s", status, t.id, t.title))
    end
end

-- Szybki test w sandboxie
TaskManager:add("Skonfigurowac folder src/")
TaskManager:add("Przetestowac GitHub Actions")
TaskManager:complete(1)
TaskManager:list()
