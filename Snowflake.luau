local baseplate = workspace:FindFirstChild("Baseplate")
if baseplate then
    pcall(function()
        baseplate.BrickColor = BrickColor.new("Institutional white")
        baseplate.Material = Enum.Material.Snow
    end)
end

local UserInputService = game:GetService("UserInputService")

local snowPart = Instance.new("Part")
snowPart.Name = "SnowEmitter"
snowPart.Size = Vector3.new(400, 1, 400)
snowPart.Position = Vector3.new(0, 60, 0)
snowPart.Anchored = true
snowPart.CanCollide = false
snowPart.Transparency = 1
snowPart.Parent = workspace

local emitter = Instance.new("ParticleEmitter")
emitter.Texture = "rbxassetid://118641183"
emitter.Rate = 200
emitter.Lifetime = NumberRange.new(5, 8)
emitter.Speed = NumberRange.new(5, 12)
emitter.SpreadAngle = Vector2.new(20, 20)
emitter.Rotation = NumberRange.new(0, 360)
emitter.RotSpeed = NumberRange.new(-50, 50)
emitter.Size = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1.8),
    NumberSequenceKeypoint.new(1, 0.8)
})
emitter.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0.15),
    NumberSequenceKeypoint.new(0.7, 0.35),
    NumberSequenceKeypoint.new(1, 1)
})
emitter.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255))
emitter.LightEmission = 0
emitter.Acceleration = Vector3.new(0, -25, 0)
emitter.Enabled = true
emitter.Parent = snowPart

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.X then
        pcall(function()
            emitter.Enabled = false
            if baseplate then
                baseplate.BrickColor = BrickColor.new("Medium stone grey")
                baseplate.Material = Enum.Material.Plastic
            end
        end)
    elseif input.KeyCode == Enum.KeyCode.Z then
        pcall(function()
            emitter.Enabled = true
            if baseplate then
                baseplate.BrickColor = BrickColor.new("Institutional white")
                baseplate.Material = Enum.Material.Snow
            end
        end)
    end
end)
