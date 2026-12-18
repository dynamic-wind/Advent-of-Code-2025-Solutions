local pieces = {};
local regions = {};

while true do
    local line = io.read();
    if line == nil then break;
    end
    if string.sub(line, #line) == ":" then
        local piece = "";
        piece = piece .. io.read();
        piece = piece .. io.read();
        piece = piece .. io.read();
        _ = io.read();
        pieces[#pieces+1] = piece;
    else
        local w, h, rest = string.match(line, "(%d%d)x(%d%d): (.+)");
        local amounts = {};
        for amount in string.gmatch(rest, "%d%d") do
            amounts[#amounts+1] = tonumber(amount);
        end
        regions[#regions+1] = {
            w = tonumber(w),
            h = tonumber(h),
            amounts = amounts,
        };
    end
end

local answer = 0;
for _, r in ipairs(regions) do
    local w = math.floor(r.w / 3);
    local h = math.floor(r.h / 3);
    local s = 0;
    for _, a in ipairs(r.amounts) do
        s = s + a;
    end
    if s <= w*h then
        answer = answer + 1;
    end
end
print(answer);
