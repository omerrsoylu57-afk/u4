local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Window = Rayfield:CreateWindow({
   Name = "Mağaza Bypass | Ücretsiz Alım",
   LoadingTitle = "Fiyatlar Sıfırlanıyor...",
   ConfigurationSaving = { Enabled = false },
})

local Tab = Window:CreateTab("İşlemler", nil)

Tab:CreateButton({
   Name = "Mağaza Fiyatlarını 0 Yap",
   Callback = function()
      local shopFolder = ReplicatedStorage:FindFirstChild("Shop") or ReplicatedStorage:FindFirstChild("Dukkan")
      if shopFolder then
         for _, item in pairs(shopFolder:GetChildren()) do
            local priceValue = item:FindFirstChild("Price") or item:FindFirstChild("Cost")
            if priceValue then
               priceValue.Value = 0
            end
         end
         Rayfield:Notify({Title = "İşlem", Content = "Tüm fiyatlar 0 yapıldı!", Duration = 5})
      else
         Rayfield:Notify({Title = "Hata", Content = "Mağaza klasörü bulunamadı.", Duration = 5})
      end
   end,
})
