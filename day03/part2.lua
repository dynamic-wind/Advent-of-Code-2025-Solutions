local function max_digit(s, l, r)
    local i = l;
    local d = string.byte(s, i) - string.byte("0");
    for j = l+1, r do
        local d2 = string.byte(s, j) - string.byte("0");
        if d2 > d then
            i = j;
            d = d2;
        end
    end
    return i, d;
end

local answer = 0;
while true do
    local line = io.read();
    if line == nil then break; end
    local n = #line;
    local l = 1;
    local largest_joltage = 0;
    for k = 1, 12 do
        local r = n - (12-k);
        local i, d = max_digit(line, l, r);
        largest_joltage = 10*largest_joltage + d;
        l = i+1;
    end
    answer = answer + largest_joltage;
end
print(string.format("%d", answer));
