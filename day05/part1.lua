local ranges = {};
while true do
    local line = io.read();
    if #line == 0 then break; end
    local l, r = string.match(line, "([0-9]+)-([0-9]+)");
    ranges[#ranges+1] = {l = tonumber(l), r = tonumber(r)};
end

local answer = 0;
while true do
    local n = io.read("*n");
    if n == nil then break; end
    local fresh = false;
    for _, range in ipairs(ranges) do
        if range.l <= n and n <= range.r then
            fresh = true;
            break;
        end
    end
    if fresh then
        answer = answer + 1;
    end
end
print(answer);
