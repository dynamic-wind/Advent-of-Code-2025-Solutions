local ranges = {};

while true do
    local line = io.read();
    if #line == 0 then break; end
    local l, r = string.match(line, "([0-9]+)-([0-9]+)");
    ranges[#ranges+1] = {position = tonumber(l), start = true};
    ranges[#ranges+1] = {position = tonumber(r), start = false};
end

table.sort(ranges, function (a, b)
    if a.position < b.position then
        return true;
    end
    if a.position > b.position then
        return false;
    end
    return a.start and not b.start;
end)

local answer = 0;

local start = nil;
local opened = 0;

for _, t in ipairs(ranges) do
    if t.start then
        if opened == 0 then
            start = t.position;
        end
        opened = opened + 1;
    else
        opened = opened - 1;
        if opened == 0 then
            answer = answer + (t.position - start + 1);
            start = nil;
        end
    end
end

print(string.format("%d", answer));
