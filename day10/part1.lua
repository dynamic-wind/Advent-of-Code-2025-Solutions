local function parse_line(line)
    local tokens = {};
    for token in string.gmatch(line, "%S+") do
        tokens[#tokens+1] = token
    end

    local result = {};

    local indicator_lights = 0;
    for i = 2, #tokens[1]-1 do
        if string.sub(tokens[1], i, i) == "#" then
            indicator_lights = indicator_lights | (1<<(i-2));
        end
    end
    result.indicator_lights = indicator_lights;

    local buttons = {};
    for i = 2, #tokens-1 do
        local mask = 0;
        for light in string.gmatch(tokens[i], "%d+") do
            mask = mask | (1 << tonumber(light));
        end
        buttons[#buttons+1] = mask;
    end
    result.buttons = buttons;

    local joltage_requirements = {};
    for number in string.gmatch(tokens[#tokens], "%d+") do
        joltage_requirements[#joltage_requirements+1] = number;
    end
    result.joltage_requirements = joltage_requirements;

    return result;
end

local answer = 0;

while true do
    local line = io.read();
    if line == nil then break; end
    local machine = parse_line(line);
    local min_buttons = math.huge;
    for i = 1, 1<<#machine.buttons do
        local mask = 0;
        local buttons_pressed = 0;
        for j = 1, #machine.buttons do
            if (i-1) & (1<<(j-1)) ~= 0 then
                mask = mask ~ machine.buttons[j];
                buttons_pressed = buttons_pressed + 1;
            end
        end
        if mask == machine.indicator_lights then
            min_buttons = math.min(min_buttons, buttons_pressed);
        end
    end
    answer = answer + min_buttons;
end

print(answer);
