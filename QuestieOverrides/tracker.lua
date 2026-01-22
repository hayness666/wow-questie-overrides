local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_LOGIN")

local function hex(h)
  h = h:gsub("#","")
  return
    tonumber(h:sub(1,2),16)/255,
    tonumber(h:sub(3,4),16)/255,
    tonumber(h:sub(5,6),16)/255
end

local HR, HG, HB = hex("FD7AFD") -- header pink

local function recolorHeader()
  local hf = _G.Questie_HeaderFrame
  if not hf then return end

  for _, region in ipairs({ hf:GetRegions() }) do
    if region and region.GetObjectType and region:GetObjectType() == "FontString" then
      local t = region:GetText()
      if t and t:find("Questie Tracker") then
        region:SetTextColor(HR, HG, HB)
      end
    end
  end
end

f:SetScript("OnEvent", function()
  C_Timer.After(0.5, recolorHeader)
  C_Timer.NewTicker(0.25, recolorHeader)
end)
