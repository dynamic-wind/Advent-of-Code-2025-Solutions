local numbers = {};
while true do
    local n = io.read("*n");
    if n == nil then break; end
    numbers[#numbers+1] = n;
end

--                 lmao
local operators = {'+'};
while true do
    local op = io.read(1);
    if op == nil then break; end
    if op == "+" or op == "*" then
        operators[#operators+1] = op;
    end
end

local columns = #operators;
local rows = #numbers / columns;

local answer = 0;
for j = 1, columns do
    local op = operators[j];
    local s;
    if op == "+" then
        s = 0;
    else
        s = 1;
    end
    for i = 1, rows do
        -- io.write(numbers[(i-1)*columns + j]);
        -- io.write(" ");
        if op == "+" then
            s = s + numbers[(i-1)*columns + j];
        else
            s = s * numbers[(i-1)*columns + j];
        end
    end
    -- print()
    -- print(s);
    answer = answer + s;
end

print(answer);
