local map = {};
while true do
    local line = io.read();
    if line == nil then break; end
    map[#map+1] = line;
end

local rows = #map;
local columns = #map[1];

local answer = 0;
for i = 1, rows do
    for j = 1, columns do
        if string.sub(map[i], j, j) == "@" then
            local rolls = 0;
            local offsets = {
                {-1,-1}, {-1, 0}, {-1, 1},
                { 0,-1},          { 0, 1},
                { 1,-1}, { 1, 0}, { 1, 1},
            };
            for _, o in ipairs(offsets) do
                local ni = i + o[1];
                local nj = j + o[2];
                local in_bounds = 1 <= ni and ni <= rows and 1 <= nj and nj <= columns;
                if in_bounds and string.sub(map[ni], nj, nj) == "@" then
                    rolls = rolls + 1;
                end
            end
            if rolls < 4 then
                answer = answer + 1;
            end
        end
    end
end
print(answer);
