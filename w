local Workspace = game:GetService("Workspace")
local itemsFolder = Workspace:WaitForChild("Items")

-- Configuration
local TARGET_MODEL_NAME = "Honey Badger"
local MAG_COLOR = Color3.fromRGB(25, 25, 25)

-- Helper: Strips SurfaceAppearance textures (Texture Anticheat Workaround)
local function stripTextures(part)
    for _, child in pairs(part:GetChildren()) do
        if child:IsA("SurfaceAppearance") then
            child.ColorMap = ""
            child.MetalnessMap = ""
            child.NormalMap = ""
            child.RoughnessMap = ""
            child.AlphaMode = Enum.AlphaMode.Overlay
        end
    end
end

-- Helper: Sets styling for parts
local function applyPartStyle(part, color, material)
    part.Color = color
    part.Material = material
    part.Transparency = 0
    stripTextures(part)
end

local function processGun(mainModel)
    task.wait(1.5)
    
    -- Process parts within the existing model
    for _, part in pairs(mainModel:GetDescendants()) do
        if part:IsA("BasePart") then
            
            -- 1. Texture Anticheat Workaround (Strips all textures)
            stripTextures(part)

            -- 2. Mag/Bolt/Handle Color modification
            if part.Name == "Mag" or part.Name == "ChargeHandle" or part.Name == "Bolt" then
                applyPartStyle(part, MAG_COLOR, Enum.Material.Metal)
            
            -- 3. Lens/Decal clearing
            elseif part.Name == "ScopeLens" or part.Name == "ScopeRing" or part.Name == "EndLens" then
                local decal = part:FindFirstChildWhichIsA("Decal")
                if decal then
                    decal.Texture = "rbxassetid://0"
                end
            end
        end
    end
end

-- Listen for the specific gun name
itemsFolder.ChildAdded:Connect(function(child) 
    if child.Name == TARGET_MODEL_NAME then 
        processGun(child) 
    end 
end)

for _, child in pairs(itemsFolder:GetChildren()) do 
    if child.Name == TARGET_MODEL_NAME then 
        processGun(child) 
    end 
end
