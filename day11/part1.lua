local al = {};

while true do
    local line = io.read();
    if line == nil then break; end
    local colon = string.find(line, ":");
    local key = string.sub(line, 1, colon-1);
    local values = {};
    for s in string.gmatch(string.sub(line, colon+1), "%a+") do
        values[#values+1] = s;
    end
    al[key] = values;
end

local visited = {};

local function solve(u)
    if u == "out" then
        return 1;
    elseif visited[u] then
        return visited[u];
    end
    local r = 0;
    for _, v in ipairs(al[u]) do
        r = r + solve(v);
    end
    visited[u] = r;
    return r;
end

print(solve("you"));
