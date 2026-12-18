local points = {};

while true do
    local line = io.read();
    if line == nil then break; end
    local x, y = string.match(line, "([0-9]+),([0-9]+)");
    points[#points+1] = {x = tonumber(x), y = tonumber(y)};
end

local answer = 0;

local n = #points;

for i = 1,n-1 do
    local pi = points[i];
    for j = i+1, n do
        local pj = points[j];
        local dx = math.abs(pj.x - pi.x) + 1;
        local dy = math.abs(pj.y - pi.y) + 1;
        answer = math.max(answer, dx * dy);
    end
end

print(answer);
