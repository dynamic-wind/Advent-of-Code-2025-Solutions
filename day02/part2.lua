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
    for i = 1, n-1 do
        if n%i == 0 then
            local repeated = true;
            local j = i+1;
            local first = string.sub(s, 1, i);
            while j <= n do
                if string.sub(s, j, j+i-1) ~= first then
                    repeated = false;
                    break;
                end
                j = j + i;
            end
            if repeated then
                return true;
            end
        end
    end
    return false;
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
