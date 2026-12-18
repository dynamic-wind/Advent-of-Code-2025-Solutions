local map = {};
while true do
    local line = io.read();
    if line == nil then break; end
    map[#map+1] = line;
end

local rows = #map;
local columns = #map[1];

local function is_empty_column(j)
    if j > columns then
        return true;
    end
    for i = 1, rows do
        if string.sub(map[i], j, j) ~= " " then
            return false;
        end
    end
    return true;
end

local answer = 0;

local j = 1;
while j <= columns do
    local j2 = j+1;
    while not is_empty_column(j2) do
        j2 = j2 + 1;
    end
    local op = string.sub(map[rows], j, j);
    local s;
    if op == "+" then
        s = 0;
    else
        s = 1;
    end
    for j3 = j, j2-1 do
        local t = 0;
        for i = 1, rows-1 do
            local d = string.sub(map[i], j3, j3);
            if d ~= " " then
                t = 10*t + (string.byte(d) - string.byte("0"));
            end
        end
        if op == "+" then
            s = s + t;
        else
            s = s * t;
        end
    end
    answer = answer + s;
    j = j2 + 1;
end

print(answer);
