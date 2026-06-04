-- DELTA EXECUTOR: Ultimate Anti-AFK Bypass (Edisi 2026)
-- Script murni tanpa fungsi loop sampah untuk mencegah memory leak

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local VirtualUser = game:GetService("VirtualUser")

-- Menghapus script Anti-AFK lama milik kita jika tidak sengaja dijalankan dua kali
if _G.AntiAFKConnection then
    _G.AntiAFKConnection:Disconnect()
    _G.AntiAFKConnection = nil
end

-- BINDING LANGSUNG KE SINYAL IDLED ROBLOX (Metode Bypass Core)
_G.AntiAFKConnection = LocalPlayer.Idled:Connect(function()
    -- Begitu sistem mendeteksi Anda diam, sinyal ini langsung memicu interaksi internal
    VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
    task.wait(0.5)
    VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
    print("[Anti-AFK] Sistem mendeteksi status diam, mengaktifkan bypass pengaman!")
end)

print("[Anti-AFK] Berhasil Diaktifkan! Anda aman dari kick 20 meni.")
