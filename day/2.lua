local M = {}

function M.run()
	local pos = 50
	local password = 0
	local content = sys.load_resource("/resources/AoC_Day_1.txt")
	for line in content:gmatch("[^\r\n]+") do
		local sign = line:match("^R") and 1 or -1
		local clicks = tonumber(line:sub(2))

		-- first click on zero:
		local click_on_zero = 0
		if sign == 1 then
			click_on_zero = (pos == 0) and 100 or (100 - pos)
		elseif sign == -1 then
			click_on_zero = (pos == 0) and 100 or pos
		end

		-- add passes through zero:
		if click_on_zero  <= clicks then
			password = password + 1 + math.floor((clicks - click_on_zero) / 100)
		end

		-- forward safe:
		pos = (pos + sign * clicks) % 100
	end
	print("PASSWORD:", password)
end

return M