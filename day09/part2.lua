local points = {};

while true do
    local line = io.read();
    if line == nil then break; end
    local x, y = string.match(line, "([0-9]+),([0-9]+)");
    points[#points+1] = {x = tonumber(x), y = tonumber(y)};
end

local n = #points;

local xs = {};
local ys = {};

for _, p in ipairs(points) do
    xs[#xs+1] = p.x;
    ys[#ys+1] = p.y;
end

local function without_duplicates(list)
    local result = {};
    for _, e in ipairs(list) do
        if #result == 0 or result[#result] ~= e then
            result[#result+1] = e;
        end
    end
    return result;
end

table.sort(xs, function (a, b) return a < b; end)
xs = without_duplicates(xs);
table.sort(ys, function (a, b) return a < b; end)
ys = without_duplicates(ys);

local xs_compressed = {};
for i, x in ipairs(xs) do
    xs_compressed[x] = i;
end

local ys_compressed = {};
for i, y in ipairs(ys) do
    ys_compressed[y] = i;
end

local compressed_points = {};
for _, p in ipairs(points) do
    local cp = {
        x = xs_compressed[p.x],
        y = ys_compressed[p.y],
    };
    compressed_points[#compressed_points+1] = cp;
end

local rows = 0;
local columns = 0;

for _, cp in ipairs(compressed_points) do
    rows = math.max(rows, cp.x);
    columns = math.max(columns, cp.x);
end

local map = {};
for _ = 1, rows*columns do
    map[#map+1] = false;
end

for i = 1, #compressed_points do
    local pi = compressed_points[i];
    local j = i + 1;
    if j > n then j = 1; end
    local pj = compressed_points[j];
    local min_x = math.min(pi.x, pj.x);
    local max_x = math.max(pi.x, pj.x);
    local min_y = math.min(pi.y, pj.y);
    local max_y = math.max(pi.y, pj.y);
    for x = min_x, max_x do
        for y = min_y, max_y do
            map[(y-1)*columns + x] = true;
        end
    end
end

local function flood_fill(i, j)
    if not map[(i-1)*columns + j] then
        map[(i-1)*columns + j] = true;
        local offsets = {{1, 0}, {0, 1}, {-1, 0}, {0, -1}};
        for _, o in ipairs(offsets) do
            local ni = i + o[1];
            local nj = j + o[2];
            if 1 <= ni and ni <= rows and 1 <= nj and nj < columns then
                flood_fill(ni, nj);
            end
        end
    end
end

local p = compressed_points[1];
flood_fill(p.x, p.y+1);

local function valid(p1, p2)
    local min_x = math.min(p1.x, p2.x);
    local max_x = math.max(p1.x, p2.x);
    local min_y = math.min(p1.y, p2.y);
    local max_y = math.max(p1.y, p2.y);
    for x = min_x, max_x do
        for y = min_y, max_y do
            if not map[(y-1)*columns + x] then
                return false;
            end
        end
    end
    return true;
end

local answer = 0;

for i = 1, n-1 do
    local pi = points[i];
    local cpi = compressed_points[i];
    for j = i+1, n do
        local pj = points[j];
        local cpj = compressed_points[j];
        if valid(cpi, cpj) then
            local dx = math.abs(pj.x - pi.x) + 1;
            local dy = math.abs(pj.y - pi.y) + 1;
            answer = math.max(answer, dx*dy);
        end
    end
end

print(answer);
