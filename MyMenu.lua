--[[

                                      
  /\/\  _   _  /\/\   ___ _ __  _   _ 
 /    \| | | |/    \ / _ \ '_ \| | | |
/ /\/\ \ |_| / /\/\ \  __/ | | | |_| |
\/    \/\__, \/    \/\___|_| |_|\__,_|
        |___/                         

「  Advanced - Integrated - Powerful 」

]]

if game.PlaceId == 606849621 then
	require(game:GetService("ReplicatedStorage").Game.Notification).new({
		Text = "Successfully loaded!",
		Duration = 2
	})
else
	game:GetService("StarterGui"):SetCore("SendNotification", {
		Title = "MyMenu",
		Text = "Successfully loaded!"
	})
end

loadstring(game:HttpGet("https://raw.githubusercontent.com/RiseBlox/MyMenu/main/MyMenu.luau", true))()