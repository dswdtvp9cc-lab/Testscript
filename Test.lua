local launchPad = script.Parent

-- Настройки силы запуска
local UPWARD_FORCE = 250 -- Сила толчка вверх (чем больше, тем выше улетит)
local FORWARD_FORCE = 50 -- Небольшой толчок вперед для фана

local function onTouched(otherPart)
    local character = otherPart.Parent
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    
    -- Проверяем, что наступил именно игрок, а не просто упал другой блок
    if humanoid and character.PrimaryPart then
        -- Находим направление, куда смотрит персонаж, чтобы толкнуть его вперед
        local lookDirection = character.PrimaryPart.CFrame.LookVector
        
        -- Применяем импульс к телу игрока
        character.PrimaryPart.AssemblyLinearVelocity = Vector3.new(
            lookDirection.X * FORWARD_FORCE, 
            UPWARD_FORCE, 
            lookDirection.Z * FORWARD_FORCE
        )
    end
end

launchPad.Touched:Connect(onTouched)
