if SERVER then
    AddCSLuaFile()
elseif CLIENT then
    SWEP.WepSelectIcon = surface.GetTextureID("weapons/vetes/get_out.vtf")
    SWEP.IconOverride = "weapons/vetes/get_out.vtf"
end

SWEP.PrintName = "GET OUT"
SWEP.Author = "Vetes"
SWEP.Purpose = "GET OUT"
SWEP.Instructions = "LMB to yell GET OUT!"
SWEP.ViewModel = Model("models/weapons/v_hands.mdl")
SWEP.WorldModel = Model("models/vetes/get_out_wmodel.mdl")
SWEP.Weight = 5
SWEP.Slot = 0
SWEP.SlotPos = 10
SWEP.AutoSwitchTo = false
SWEP.AutoSwitchFrom = false
SWEP.DrawAmmo = false
SWEP.DrawCrosshair = false
SWEP.Category = "Vetes' SWeps"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.HoldType = "normal"

SWEP.Primary.Sound			= Sound("weapons/vetes/get_out.wav")
SWEP.Primary.ClipSize		= -1
SWEP.Primary.DefaultClip	= -1
SWEP.Primary.Automatic		= false
SWEP.Primary.Ammo			= "none"
SWEP.Primary.Delay = 5
SWEP.Primary.SoundLevel = 100
SWEP.Primary.PitchPercent = 100
SWEP.Primary.Volume = 0.60

SWEP.Secondary.ClipSize		= -1
SWEP.Secondary.DefaultClip	= -1
SWEP.Secondary.Automatic	= false
SWEP.Secondary.Ammo			= "none"

function SWEP:Initialize()
    self:SetHoldType(self.HoldType)
    self:DrawShadow(false)
end

function SWEP:PrimaryAttack()
    self:SetNextPrimaryFire(CurTime() + self.Primary.Delay)
    if (CLIENT) then return end
    self:GetOwner():EmitSound(self.Primary.Sound, self.Primary.SoundLevel, self.Primary.PitchPercent, self.Primary.Volume)
end

function SWEP:SecondaryAttack()

end

function SWEP:DrawWorldModel()
    if not IsValid(self:GetOwner()) then
        self:DrawModel()
    end
end

function SWEP:DrawWorldModelTranslucent()
    if not IsValid(self:GetOwner()) then
        self:DrawModel()
    end
end