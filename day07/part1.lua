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

for i = 2, rows do
    for j = 1, columns do
        if map[i-1][j] == 'S' or map[i-1][j] == '|' then
            if map[i][j] == '^' then
                map[i][j-1] = '|';
                map[i][j+1] = '|';
                answer = answer + 1;
            else
                map[i][j] = '|';
            end
        end
    end
end

print(answer);
