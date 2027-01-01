local Players         = game:GetService("Players")
local RunService      = game:GetService("RunService")
local UserInputService= game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService    = game:GetService("TweenService")
local CollectionService = game:GetService("CollectionService")

local lp = Players.LocalPlayer
local function getChar() return lp.Character or lp.CharacterAdded:Wait() end
local function getHum()  local c = getChar(); return c and c:FindFirstChildOfClass("Humanoid") end
local function getHRP()  local c = getChar(); return c and c:FindFirstChild("HumanoidRootPart") end

local GmmUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/RiseBlox/MyMenu/main/libs/UI.lua?t=" .. tick()))()

local RS = ReplicatedStorage
local client = {}
pcall(function()
    client.simulatedphysicsprojectile = require(RS.Module.SimulatedPhysicsProjectile)
    client.guardnpcbinder    = require(RS.GuardNPC.GuardNPCBinder)
    client.combatconst       = require(RS.Combat.CombatConsts)
    client.militaryturretconst = require(RS.Game.MilitaryTurret.MilitaryTurretConsts)
    client.dogconst          = require(RS.Game.Dog.DogConsts)
    client.combatutils       = require(RS.Combat.CombatUtils)
    client.playerutil        = require(RS.Game.PlayerUtils)
    client.actionbuttonservice = require(RS.ActionButton.ActionButtonService)
    client.settingss         = require(RS.Resource.Settings)
    client.characterutil     = require(RS.Game.CharacterUtil)
    client.paraglide         = require(RS.Game.Paraglide)
    client.alexchassis       = require(RS.Module.AlexChassis)
    client.alexchassis2      = require(RS.Module.AlexChassis2)
    client.itemgun           = require(RS.Game.Item.Gun)
    client.itemsys           = require(RS.Game.ItemSystem.ItemSystem)
    client.gunutil           = require(RS.Game.GunShop.GunUtils)
    client.gamepasssystem    = require(RS.Game.Gamepass.GamepassSystem)
    client.pistolitem        = require(RS.Game.Item.Pistol)
    client.smokegrenadeitem  = require(RS.Game.SmokeGrenade.SmokeGrenade)
    client.movementrollservice = require(RS.MovementRoll.MovementRollService)
    client.circleac          = require(RS.Module.UI).CircleAction
    client.tase              = require(RS.Game.Item.Taser)
    client.plasmagun         = require(RS.Game.Item.PlasmaGun)
    client.geomUtils         = require(RS:WaitForChild("Std"):WaitForChild("GeomUtils"))
    client.vehiclelinkbinder = require(RS.VehicleLink.VehicleLinkBinder)
    client.vehicleutils      = require(RS.Vehicle.VehicleUtils)
    client.bulletemitter     = require(RS.Game.ItemSystem.BulletEmitter)
    client.c4                = require(RS.Game.Item.C4)
    client.rocketconsts      = require(RS.RocketLauncher.RocketLauncherConsts)
    client.turret            = require(RS.Turret2.Turret)
    client.inventoryitemsystem = require(RS.Inventory.InventoryItemSystem)
    client.gunshopui         = require(RS.Game.GunShop.GunShopUI)
    client.spotlightbinder   = require(RS.TrackingSpotlight.TrackingSpotlightBinder)
    client.raycast           = require(RS.Module.RayCast)
    client.localization      = require(RS.Module.Localization)
    client.tankbinder        = require(RS.Tank.TankBinder)._constructor
    client.oilexplosion      = workspace.OilRig and workspace.OilRig.OpenCloseSignal and workspace.OilRig.OpenCloseSignal.Explosion
    client.vclasses          = client.vehicleutils.Classes
    client.onvehicleentered  = client.vehicleutils.OnVehicleEntered
    client.onvehicleexited   = client.vehicleutils.OnVehicleExited
    client.onlocalitemequipped   = client.itemsys.OnLocalItemEquipped
    client.onlocalitemunequipped = client.itemsys.OnLocalItemUnequipped
end)

local cfg = {
    player = {
        walkSpeed = 24,
        jumpPower = 50,
        fly = false,
        flightSpeed = 16,
        gravity = 196.2,
        noRagdoll = false,
        noFall = false,
        noSky = false,
        noStun = false,
        noInjurySlow = false,
        noCrawlSlow = false,
        noSpotlightSlow = false,
        noCellWait = false,
        noCircleWait = false,
        noRollCD = false,
        infJump = false,
        alwaysSprint = false,
        bypassDoorReq = false,
        crawlEquip = false,
        backbone = false,
        respawnDeathLoc = false,
    },
    vehicle = {
        hyperChrome = false,
        engineSpeed = 20,
        height = 2,
        turnSpeed = 1,
        infNitro = false,
        antiTirePop = false,
        flight = false,
        flightSpeed = 10,
        fx = 0, fy = 0, fz = 0,
        applyEngine = false,
        applySuspension = false,
        applyTurn = false,
        driveOnWater = false,
        autoFlip = false,
        instantTow = false,
        antiHijack = false,
        heliEngineSpeed = 1,
        heliVerticalSpeed = 1,
        applyHeli = false,
        instantHeliPickup = false,
        motoSpeedMult = 0,
        motoSusMult = 0,
        tankTracksHeight = 0,
        voltSpeedMult = 0,
        voltWheelHeight = 0,
    },
    combat = {
        alwaysAuto = false,
        noRecoil = false,
        noSpread = false,
        noEquipTime = false,
        alwaysHeadshot = false,
        instantBulletHit = false,
        wallbang = false,
        shootThroughForceField = false,
        rocketInstantSeek = false,
        noSniperScopeGui = false,
        noSniperScopeBlur = false,
        hitboxRadius = 3,
        freePistolSwat = false,
        fastTaser = false,
        fasterForceFieldReload = false,
        antiSmokeGrenadeEffect = false,
        antiSmokeGrenadeLimit = false,
        noBulletGravity = false,
        silentAim = {
            enabled = false,
            wallcheck = false,
            includeTaser = false,
            includePlasma = false,
            radius = 50,
            showFov = false,
        },
        arrestAura = false,
        melee = {
            noReloadTime = false,
            alwaysSwoosh = false,
            alwaysLunge = false,
        },
        getWeaponOnRespawn = false,
    },
    misc = {
        noCellTime = false,
        noTazer = false,
        noTeamSwitchDelay = false,
        openDoors = false,
        openSewers = false,
        breakPrisonElevator = false,
        disableLasers = false,
        disableHomeTurret = false,
        disableMilitaryTurret = false,
        disableGuardDamage = false,
        oilDisableTurret = false,
        oilDisableSelfDestruct = false,
        cargoDisableTurret = false,
    },
    visual = {
        espEnabled = false,
        espBox = false,
        espTracer = false,
        espName = false,
        espDistance = false,
        espHealth = false,
        espSkeleton = false,
        espTeamCheck = false,
        espTeamColor = true,
        espRainbow = false,
        espTextOutline = false,
        espFontSize = 15,
        espTracerOrigin = "Bottom",
    },
}

local backups = {}
pcall(function()
    backups.isFlying   = client.paraglide and client.paraglide.IsFlying
    backups.equipTime  = client.gunutil and client.gunutil.getEquipTime
    backups.shoot      = client.itemgun and client.itemgun.Shoot
    backups.rayIgnore  = client.raycast and client.raycast.RayIgnoreNonCollide
    backups.rayIgnoreList = client.raycast and client.raycast.RayIgnoreNonCollideWithIgnoreList
    backups.tase       = client.tase and client.tase.Tase
    backups.plasmashoot = client.plasmagun and client.plasmagun.ShootOther
    backups.bulletemitterHit = client.itemgun and client.itemgun.BulletEmitterOnLocalHitPlayer
    backups.hookNearest = client.vehiclelinkbinder and client.vehiclelinkbinder._constructor._hookNearest
    backups.doesPlayerOwnCached = client.gamepasssystem and client.gamepasssystem.doesPlayerOwnCached
    backups.heliUpdate = client.vclasses and client.vclasses.Heli and client.vclasses.Heli.Update
    backups.voltUpdate = client.vclasses and client.vclasses.Volt and client.vclasses.Volt.Update
    backups.circlePress = client.circleac and client.circleac.Press
end)

local client_utils = {}

function client_utils.changeHitboxRadius(radius)
    pcall(function()
        for _, v in pairs(getgc(true)) do
            if type(v) == "table" and rawget(v, "Humanoid") and rawget(v, "_hitbox") then
                v._hitbox.Size = Vector3.new(radius, radius, radius)
            end
        end
    end)
end

function client_utils.updateToOriginalChassisStats()
    pcall(function()
        if client.alexchassis and client.alexchassis.UpdateEngine then
            local stats = getupvalue(client.alexchassis.UpdateEngine, 1)
            if stats then
                stats.GarageEngineSpeed = 20
                stats.Height = 2
                stats.TurnSpeed = 1
            end
        end
    end)
end

function client_utils.smokeGrenadeHook(disable)
    pcall(function()
        if disable then
            hookfunction(client.smokegrenadeitem._playExplosionFx, function() return end)
        else
            restorefunction(client.smokegrenadeitem._playExplosionFx)
        end
    end)
end

function client_utils.setSniperScopeGui(enabled)
    pcall(function()
        for _, v in pairs(getgc(true)) do
            if type(v) == "table" and rawget(v, "_scopeGui") then
                v._scopeGui.Visible = enabled
            end
        end
    end)
end

function client_utils.setSniperScopeBlur(enabled)
    pcall(function()
        local blur = game:GetService("Lighting"):FindFirstChild("ScopeBlur")
        if blur then blur.Enabled = enabled end
    end)
end

function client_utils.setBatonSwordTime(set)
    pcall(function()
        for _, v in pairs(getgc(true)) do
            if type(v) == "function" and islclosure(v) then
                if getconstants(v)[1] == "ReloadStart" then
                    if set then
                        hookfunction(v, function() return end)
                    else
                        restorefunction(v)
                    end
                end
            end
        end
    end)
end

function client_utils.spamBatonSwordSwoosh()
    pcall(function()
        task.spawn(function()
            while cfg.combat.melee.alwaysSwoosh do
                for _, v in pairs(game:GetService("Players"):GetPlayers()) do
                    if v.Character and v == lp then
                        local hum = v.Character:FindFirstChildOfClass("Humanoid")
                        if hum then
                            hum:ChangeState(Enum.HumanoidStateType.Melee)
                        end
                    end
                end
                task.wait(0.1)
            end
        end)
    end)
end

function client_utils.spamBatonSwordLunge()
    pcall(function()
        task.spawn(function()
            while cfg.combat.melee.alwaysLunge do
                for _, v in pairs(game:GetService("Players"):GetPlayers()) do
                    if v.Character and v == lp then
                        local hum = v.Character:FindFirstChildOfClass("Humanoid")
                        if hum then
                            hum:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
                        end
                    end
                end
                task.wait(0.15)
            end
        end)
    end)
end

local gcTables = {}
pcall(function()
    for _, v in pairs(getgc(true)) do
        if type(v) == "table" then
            if rawget(v, "Event") and rawget(v, "Fireworks") then
                gcTables.em             = v.em
                gcTables.getVehiclePacket = v.GetVehiclePacket
                gcTables.network        = v.Event
            elseif rawget(v, "State") and rawget(v, "OpenFun") then
            elseif rawget(v, "Ragdoll") then
                backups.Ragdoll = v.Ragdoll
            end
        end
    end
end)

local doors = {}
local doorCells = {}
pcall(function()
    local doorSig = getconnections(CollectionService:GetInstanceAddedSignal("Door"))[1].Function
    doors = getupvalue(doorSig, 1)
    doors.cellz = {}
    for _, v in next, doors do
        if type(v) == "table" and v.Model and v.Model.Parent and v.Model.Parent.Name == "Cell" then
            table.insert(doorCells, v)
        end
    end
end)

local tagfuninstance = {}
pcall(function()
    tagfuninstance = getupvalue(getconnections(CollectionService:GetInstanceAddedSignal("SewerHatch"))[1].Function, 3)
end)

local walkspeedfun, stunnedragdoll, updateplayer, circleupdateui, hasperm, attemptarrest
local startnitro, stopnitro, nitroref, cashthingy, circleactionpress
pcall(function()
    for _, v in next, getgc() do
        if type(v) == "function" and islclosure(v) then
            local infoname = tostring(getinfo(v).name)
            if tostring(getfenv(v).script) == "LocalScript" then
                local consts = getconstants(v)
                if table.find(consts, "StartRagdolling") then stunnedragdoll = v end
                if table.find(consts, "PlusCash")        then cashthingy = v end
                if infoname == "HasPerm"       then hasperm = v; backups.hasperm = clonefunction(v) end
                if infoname == "AttemptArrest" then attemptarrest = v end
                if infoname == "UpdatePlayer"  then updateplayer = v end
                if infoname == "StartNitro"    then startnitro = v; nitroref = getupvalue(v, 8) end
                if infoname == "StopNitro"     then stopnitro = v end
            end
        end
    end
    for _, v in next, getconnections(RunService.Heartbeat) do
        if v.Function and islclosure(v.Function) then
            if getconstants(v.Function)[13] == "Time/UI" then
                walkspeedfun = getupvalue(v.Function, 6)
            end
        end
    end
    circleupdateui = client.circleac and getupvalue(client.circleac.Update, 1)
    circleactionpress = client.circleac and client.circleac.Press
    backups.circleactionpress = circleactionpress and clonefunction(circleactionpress)
end)

pcall(function()
    setreadonly(client.combatconst, false)
    setreadonly(client.militaryturretconst, false)
    setreadonly(client.rocketconsts, false)
end)

local itemConfigBackup = {}
pcall(function()
    local ic = RS.Game.ItemConfig
    for _, v in pairs(ic:GetChildren()) do
        local mod = require(v)
        itemConfigBackup[v.Name] = {
            FireFreq      = mod.FireFreq,
            FireAuto      = mod.FireAuto,
            CamShakeMagnitude = mod.CamShakeMagnitude,
            BulletSpread  = mod.BulletSpread,
            ReloadTime    = mod.ReloadTime,
        }
    end
end)

local Fly_Up, Fly_Down = false, false

local SILENT_RANGE = 300 -- studs

local function isVisibleFrom(camPos, targetChar)
    local thrp = targetChar and targetChar:FindFirstChild("HumanoidRootPart")
    if not thrp then return false end
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = { lp.Character, targetChar }
    return workspace:Raycast(camPos, thrp.Position - camPos, params) == nil
end

local function getNearestToCursor()
    local cam = workspace.CurrentCamera
    local center = cam.ViewportSize / 2
    local myHrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
    local nearestPlayer, nearestDist = nil, cfg.combat.silentAim.radius
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= lp and p.Character then
            local thrp = p.Character:FindFirstChild("HumanoidRootPart")
            local isEnemy = not lp.Team or not p.Team or p.Team ~= lp.Team
            if thrp and isEnemy and (not myHrp or (thrp.Position - myHrp.Position).Magnitude <= SILENT_RANGE) then
                local screenPos, onScreen = cam:WorldToViewportPoint(thrp.Position)
                if onScreen then
                    local dist = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude
                    if dist < nearestDist and (not cfg.combat.silentAim.wallcheck or isVisibleFrom(cam.CFrame.Position, p.Character)) then
                        nearestDist = dist
                        nearestPlayer = p
                    end
                end
            end
        end
    end
    return nearestPlayer
end

-- FOV ring at screen center, drawn with the ESP library's circle helper (created lazily once ESP has loaded)
local FOVCircle
RunService.RenderStepped:Connect(function()
    if not MainESP then return end
    if not FOVCircle then FOVCircle = MainESP.CreateCircle() end
    local active = cfg.combat.silentAim.enabled and cfg.combat.silentAim.showFov
    FOVCircle.Visible = active and true or false
    if active then
        FOVCircle.Position = MainESP.TracerOrigins.Middle
        FOVCircle.Radius = cfg.combat.silentAim.radius
    end
end)

local function getNearestPlayerNoCuffed()
    local hrp = getHRP()
    if not hrp then return end
    local nearest, nearestDist = nil, math.huge
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= lp and p.Character then
            local phrp = p.Character:FindFirstChild("HumanoidRootPart")
            if phrp then
                local dist = (phrp.Position - hrp.Position).Magnitude
                if dist < nearestDist then
                    nearestDist = dist
                    nearest = p
                end
            end
        end
    end
    return nearest
end

-- Constant capture: originals are read once, before the first write, and restored from there.
local ORIG_CONST, ORIG_CONST_REF = {}, {}
local function captureConst(key, fn, idx)
    if not fn then return nil end
    if ORIG_CONST[key] == nil then
        local ok, val = pcall(getconstant, fn, idx)
        if ok and val ~= nil then
            ORIG_CONST[key] = val
            ORIG_CONST_REF[key] = { fn = fn, idx = idx }
        end
    end
    return ORIG_CONST[key]
end
local function setConstTo(key, fn, idx, value)
    if captureConst(key, fn, idx) == nil then return end
    setconstant(fn, idx, value)
end
local function setConstOffset(key, fn, idx, offset)
    local base = captureConst(key, fn, idx)
    if type(base) ~= "number" then return end
    setconstant(fn, idx, base + offset)
end
local function restoreConst(key, fn, idx)
    local base = ORIG_CONST[key]
    if fn and base ~= nil then setconstant(fn, idx, base) end
end
local ORIG_FIRE_RATE = client.militaryturretconst and client.militaryturretconst.FIRE_RATE
local ORIG_SEEK_LOCK = client.rocketconsts and client.rocketconsts.SEEKING_LOCK_MIN_DURATION

-- Resolvers from codecoat.txt (same build assumption as the rest of this file)
pcall(function()
    client.gethrowablesmokegrenade = getupvalue(require(game:GetService("ReplicatedStorage").Game.Item.SmokeGrenade).ShootBegin, 1)
end)
pcall(function()
    client.getnearestplayer = getupvalue(require(game:GetService("ReplicatedStorage").Home.HomeItem.Fabricate.Turret).setup, 12)
end)

pcall(function()
    hookfunction(hasperm, function(...)
        if cfg.misc.openDoors or cfg.player.bypassDoorReq then return true end
        return backups.hasperm(...)
    end)
end)

pcall(function()
    client.itemgun.BulletEmitterOnLocalHitPlayer = function(...)
        local args = {...}
        if cfg.combat.alwaysHeadshot then
            args[15].isHeadshot = true
            args[15].isWallbang  = false
        end
        return backups.bulletemitterHit(table.unpack(args))
    end
end)

pcall(function()
    client.itemgun.Shoot = function(self, ...)
        if cfg.combat.silentAim.enabled then
            local nearest = getNearestToCursor()
            local hrp = nearest and nearest.Character and nearest.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                self.TipDirection = (hrp.Position - self.Tip.Position).Unit
            end
        end
        local oldLastUpdate = self.BulletEmitter.LastUpdate
        local oldIgnore     = self.BulletEmitter.IgnoreList
        self.BulletEmitter.LastUpdate  = cfg.combat.instantBulletHit and -9e9 or oldLastUpdate
        self.BulletEmitter.IgnoreList  = cfg.combat.wallbang and {workspace} or oldIgnore
        local ok, err = pcall(backups.shoot, self, ...)
        self.BulletEmitter.LastUpdate  = oldLastUpdate
        self.BulletEmitter.IgnoreList  = oldIgnore
        if not ok then error(err, 0) end
    end
end)

pcall(function()
    client.plasmagun.ShootOther = function(self, a)
        if cfg.combat.silentAim.enabled and cfg.combat.silentAim.includePlasma then
            local nearest = getNearestToCursor()
            local hrp = nearest and nearest.Character and nearest.Character:FindFirstChild("HumanoidRootPart")
            if hrp then self.TipDirection = (hrp.Position - self.Tip.Position).Unit end
        end
        backups.plasmashoot(self, a)
    end
end)

pcall(function()
    client.raycast.RayIgnoreNonCollideWithIgnoreList = function(...)
        if debug.traceback():find("Taser") and cfg.combat.silentAim.enabled and cfg.combat.silentAim.includeTaser then
            local nearest = getNearestToCursor()
            local hrp = nearest and nearest.Character and nearest.Character:FindFirstChild("HumanoidRootPart")
            if hrp then return hrp, hrp.Position, hrp.Position, ... end
        end
        return backups.rayIgnoreList(...)
    end
end)

pcall(function()
    client.raycast.RayIgnoreNonCollide = function(...)
        local args = {...}
        if cfg.vehicle.driveOnWater and debug.traceback():find("AlexChassis") then
            args[6] = true
        end
        return backups.rayIgnore(table.unpack(args))
    end
end)

pcall(function()
    client.tase.Tase = function(self, ...)
        if cfg.combat.fastTaser then self._lastDraw = 0 end
        return backups.tase(self, ...)
    end
end)

pcall(function()
    client.gamepasssystem.doesPlayerOwnCached = function(...)
        local args = {...}
        if cfg.combat.freePistolSwat and tostring(args[1]) == lp.Name and debug.traceback():find("tem.Pistol") then
            return true
        end
        return backups.doesPlayerOwnCached(...)
    end
end)

pcall(function()
    client.gunutil.getEquipTime = function(...)
        return cfg.combat.noEquipTime and 0 or backups.equipTime(...)
    end
end)

pcall(function()
    client.paraglide.IsFlying = function(...)
        return cfg.player.noSky and tostring(getfenv(2).script) == "Falling" and true or backups.isFlying(...)
    end
end)

pcall(function()
    client.vehiclelinkbinder._constructor._hookNearest = function(...)
        local args = {...}
        local rope = args[1].obj
        local obj  = args[1].nearestObj
        local requestLink = args[1].manifest.reqLinkRemote
        if cfg.vehicle.instantHeliPickup and rope.Name == "RopePull" then
            local cf = obj.PrimaryPart.CFrame:PointToObjectSpace(client.geomUtils.closestPointInPart(obj.PrimaryPart, rope.Position), rope.Position)
            requestLink:FireServer(obj, cf)
            return
        elseif cfg.vehicle.instantTow and rope.Name == "MetalHook" then
            local cf = obj.PrimaryPart.CFrame:PointToObjectSpace(client.geomUtils.closestPointInPart(obj.PrimaryPart, rope.Position), rope.Position)
            requestLink:FireServer(obj, cf)
            return
        end
        return backups.hookNearest(...)
    end
end)

pcall(function()
    client.vclasses.Heli.Update = function(self, ...)
        backups.heliUpdate(self, ...)
        if cfg.vehicle.applyHeli then
            self.Velocity.Velocity = self.Velocity.Velocity * Vector3.new(cfg.vehicle.heliEngineSpeed, cfg.vehicle.heliVerticalSpeed, cfg.vehicle.heliEngineSpeed)
        end
    end
end)

pcall(function()
    client.vclasses.Volt.Update = function(volt)
        backups.voltUpdate(volt)
        volt.Force.Force = volt.Force.Force * (1 + cfg.vehicle.voltSpeedMult)
    end
end)

pcall(function()
    local blacklisted = {"Rob","Hack","Open Crate","Break In","Pull Lever","Place TNT"}
    client.circleac.Press = function(...)
        if cfg.player.noCircleWait then
            local ok, up = pcall(getupvalue, backups.circleactionpress, 1)
            local spec = ok and type(up) == "table" and up.Spec or nil
            if spec and not table.find(blacklisted, spec.Name) then
                pcall(spec.Callback, spec, true)
            end
        end
        return backups.circleactionpress(...)
    end
end)

local vehicleEntered = false
local lastvehiclemodel = nil
local lastvehiclestats = {}

task.spawn(function()
    while true do
        task.wait(1)
        if cfg.vehicle.hyperChrome then
            pcall(function()
                local V = require(game:GetService("ReplicatedStorage").Vehicle.VehicleUtils)
                local v = V.GetLocalVehiclePacket() and V.GetLocalVehicleModel()
                if v then
                    v:SetAttribute("HyperChromeAppliedName", "HyperShift")
                    for _, p in pairs(v:GetDescendants()) do
                        if p:IsA("BasePart") or p:IsA("MeshPart") then
                            p:SetAttribute("HyperChromeAppliedName", "HyperShift")
                        end
                    end
                end
            end)
        end
    end
end)

task.spawn(function()
    while true do
        task.wait()
        pcall(function()
            local char = lp.Character
            if not char then return end
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if not hrp then return end
            if cfg.player.fly then
                workspace.Gravity = 0
                local av = hrp.AssemblyLinearVelocity
                if Fly_Up   then hrp.AssemblyLinearVelocity = Vector3.new(av.X, 40, av.Z) end
                if Fly_Down  then hrp.AssemblyLinearVelocity = Vector3.new(av.X, -40, av.Z) end
                if not Fly_Up and not Fly_Down and av.Y ~= 0 then
                    hrp.AssemblyLinearVelocity = Vector3.new(av.X, 0, av.Z)
                end
            else
                workspace.Gravity = cfg.player.gravity
            end
        end)
    end
end)

UserInputService.InputBegan:Connect(function(key)
    if key.KeyCode == Enum.KeyCode.Space  then Fly_Up   = true end
    if key.KeyCode == Enum.KeyCode.LeftShift then Fly_Down = true end
end)
UserInputService.InputEnded:Connect(function(key)
    if key.KeyCode == Enum.KeyCode.Space  then Fly_Up   = false end
    if key.KeyCode == Enum.KeyCode.LeftShift then Fly_Down = false end
end)

pcall(function()
    local heliupdate = client.vclasses and client.vclasses.Heli
    if heliupdate then
        for _, v in pairs(getgc(true)) do
            if type(v) == "function" and islclosure(v) then
                local consts = getconstants(v)
                if table.find(consts, "ScopeGui") then
                    local orig
                    orig = hookfunction(v, function(...)
                        if cfg.combat.noSniperScopeGui then
                            return
                        end
                        return orig(...)
                    end)
                end
            end
        end
    end
end)

RunService.RenderStepped:Connect(function()
    pcall(function()
        local hum = getHum()
        if hum then
            hum.WalkSpeed = cfg.player.fly and cfg.player.flightSpeed or cfg.player.walkSpeed
            hum.JumpPower = cfg.player.jumpPower
        end

        if gcTables.getVehiclePacket then
            local gvp = gcTables.getVehiclePacket()
            if gvp then
                if cfg.vehicle.applyEngine      then gvp.GarageEngineSpeed = cfg.vehicle.engineSpeed end
                if cfg.vehicle.applySuspension  then gvp.Height             = cfg.vehicle.height end
                if cfg.vehicle.applyTurn        then gvp.TurnSpeed          = cfg.vehicle.turnSpeed end
                if cfg.vehicle.antiTirePop      then gvp.TirePopDuration    = 0 end
            end
        end
    end)
end)

local NitroTables = {}
for _, v in pairs(getgc(true)) do
    if typeof(v) == "table" and rawget(v, "Nitro") ~= nil then
        table.insert(NitroTables, v)
    end
end

task.spawn(function()
    while true do
        task.wait()
        if cfg.vehicle.infNitro then
            for _, v in ipairs(NitroTables) do
                if type(v.Nitro) == "number" and v.Nitro <= 1 then
                    v.Nitro = 250
                end
            end
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(1.5)
        if cfg.misc.openDoors then
            pcall(function()
                for _, v in next, tagfuninstance do
                    if v["Fun"] then v["Fun"]() end
                end
            end)
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(0.05)
        if cfg.misc.openSewers then
            pcall(function()
                for _, v in next, tagfuninstance do
                    if v["_DEBUG"] == "SewerHatch" and v["Fun"] then v["Fun"]() end
                end
            end)
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(0.5)
        if cfg.misc.breakPrisonElevator then
            pcall(function()
                for _, v in pairs(workspace:GetChildren()) do
                    if v:IsA("Model") and v.Name == "Elevator" then
                        local cd = v:FindFirstDescendant("ClickDetector")
                        if cd then fireclickdetector(cd) end
                    end
                end
            end)
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(0.1)
        if cfg.player.noCellWait then
            pcall(function()
                for _, v in next, doorCells do
                    if v.State and v.State.Open == false then
                        v.State.Open = true
                        v:OpenFun()
                    end
                end
            end)
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(0.1)
        if cfg.vehicle.autoFlip then
            pcall(function()
                for _, v in next, client.actionbuttonservice.active do
                    if table.find(v.keyCodes, Enum.KeyCode.V) then
                        v.onPressed(true)
                    end
                end
            end)
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(0.1)
        if cfg.vehicle.antiHijack then
            pcall(function()
                for _, v in next, client.circleac.Specs do
                    if v.Name == client.localization:FormatByKey("Action.Hijack") then
                        v:Callback(true)
                    end
                end
            end)
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(0.15)
        if cfg.combat.arrestAura and attemptarrest then
            pcall(function()
                local plr = getNearestPlayerNoCuffed()
                if plr then
                    attemptarrest(Players:FindFirstChild(tostring(plr)))
                end
            end)
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(0.05)
        if cfg.player.alwaysSprint then
            pcall(function()
                for _, v in next, client.actionbuttonservice.active do
                    if table.find(v.keyCodes, Enum.KeyCode.LeftShift) then
                        v.onPressed(true)
                    end
                end
            end)
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(2)
        if cfg.player.backbone then
            pcall(function()
                if client.characterutil and client.characterutil.duck then
                    client.characterutil.duck()
                end
            end)
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(0.1)
        if cfg.player.crawlEquip then
            pcall(function()
                if client.characterutil.IsCrawling then
                    client.characterutil.IsCrawling = false
                end
            end)
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(1)
        if cfg.misc.disableLasers then
            pcall(function()
                for _, bw in next, getgc(true) do
                    if type(bw) == "table" and rawget(bw, "_tagName") and bw._tagName == "BarbedWireClient" then
                        for _, fn in next, getproto(bw._constructor, 1, true) do
                            if not isfunctionhooked(fn) then
                                hookfunction(fn, function() return end)
                            end
                        end
                    end
                end
            end)
        end
    end
end)

lp.CharacterAdded:Connect(function(char)
    local hrp = char:WaitForChild("HumanoidRootPart")
    if cfg.player.noFall    then hrp:AddTag("NoFallDamage") end
    if cfg.player.noRagdoll then hrp:AddTag("NoRagdoll")    end
    if cfg.combat.getWeaponOnRespawn then
        task.delay(0.1, function()
            pcall(function()
                local setthread = setthreadidentity or set_thread_identity or function() end
                setthread(2)
                client.gunshopui.open()
                setthread(10)
                task.wait(0.1)
                for _, v in next, lp.PlayerGui.GunShopGui.Container.Container.Main.Container.Slider:GetChildren() do
                    if v.ClassName == "ImageLabel" and v.Bottom.Action.Text == "EQUIP" then
                        firesignal(v.Bottom.Action.MouseButton1Down)
                    end
                end
                client.gunshopui.close()
            end)
        end)
    end
    char:WaitForChild("Humanoid").Died:Connect(function()
        if cfg.player.respawnDeathLoc then
            local cf = char:GetPivot()
            lp.Character:FindFirstChildOfClass("Humanoid").Health = 0
            local waitStart = os.clock()
            repeat task.wait() until (lp.Character and lp.Character:FindFirstChildOfClass("Humanoid") and lp.Character:FindFirstChildOfClass("Humanoid").Health > 0) or os.clock() - waitStart > 10
            if not (lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")) then return end
            local timeout = os.time()
            repeat
                lp.Character:PivotTo(CFrame.new(cf.Position))
                task.wait()
            until os.time() - timeout > 1
        end
    end)
end)

local infJumpDebounce = false
UserInputService.JumpRequest:Connect(function()
    if cfg.player.infJump and not infJumpDebounce then
        local hum = getHum()
        if hum then
            infJumpDebounce = true
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
            task.wait()
            infJumpDebounce = false
        end
    end
end)

pcall(function()
    client.onlocalitemequipped:Connect(function()
        local a = client.itemsys.GetLocalEquipped()
        if not a then return end
        if a.Config then
            if cfg.combat.alwaysAuto  and a.Config.FireAuto        ~= nil then a.Config.FireAuto = true end
            if cfg.combat.noSpread    and a.Config.BulletSpread     ~= nil then a.Config.BulletSpread = 0 end
            if cfg.combat.noRecoil    and a.Config.CamShakeMagnitude ~= nil then a.Config.CamShakeMagnitude = 0 end
            if cfg.combat.fastTaser   and a.__ClassName == "Taser"  then
                a.Config.ReloadTimeHit = 0
                a.Config.ReloadTime    = 0
            end
            if cfg.combat.fasterForceFieldReload and a.__ClassName == "ForcefieldLauncher" then
                a.Config.Reload = 0
            end
        end
        if a.BulletEmitter and a.BulletEmitter.GravityVector then
            a.BulletEmitter.GravityVector = cfg.combat.noBulletGravity and Vector3.zero or Vector3.new(0, -workspace.Gravity / 10, 0)
        end
    end)
end)

pcall(function()
    if cfg.combat.shootThroughForceField then
        setConstTo("ffPass", client.bulletemitter.Update, 26, 0)
    end
end)

local MainESP, CullingSystem
pcall(function()
    MainESP, CullingSystem = loadstring(game:HttpGet('https://raw.githubusercontent.com/RiseBlox/MyMenu/v2.0/libs/ESP.lua'))()
    MainESP.Options = {
        Enabled = false, Box = false, Health = false, Tracer = false,
        TracerOrigin = "Bottom", Name = false, Distance = false,
        Direction = false, Skeleton = false, TextOutline = false,
        Color = Color3.new(1,1,1), UseTeamColor = true, Rainbow = false,
        Font = 1, FontSize = 15, TeamCheck = false,
        BoxThickness = 0, TracerThickness = 0, DirectionThickness = 0, SkeletonThickness = 0,
    }
    CullingSystem.maxRenderDistance = 20000
    CullingSystem.nearDistance = 10000
    CullingSystem.farDistance  = 15000
end)

local DEFAULT = Color3.fromHex("#5B5D69")

local function getTheme()
	return (lp.Team and lp.Team.TeamColor.Color) or DEFAULT
end

local ui = GmmUI.new({
	Title = "MYMENU",
	Accent = getTheme(),
	Select = getTheme(),
	Scroller = getTheme(),
})

lp:GetPropertyChangedSignal("Team"):Connect(function()
	ui:SetTheme(getTheme())
end)

local menuHome     = ui:NewMenu("HOME")
local menuPlayer   = ui:NewMenu("PLAYER")
local menuVehicle  = ui:NewMenu("VEHICLE")
local menuCombat   = ui:NewMenu("COMBAT")
local menuSilent   = ui:NewMenu("SILENT AIM")
local menuMelee    = ui:NewMenu("MELEE")
local menuVisual   = ui:NewMenu("VISUAL / ESP")
local menuMisc     = ui:NewMenu("MISC")
local menuOilRig   = ui:NewMenu("OIL RIG")
local menuCargo    = ui:NewMenu("CARGO SHIP")
local menuCar      = ui:NewMenu("CAR")
local menuHeli     = ui:NewMenu("HELICOPTER")
local menuMoto     = ui:NewMenu("MOTORBIKE")
local menuTank     = ui:NewMenu("TANK")
local menuVolt     = ui:NewMenu("VOLT")

menuHome:Submenu("Player",       "Player options.",          menuPlayer)
menuHome:Submenu("Vehicle",      "Vehicle options.",          menuVehicle)
menuHome:Submenu("Combat",       "Combat options.",           menuCombat)
menuHome:Submenu("Visual / ESP", "ESP and visual options.",   menuVisual)
menuHome:Submenu("Misc",         "Miscellaneous options.",    menuMisc)

menuPlayer:Slider("Walk Speed",   "Character walk speed.",      1, 300, 1, 24,  function(v) cfg.player.walkSpeed = v end)
menuPlayer:Slider("Jump Power",   "Character jump power.",      1, 300, 1, 50,  function(v) cfg.player.jumpPower = v end)
menuPlayer:Slider("Gravity",      "Workspace gravity.",         0, 400, 1, 196, function(v) cfg.player.gravity = v; if not cfg.player.fly then workspace.Gravity = v end end)
menuPlayer:Slider("Flight Speed", "Speed while flying.",        1, 200, 1, 16,  function(v) cfg.player.flightSpeed = v end)
menuPlayer:Toggle("Fly",                "Toggle flight (Space = Up, LShift = Down).", false, function(v) cfg.player.fly = v end)
menuPlayer:Toggle("Infinite Jump",      "Jump indefinitely.",                   false, function(v) cfg.player.infJump = v end)
menuPlayer:Toggle("Always Sprinting",   "Always sprint.",                        false, function(v) cfg.player.alwaysSprint = v end)
menuPlayer:Toggle("Anti Ragdoll",       "Disable ragdoll on hit.",               false, function(v)
    cfg.player.noRagdoll = v
    local hrp = getHRP()
    if hrp then
        if v then hrp:AddTag("NoRagdoll") else hrp:RemoveTag("NoRagdoll") end
    end

    pcall(function()
        for _, t in pairs(getgc(true)) do
            if typeof(t) == "table" and rawget(t, "Ragdoll") then
                t.Ragdoll = v and function() return wait(9e9) end or backups.Ragdoll
            end
        end
    end)
end)
menuPlayer:Toggle("Anti Fall Injury",     "No fall damage.",                     false, function(v) cfg.player.noFall = v; local hrp = getHRP(); if hrp then if v then hrp:AddTag("NoFallDamage") else hrp:RemoveTag("NoFallDamage") end end end)
menuPlayer:Toggle("Anti Skydiving",       "No paraglide slow fall.",             false, function(v) cfg.player.noSky = v end)
menuPlayer:Toggle("Anti Ragdoll Stun",    "Disable stun ragdoll.",               false, function(v) cfg.player.noStun = v; pcall(function() client.settingss.Time.Stunned = v and 0 or 5; setupvalue(stunnedragdoll, 1, v and nil) end) end)
menuPlayer:Toggle("Anti Injury Slow",     "No movement slow when injured.",      false, function(v) cfg.player.noInjurySlow = v; pcall(function() if v then setConstTo("injurySlow", walkspeedfun, 8, 1) else restoreConst("injurySlow", walkspeedfun, 8) end end) end)
menuPlayer:Toggle("Anti Crawling Slow",   "No movement slow when crawling.",     false, function(v) cfg.player.noCrawlSlow = v; pcall(function() if v then setConstTo("crawlSlow", walkspeedfun, 16, 1) else restoreConst("crawlSlow", walkspeedfun, 16) end end) end)
menuPlayer:Toggle("Anti Spotlight Slow",  "No slow in spotlight.",               false, function(v) cfg.player.noSpotlightSlow = v; pcall(function() if v then setConstTo("spotSlow", walkspeedfun, 35, 0) else restoreConst("spotSlow", walkspeedfun, 35) end end) end)
menuPlayer:Toggle("Anti Cell Wait",       "Auto-open cells around you.",         false, function(v) cfg.player.noCellWait = v end)
menuPlayer:Toggle("No Circle Hold",       "Skip hold-circle inputs.",            false, function(v) cfg.player.noCircleWait = v; pcall(function() if v then setConstTo("circleHold", updateplayer, 38, 0) else restoreConst("circleHold", updateplayer, 38) end end) end)
menuPlayer:Toggle("Enable Rolling", "Enables the roll system.", false, function(v)
    ReplicatedStorage:SetAttribute("RollingEnabled", v)
end)
menuPlayer:Toggle("No Roll Cooldown", "Remove roll rate limit.", false, function(v)
    cfg.player.noRollCD = v
    pcall(function()
        for _, t in next, getgc(true) do
            if type(t) == "table" then
                if rawget(t, "useEvery") then t.useEvery = v and 0 or 5 end
                if rawget(t, "_budgetPerWindow") then
                    t._budgetPerWindow = v and math.huge or 10
                    t._budgetWindowDuration = v and math.huge or 10
                end
            end
        end
    end)
end)
menuPlayer:Toggle("Bypass Door Req",      "Open doors without keys.",            false, function(v) cfg.player.bypassDoorReq = v end)
menuPlayer:Toggle("Crawl Equip",          "Equip items while crawling.",         false, function(v) cfg.player.crawlEquip = v end)
menuPlayer:Toggle("Break Your Backbone",  "Auto-duck loop.",                     false, function(v) cfg.player.backbone = v end)
menuPlayer:Toggle("Respawn At Death Loc", "Teleport back to where you died.",   false, function(v) cfg.player.respawnDeathLoc = v end)

menuVehicle:Submenu("Car",         "Car specific options.",   menuCar)
menuVehicle:Submenu("Helicopter",  "Heli specific options.",  menuHeli)
menuVehicle:Submenu("Motorbike",   "Moto specific options.",  menuMoto)
menuVehicle:Submenu("Tank",        "Tank specific options.",  menuTank)
menuVehicle:Submenu("Volt",        "Volt specific options.",  menuVolt)
menuVehicle:Toggle("HyperChrome Skin", "Apply HyperChrome to your vehicle (Client-sided).", false, function(v)
    cfg.vehicle.hyperChrome = v
end)
menuVehicle:Toggle("Infinite Nitro",     "Nitro never runs out.",         false, function(v) cfg.vehicle.infNitro = v end)
menuVehicle:Toggle("Anti Tire Pop",      "Tires never pop.",               false, function(v) cfg.vehicle.antiTirePop = v end)
menuVehicle:Toggle("Anti Vehicle Hijack","Prevent hijack attempts.",       false, function(v) cfg.vehicle.antiHijack = v end)
menuVehicle:Toggle("Drive On Water",     "Drive on water surface.",        false, function(v) cfg.vehicle.driveOnWater = v end)
menuVehicle:Toggle("Always Flip",        "Auto-flip when upside down.",    false, function(v) cfg.vehicle.autoFlip = v end)
menuVehicle:Toggle("Instant Tow",        "Instantly tow vehicles.",        false, function(v) cfg.vehicle.instantTow = v end)

menuCar:Slider("Engine Speed",     "Set engine GarageEngineSpeed.",   1, 200, 1, 20,  function(v) cfg.vehicle.engineSpeed = v end)
menuCar:Toggle("Apply Engine Speed","Apply engine speed change.",      false, function(v) cfg.vehicle.applyEngine = v end)
menuCar:Slider("Suspension Height","Set suspension height.",           1, 200, 1, 2,   function(v) cfg.vehicle.height = v end)
menuCar:Toggle("Apply Suspension", "Apply suspension height change.", false, function(v) 
    cfg.vehicle.applySuspension = v
    if not v then client_utils.updateToOriginalChassisStats() end
end)
menuCar:Slider("Turn Speed",       "Set vehicle turn speed.",          1, 5,   1, 1,   function(v) cfg.vehicle.turnSpeed = v end)
menuCar:Toggle("Apply Turn Speed", "Apply turn speed change.",         false, function(v) cfg.vehicle.applyTurn = v end)

menuHeli:Slider("Engine Forward Speed", "Heli forward speed mult.", 0, 500, 1, 10, function(v) cfg.vehicle.heliEngineSpeed = v / 10 end)
menuHeli:Slider("Engine Vertical Speed","Heli vertical speed mult.", 0, 300, 1, 10, function(v) cfg.vehicle.heliVerticalSpeed = v / 10 end)
menuHeli:Toggle("Apply Heli Modification","Apply heli speed changes.", false, function(v) cfg.vehicle.applyHeli = v end)
menuHeli:Toggle("Instant Heli Pickup",   "Instantly pick up vehicles with heli.", false, function(v) cfg.vehicle.instantHeliPickup = v end)

menuMoto:Slider("Speed Multiplier",      "Motorbike speed multiplier.",      0, 100, 1, 0, function(v) pcall(function() setConstOffset("motoSpeed", client.alexchassis2.UpdateHQ, 76, v) end) end)
menuMoto:Slider("Suspension Height Mult","Motorbike suspension height mult.",0, 50,  1, 0, function(v) pcall(function()
    local motorupdatewheel = getupvalue(client.alexchassis2.UpdateHQ, 16)
    if v == 0 then restoreConst("motoSus", motorupdatewheel, 16) else setConstTo("motoSus", motorupdatewheel, 16, v) end
end) end)

menuTank:Slider("Tracks Height", "Raise tank tracks height.", 0, 50, 1, 0, function(v) pcall(function() setConstOffset("tankTracks", client.tankbinder._buildWheelWorld, 28, v) end) end)

menuVolt:Slider("Speed Multiplier",  "Volt speed multiplier.",  0, 25, 1, 0, function(v) cfg.vehicle.voltSpeedMult = v end)
menuVolt:Slider("Wheel Height",      "Volt wheel height.",      0, 19, 1, 0, function(v) pcall(function() setConstOffset("voltWheel", client.vclasses.Volt.VehicleEnter, 30, v) end) end)

menuCombat:Submenu("Silent Aim",  "Silent aim settings.",   menuSilent)
menuCombat:Submenu("Melee",       "Melee weapon settings.", menuMelee)
menuCombat:Toggle("Always Auto",              "All guns are full auto.",             false, function(v) cfg.combat.alwaysAuto = v end)
menuCombat:Toggle("Anti Recoil",              "Remove camera shake/recoil.",         false, function(v) cfg.combat.noRecoil = v end)
menuCombat:Toggle("Anti Spread",              "Remove bullet spread.",               false, function(v) cfg.combat.noSpread = v end)
menuCombat:Toggle("Anti Equip Time",          "Instant weapon equip.",               false, function(v) cfg.combat.noEquipTime = v end)
menuCombat:Toggle("Bullet Criticals",         "All bullets are headshots.",          false, function(v) cfg.combat.alwaysHeadshot = v end)
menuCombat:Toggle("Instant Bullet Hit",       "Bullets register instantly.",         false, function(v) cfg.combat.instantBulletHit = v end)
menuCombat:Toggle("Shoot Through Wall",       "Bullets ignore wall collisions.",     false, function(v) cfg.combat.wallbang = v end)
menuCombat:Toggle("Shoot Through Forcefield", "Bullets pass through forcefields.",  false, function(v) cfg.combat.shootThroughForceField = v; pcall(function() if v then setConstTo("ffPass", client.bulletemitter.Update, 26, 0) else restoreConst("ffPass", client.bulletemitter.Update, 26) end end) end)
menuCombat:Toggle("Faster FF Reload",         "Forcefield reloads instantly.",       false, function(v) cfg.combat.fasterForceFieldReload = v end)
menuCombat:Toggle("Rocket Instant Seek",      "Rockets lock on immediately.",        false, function(v) cfg.combat.rocketInstantSeek = v; pcall(function() client.rocketconsts.SEEKING_LOCK_MIN_DURATION = v and 0 or (ORIG_SEEK_LOCK or 2) end) end)
menuCombat:Toggle("No Sniper Scope GUI",   "Hide scope overlay.",                 false, function(v) cfg.combat.noSniperScopeGui = v; client_utils.setSniperScopeGui(not v) end)
menuCombat:Toggle("No Sniper Scope Blur",  "Remove scope blur effect.",           false, function(v) cfg.combat.noSniperScopeBlur = v; client_utils.setSniperScopeBlur(not v) end)
menuCombat:Slider("Hitbox Radius",         "Melee/takedown hitbox size.",         3, 50, 1, 3, function(v) cfg.combat.hitboxRadius = v; client_utils.changeHitboxRadius(v) end)
menuCombat:Toggle("Free Pistol SWAT",         "Unlock SWAT pistol for free.",        false, function(v) cfg.combat.freePistolSwat = v end)
menuCombat:Toggle("Fast Taser",               "No taser draw delay.",                false, function(v) cfg.combat.fastTaser = v end)
menuCombat:Toggle("No Bullet Gravity",        "Bullets travel perfectly straight.",  false, function(v) cfg.combat.noBulletGravity = v end)
menuCombat:Toggle("Anti Smoke Effect",        "Remove smoke grenade visuals.",       false, function(v) cfg.combat.antiSmokeGrenadeEffect = v; pcall(function() if v then hookfunction(client.smokegrenadeitem._playExplosionFx, function() end) else restorefunction(client.smokegrenadeitem._playExplosionFx) end end) end)
menuCombat:Toggle("Anti Smoke Limit",         "Throw unlimited smoke grenades.",     false, function(v) cfg.combat.antiSmokeGrenadeLimit = v; pcall(function() if v then setConstTo("smokeLimit", client.gethrowablesmokegrenade, 6, 0) else restoreConst("smokeLimit", client.gethrowablesmokegrenade, 6) end end) end)
menuCombat:Toggle("Arrest Aura",              "Auto-arrest nearest player.",         false, function(v) cfg.combat.arrestAura = v end)
menuCombat:Toggle("Get Guns On Respawn",      "Auto-equip all owned guns on spawn.", false, function(v) cfg.combat.getWeaponOnRespawn = v end)
menuCombat:Button("Get All Weapons",          "Fire all ClickDetectors (pickup).",   function()
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("ClickDetector") then pcall(function() fireclickdetector(v) end) end
    end
end)
menuCombat:Button("Get All Owned Guns",       "Open GunStore and equip all owned.", function()
    pcall(function()
        local setthread = setthreadidentity or set_thread_identity or function() end
        setthread(2)
        client.gunshopui.open()
        setthread(10)
        task.wait(0.1)
        for _, v in next, lp.PlayerGui.GunShopGui.Container.Container.Main.Container.Slider:GetChildren() do
            if v.ClassName == "ImageLabel" and v.Bottom.Action.Text == "EQUIP" then
                firesignal(v.Bottom.Action.MouseButton1Down)
            end
        end
        client.gunshopui.close()
    end)
end)

menuSilent:Toggle("Enabled",         "Toggle silent aim.",             false, function(v) cfg.combat.silentAim.enabled = v end)
menuSilent:Toggle("Wall Check",      "Skip targets behind walls.",     false, function(v) cfg.combat.silentAim.wallcheck = v end)
menuSilent:Toggle("Include Taser",   "Silent aim works with taser.",   false, function(v) cfg.combat.silentAim.includeTaser = v end)
menuSilent:Toggle("Include Plasma",  "Silent aim works with plasma.",  false, function(v) cfg.combat.silentAim.includePlasma = v end)
menuSilent:Slider("FOV Radius",      "Snap radius in pixels.",         10, 1000, 1, 50, function(v) cfg.combat.silentAim.radius = v end)
menuSilent:Toggle("Show FOV",       "Draw the FOV ring at screen center.", false, function(v) cfg.combat.silentAim.showFov = v end)

menuMelee:Toggle("No Reload Time",  "Remove melee reload time.",   false, function(v) 
    cfg.combat.melee.noReloadTime = v
    if v then client_utils.setBatonSwordTime(true) end
end)
menuMelee:Toggle("Always Swoosh",   "Spam baton/sword swoosh.",    false, function(v) 
    cfg.combat.melee.alwaysSwoosh = v
    if v then client_utils.spamBatonSwordSwoosh() end
end)
menuMelee:Toggle("Always Lunge",    "Spam baton/sword lunge.",     false, function(v) 
    cfg.combat.melee.alwaysLunge = v
    if v then client_utils.spamBatonSwordLunge() end
end)

menuVisual:Toggle("ESP Enabled",    "Master ESP toggle.",             false, function(v) cfg.visual.espEnabled = v;    if MainESP then MainESP.Options.Enabled = v end end)
menuVisual:Toggle("Box",            "Show bounding boxes.",           false, function(v) cfg.visual.espBox = v;        if MainESP then MainESP.Options.Box = v end end)
menuVisual:Toggle("Tracer",         "Show tracer lines.",             false, function(v) cfg.visual.espTracer = v;     if MainESP then MainESP.Options.Tracer = v end end)
menuVisual:Toggle("Name",           "Show player names.",             false, function(v) cfg.visual.espName = v;       if MainESP then MainESP.Options.Name = v end end)
menuVisual:Toggle("Distance",       "Show distance to players.",      false, function(v) cfg.visual.espDistance = v;   if MainESP then MainESP.Options.Distance = v end end)
menuVisual:Toggle("Health",         "Show health bars.",              false, function(v) cfg.visual.espHealth = v;     if MainESP then MainESP.Options.Health = v end end)
menuVisual:Toggle("Skeleton",       "Show skeleton lines.",           false, function(v) cfg.visual.espSkeleton = v;   if MainESP then MainESP.Options.Skeleton = v end end)
menuVisual:Toggle("Team Check",     "Hide teammates from ESP.",       false, function(v) cfg.visual.espTeamCheck = v;  if MainESP then MainESP.Options.TeamCheck = v end end)
menuVisual:Toggle("Use Team Color", "Color by team.",                 true,  function(v) cfg.visual.espTeamColor = v;  if MainESP then MainESP.Options.UseTeamColor = v end end)
menuVisual:Toggle("Rainbow",        "Rainbow ESP color.",             false, function(v) cfg.visual.espRainbow = v;    if MainESP then MainESP.Options.Rainbow = v end end)
menuVisual:Toggle("Text Outline",   "Outline ESP text.",              false, function(v) cfg.visual.espTextOutline = v;if MainESP then MainESP.Options.TextOutline = v end end)
menuVisual:Slider("Text Size",      "ESP font size.",                 1, 50, 1, 15, function(v) cfg.visual.espFontSize = v; if MainESP then MainESP.Options.FontSize = v end end)
menuVisual:List("Tracer Origin",    "Where tracer lines originate.", {"Top","Middle","Bottom"}, 3, function(v)
    cfg.visual.espTracerOrigin = v
    if MainESP then MainESP.Options.TracerOrigin = v end
end)

menuMisc:Submenu("Oil Rig",    "Oil rig options.",    menuOilRig)
menuMisc:Submenu("Cargo Ship", "Cargo ship options.", menuCargo)
menuMisc:Toggle("No Cell Time",          "No jail cell timer.",               false, function(v) cfg.misc.noCellTime = v;          pcall(function() client.settingss.Time.Cell = v and 0 or 20 end) end)
menuMisc:Toggle("No Tazer Time",         "No taser stun duration.",           false, function(v) cfg.misc.noTazer = v;             pcall(function() client.settingss.Time.Stunned = v and 0 or 2.5 end) end)
menuMisc:Toggle("No Team Switch Delay",  "Instant team switching.",           false, function(v) cfg.misc.noTeamSwitchDelay = v;   pcall(function() client.settingss.Time.BetweenTeamChange = v and 0 or 24 end) end)
menuMisc:Toggle("Open All Doors",        "Loop open all doors and gates.",    false, function(v) cfg.misc.openDoors = v end)
menuMisc:Toggle("Open All Sewers",       "Loop open all sewer hatches.",      false, function(v) cfg.misc.openSewers = v end)
menuMisc:Toggle("Break Prison Elevator", "Spam prison elevator call.",        false, function(v) cfg.misc.breakPrisonElevator = v end)
menuMisc:Toggle("Disable Lasers",        "Disable barbed wire lasers.",       false, function(v) cfg.misc.disableLasers = v end)
menuMisc:Toggle("Disable Home Turret",   "Home turrets don't target you.",    false, function(v) cfg.misc.disableHomeTurret = v;   pcall(function() if v then hookfunction(client.getnearestplayer, function() return nil end) else restorefunction(client.getnearestplayer) end end) end)
menuMisc:Toggle("Disable Military Turret","Military turrets stop firing.",    false, function(v) cfg.misc.disableMilitaryTurret = v;pcall(function() client.militaryturretconst.FIRE_RATE = v and 9e9 or (ORIG_FIRE_RATE or 0.1) end) end)
menuMisc:Toggle("Disable Guard Damage",  "Guards deal no damage to you.",     false, function(v) cfg.misc.disableGuardDamage = v;  pcall(function() if v then setConstTo("guardDmg", client.guardnpcbinder._onItemEquipped, 8, "yeafuckyou") else restoreConst("guardDmg", client.guardnpcbinder._onItemEquipped, 8) end end) end)

menuOilRig:Toggle("Disable Turret",      "Oil rig turret stops shooting.",    false, function(v) pcall(function() if v then setConstTo("oilTurret", client.turret.ShootLaser, 31, 9e9) else restoreConst("oilTurret", client.turret.ShootLaser, 31) end end) end)
menuOilRig:Toggle("Disable Self Destruct","Prevent oil rig explosion.",        false, function(v) if client.oilexplosion then client.oilexplosion.Name = v and "plainrocky123" or "Explosion" end end)

menuCargo:Toggle("Disable Turret",       "Cargo ship turret stops firing.",   false, function(v) pcall(function() if v then setConstTo("cargoTurret", client.turret.ShootRocket, 16, "yousuck") else restoreConst("cargoTurret", client.turret.ShootRocket, 16) end end) end)

getgenv().MyMenuUnload = function()
    for key, ref in pairs(ORIG_CONST_REF) do
        local base = ORIG_CONST[key]
        if base ~= nil and ref.fn then pcall(setconstant, ref.fn, ref.idx, base) end
    end
    if FOVCircle then pcall(function() FOVCircle:Remove() end) end
end

local menuKeybinds = ui:NewMenu("KEYBINDS")
menuHome:Submenu("Keybinds", "View menu keybinds.", menuKeybinds)

menuKeybinds:Button("Toggle Menu",    "F4  or  Insert",                         function() end)
menuKeybinds:Button("Up / Down",      "Up / Down Arrow  |  Numpad 8 / 2  |  I / K", function() end)
menuKeybinds:Button("Left / Right",   "Left / Right Arrow  |  Numpad 4 / 6  |  J / L", function() end)
menuKeybinds:Button("Select",         "Enter  |  Numpad 5  |  O",               function() end)
menuKeybinds:Button("Back / Close",   "Backspace  |  Numpad 0  |  U",           function() end)
menuKeybinds:Button("Page Up / Down", "PageUp / PageDown  |  Numpad 9 / 3",         function() end)

ui:PushMenu(menuHome)