---@class Ray
---@field start Vector2
---@field ending Vector2
local Ray = {}
Ray.__index = Ray

---Constructor for Ray object
---@param start Vector2
---@param ending Vector2
---@return Ray
function Ray:new(start, ending)
	return setmetatable({ start = start, ending = ending })
end

---Returns the distance between start and ending of the ray
---object
---@return number
function Ray:length()
	return (self.ending - self.start):length()
end
