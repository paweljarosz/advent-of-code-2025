local M = {}


function M.run()
	local pos = 50
	local password = 0
	local content = sys.load_resource("/resources/AoC_Day_1.txt")
	for line in content:gmatch("[^\r\n]+") do
		local sign = line:match("^R") and 1 or -1
		local new_pos = pos + sign * tonumber(line:sub(2))
		pos = new_pos % 100
		if pos == 0 then
			password = password + 1
		end
	end
	print("PASSWORD:", password)
end

return M