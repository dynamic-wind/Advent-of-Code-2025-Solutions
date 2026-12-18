local answer = 0;
local dial = 50;
while true do
    local c = io.read(1);
    if not c then break end
    local n = io.read("*n");
    _ = io.read("*l");
    for _ = 1, n do
        if c == 'L' then
            dial = (dial - 1) % 100;
        else
            dial = (dial + 1) % 100;
        end
        if dial == 0 then
            answer = answer + 1;
        end
    end
end
print(answer);
