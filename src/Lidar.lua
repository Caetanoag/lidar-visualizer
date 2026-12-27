---Lidar class, made to be inserted into other classes
---@class Lidar
---@field caster Raycaster
---@field range number
---@field fov number
---@field rayCount number
---@field rays Vector2[]
local Lidar = {}
Lidar.__index = Lidar

---Constructor for Lidar class
---@param caster Raycaster
---@param range number
---@param fov number
---@param rayCount number
function Lidar:new(caster, range, fov, rayCount)
	return setmetatable({ caster = caster, range = range, fov = fov, count = rayCount, rays = {} }, self)
end
