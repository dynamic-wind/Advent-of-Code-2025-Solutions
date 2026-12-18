local map = {};

while true do
    local line = io.read();
    if line == nil then break; end
    local row = {};
    for i = 1, #line do
        row[#row+1] = string.sub(line, i, i);
    end
    map[#map+1] = row;
end

local rows = #map;
local columns = #map[1];

local dp = {};
for i = 1, rows do
    local row = {};
    for j = 1, columns do
        if map[i][j] == "S" then
            row[#row+1] = 1;
        else
            row[#row+1] = 0;
        end
    end
    dp[#dp+1] = row;
end

for i = 2, rows do
    for j = 1, columns do
        if map[i][j] == "^" then
            dp[i][j-1] = dp[i][j-1] + dp[i-1][j];
            dp[i][j+1] = dp[i][j+1] + dp[i-1][j];
        else
            dp[i][j] = dp[i][j] + dp[i-1][j];
        end
    end
end

local answer = 0;

for j = 1, columns do
    answer = answer + dp[rows][j];
end

print(answer);
