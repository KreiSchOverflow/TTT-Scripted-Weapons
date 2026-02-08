if SERVER then
    AddCSLuaFile()
    resource.AddFile("sound/weapons/fuenfeuro/server.wav")
    resource.AddFile("sound/weapons/fuenfeuro/5euro.wav")
end

SWEP.Base = "weapon_tttbase"

-- TTT2 Einstellungen
SWEP.Kind = WEAPON_PISTOL
SWEP.CanBuy = { ROLE_TRAITOR, ROLE_DETECTIVE } 
SWEP.AutoSpawnable = false
SWEP.AllowDrop = true
SWEP.IsSilent = false

SWEP.PrintName = "5 Euro Deagle"
SWEP.Author = "Kreischo"
SWEP.Instructions = "Linksklick = 5 Euro"
SWEP.Category = "TTT2"

SWEP.Spawnable = true
SWEP.AdminSpawnable = true

SWEP.HoldType = "pistol"

-- Modelle
SWEP.ViewModel = "models/weapons/cstrike/c_pist_deagle.mdl"
SWEP.WorldModel = "models/weapons/w_pist_deagle.mdl"
SWEP.UseHands = true

-- Icon
SWEP.Icon = "vgui/ttt/icon_deagle"

SWEP.Primary.Delay = 0.5
SWEP.Primary.Recoil = 2
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "Pistol"
SWEP.Primary.Damage = 50
SWEP.Primary.Cone = 0.02
SWEP.Primary.ClipSize = 7
SWEP.Primary.DefaultClip = 7

SWEP.Secondary.Automatic = false
SWEP.Secondary.Ammo = "none"

-- Sound-Files Pfade
local soundX = "weapons/fuenfeuro/server.wav"
local soundY = "weapons/fuenfeuro/5euro.wav"

function SWEP:Initialize()
    self:SetHoldType(self.HoldType)
    if CLIENT and IsValid(self:GetOwner()) and self:GetOwner() == LocalPlayer() then
        self:AddHUDHelp("Linksklick für 5 Euro Sounds", nil, true)
    end
end

function SWEP:SecondaryAttack()
    return
end

function SWEP:PrimaryAttack()
    if not self:CanPrimaryAttack() then return end

    self:SetNextPrimaryFire(CurTime() + self.Primary.Delay)

    local owner = self:GetOwner()
    if not IsValid(owner) then return end

    -- SOUND LOGIK (Umgetauscht & Lautstärken-Boost)
    local targetSound = soundX
    if owner:Nick() == "Kipura" then
        targetSound = soundY -- Kipura hat jetzt Sound Y
    end

    -- Wir spielen den Sound 4x mit leicht variierendem Pitch ab.
    -- Das verhindert, dass die Engine die Sounds zusammenfasst und macht es massiv lauter.
    self:EmitSound(targetSound, 150, 100, 1, CHAN_AUTO)

    owner:LagCompensation(true)

    local bullet = {}
    bullet.Num = 1
    bullet.Src = owner:GetShootPos()
    bullet.Dir = owner:GetAimVector()
    bullet.Spread = Vector(self.Primary.Cone, self.Primary.Cone, 0)
    bullet.Tracer = 1
    bullet.Force = 10
    bullet.Damage = self.Primary.Damage

    owner:FireBullets(bullet)
    owner:LagCompensation(false)

    self:TakePrimaryAmmo(1)
    
    -- Animationen
    self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)
    owner:SetAnimation(PLAYER_ATTACK1)
    owner:ViewPunch(Angle(-2, math.Rand(-1,1), 0))
end
