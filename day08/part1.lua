local points = {};
while true do
    local line = io.read();
    if line == nil then break; end
    local pattern =  "([0-9]+),([0-9]+),([0-9]+)";
    local x, y, z = string.match(line, pattern);
    points[#points+1] = {
        x = tonumber(x), y = tonumber(y), z = tonumber(z),
    };
end

local DisjointSet = {};
DisjointSet.__index = DisjointSet;

function DisjointSet:new(n)
    local ds = {};
    setmetatable(ds, self);
    for _ = 1, n do
        ds[#ds+1] = -1;
    end
    return ds;
end

function DisjointSet:find(i)
    if self[i] < 0 then
        return i;
    end
    local ri = self:find(self[i]);
    self[i] = ri;
    return ri;
end

function DisjointSet:join(i, j)
    local ri = self:find(i);
    local rj = self:find(j);
    if ri == rj then
        return false;
    end
    if -self[ri] > -self[rj] then
        self[ri] = self[ri] + self[rj];
        self[rj] = ri;
    else
        self[rj] = self[rj] + self[ri];
        self[ri] = rj;
    end
    return true;
end

local n = #points;
local disjoint_set = DisjointSet:new(n);

local edges = {};
for i = 1, n-1 do
    local pi = points[i];
    for j = i+1, n do
        local pj = points[j];
        local dx = pj.x - pi.x;
        local dy = pj.y - pi.y;
        local dz = pj.z - pi.z;
        edges[#edges+1] = {
            source = i,
            target = j,
            weight = dx^2 + dy^2 + dz^2,
        };
    end
end

table.sort(edges, function (a, b)
    if a.weight < b.weight then return true; end
    if a.weight > b.weight then return false; end
    if a.source < b.source then return true; end
    if a.source > b.source then return false; end
    return a.target < b.target;
end)

for i = 1, 1000 do
    local e = edges[i];
    disjoint_set:join(e.source, e.target);
end

local sizes = {};
for i = 1, n do
    if disjoint_set[i] < 0 then
        sizes[#sizes+1] = -disjoint_set[i];
    end
end

table.sort(sizes, function (a, b) return a > b end)

print(sizes[1] * sizes[2] * sizes[3]);
