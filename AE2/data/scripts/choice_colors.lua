local config = AEII_CHOICE_COLORS

local modified = {}
local loggedErrors = {}
local discoveredTypes = {}

-- ========================================
-- Logging
-- ========================================

local function log(message)
    message = tostring(message)

    print("[AEII Choice Colors] " .. message)

    local file = io.open("aeii_choice_colors.log", "a")

    if file then
        file:write(
            os.date("[%Y-%m-%d %H:%M:%S] ")
            .. message
            .. "\n"
        )

        file:close()
    end
end

local function logError(message)
    message = tostring(message)

    if not loggedErrors[message] then
        loggedErrors[message] = true
        log("ERROR: " .. message)
    end
end

-- ========================================
-- Choice Type Discovery
-- ========================================

local function discoverType(choice)
    local choiceType = choice.type

    if not discoveredTypes[choiceType] then
        discoveredTypes[choiceType] = true

        log(string.format(
            "Discovered Type %d: %s",
            choiceType,
            choice.text
        ))
    end
end

-- ========================================
-- Color parsing
-- ========================================

local function resolveColor(value)
    value = value:lower()

    if config.colors[value] then
        return config.colors[value]
    end

    value = value:gsub("^#", "")

    if #value == 6 and value:match("^%x+$") then
        return value:upper()
    end

    return nil
end

local function parseChoice(text)
    local color, content = text:match(
        "^%[color:([^%]]+)%]%s*(.*)$"
    )

    if not color then
        return nil, text
    end

    return resolveColor(color), content
end

local function styleText(text, color)
    return "[style[color:" .. color .. "]]"
        .. text
        .. "[[/style]]"
end

-- ========================================
-- Before rendering
-- ========================================

local function beforeRender(choiceBox)
    modified = {}

    if not config.enabled then
        return
    end

    if not choiceBox.bOpen then
        return
    end

    local choices = choiceBox:GetChoices()

    for i = 0, choices:size() - 1 do
        local choice = choices[i]
        if choice.text == "Type 1 Test" then
            choice.type = 1
        end

        -- Discover native choice types.
        if config.debug then
            discoverType(choice)
        end

        local original = choice.text
        local color, content = parseChoice(original)

        if color then
            local hovered =
                choiceBox.potentialChoice == i

            modified[i] = {
                original = original,
                content = content,
                color = color,
                hovered = hovered,
                type = choice.type
            }

            -- Preserve native yellow hover color.
            if hovered then
                choice.text = content
            else
                choice.text = styleText(content, color)
            end
        end
    end
end

-- ========================================
-- Experimental number rendering
-- Currently disabled
-- ========================================

--[[
local function renderNumber(choiceBox, index, color)
    local boxes = choiceBox.choiceBoxes

    if index >= boxes:size() then
        return
    end

    local rect = boxes[index]

    local x = rect.x + config.numberOffsetX
    local y = rect.y + config.numberOffsetY

    local number = tostring(index + 1) .. "."

    Graphics.freetype.easy_print(
        choiceBox.fontSize,
        x,
        y,
        styleText(number, color)
    )
end
]]

-- ========================================
-- After rendering
-- ========================================

local function afterRender(choiceBox)
    if not choiceBox.bOpen then
        modified = {}
        return
    end

    local choices = choiceBox:GetChoices()

    -- Restore original choice texts.
    for i, data in pairs(modified) do
        if i < choices:size() then
            choices[i].text = data.original
        end
    end

    -- Experimental number rendering
    --[[
    if config.renderNumbers then
        local success, err = pcall(function()
            local previousColor =
                Graphics.CSurface.GL_GetColor()

            for i, data in pairs(modified) do
                if not data.hovered then
                    renderNumber(
                        choiceBox,
                        i,
                        data.color
                    )
                end
            end

            Graphics.CSurface.GL_SetColor(previousColor)
        end)

        if not success then
            logError(err)
            config.renderNumbers = false
        end
    end
    ]]

    modified = {}
end

-- ========================================
-- Hook registration
-- ========================================

script.on_render_event(
    Defines.RenderEvents.CHOICE_BOX,
    beforeRender,
    afterRender
)

log("Choice Color System loaded.")

-- ========================================
-- Custom XML Attribute Test
-- ========================================

script.on_internal_event(
    Defines.InternalEvents.POST_CREATE_CHOICEBOX,
    function(choiceBox, event)

        log("=== ATTRIBUTE TEST ===")

        local choices = choiceBox:GetChoices()
        local eventChoices = event:GetChoices()

        for i = 0, choices:size() - 1 do
            local choice = choices[i]

            log("Choice: " .. choice.text)

            local success, result = pcall(function()
                return choice.option
            end)

            log("ChoiceText.option: " ..
                tostring(result))
        end

        for i = 0, eventChoices:size() - 1 do
            local choice = eventChoices[i]

            local success, result = pcall(function()
                return choice.option
            end)

            log("LocationEvent Choice " .. i ..
                ".option: " .. tostring(result))
        end

        log("=== END ATTRIBUTE TEST ===")
    end
)