local textureId = "rbxassetid://127476787"
local textureId2 = "rbxassetid://73053804512950"
local soundId = "rbxassetid://1840712882"
local function applyDecals(root)
for _, v in pairs(root:GetChildren()) do
if v:IsA("Decal") then
if v.Texture ~= textureId then
v:Destroy()
end
elseif v:IsA("BasePart") then
for _, child in pairs(v:GetChildren()) do
if child:IsA("Decal") then
child:Destroy()
end
end
v.Material = Enum.Material.Plastic
v.Transparency = 0
for _, face in ipairs(Enum.NormalId:GetEnumItems()) do
local decal = Instance.new("Decal")
decal.Texture = textureId
decal.Face = face
decal.Parent = v
end
end
applyDecals(v) -- Recurse
end
end
applyDecals(game.Workspace)
local lighting = game:GetService("Lighting")
local existingSky = lighting:FindFirstChildOfClass("Sky")
if existingSky then
existingSky:Destroy()
end
local sky = Instance.new("Sky")
sky.Name = "Sky"
sky.SkyboxBk = textureId2
sky.SkyboxDn = textureId2
sky.SkyboxFt = textureId2
sky.SkyboxLf = textureId2
sky.SkyboxRt = textureId2
sky.SkyboxUp = textureId2
sky.Parent = lighting
lighting.TimeOfDay = "12:00:00"
local sound = Instance.new("Sound")
sound.Name = "BackgroundSound"
sound.SoundId = soundId
sound.Looped = true
sound.Volume = 100000000000000
sound.PlaybackSpeed = 1
sound.Pitch = 1.1
sound.Parent = game.Workspace
local distortion = Instance.new("DistortionSoundEffect")
distortion.Level = 1000000000
distortion.Parent = sound
sound:Play()
for _, part in pairs(game.Workspace:GetDescendants()) do
if part:IsA("BasePart") then
part.Anchored = false
end
end
