local function parse_line(line)
    local ranges = {};
    for range in string.gmatch(line, "[^,]+") do
        local a, b = string.match(range, "([0-9]+)-([0-9]+)");
        ranges[#ranges+1] = {tonumber(a), tonumber(b)};
    end
    return ranges;
end

local function invalid_id(id)
    local s = tostring(id);
    local n = #s;
    if n % 2 == 1 then
        return false;
    end
    local m = n / 2;
    return string.sub(s, 1, m) == string.sub(s, m+1, n);
end

local answer = 0;

while true do
    local line = io.read();
    if line == nil then break end
    local ranges = parse_line(line);
    for _, range in ipairs(ranges) do
        for id = range[1], range[2] do
            if invalid_id(id) then
                answer = answer + id;
            end
        end
    end
end

print(answer);
