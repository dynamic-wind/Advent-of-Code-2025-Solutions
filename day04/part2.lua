local map = {};
while true do
    local line = io.read();
    if line == nil then break; end
    local row = {};
    for i = 1, #line do
        row[#row+1] = string.sub(line, i, i);
    end
    map[#map+1] = row;
end

local rows = #map;
local columns = #map[1];

local answer = 0;
while true do
    local to_remove = {};
    for i = 1, rows do
        for j = 1, columns do
            if map[i][j] == "@" then
                local rolls = 0;
                local offsets = {
                    {-1,-1}, {-1, 0}, {-1, 1},
                    { 0,-1},          { 0, 1},
                    { 1,-1}, { 1, 0}, { 1, 1},
                };
                for _, o in ipairs(offsets) do
                    local ni = i + o[1];
                    local nj = j + o[2];
                    local in_rows = 1 <= ni and ni <= rows;
                    local in_columns = 1 <= nj and nj <= columns;
                    local in_bounds = in_rows and in_columns;
                    if in_bounds and map[ni][nj] == "@" then
                        rolls = rolls + 1;
                    end
                end
                if rolls < 4 then
                    to_remove[#to_remove+1] = {i, j};
                end
            end
        end
    end
    if #to_remove == 0 then
        break;
    end
    for _, p in ipairs(to_remove) do
        map[p[1]][p[2]] = ".";
    end
    answer = answer + #to_remove;
end
print(answer);
