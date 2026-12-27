local Vector2 = require("src.geometry.vector2")
---@class Viewport
---@field width number
---@field height number
local Viewport = {}
Viewport.__index = Viewport

function Viewport:new(width, height)
	return setmetatable({
		width = width,
		height = height,
	}, self)
end

function Viewport:begin()
	local width, height = love.graphics.getDimensions()

	local scale = math.min(width / self.width, height / self.height)

	love.graphics.push("all")
	love.graphics.scale(scale, scale)
end

function Viewport:finish()
	love.graphics.pop()
end

---Gets the center of the viewport
---@return Vector2
function Viewport:center()
	return Vector2:new(self.width / 2, self.height / 2)
end
return Viewport
