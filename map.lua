map_mt = {
    setId = function (self, _newId)
        self.id = _newId
    end
}

---@param id number map's id
function createMap(id)

end

---@param id ItemStack the map's id
---@param withPaper boolean if map should also have paper
function createMapFromItem(name, initialId, withPaper)
    if type(initialId) ~= "number" or id < 0 then
        return
    end
    if withPaper == nil then withPaper = true end

    local part = models:createPart(name)
    part:newEntity("map")
        
end