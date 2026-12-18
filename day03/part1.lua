local answer = 0;
while true do
    local line = io.read();
    if line == nil then break; end
    local largest_joltage = 0;
    local n = #line;
    for i = 1, n-1 do
        local d1 = string.byte(line, i) - string.byte("0");
        for j = i+1, n do
            local d2 = string.byte(line, j) - string.byte("0");
            largest_joltage = math.max(largest_joltage, 10*d1 + d2);
        end
    end
    answer = answer + largest_joltage;
end
print(answer);
