local ffi = require("ffi")
local C = ffi.C

local menu = Helper.getMenu("MapMenu")
if menu and not menu.claim_in_range_drag_wrapped then
    menu.claim_in_range_drag_wrapped = true

    local origMouseDown = menu.onRenderTargetMouseDown
    menu.onRenderTargetMouseDown = function(modified)
        origMouseDown(modified)

        if (menu.orderdrag == nil) and (menu.mode ~= "orderparam_object") and (menu.mode ~= "orderparam_position") then
            local pickedorder = ffi.new("Order")
            local isintermediate = ffi.new("bool[1]", 0)
            local pickedordercomponent = C.GetPickedMapOrder(menu.holomap, pickedorder, isintermediate)

            if (pickedordercomponent ~= 0) and (not isintermediate[0]) and GetComponentData(ConvertStringTo64Bit(tostring(pickedordercomponent)), "isplayerowned") then
                local orderdef = ffi.new("OrderDefinition")
                if C.GetOrderDefinition(orderdef, pickedorder.orderdef) and (ffi.string(orderdef.id) == "ClaimInRange") then
                    local orderidx = (tonumber(pickedorder.queueidx) == 0) and "default" or tonumber(pickedorder.queueidx)
                    local orderparams = GetOrderParams(ConvertStringToLuaID(tostring(pickedordercomponent)), orderidx)
                    if next(orderparams) and orderparams[1] and (orderparams[1].type == "position") and orderparams[1].value then
                        -- Reuse vanilla's AttackInRange drag handling (position parameter 1).
                        menu.orderdrag = { component = pickedordercomponent, order = pickedorder, orderdefid = "AttackInRange", isintermediate = false, isclick = true }
                    end
                end
            end
        end
    end
end
