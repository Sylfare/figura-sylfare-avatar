-- # TODO
-- - remove all models in part

Parts = {
    list = {},
    mainActionPage = action_wheel:newPage(),
    backToPartsPage = function()
        action_wheel:setPage(Parts.mainActionPage)
    end,
    mainPage = nil
}

partList = {}
function Parts.setMainPage(page)
    Parts.mainPage = page
end
Parts.mainActionPage:newAction()
    :title("Retour")
    :item("minecraft:arrow")
    :onLeftClick(function() action_wheel:setPage(Parts.mainPage)  end)

---comment
---@param name string part's name
---@param stackable boolean can parts be stacked? true: multiple parts can be stacked, false: only 1 possible
function Parts.new(name, stackable, partIcon)
    local part = {}
    part["name"] = name
    part["stackable"] = stackable
    part["models"] = {}
    part["actionPage"] = action_wheel:newPage()
    part["actionPage"]:newAction()
        :title("Retour à la liste des parts")
        :item("minecraft:arrow")
        :onLeftClick(Parts.backToPartsPage)
    part["addModel"] = function (part, name, model, modelIcon)
            -- set model
            part["models"]["name"] = model;

            -- add model to page
            part["actionPage"]:newAction()
                :title(name)
                :item(modelIcon or "minecraft:cookie")
                :onLeftClick(function() print(name) end)
        end
    Parts["list"][name] = part;

    Parts["mainActionPage"]:newAction()
        :title(name)
        :item(partIcon or "minecraft:cookie")
        :onLeftClick(function ()
            action_wheel:setPage(part["actionPage"])
        end)

    return part
end

function Parts.getActionPage(part)
    return part["actionPage"]
end

return Parts