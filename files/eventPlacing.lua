local eventPlacing = {}

function eventPlacing.isCustom(type) return type:sub(1, #"event_placing_event;") == "event_placing_event;" end
function eventPlacing.getType(type)
	if not eventPlacing.isCustom(type) then return type end
	local start = (type:find(";") or 0) + 1
	return type:sub(start, (type:find(";", start) or 0) - 1)
end
function eventPlacing.getEvent(eventType, current)
	local i, event = 0, {}
	local function loopAttributes(detail)
		if i == 0 then return end
		if i == 1 then event.type = detail return end

		local attribute = utilitools.string.split(detail, ",");
		event[attribute[1]] = ({
			string = function () return attribute[2] end,
			number = function () return tonumber(attribute[2]) end,
			additive = function () return (current[attribute[1]] or 0) + tonumber(attribute[2]) end,
			boolean = function () return attribute[2] == "true" and true or false end,
			["nil"] = function () return nil end
		})[attribute[3]]()
	end
	for detail in eventType:gmatch("[^;]+") do loopAttributes(detail) i = i + 1 end

	if Event.info[event.type] then return event end
	modlog(mods.event_placing, "Invalid customized event type: \"" .. tostring(event.type) .. "\"")
end
function eventPlacing.makeEvent(event)
	local i, eventType = 0, "event_placing_event;" .. event.type
	local function loopAttributes(k, v)
		if ({ type = true, time = true, angle = true })[k] then return end

		eventType = eventType .. ";" .. k .. "," .. ({
			string = function () return v .. ",string" end,
			number = function ()
				if k == "angle2" then return tostring(v - event.angle) .. ",additive" end
				return tostring(v) .. ",number"
			end,
			boolean = function () return tostring(v) .. ",boolean" end,
			["nil"] = function () return "nil,nil" end
		})[type(v)]()
	end
	for k, v in pairs(event) do loopAttributes(k, v) end

	return eventType
end

return eventPlacing