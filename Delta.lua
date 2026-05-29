--!optimize 2
local Module = loadstring(game:HttpGet("https://raw.githubusercontent.com/Jimenth/Severe/refs/heads/main/Modules/Highlight.lua"))();
task.wait(2)
 
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
 
local Dropped = Workspace:FindFirstChild("DroppedItems")
local Containers = Workspace:FindFirstChild("Containers")
local Vehicles = Workspace:FindFirstChild("Vehicles")
local Zones = Workspace:FindFirstChild("AiZones")
local ExitLocations = Workspace:FindFirstChild("NoCollision") and Workspace.NoCollision:FindFirstChild("ExitLocations")
 
local Camera = Workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer
 
local Interface = {
    Dimensions = {
        Width = 320,
        Height = 64,
    },
    Padding = {
        Outer = 4,
        Inner = 6,
    },
    Coloring = {
        Accent = Color3.fromRGB(95, 100, 127),
        Text = Color3.fromRGB(249, 249, 249),
        SubtleText = Color3.fromRGB(200, 200, 200),
        Border = {
            Outer = Color3.fromRGB(30, 30, 30),
            Inner = Color3.fromRGB(12, 12, 12),
        },
        Background = {
            Main = Color3.fromRGB(22, 22, 22),
            Content = Color3.fromRGB(34, 34, 34),
        }
    },
    Text = {
        Font = "Proggy",
        Small = 12,
        Medium = 14,
    }
}
 
local Crates = {
    ["Military"] = {
        "MilitaryCrate","LargeMilitaryBox","SmallMilitaryBox","GrenadeCrate",
        "SupplyDropMilitary","SupplyDropMilitary_XMAS","SupplyDropMilitary_Default"
    },
    ["Civilian"] = {
        "MedBag","PC","Toolbox","CashRegister","SportBag",
        "SatchelBag","Safe","Fridge","FilingCabinet"
    },
    ["EDF"] = {
        "SupplyDropEDF","SupplyDropEDF_XMAS","SupplyDropEDF_Default"
    },
    ["Other"] = {
        "HiddenCache","KGBBag","SerumContainer","ModificationStation",
        "LargeABPOPABox","LargeShippingCrate","SmallShippingCrate"
    }
}
 
local Items = {
    ["Weapons"] = {
        "AKM","AKMN","AsVal","FAL","IZh81","IZh12","M4","MK23","MP443","MP5SD",
        "Mosin","PKM","PPSH41","R700","RPG7","Saiga12","SKS","SVD","TFZ98S",
        "TT33","VZ61","FlareGun","ADAR15","M9Fade"
    },
    ["Attachments"] = {
        "ACOG","DV2","DAGR","FlashHiderAKM","FlashHiderFAL","FlashHiderKAC",
        "FlashHiderM4","FlashHiderSVD","Flashlight","FrontAKMN","FrontAsVal",
        "FrontFAL","FrontIZh12","FrontIZh81","FrontM4","FrontMK12","FrontPKM",
        "FrontSKS","FrontSVD","FrontSaiga","FrontTimberwolf","FrontADAR",
        "GoldenDV2","HandleAKMN","HandleAsVal","HandleFAL","HandleM4",
        "HandleRK3AKMN","HoloSight","ImprFrontAKM","ImprHandleAKM","ImprStockAKM",
        "KACSuppressor","LaserPointer","LaserPointerOLD","LPVO","MuzzleBrakeAKM",
        "OKP7","OilCanSuppressor","PBS1","PSO1","PistolMuzzleBrake",
        "PolymerStockAKMN","PuScope","Scope6X","SniperScope","SOCOM556","SRO",
        "StockA5","StockAKMN","StockAsVal","StockFAL","StockIZh12","StockIZh81",
        "StockM4","StockMK12","StockMP5","StockPKM","StockPPSH41","StockPT1AKMN",
        "StockSKS","StockSVD","StockADAR","T1Sight","TacticalFrontAKMN",
        "TacticalFrontSKS","TacticalFrontSVD","TacticalStockSKS","TacticalStockSVD",
        "TimberWolfSuppressor","DefaultFrontMosin","DefaultStockMosin"
    },
    ["Magazines"] = {
        "20Rnd556","20rndFAL","762x25MAG","762x25Rnd71Mag","762x25TTMAG",
        "762x39MAG","762x39ImprMAG","762x39Rnd75Mag","762x54Rnd10Mag",
        "762x54Rnd20Mag","9x18MakarovMAG","9x18MakarovDrumMag","9x18vzMag",
        "9x18vzDrumMag","9x19MP443MAG","9x19MP5MAG","9x19MP5DrumMAG","9x39Mag",
        "9x39Rnd30Mag","AmmoBoxPKM100rnd","Mag556","Mag556Rnd100","MagR700",
        "MagTFZ98","MK23ExtMag","PMAG10rnd","SaigaMag5rnd","SaigaMag20rnd"
    },
    ["Ammo"] = {
        "12gaAP","12gaBuckshot","12gaFlechette","12gaSlug","338AP","338T",
        "45AP","45Tracer","556x45AP","556x45Tracer","762x25AP","762x25Tracer",
        "762x39AP","762x39Tracer","762x51AP","762x51Tracer","762x54AP",
        "762x54Tracer","9x18AP","9x18Tracer","9x18Z","9x19AP","9x19Tracer",
        "9x39AP","9x39Z","PG7"
    },
    ["Medical"] = {
        "AI2","AI4","AA2","Bandage","IFAK","Rags","WoundDressing",
        "SerumYellow","SerumRed","SerumGreen"
    },
    ["Armor"] = {
        "6B2","6b 23","6b 27","6b 43","6b 47","6B5","Altyn","Attak5","Bandoiler",
        "ConcealedVest","DozerArmor","FastMT","HSPV","IOTV4","JPC","Kulon",
        "LegArmor","Lynx","MotorcycleHelmet","SSH68","Smersh","TORS","TankCap",
        "Tortilla","ZSh","UNOVest","UNOHelmet","ScavKingVest","ScavKingHelmet"
    },
    ["Clothing"] = {
        "Balaclava","CamoPants","CamoShirt","CivilianPants","CivilianShirt",
        "CombatGloves","GhillieHood","GhillieLegs","GhillieTorso","GorkaPants",
        "GorkaShirt","HandWraps","KneePads","SpecopsBackpack","WastelandBackpack",
        "WastelandPants","WastelandShirt","SantaHat"
    },
    ["Visors"] = {
        "AltynVisor","FastVisor","LowCutVisor","MaskaVisor",
        "MotorcycleHelmetVisor","ZShVisor"
    },
    ["Optics"] = {
        "GP5","GP5Filter","HeadMount","ONV9","QuadNVG","PN6K5","SPSh44"
    },
    ["Melee"] = {
        "AnarchyTomahawk","Cutlass","Greatsword","IceAxe","IceDagger","Karambit",
        "Kukri","Longsword","PlasmaNinjato","Reapir","Scythe","TitanShield"
    },
    ["Grenades"] = { "f1","M84","RGD5","RGO" },
    ["Deployables"] = { "Barricade","GrenadeTrap","MON50","PMN2","Sandbag" },
    ["Food"] = {
        "Beans","BloxyCola","CatfrogSoda","ChocolateBar","CondensedMilk",
        "KevCola","MaxEnergy","ResKola","WaterBottle"
    },
    ["Keys"] = {
        "AirfieldTunnelsKey","Apartment13Key","Apartment21Key","ATCKey","B05Key",
        "CitySubstationtKey","CraneKey","DormA211Key","DormB203Key","EVACKey",
        "FactoryGarageKey","FrigateKey","FuelingStationKey","HydroBasementKey",
        "LighthouseKey","PoolKey","VillageKey","Villa1Key","BlueCard",
        "OrangeCard","RedCard","KeyChain"
    },
    ["Tools"] = {
        "FlatScrewdriver","Hammer","Lighter","PH2Screwdriver","Wrench","RepairKit"
    },
    ["Materials"] = {
        "AABattery","AramidFabric","Bolts","CopperCoil","CottonFabric","DuctTape",
        "Fuze","Gold50g","Gunpowder","LinenFabric","Lvl4Plate","MetalChunks",
        "Nails","Nuts","OilCan","Planks","RipstopFabric","Rubles","SteelPipe",
        "SuperGlue","WeaponParts"
    },
    ["Electronics"] = {
        "CFan","CPU","GPU","PortableConsole","PSU","RAM","SSD","Smartphone"
    },
    ["Valuables"] = { "GoldWatch","GoldenTicket","SolterStatue" },
    ["Maps"] = { "EstonianBorderMap","Map","Pathfinder","Radio" },
    ["Special"] = { "GiftTier1","GiftTier2","GiftTier3","Snowball","TFZ0" }
}
 
local Settings = _G.Settings
 
local Stored = {
    Drops    = {},
    Crates   = {},
    Corpses  = {},
    Vehicles = {},
    Exits    = {},
    AI       = {},
    Players  = {},
    Humanoid = {},
    Health   = {}
}
 
local Client = {
    Character        = nil,
    HumanoidRootPart = nil,
    Position         = Vector3.new(0, 0, 0)
}
 
-- // Helpers
 
local function GetDistance2D(A, B)
    local DX = A.X - B.X
    local DY = A.Y - B.Y
    return math.sqrt(DX * DX + DY * DY)
end
 
local function GetClosestEntity()
    local Mouse = getmouseposition()
    local ClosestEntity = nil
    local ClosestDist   = 100
 
    local function Check(Entity, HRP)
        local Screen, OnScreen = Camera:WorldToScreenPoint(HRP.Position)
        if OnScreen then
            local D = GetDistance2D(Vector2.new(Mouse.X, Mouse.Y), Vector2.new(Screen.X, Screen.Y))
            if D < ClosestDist then
                ClosestDist   = D
                ClosestEntity = Entity
            end
        end
    end
 
    for _, Player in pairs(Stored.Players) do
        if Player ~= LocalPlayer and Player.Character then
            local HRP = Player.Character:FindFirstChild("HumanoidRootPart")
            if HRP then Check(Player, HRP) end
        end
    end
 
    for _, AI in pairs(Stored.AI) do
        if AI then
            local HRP = AI:FindFirstChild("HumanoidRootPart")
            if HRP then Check(AI, HRP) end
        end
    end
 
    return ClosestEntity
end
 
local function GetWeapon(Character)
    if not Character then return "None" end
    local Instance = Character:FindFirstChild("Holding")
    if Instance and Instance.ClassName == "ObjectValue" and Instance.Value then
        if type(Instance.Value.Name) == "string" then
            return Instance.Value.Name
        end
    end
    return "None"
end
 
local function GetClothing(Character)
    if not Character then return "None","None","None","None","None" end
    local Mask, Head, Chestrig, Leg, Back = "None","None","None","None","None"
    local Clothing = Character:FindFirstChild("Clothing")
    if Clothing then
        local function Val(Child)
            return (Child and Child.Value and type(Child.Value.Name) == "string" and Child.Value.Name) or "None"
        end
        Mask    = Val(Clothing:FindFirstChild("ClothingMask"))
        Head    = Val(Clothing:FindFirstChild("ClothingHeadware"))
        Chestrig = Val(Clothing:FindFirstChild("ClothingChestRig"))
        Leg     = Val(Clothing:FindFirstChild("ClothingLegArmor"))
        Back    = Val(Clothing:FindFirstChild("ClothingBackpack"))
    end
    return Mask, Head, Chestrig, Leg, Back
end
 
local function GetBodyParts(Model)
    return {
        Head           = Model:FindFirstChild("Head"),
        UpperTorso     = Model:FindFirstChild("UpperTorso"),
        LowerTorso     = Model:FindFirstChild("LowerTorso"),
        LeftUpperArm   = Model:FindFirstChild("LeftUpperArm"),
        LeftLowerArm   = Model:FindFirstChild("LeftLowerArm"),
        LeftHand       = Model:FindFirstChild("LeftHand"),
        RightUpperArm  = Model:FindFirstChild("RightUpperArm"),
        RightLowerArm  = Model:FindFirstChild("RightLowerArm"),
        RightHand      = Model:FindFirstChild("RightHand"),
        LeftUpperLeg   = Model:FindFirstChild("LeftUpperLeg"),
        LeftLowerLeg   = Model:FindFirstChild("LeftLowerLeg"),
        LeftFoot       = Model:FindFirstChild("LeftFoot"),
        RightUpperLeg  = Model:FindFirstChild("RightUpperLeg"),
        RightLowerLeg  = Model:FindFirstChild("RightLowerLeg"),
        RightFoot      = Model:FindFirstChild("RightFoot"),
        HumanoidRootPart = Model:FindFirstChild("HumanoidRootPart"),
    }
end
 
-- // Entity / Player data builders
 
local function EntityData(Model, Parts)
    if not Model then return nil end
 
    local Humanoid  = Model:FindFirstChildOfClass("Humanoid")
    local Health    = Humanoid and Humanoid.Health    or 100
    local MaxHealth = Humanoid and Humanoid.MaxHealth or 100
 
    -- safe Toolname: avoid crash when no nested Model exists
    local NestedModel = Model:FindFirstChildOfClass("Model")
    local Toolname    = NestedModel and NestedModel.Name or Model.Name
 
    local Data = {
        Username    = tostring(Model),
        Displayname = Model.Name,
        Userid      = -1,
        Character   = Model,
        PrimaryPart = Model.PrimaryPart or Parts.HumanoidRootPart,
        Humanoid    = Humanoid or Model.PrimaryPart,
 
        Head        = Parts.Head,
        Torso       = Parts.UpperTorso,
        UpperTorso  = Parts.UpperTorso,
        LowerTorso  = Parts.LowerTorso,
 
        LeftArm    = Parts.LeftUpperArm,
        LeftLeg    = Parts.LeftUpperLeg,
        RightArm   = Parts.RightUpperArm,
        RightLeg   = Parts.RightUpperLeg,
 
        LeftUpperArm  = Parts.LeftUpperArm,
        LeftLowerArm  = Parts.LeftLowerArm,
        LeftHand      = Parts.LeftHand,
        RightUpperArm = Parts.RightUpperArm,
        RightLowerArm = Parts.RightLowerArm,
        RightHand     = Parts.RightHand,
        LeftUpperLeg  = Parts.LeftUpperLeg,
        LeftLowerLeg  = Parts.LeftLowerLeg,
        LeftFoot      = Parts.LeftFoot,
        RightUpperLeg = Parts.RightUpperLeg,
        RightLowerLeg = Parts.RightLowerLeg,
        RightFoot     = Parts.RightFoot,
 
        BodyHeightScale  = 1,
        RigType          = 1,
        Toolname         = Toolname,
        Teamname         = "AI",
        Whitelisted      = false,
        Archenemies      = true,
        Aimbot_Part      = Parts.Head,
        Aimbot_TP_Part   = Parts.Head,
        Triggerbot_Part  = Parts.Head,
        Health           = Health,
        MaxHealth        = MaxHealth,
 
        body_parts_data = {
            { name = "LowerTorso",    part = Parts.LowerTorso    },
            { name = "LeftUpperLeg",  part = Parts.LeftUpperLeg  },
            { name = "LeftLowerLeg",  part = Parts.LeftLowerLeg  },
            { name = "RightUpperLeg", part = Parts.RightUpperLeg },
            { name = "RightLowerLeg", part = Parts.RightLowerLeg },
            { name = "LeftUpperArm",  part = Parts.LeftUpperArm  },
            { name = "LeftLowerArm",  part = Parts.LeftLowerArm  },
            { name = "RightUpperArm", part = Parts.RightUpperArm },
            { name = "RightLowerArm", part = Parts.RightLowerArm },
        },
        full_body_data = {
            { name = "Head",             part = Parts.Head             },
            { name = "UpperTorso",       part = Parts.UpperTorso       },
            { name = "LowerTorso",       part = Parts.LowerTorso       },
            { name = "HumanoidRootPart", part = Parts.HumanoidRootPart },
            { name = "LeftUpperArm",     part = Parts.LeftUpperArm     },
            { name = "LeftLowerArm",     part = Parts.LeftLowerArm     },
            { name = "LeftHand",         part = Parts.LeftHand         },
            { name = "RightUpperArm",    part = Parts.RightUpperArm    },
            { name = "RightLowerArm",    part = Parts.RightLowerArm    },
            { name = "RightHand",        part = Parts.RightHand        },
            { name = "LeftUpperLeg",     part = Parts.LeftUpperLeg     },
            { name = "LeftLowerLeg",     part = Parts.LeftLowerLeg     },
            { name = "LeftFoot",         part = Parts.LeftFoot         },
            { name = "RightUpperLeg",    part = Parts.RightUpperLeg    },
            { name = "RightLowerLeg",    part = Parts.RightLowerLeg    },
            { name = "RightFoot",        part = Parts.RightFoot        },
        }
    }
 
    return tostring(Model), Data
end
 
local function GetPlayerData(Player)
    if not Player then return nil end
    local Character = Player.Character
    if not Character then return nil end
    local Humanoid = Character:FindFirstChildOfClass("Humanoid")
    if not Humanoid then return nil end
    local Parts = GetBodyParts(Character)
    if not Parts or not Parts.HumanoidRootPart then return nil end
 
    local Data = {
        Username    = Player.Name,
        Displayname = Player.DisplayName,
        Userid      = Player.UserId,
        Character   = Character,
        PrimaryPart = Character.PrimaryPart,
        Humanoid    = Humanoid,
 
        Head       = Parts.Head,
        Torso      = Parts.UpperTorso,
        UpperTorso = Parts.UpperTorso,
        LowerTorso = Parts.LowerTorso,
 
        LeftArm  = Parts.LeftUpperArm,
        LeftLeg  = Parts.LeftUpperLeg,
        RightArm = Parts.RightUpperArm,
        RightLeg = Parts.RightUpperLeg,
 
        LeftUpperArm  = Parts.LeftUpperArm,
        LeftLowerArm  = Parts.LeftLowerArm,
        LeftHand      = Parts.LeftHand,
        RightUpperArm = Parts.RightUpperArm,
        RightLowerArm = Parts.RightLowerArm,
        RightHand     = Parts.RightHand,
        LeftUpperLeg  = Parts.LeftUpperLeg,
        LeftLowerLeg  = Parts.LeftLowerLeg,
        LeftFoot      = Parts.LeftFoot,
        RightUpperLeg = Parts.RightUpperLeg,
        RightLowerLeg = Parts.RightLowerLeg,
        RightFoot     = Parts.RightFoot,
 
        BodyHeightScale = 1,
        RigType         = 1,
        Toolname        = "Unknown",
        Teamname        = tostring(Player.Team) or "No Team",
        Whitelisted     = false,
        Archenemies     = false,
        Aimbot_Part     = Parts.Head,
        Aimbot_TP_Part  = Parts.Head,
        Triggerbot_Part = Parts.Head,
        Health          = Humanoid.Health,
        MaxHealth       = Humanoid.MaxHealth,
 
        body_parts_data = {
            { name = "LowerTorso",    part = Character:FindFirstChild("LowerTorso")    },
            { name = "LeftUpperLeg",  part = Character:FindFirstChild("LeftUpperLeg")  },
            { name = "LeftLowerLeg",  part = Character:FindFirstChild("LeftLowerLeg")  },
            { name = "RightUpperLeg", part = Character:FindFirstChild("RightUpperLeg") },
            { name = "RightLowerLeg", part = Character:FindFirstChild("RightLowerLeg") },
            { name = "LeftUpperArm",  part = Character:FindFirstChild("LeftUpperArm")  },
            { name = "LeftLowerArm",  part = Character:FindFirstChild("LeftLowerArm")  },
            { name = "RightUpperArm", part = Character:FindFirstChild("RightUpperArm") },
            { name = "RightLowerArm", part = Character:FindFirstChild("RightLowerArm") },
        },
        full_body_data = {
            { name = "Head",             part = Character:FindFirstChild("Head")             },
            { name = "UpperTorso",       part = Character:FindFirstChild("UpperTorso")       },
            { name = "LowerTorso",       part = Character:FindFirstChild("LowerTorso")       },
            { name = "HumanoidRootPart", part = Character:FindFirstChild("HumanoidRootPart") },
            { name = "LeftUpperArm",     part = Character:FindFirstChild("LeftUpperArm")     },
            { name = "LeftLowerArm",     part = Character:FindFirstChild("LeftLowerArm")     },
            { name = "LeftHand",         part = Character:FindFirstChild("LeftHand")         },
            { name = "RightUpperArm",    part = Character:FindFirstChild("RightUpperArm")    },
            { name = "RightLowerArm",    part = Character:FindFirstChild("RightLowerArm")    },
            { name = "RightHand",        part = Character:FindFirstChild("RightHand")        },
            { name = "LeftUpperLeg",     part = Character:FindFirstChild("LeftUpperLeg")     },
            { name = "LeftLowerLeg",     part = Character:FindFirstChild("LeftLowerLeg")     },
            { name = "LeftFoot",         part = Character:FindFirstChild("LeftFoot")         },
            { name = "RightUpperLeg",    part = Character:FindFirstChild("RightUpperLeg")    },
            { name = "RightLowerLeg",    part = Character:FindFirstChild("RightLowerLeg")    },
            { name = "RightFoot",        part = Character:FindFirstChild("RightFoot")        },
        },
    }
 
    return tostring(Character), Data
end
 
-- // Client update
 
local function UpdateClient()
    local Character = LocalPlayer and LocalPlayer.Character
    if Character then
        local HRP = Character:FindFirstChild("HumanoidRootPart")
        if HRP and HRP.Parent then
            Client.Character        = Character
            Client.HumanoidRootPart = HRP
            Client.Position         = HRP.Position
            return true
        end
    end
    Client.Character        = nil
    Client.HumanoidRootPart = nil
    return false
end
 
-- // Filters
 
local function CrateValid(Name)
    local Selected = Settings.Visuals.Crates.Filter
    if not next(Selected) then return true end
    for Category, Enabled in pairs(Selected) do
        if Enabled and Crates[Category] then
            for _, N in ipairs(Crates[Category]) do
                if Name == N then return true end
            end
        end
    end
    return false
end
 
local function ItemValid(Name)
    local Selected = Settings.Visuals.Drops.Filter
    if not next(Selected) then return true end
    for Category, Enabled in pairs(Selected) do
        if Enabled and Items[Category] then
            for _, N in ipairs(Items[Category]) do
                if Name == N then return true end
            end
        end
    end
    return false
end
 
local function CrateItemValid(Name)
    local Selected = Settings.Visuals.Crates.InventoryFilter
    if not next(Selected) then return true end
    for Category, Enabled in pairs(Selected) do
        if Enabled and Items[Category] then
            for _, N in ipairs(Items[Category]) do
                if Name == N then return true end
            end
        end
    end
    return false
end
 
-- // Cache
 
local function Cache()
    if not UpdateClient() then return end
    local Pos = Client.Position
 
    -- Drops
    if Settings.Visuals.Drops.Enabled then
        local Max = Settings.Visuals.Drops.Distance
        for Drop, Data in pairs(Stored.Drops) do
            if not Drop.Parent or not Data.Object or not Data.Object.Parent
                or not ItemValid(Drop.Name)
                or vector.magnitude(Pos - Data.Object.Position) > Max then
                Stored.Drops[Drop] = nil
            end
        end
        if Dropped then
            for _, Drop in ipairs(Dropped:GetChildren()) do
                if Drop.ClassName == "Model" and not Drop:FindFirstChild("Head") and not Stored.Drops[Drop] then
                    local Obj = Drop.PrimaryPart
                    if Obj and vector.magnitude(Pos - Obj.Position) <= Max and ItemValid(Drop.Name) then
                        Stored.Drops[Drop] = { Item = Drop, Object = Obj, Name = Drop.Name }
                    end
                end
            end
        end
    end
 
    -- Crates
    if Settings.Visuals.Crates.Enabled then
        local Max = Settings.Visuals.Crates.Distance
        for Crate, Data in pairs(Stored.Crates) do
            if not Crate.Parent or not CrateValid(Crate.Name) then
                Stored.Crates[Crate] = nil
            else
                local Obj = Crate.PrimaryPart
                if not Obj or vector.magnitude(Pos - Obj.Position) > Max then
                    Stored.Crates[Crate] = nil
                else
                    Data.Inventory = {}
                    if Settings.Visuals.Crates.DisplayInventory then
                        local Inv = Crate:FindFirstChild("Inventory")
                        if Inv then
                            for _, Item in ipairs(Inv:GetChildren()) do
                                if CrateItemValid(Item.Name) then
                                    table.insert(Data.Inventory, Item.Name)
                                end
                            end
                        end
                    end
                end
            end
        end
        if Containers then
            local function AddCrate(Crate)
                if Stored.Crates[Crate] or not Crate:GetAttribute("CanSpawnLoot") then return end
                local Obj = Crate.PrimaryPart
                if not Obj then return end
                if vector.magnitude(Pos - Obj.Position) > Max then return end
                if not CrateValid(Crate.Name) then return end
                local Name = Crate:GetAttribute("DisplayName") or Crate.Name
                local FilteredItems = {}
                if Settings.Visuals.Crates.DisplayInventory then
                    local Inv = Crate:FindFirstChild("Inventory")
                    if Inv then
                        for _, Item in ipairs(Inv:GetChildren()) do
                            if CrateItemValid(Item.Name) then
                                table.insert(FilteredItems, Item.Name)
                            end
                        end
                    end
                end
                Stored.Crates[Crate] = { Item = Crate, Object = Obj, Name = Name, Inventory = FilteredItems }
            end
            for _, Container in ipairs(Containers:GetChildren()) do
                if Container.ClassName == "Folder" then
                    for _, Crate in ipairs(Container:GetChildren()) do AddCrate(Crate) end
                elseif Container.ClassName == "Model" then
                    AddCrate(Container)
                end
            end
        end
    end
 
    -- Corpses
    if Settings.Visuals.Corpses.Enabled then
        local Max = Settings.Visuals.Corpses.Distance
        for Corpse, Data in pairs(Stored.Corpses) do
            if not Corpse.Parent or not Data.Object or not Data.Object.Parent
                or vector.magnitude(Pos - Data.Object.Position) > Max then
                Stored.Corpses[Corpse] = nil
            end
        end
        if Dropped then
            for _, Corpse in ipairs(Dropped:GetChildren()) do
                if Corpse:FindFirstChild("Head") and Corpse.ClassName == "Model" and not Stored.Corpses[Corpse] then
                    local Obj = Corpse.PrimaryPart
                    if Obj and vector.magnitude(Pos - Obj.Position) <= Max then
                        Stored.Corpses[Corpse] = {
                            Item   = Corpse,
                            Object = Obj,
                            Name   = Corpse:GetAttribute("DisplayName") or Corpse.Name
                        }
                    end
                end
            end
        end
    end
 
    -- Vehicles
    if Settings.Visuals.Vehicles.Enabled then
        local Max = Settings.Visuals.Vehicles.Distance
        for Vehicle, Data in pairs(Stored.Vehicles) do
            if not Vehicle.Parent then
                Stored.Vehicles[Vehicle] = nil
            else
                local Body = Vehicle:FindFirstChild("Body")
                local Obj  = Body and Body.PrimaryPart
                if not Obj or vector.magnitude(Pos - Obj.Position) > Max then
                    Stored.Vehicles[Vehicle] = nil
                end
            end
        end
        if Vehicles then
            for _, Vehicle in ipairs(Vehicles:GetChildren()) do
                if Vehicle.ClassName == "Model" and not Stored.Vehicles[Vehicle] then
                    local Body = Vehicle:FindFirstChild("Body")
                    local Obj  = Body and Body.PrimaryPart
                    if Obj and vector.magnitude(Pos - Obj.Position) <= Max then
                        local Name = Vehicle.Name .. " [" .. tostring(Vehicle:GetAttribute("VehicleType")) .. "]"
                        Stored.Vehicles[Vehicle] = { Item = Vehicle, Object = Obj, Name = Name }
                    end
                end
            end
        end
    end
 
    -- Exits
    if Settings.Visuals.Exits.Enabled then
        local Max = Settings.Visuals.Exits.Distance
        for Exit, Data in pairs(Stored.Exits) do
            if not Exit.Parent or not Data.Object or not Data.Object.Parent
                or vector.magnitude(Pos - Data.Object.Position) > Max then
                Stored.Exits[Exit] = nil
            end
        end
        if ExitLocations then
            for _, Exit in ipairs(ExitLocations:GetChildren()) do
                if Exit.ClassName == "Part" and not Stored.Exits[Exit] then
                    if vector.magnitude(Pos - Exit.Position) <= Max then
                        Stored.Exits[Exit] = { Item = Exit, Object = Exit, Name = "Exit Location" }
                    end
                end
            end
        end
    end
end
 
-- // Render
 
local function Render()
    if not Client.HumanoidRootPart then return end
 
    if Settings.Visuals.Drops.Enabled then
        for _, Data in pairs(Stored.Drops) do
            local Obj = Data.Object
            if Obj and Obj.Parent then
                local Screen, OnScreen = Camera:WorldToScreenPoint(Obj.Position)
                if OnScreen then
                    if Settings.Visuals.Drops.Highlight then
                        Module.Highlight(Interface.Coloring.Border.Inner, Obj, {
                            Outline = false, OutlineColor = Color3.fromRGB(0,0,0), OutlineThickness = 1,
                            Inline = false,  InlineColor  = Color3.fromRGB(0,0,0), InlineThickness  = 1,
                            Fill = true, FillColor = Interface.Coloring.Accent, FillOpacity = 1
                        })
                    end
                    DrawingImmediate.OutlinedText(Screen, 13, Color3.fromRGB(255,255,255), 1, Data.Name, true, "Proggy")
                end
            end
        end
    end
 
    if Settings.Visuals.Crates.Enabled then
        for _, Data in pairs(Stored.Crates) do
            local Obj = Data.Object
            if Obj and Obj.Parent then
                local Screen, OnScreen = Camera:WorldToScreenPoint(Obj.Position)
                if OnScreen then
                    if Settings.Visuals.Crates.Highlight then
                        Module.Highlight(Interface.Coloring.Border.Inner, Obj, {
                            Outline = false, OutlineColor = Color3.fromRGB(0,0,0), OutlineThickness = 1,
                            Inline = false,  InlineColor  = Color3.fromRGB(0,0,0), InlineThickness  = 1,
                            Fill = true, FillColor = Interface.Coloring.Accent, FillOpacity = 1
                        })
                    end
                    DrawingImmediate.OutlinedText(Screen, 13, Color3.fromRGB(255,255,255), 1, Data.Name, true, "Proggy")
                    if Settings.Visuals.Crates.DisplayInventory and Data.Inventory and #Data.Inventory > 0 then
                        local InvText = "[" .. table.concat(Data.Inventory, ", ") .. "]"
                        DrawingImmediate.OutlinedText(Vector2.new(Screen.X, Screen.Y + 15), 13, Color3.fromRGB(255,255,150), 1, InvText, true, "Proggy")
                    end
                end
            end
        end
    end
 
    if Settings.Visuals.Corpses.Enabled then
        for _, Data in pairs(Stored.Corpses) do
            local Obj = Data.Object
            if Obj and Obj.Parent then
                local Screen, OnScreen = Camera:WorldToScreenPoint(Obj.Position)
                if OnScreen then
                    if Settings.Visuals.Corpses.Highlight then
                        Module.Highlight(Interface.Coloring.Border.Inner, Data.Item, {
                            Outline = false, OutlineColor = Color3.fromRGB(0,0,0), OutlineThickness = 1,
                            Inline = false,  InlineColor  = Color3.fromRGB(0,0,0), InlineThickness  = 1,
                            Fill = true, FillColor = Interface.Coloring.Accent, FillOpacity = 1
                        })
                    end
                    DrawingImmediate.OutlinedText(Screen, 13, Color3.fromRGB(255,255,255), 1, Data.Name .. "'s Corpse", true, "Proggy")
                end
            end
        end
    end
 
    if Settings.Visuals.Vehicles.Enabled then
        for _, Data in pairs(Stored.Vehicles) do
            local Obj = Data.Object
            if Obj and Obj.Parent then
                local Screen, OnScreen = Camera:WorldToScreenPoint(Obj.Position)
                if OnScreen then
                    DrawingImmediate.OutlinedText(Screen, 13, Color3.fromRGB(255,255,255), 1, Data.Name, true, "Proggy")
                end
            end
        end
    end
 
    if Settings.Visuals.Exits.Enabled then
        for _, Data in pairs(Stored.Exits) do
            local Obj = Data.Object
            if Obj and Obj.Parent then
                local Screen, OnScreen = Camera:WorldToScreenPoint(Obj.Position)
                if OnScreen then
                    DrawingImmediate.OutlinedText(Screen, 13, Color3.fromRGB(0,255,100), 1, Data.Name, true, "Proggy")
                end
            end
        end
    end
end
 
-- // Entity tracking loop — FIXED: separate Seen tables, is_model_data guard, CharacterRemoving cleanup
 
local function UntrackPlayer(Character)
    local Key = tostring(Character)
    if Stored.Players[Key] then
        pcall(remove_model_data, Key)
        Stored.Players[Key] = nil
    end
end
 
-- Hook existing players
for _, Player in ipairs(Players:GetPlayers()) do
    if Player ~= LocalPlayer then
        if Player.Character then
            Player.Character.AncestryChanged:Connect(function(_, Parent)
                if not Parent then UntrackPlayer(Player.Character) end
            end)
        end
        Player.CharacterAdded:Connect(function(Character)
            Character.AncestryChanged:Connect(function(_, Parent)
                if not Parent then UntrackPlayer(Character) end
            end)
        end)
        Player.CharacterRemoving:Connect(function(Character)
            UntrackPlayer(Character)
        end)
    end
end
 
-- Hook future players
Players.PlayerAdded:Connect(function(Player)
    Player.CharacterAdded:Connect(function(Character)
        Character.AncestryChanged:Connect(function(_, Parent)
            if not Parent then UntrackPlayer(Character) end
        end)
    end)
    Player.CharacterRemoving:Connect(function(Character)
        UntrackPlayer(Character)
    end)
end)
 
Players.PlayerRemoving:Connect(function(Player)
    if Player.Character then
        UntrackPlayer(Player.Character)
    end
end)
 
task.spawn(function()
    while true do
        task.wait(0.5)
        Cache()
 
        local SeenAI      = {}
        local SeenPlayers = {}
 
        -- AI
        local CurrentZones = Zones and Zones:GetChildren() or {}
        for _, Zone in ipairs(CurrentZones) do
            pcall(function()
                for _, NPC in ipairs(Zone:GetChildren()) do
                    pcall(function()
                        if typeof(NPC) ~= "Instance" or NPC.ClassName ~= "Model" then return end
                        local Humanoid = NPC:FindFirstChildOfClass("Humanoid")
                        if not Humanoid then return end
                        local HRP = NPC:FindFirstChild("HumanoidRootPart")
                        if not HRP or NPC.PrimaryPart ~= HRP then return end
                        local Parts = GetBodyParts(NPC)
                        if not Parts or not Parts.HumanoidRootPart then return end
                        local Key = tostring(NPC)
 
                        if not Stored.AI[Key] then
                            -- is_model_data guard: don't double-register
                            if not pcall(function()
                                if is_model_data(Key) then error("exists") end
                            end) then
                                -- already registered by Severe core, just track locally
                                Stored.AI[Key] = NPC
                            else
                                local ID, Data = EntityData(NPC, Parts)
                                if ID and Data and add_model_data(Data, ID) then
                                    Stored.AI[ID] = NPC
                                end
                            end
                        else
                            edit_model_data({ Health = Humanoid.Health }, Key)
                        end
 
                        SeenAI[Key] = true
                    end)
                end
            end)
        end
 
        -- Players
        for _, Player in ipairs(Players:GetPlayers()) do
            pcall(function()
                if not Player or Player == LocalPlayer then return end
                local Character = Player.Character
                local Humanoid  = Character and Character:FindFirstChildOfClass("Humanoid")
                if not Humanoid or Character == Client.Character then return end
                local Key   = tostring(Character)
                local Parts = GetBodyParts(Character)
                if not Parts or not Parts.HumanoidRootPart then return end
 
                local ShouldTrack = true
                if is_team_check_active() then
                    ShouldTrack = (Player.Team ~= LocalPlayer.Team)
                end
 
                if not ShouldTrack then
                    if Stored.Players[Key] then
                        pcall(remove_model_data, Key)
                        Stored.Players[Key] = nil
                    end
                    return
                end
 
                if not Stored.Players[Key] then
                    -- is_model_data guard
                    local AlreadyExists = false
                    pcall(function() AlreadyExists = is_model_data(Key) end)
                    if not AlreadyExists then
                        local ID, Data = GetPlayerData(Player)
                        if ID and Data and add_model_data(Data, ID) then
                            Stored.Players[ID] = Character
                        end
                    else
                        Stored.Players[Key] = Character
                    end
                else
                    edit_model_data({ Health = Humanoid.Health }, Key)
                end
 
                SeenPlayers[Key] = true
            end)
        end
 
        -- Cleanup AI
        for ID, Model in pairs(Stored.AI) do
            pcall(function()
                if not Model or not Model.Parent or not SeenAI[ID] then
                    pcall(remove_model_data, ID)
                    Stored.AI[ID] = nil
                end
            end)
        end
 
        -- Cleanup Players
        for ID, Model in pairs(Stored.Players) do
            pcall(function()
                if not Model or not Model.Parent or not SeenPlayers[ID] then
                    pcall(remove_model_data, ID)
                    Stored.Players[ID] = nil
                end
            end)
        end
    end
end)
 
-- // Window drawing
 
local function DrawWindow(Position, Character, Transparency)
    local X        = Position.X
    local Y        = Position.Y
    local Width    = Interface.Dimensions.Width
    local Height   = Interface.Dimensions.Height
    local Coloring = Interface.Coloring
    local ContentX = X + 6
    local ContentY = Y + 6
    local ContentW = Width - 12
    local ContentH = Height - 12
 
    DrawingImmediate.FilledRectangle(Vector2.new(X,     Y    ), Vector2.new(Width,     Height    ), Coloring.Border.Outer,      Transparency)
    DrawingImmediate.FilledRectangle(Vector2.new(X + 2, Y + 2), Vector2.new(Width - 4, Height - 4), Coloring.Border.Inner,      Transparency)
    DrawingImmediate.FilledRectangle(Vector2.new(X + 3, Y + 3), Vector2.new(Width - 6, Height - 6), Coloring.Accent,            Transparency)
    DrawingImmediate.FilledRectangle(Vector2.new(X + 4, Y + 4), Vector2.new(Width - 8, Height - 8), Coloring.Background.Main,   Transparency)
    DrawingImmediate.FilledRectangle(Vector2.new(ContentX,     ContentY    ), Vector2.new(ContentW,      ContentH    ), Coloring.Background.Content, Transparency)
    DrawingImmediate.FilledRectangle(Vector2.new(ContentX + 6, ContentY + 5), Vector2.new(ContentW - 12, 1           ), Coloring.Accent,             Transparency)
 
    local WeaponName = GetWeapon(Character)
    if type(WeaponName) ~= "string" or WeaponName == "" or WeaponName == "None" then
        WeaponName = "No Weapon"
    end
    DrawingImmediate.OutlinedText(Vector2.new(X + Width / 2, ContentY + 12), Interface.Text.Medium, Coloring.Text, Transparency, WeaponName, true, Interface.Text.Font)
 
    local CurrentHealth = 0
    local MaxHealth     = 100
    if Character then
        local Hum = Stored.Humanoid[Character]
        if not Hum or not Hum.Parent then
            Hum = Character:FindFirstChildOfClass("Humanoid")
            Stored.Humanoid[Character] = Hum
        end
        if Hum then
            if Stored.Health[Character] == nil then
                Stored.Health[Character] = tonumber(Hum.MaxHealth) or 100
            end
            MaxHealth     = Stored.Health[Character] or 100
            CurrentHealth = tonumber(Hum.Health) or 0
        end
    end
 
    local Percent = math.clamp(MaxHealth == 0 and 0 or CurrentHealth / MaxHealth, 0, 1)
    local BarW    = ContentW - 18
    local BarH    = Interface.Text.Small + 4
    local BarX    = ContentX + 9
    local BarY    = ContentY + ContentH - (BarH + 6)
    local FillW   = math.floor((BarW - 4) * Percent)
    if Percent > 0 and FillW < 2 then FillW = 2 end
 
    local LocalCharacter = LocalPlayer.Character
    if LocalCharacter then
        local LocalHum = LocalCharacter:FindFirstChildOfClass("Humanoid")
        if LocalHum then
            local Indication, IndicationColor
            if LocalHum.Health > CurrentHealth then
                Indication      = "You're Winning!"
                IndicationColor = Color3.fromRGB(0, 255, 0)
            elseif LocalHum.Health < CurrentHealth then
                Indication      = "You're Losing!"
                IndicationColor = Color3.fromRGB(255, 0, 0)
            else
                Indication      = "Even"
                IndicationColor = Coloring.Text
            end
            DrawingImmediate.OutlinedText(Vector2.new(BarX, BarY - 15), Interface.Text.Small, IndicationColor, Transparency, Indication, false, Interface.Text.Font)
        end
    end
 
    DrawingImmediate.FilledRectangle(Vector2.new(BarX,     BarY    ), Vector2.new(BarW,     BarH    ), Color3.fromRGB(18, 18, 18), Transparency)
    DrawingImmediate.FilledRectangle(Vector2.new(BarX + 1, BarY + 1), Vector2.new(BarW - 2, BarH - 2), Color3.fromRGB(28, 28, 28), Transparency)
    if FillW > 0 then
        DrawingImmediate.FilledRectangle(Vector2.new(BarX + 2, BarY + 2), Vector2.new(FillW, BarH - 4), Coloring.Accent, Transparency)
    end
 
    local HealthText = math.floor(CurrentHealth) .. "/" .. tostring(MaxHealth)
    DrawingImmediate.OutlinedText(Vector2.new(BarX + BarW / 2, BarY + BarH / 2 - 5), Interface.Text.Small, Coloring.Text, Transparency, HealthText, true, Interface.Text.Font)
end
 
local function DrawClothingWindow(Position, Character, Transparency)
    local X        = Position.X
    local Y        = Position.Y
    local Width    = 400
    local Height   = 70
    local Coloring = Interface.Coloring
    local ContentX = X + 6
    local ContentY = Y + 6
    local ContentW = Width - 12
    local ContentH = Height - 12
 
    DrawingImmediate.FilledRectangle(Vector2.new(X,     Y    ), Vector2.new(Width,     Height    ), Coloring.Border.Outer,      Transparency)
    DrawingImmediate.FilledRectangle(Vector2.new(X + 2, Y + 2), Vector2.new(Width - 4, Height - 4), Coloring.Border.Inner,      Transparency)
    DrawingImmediate.FilledRectangle(Vector2.new(X + 3, Y + 3), Vector2.new(Width - 6, Height - 6), Coloring.Accent,            Transparency)
    DrawingImmediate.FilledRectangle(Vector2.new(X + 4, Y + 4), Vector2.new(Width - 8, Height - 8), Coloring.Background.Main,   Transparency)
    DrawingImmediate.FilledRectangle(Vector2.new(ContentX,     ContentY    ), Vector2.new(ContentW,      ContentH    ), Coloring.Background.Content, Transparency)
    DrawingImmediate.FilledRectangle(Vector2.new(ContentX + 6, ContentY + 5), Vector2.new(ContentW - 12, 1           ), Coloring.Accent,             Transparency)
 
    local Mask, Head, Chestrig, Leg, Back = GetClothing(Character)
 
    local ClothingItems = {
        { Name = "Mask",    Value = Mask     },
        { Name = "Helmet",  Value = Head     },
        { Name = "Rig",     Value = Chestrig },
        { Name = "Backpack",Value = Back     },
        { Name = "Legs",    Value = Leg      },
    }
 
    local BoxWidth  = 70
    local BoxHeight = 30
    local Spacing   = 6
    local StartX    = ContentX + 9
    local LabelY    = ContentY + 10
    local BoxY      = ContentY + 22
 
    local function Shorten(Str, Max)
        if #Str <= Max then return Str end
        return string.sub(Str, 1, Max - 2) .. ".."
    end
 
    for Index, Item in ipairs(ClothingItems) do
        local BoxX = StartX + (Index - 1) * (BoxWidth + Spacing)
        DrawingImmediate.OutlinedText(Vector2.new(BoxX + BoxWidth / 2, LabelY), Interface.Text.Small, Coloring.Text, Transparency, Item.Name, true, Interface.Text.Font)
        DrawingImmediate.FilledRectangle(Vector2.new(BoxX,     BoxY    ), Vector2.new(BoxWidth,     BoxHeight    ), Color3.fromRGB(18, 18, 18), Transparency)
        DrawingImmediate.FilledRectangle(Vector2.new(BoxX + 1, BoxY + 1), Vector2.new(BoxWidth - 2, BoxHeight - 2), Color3.fromRGB(28, 28, 28), Transparency)
        DrawingImmediate.OutlinedText(Vector2.new(BoxX + BoxWidth / 2, BoxY + BoxHeight / 2 - 5), Interface.Text.Small, Coloring.Text, Transparency, Shorten(Item.Value, 11), true, Interface.Text.Font)
    end
end
 
-- // Main render loop
 
RunService.Render:Connect(function()
    Render()
 
    local Entity = GetClosestEntity()
    if not Entity then return end
 
    local Target
    if Entity.ClassName == "Player" then
        if not Entity.Character then return end
        Target = Entity.Character
    elseif Entity.ClassName == "Model" then
        if not Entity:FindFirstChild("HumanoidRootPart") then return end
        Target = Entity
    else
        return
    end
 
    local CX = Camera.ViewportSize.X / 2
    local CY = Camera.ViewportSize.Y
    DrawClothingWindow(Vector2.new(CX - 200, CY - Interface.Dimensions.Height - 180), Target, 1)
    DrawWindow(Vector2.new(CX - Interface.Dimensions.Width / 2, CY - Interface.Dimensions.Height - 100), Target, 1)
end)
