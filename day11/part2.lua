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
        return {1, 0, 0, 0};
    elseif visited[u] then
        return visited[u];
    end
    local r = {0, 0, 0, 0};
    for _, v in ipairs(al[u]) do
        local s = solve(v);
        for i = 1, 4 do
            r[i] = r[i] + s[i];
        end
    end
    if u == "fft" then
        r[2] = r[2] + r[1];
        r[1] = 0;
        r[4] = r[4] + r[3];
        r[3] = 0;
    elseif u == "dac" then
        r[3] = r[3] + r[1];
        r[1] = 0;
        r[4] = r[4] + r[2];
        r[2] = 0;
    end
    visited[u] = r;
    return r;
end

print(string.format("%d", solve("svr")[4]));
