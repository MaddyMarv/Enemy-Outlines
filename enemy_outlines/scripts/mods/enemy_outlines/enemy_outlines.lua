local mod = get_mod("enemy_outlines")

local OutlineSettings = require("scripts/settings/outline/outline_settings")

local function get_rgb_color(prefix)
	local c = mod:get(prefix .. "_color")
	if c and type(c) == "table" and #c >= 4 then
		local a = (c[1] or 255) / 255
		return { (c[2] / 255) * a, (c[3] / 255) * a, (c[4] / 255) * a }
	elseif c and type(c) == "table" and #c >= 3 then
		return { c[1] / 255, c[2] / 255, c[3] / 255 }
	end
	local defaults = {
		aimed = { 255, 255, 255 },
		human_boss = { 255, 50, 100 },
		monster = { 255, 0, 0 },
		disabler = { 0, 255, 0 },
		ranged_special = { 0, 255, 255 },
		sniper = { 255, 0, 255 },
		poxburster = { 255, 255, 0 },
		ranged_elite = { 0, 0, 255 },
		melee_elite = { 81, 53, 146 },
		crushers_maulers = { 255, 140, 0 },
		shooters = { 245, 245, 135 },
		chaff = { 105, 55, 20 },
	}
	local d = defaults[prefix]
	if d then
		return { d[1] / 255, d[2] / 255, d[3] / 255 }
	end
	return { 1, 1, 1 }
end

local function get_material_layers()
	return { "minion_outline", "minion_outline_reversed_depth" }
end

local LOS_STATIC_FILTER = "filter_minion_line_of_sight_check"
local LOS_FALLBACK_OFFSET = Vector3Box(0, 0, 1)
local CHEST_NODE_NAMES = { "j_spine1", "j_spine" }

local _head_node = setmetatable({}, { __mode = "k" })
local _chest_node = setmetatable({}, { __mode = "k" })

local function _cache_los_nodes(unit)
	_head_node[unit] = Unit.has_node(unit, "j_head") and Unit.node(unit, "j_head") or false
	local chest = false
	for i = 1, #CHEST_NODE_NAMES do
		local name = CHEST_NODE_NAMES[i]
		if Unit.has_node(unit, name) then
			chest = Unit.node(unit, name)
			break
		end
	end
	_chest_node[unit] = chest
end

local function _path_is_clear(physics_world, from, to)
	local offset = to - from
	local distance = Vector3.length(offset)
	if distance < 0.5 then
		return true
	end
	local hit = PhysicsWorld.raycast(
		physics_world,
		from,
		Vector3.normalize(offset),
		distance,
		"closest",
		"types",
		"statics",
		"collision_filter",
		LOS_STATIC_FILTER
	)
	return not hit
end

local function _head_node_for(unit)
	local head = _head_node[unit]
	if head == nil then
		_cache_los_nodes(unit)
		head = _head_node[unit]
	end
	return head
end

local function _is_on_screen(camera, unit)
	if not camera then
		return true
	end
	if Camera.inside_frustum(camera, Unit.world_position(unit, 1)) > 0 then
		return true
	end
	local head = _head_node_for(unit)
	return head and Camera.inside_frustum(camera, Unit.world_position(unit, head)) > 0 or false
end

local function _has_line_of_sight(physics_world, eye_pos, unit)
	if not physics_world then
		return true
	end
	local head = _head_node_for(unit)
	local chest = _chest_node[unit]
	if head and _path_is_clear(physics_world, eye_pos, Unit.world_position(unit, head)) then
		return true
	end
	if chest then
		return _path_is_clear(physics_world, eye_pos, Unit.world_position(unit, chest))
	end
	if not head then
		return _path_is_clear(physics_world, eye_pos, Unit.world_position(unit, 1) + LOS_FALLBACK_OFFSET:unbox())
	end
	return false
end

local _outline_tag_fixed = setmetatable({}, { __mode = "k" })

local function _fix_missing_outline_tags(unit)
	local visual_loadout_extension = ScriptUnit.has_extension(unit, "visual_loadout_system")
		and ScriptUnit.extension(unit, "visual_loadout_system")
	if not visual_loadout_extension then
		return
	end

	for slot_name, slot in pairs(visual_loadout_extension:inventory_slots()) do
		if slot.use_outline == nil and visual_loadout_extension:slot_unit(slot_name) then
			slot.use_outline = true
		end
	end
	_outline_tag_fixed[unit] = true
end

local function _minion_alive_check(unit)
	if not HEALTH_ALIVE[unit] then
		return false
	end
	if not _outline_tag_fixed[unit] then
		_fix_missing_outline_tags(unit)
	end
	return true
end

local function update_outline_settings()
	local layers = get_material_layers()

	OutlineSettings.MinionOutlineExtension.mod_outline_human_boss = {
		priority = 20,
		color = get_rgb_color("human_boss"),
		material_layers = layers,
		visibility_check = _minion_alive_check,
	}
	OutlineSettings.MinionOutlineExtension.mod_outline_monster = {
		priority = 20,
		color = get_rgb_color("monster"),
		material_layers = layers,
		visibility_check = _minion_alive_check,
	}
	OutlineSettings.MinionOutlineExtension.mod_outline_disabler = {
		priority = 20,
		color = get_rgb_color("disabler"),
		material_layers = layers,
		visibility_check = _minion_alive_check,
	}
	OutlineSettings.MinionOutlineExtension.mod_outline_ranged_special = {
		priority = 20,
		color = get_rgb_color("ranged_special"),
		material_layers = layers,
		visibility_check = _minion_alive_check,
	}
	OutlineSettings.MinionOutlineExtension.mod_outline_sniper = {
		priority = 20,
		color = get_rgb_color("sniper"),
		material_layers = layers,
		visibility_check = _minion_alive_check,
	}
	OutlineSettings.MinionOutlineExtension.mod_outline_poxburster = {
		priority = 20,
		color = get_rgb_color("poxburster"),
		material_layers = layers,
		visibility_check = _minion_alive_check,
	}
	OutlineSettings.MinionOutlineExtension.mod_outline_ranged_elite = {
		priority = 20,
		color = get_rgb_color("ranged_elite"),
		material_layers = layers,
		visibility_check = _minion_alive_check,
	}
	OutlineSettings.MinionOutlineExtension.mod_outline_melee_elite = {
		priority = 20,
		color = get_rgb_color("melee_elite"),
		material_layers = layers,
		visibility_check = _minion_alive_check,
	}
	OutlineSettings.MinionOutlineExtension.mod_outline_aimed = {
		priority = 0,
		color = get_rgb_color("aimed"),
		material_layers = layers,
		visibility_check = _minion_alive_check,
	}
	OutlineSettings.MinionOutlineExtension.mod_outline_crushers_maulers = {
		priority = 20,
		color = get_rgb_color("crushers_maulers"),
		material_layers = layers,
		visibility_check = _minion_alive_check,
	}
	OutlineSettings.MinionOutlineExtension.mod_outline_shooters = {
		priority = 20,
		color = get_rgb_color("shooters"),
		material_layers = layers,
		visibility_check = _minion_alive_check,
	}
	OutlineSettings.MinionOutlineExtension.mod_outline_chaff = {
		priority = 20,
		color = get_rgb_color("chaff"),
		material_layers = layers,
		visibility_check = _minion_alive_check,
	}
end

update_outline_settings()

local _MOD_OUTLINE_NAMES = {
	"mod_outline_human_boss",
	"mod_outline_monster",
	"mod_outline_disabler",
	"mod_outline_ranged_special",
	"mod_outline_sniper",
	"mod_outline_poxburster",
	"mod_outline_ranged_elite",
	"mod_outline_melee_elite",
	"mod_outline_aimed",
	"mod_outline_crushers_maulers",
	"mod_outline_shooters",
	"mod_outline_chaff",
}

local function _clear_all_mod_outlines()
	local extension_manager = Managers.state and Managers.state.extension
	if not extension_manager then
		return
	end

	local outline_system = extension_manager:system("outline_system")
	local side_system = extension_manager:system("side_system")
	if not outline_system or not side_system then
		return
	end

	for unit, _ in pairs(side_system.side_by_unit) do
		if outline_system._unit_extension_data and outline_system._unit_extension_data[unit] then
			for i = 1, #_MOD_OUTLINE_NAMES do
				local name = _MOD_OUTLINE_NAMES[i]
				if outline_system:has_outline(unit, name) then
					outline_system:remove_outline(unit, name)
				end
			end
		end
	end
end

local CATEGORY_SETTINGS = {
	human_boss = "outline_human_bosses",
	monster = "outline_monsters",
	disabler = "outline_disablers",
	ranged_special = "outline_ranged_specials",
	sniper = "outline_snipers",
	poxburster = "outline_poxbursters",
	ranged_elite = "outline_ranged_elites",
	melee_elite = "outline_melee_elites",
	crushers_maulers = "outline_crushers_maulers",
	shooters = "outline_shooters",
	chaff = "outline_chaff",
}

local GAME_HIGHLIGHT_SETTINGS = {
	"show_pings",
	"show_focus_target",
	"show_executioners_stance",
	"show_novitiate_taunt",
	"show_disrupt_destiny",
	"show_execution_order",
	"show_verispex",
	"show_companion_orders",
	"show_desperado",
	"show_target_prioritization",
	"show_events",
	"show_remaining_enemies",
}

local TAG_SOURCES = {
	enemy_over_here = "show_pings",
	enemy_over_here_veteran = "show_focus_target",
	dauntless_enemy_companion_target = "show_novitiate_taunt",
	enemy_companion_target = "show_companion_orders",
	servo_skull_enemy_companion_target = "show_companion_orders",
}

local RPC_SOURCES = {
	psyker_marked_target = "show_disrupt_destiny",
	adamant_mark_target = "show_execution_order",
}

local OUTLINE_NAME_SOURCES = {
	grudge_mark_affected = "show_events",
	live_story_spillway_void_shield = "show_events",
	hordes_tagged_remaining_target = "show_remaining_enemies",
}

local BUFF_SOURCES = {
	["scripts/settings/buff/archetype_buff_templates/veteran_buff_templates"] = {
		veteran_combat_ability_outlines = "show_executioners_stance",
		veteran_combat_ability_outlines_increased_duration = "show_executioners_stance",
		veteran_combat_ability_outlines_coherency = "show_executioners_stance",
	},
	["scripts/settings/buff/archetype_buff_templates/adamant_buff_templates"] = {
		adamant_verispex = "show_verispex",
		adamant_execution_order = "show_execution_order",
	},
	["scripts/settings/buff/archetype_buff_templates/psyker_buff_templates"] = {
		psyker_marked_enemies_passive = "show_disrupt_destiny",
	},
	["scripts/settings/buff/archetype_buff_templates/broker_buff_templates"] = {
		broker_focus_stance = "show_desperado",
		broker_focus_stance_improved = "show_desperado",
	},
	["scripts/settings/buff/archetype_buff_templates/cryptic_buff_templates"] = {
		cryptic_specials_marking = "show_target_prioritization",
	},
}

local _hidden_source = {}
local _suppressed_by_source = {}
for i = 1, #GAME_HIGHLIGHT_SETTINGS do
	_suppressed_by_source[GAME_HIGHLIGHT_SETTINGS[i]] = setmetatable({}, { __mode = "k" })
end

local _enabled_outline = {}
local _only_targeting_me = false
local _max_dist_sq = nil
local _enable_aimed = false
local _aimed_ignore_distance = false

local function refresh_settings()
	for category, setting_id in pairs(CATEGORY_SETTINGS) do
		_enabled_outline[category] = mod:get(setting_id) and ("mod_outline_" .. category) or nil
	end
	_only_targeting_me = mod:get("only_targeting_me")
	local max_distance = mod:get("max_distance")
	if max_distance == nil then
		max_distance = 30
	end
	_max_dist_sq = max_distance > 0 and (max_distance * max_distance) or nil
	_enable_aimed = mod:get("outline_aimed")
	_aimed_ignore_distance = mod:get("aimed_ignore_distance_limit")
	for i = 1, #GAME_HIGHLIGHT_SETTINGS do
		local setting_id = GAME_HIGHLIGHT_SETTINGS[i]
		_hidden_source[setting_id] = not mod:get(setting_id)
	end
end

refresh_settings()

local _outline_source = nil

local function _clear_suppressed()
	for _, suppressed in pairs(_suppressed_by_source) do
		table.clear(suppressed)
	end
end

mod:hook("OutlineSystem", "add_outline", function(func, self, unit, outline_name)
	local source = OUTLINE_NAME_SOURCES[outline_name] or _outline_source
	if source and _hidden_source[source] then
		local suppressed = _suppressed_by_source[source]
		suppressed[unit] = (suppressed[unit] or 0) + 1
		return
	end
	return func(self, unit, outline_name)
end)

mod:hook("OutlineSystem", "remove_outline", function(func, self, unit, outline_name)
	local source = OUTLINE_NAME_SOURCES[outline_name] or _outline_source
	local suppressed = source and _suppressed_by_source[source]
	local count = suppressed and suppressed[unit]
	if count then
		suppressed[unit] = count > 1 and count - 1 or nil
		return
	end
	return func(self, unit, outline_name)
end)

local function _restore_source(previous, ...)
	_outline_source = previous
	return ...
end

local function _run_tag_event(func, self, tag_instance, ...)
	local template = tag_instance:template()
	local previous = _outline_source
	_outline_source = template and TAG_SOURCES[template.name]
	return _restore_source(previous, func(self, tag_instance, ...))
end

mod:hook("OutlineSystem", "_event_smart_tag_created", _run_tag_event)
mod:hook("OutlineSystem", "_event_smart_tag_removed", _run_tag_event)

local function _run_rpc(func, self, channel_id, go_id, outline_id, ...)
	local previous = _outline_source
	_outline_source = RPC_SOURCES[NetworkLookup.outline_types[outline_id]]
	return _restore_source(previous, func(self, channel_id, go_id, outline_id, ...))
end

mod:hook("OutlineSystem", "rpc_add_outline_to_unit", _run_rpc)
mod:hook("OutlineSystem", "rpc_remove_outline_from_unit", _run_rpc)

local BUFF_SOURCE_METHODS = { "start_func", "update_func", "refresh_func", "stop_func", "proc_func" }

local function _hook_buff_source(owner, method, source)
	if type(owner[method]) ~= "function" then
		return
	end
	mod:hook(owner, method, function(func, ...)
		local previous = _outline_source
		_outline_source = source
		return _restore_source(previous, func(...))
	end)
end

for path, sources in pairs(BUFF_SOURCES) do
	mod:hook_require(path, function(templates)
		for template_name, source in pairs(sources) do
			local template = templates[template_name]
			if template then
				for i = 1, #BUFF_SOURCE_METHODS do
					_hook_buff_source(template, BUFF_SOURCE_METHODS[i], source)
				end
				local specific_proc_func = template.specific_proc_func
				if specific_proc_func then
					for event_name in pairs(specific_proc_func) do
						_hook_buff_source(specific_proc_func, event_name, source)
					end
				end
			end
		end
	end)
end

local _refresh_outlines = false
local _aimed_unit = nil

mod.on_setting_changed = function(setting_id)
	refresh_settings()
	update_outline_settings()
	_refresh_outlines = true
end

mod.on_disabled = function(initial_call)
	_clear_all_mod_outlines()
	_clear_suppressed()
	_aimed_unit = nil
end

mod.on_enabled = function(initial_call)
	refresh_settings()
	_clear_suppressed()
	update_outline_settings()
	_refresh_outlines = true
end

mod.on_unload = function(exit_game)
	_clear_all_mod_outlines()
end

local function _resolve_target_from_game_object(enemy_unit, game_session, unit_spawner)
	local ok_go_id, game_object_id = pcall(unit_spawner.game_object_id, unit_spawner, enemy_unit)
	if not ok_go_id or not game_object_id then
		return nil
	end

	local ok_has_field, has_field =
		pcall(GameSession.has_game_object_field, game_session, game_object_id, "target_unit_id")
	if not ok_has_field or has_field ~= true then
		return nil
	end

	local ok_target_id, target_unit_id =
		pcall(GameSession.game_object_field, game_session, game_object_id, "target_unit_id")
	if not ok_target_id or not target_unit_id or target_unit_id == NetworkConstants.invalid_game_object_id then
		return nil
	end

	local ok_unit, target_unit = pcall(unit_spawner.unit, unit_spawner, target_unit_id)
	if ok_unit and target_unit and HEALTH_ALIVE[target_unit] and Unit.alive(target_unit) then
		return target_unit
	end
	return nil
end

local function _resolve_target_from_perception(enemy_unit, perception_map)
	if not perception_map then
		return nil
	end
	local ext = perception_map[enemy_unit]
	if not ext then
		return nil
	end
	local perception_component = ext._perception_component
	local target_unit = perception_component and perception_component.target_unit
	if target_unit and HEALTH_ALIVE[target_unit] and Unit.alive(target_unit) then
		return target_unit
	end
	return nil
end

local function _get_enemy_category(unit)
	local unit_data_ext = ScriptUnit.has_extension(unit, "unit_data_system")
		and ScriptUnit.extension(unit, "unit_data_system")
	if not unit_data_ext then
		return nil
	end
	local breed = unit_data_ext:breed()
	if not breed or not breed.tags then
		return nil
	end

	if breed.tags.captain or breed.tags.cultist_captain then
		return "human_boss"
	elseif breed.tags.monster then
		return "monster"
	elseif breed.tags.disabler then
		return "disabler"
	elseif breed.tags.sniper then
		return "sniper"
	elseif breed.tags.special then
		if breed.tags.bomber then
			return "poxburster"
		elseif breed.ranged or breed.tags.scrambler or breed.name:find("grenadier") or breed.name:find("flamer") then
			return "ranged_special"
		else
			return "poxburster"
		end
	elseif breed.tags.elite then
		if breed.name == "chaos_ogryn_executor" or breed.name == "renegade_executor" then
			return "crushers_maulers"
		elseif breed.ranged then
			return "ranged_elite"
		else
			return "melee_elite"
		end
	elseif
		breed.name == "cultist_assault"
		or breed.name == "renegade_assault"
		or breed.name == "renegade_rifleman"
		or breed.ranged
	then
		return "shooters"
	else
		return "chaff"
	end
end

local SCAN_INTERVAL = 0.25
local MAX_SCANS_PER_FRAME = 32
local OFFSCREEN_CHECK_INTERVAL = 1

local _unit_category_cache = setmetatable({}, { __mode = "k" })

local _scan_index = 0
local _scan_budget = 0
local _clock = 0
local _offscreen_next_check = setmetatable({}, { __mode = "k" })

local function _in_range(player_pos, unit)
	if not _max_dist_sq or not player_pos then
		return true
	end
	local enemy_pos = Unit.local_position(unit, 1)
	return enemy_pos ~= nil and Vector3.distance_squared(player_pos, enemy_pos) <= _max_dist_sq
end

local AIM_RAY_MAX_DISTANCE = 200
local AIM_INTERVAL = 0.1
local _aim_timer = 0

local function _enemy_under_crosshair(physics_world, first_person, player_unit, side_by_unit, enemy_lookup)
	if not physics_world or not first_person then
		return nil
	end

	local ray_length = AIM_RAY_MAX_DISTANCE
	if not _aimed_ignore_distance and _max_dist_sq then
		ray_length = math.sqrt(_max_dist_sq) + 2
	end

	local hit, _, _, _, actor = PhysicsWorld.raycast(
		physics_world,
		first_person.position,
		Quaternion.forward(first_person.rotation),
		ray_length,
		"closest",
		"types",
		"both",
		"collision_filter",
		"filter_player_character_shooting_raycast_no_player_no_afro"
	)
	local unit = hit and actor and Actor.unit(actor)
	if unit and unit ~= player_unit and side_by_unit[unit] and HEALTH_ALIVE[unit] and enemy_lookup[unit] then
		return unit
	end
	return nil
end

local function _update_aimed_outline(
	outline_system,
	physics_world,
	first_person,
	player_unit,
	player_pos,
	side_by_unit,
	enemy_lookup
)
	local target = nil
	if _enable_aimed then
		local unit = _enemy_under_crosshair(physics_world, first_person, player_unit, side_by_unit, enemy_lookup)
		if
			unit
			and Unit.alive(unit)
			and outline_system._unit_extension_data[unit] ~= nil
			and (_aimed_ignore_distance or _in_range(player_pos, unit))
		then
			target = unit
		end
	end

	local previous = _aimed_unit
	if
		previous
		and previous ~= target
		and outline_system._unit_extension_data[previous] ~= nil
		and outline_system:has_outline(previous, "mod_outline_aimed")
	then
		outline_system:remove_outline(previous, "mod_outline_aimed")
	end
	if target and not outline_system:has_outline(target, "mod_outline_aimed") then
		outline_system:add_outline(target, "mod_outline_aimed")
	end
	_aimed_unit = target
end

local function _targeting_context(extension_manager)
	local unit_spawner = Managers.state.unit_spawner
	local game_session, perception_map = nil, nil
	local game_session_manager = Managers.state.game_session
	if game_session_manager and type(game_session_manager.game_session) == "function" then
		local ok, session = pcall(game_session_manager.game_session, game_session_manager)
		game_session = ok and session or nil
	end
	local perception_system = extension_manager:system("perception_system")
	if perception_system and type(perception_system.unit_to_extension_map) == "function" then
		local ok, map = pcall(perception_system.unit_to_extension_map, perception_system)
		perception_map = ok and map or nil
	end
	return unit_spawner, game_session, perception_map
end

local function _is_targeting_player(unit, player_unit, unit_spawner, game_session, perception_map)
	local target_unit = nil
	if game_session and unit_spawner then
		target_unit = _resolve_target_from_game_object(unit, game_session, unit_spawner)
	end
	if not target_unit then
		target_unit = _resolve_target_from_perception(unit, perception_map)
	end
	return target_unit == player_unit
end

mod.update = function(dt)
	if not mod:is_enabled() then
		return
	end

	local extension_manager = Managers.state and Managers.state.extension
	if not extension_manager then
		return
	end

	local outline_system = extension_manager:system("outline_system")
	local side_system = extension_manager:system("side_system")
	if not outline_system or not side_system then
		return
	end

	local player = Managers.player and Managers.player:local_player_safe(1)
	local player_unit = player and player.player_unit
	if not player_unit then
		return
	end

	local side_by_unit = side_system.side_by_unit
	local player_side = side_by_unit[player_unit]
	if not player_side then
		return
	end

	local enemy_units = player_side:relation_units("enemy")
	local enemy_lookup = player_side.enemy_units_lookup
	local player_pos = Unit.local_position(player_unit, 1)

	local unit_data_extension = ScriptUnit.has_extension(player_unit, "unit_data_system")
	local first_person = unit_data_extension and unit_data_extension:read_component("first_person")
	local eye_pos = first_person and first_person.position or player_pos + Vector3(0, 0, 1.6)
	local world = Managers.world:world("level_world")
	local physics_world = world and World.physics_world(world)
	local camera_manager = Managers.state.camera
	local camera_world = camera_manager and camera_manager._world
	local viewports = camera_world and player.viewport_name and World.get_data(camera_world, "viewports")
	local viewport = viewports and viewports[player.viewport_name]
	local camera = viewport and Viewport.get_data(viewport, "camera")

	local count = enemy_units and #enemy_units or 0
	_clock = _clock + dt

	if _refresh_outlines then
		_refresh_outlines = false
		_aimed_unit = nil
		_clear_all_mod_outlines()
		_scan_index = 0
		_scan_budget = count
	else
		_scan_budget = math.min(_scan_budget + count * dt / SCAN_INTERVAL, count)
	end

	local to_scan = math.min(math.floor(_scan_budget), MAX_SCANS_PER_FRAME)
	_scan_budget = _scan_budget - to_scan

	if to_scan > 0 then
		local unit_spawner, game_session, perception_map
		if _only_targeting_me then
			unit_spawner, game_session, perception_map = _targeting_context(extension_manager)
		end

		local unit_extension_data = outline_system._unit_extension_data
		for _ = 1, to_scan do
			_scan_index = _scan_index + 1
			if _scan_index > count then
				_scan_index = 1
			end

			local unit = enemy_units[_scan_index]
			if unit and HEALTH_ALIVE[unit] and Unit.alive(unit) and unit_extension_data[unit] ~= nil then
				local category = _unit_category_cache[unit]
				if category == nil then
					category = _get_enemy_category(unit) or false
					_unit_category_cache[unit] = category
				end

				local outline_name = category and _enabled_outline[category]
				local on_screen = outline_name and _is_on_screen(camera, unit)
				if on_screen then
					_offscreen_next_check[unit] = nil
				end
				if outline_name and (on_screen or _clock >= (_offscreen_next_check[unit] or 0)) then
					if not on_screen then
						_offscreen_next_check[unit] = _clock + OFFSCREEN_CHECK_INTERVAL
					end

					local should_outline = _in_range(player_pos, unit)
						and _has_line_of_sight(physics_world, eye_pos, unit)
						and (
							not _only_targeting_me
							or _is_targeting_player(unit, player_unit, unit_spawner, game_session, perception_map)
						)

					if should_outline then
						if not outline_system:has_outline(unit, outline_name) then
							outline_system:add_outline(unit, outline_name)
						end
					elseif outline_system:has_outline(unit, outline_name) then
						outline_system:remove_outline(unit, outline_name)
					end
				end
			end
		end
	end

	_aim_timer = _aim_timer + dt
	if _aim_timer >= AIM_INTERVAL then
		_aim_timer = 0
		_update_aimed_outline(
			outline_system,
			physics_world,
			first_person,
			player_unit,
			player_pos,
			side_by_unit,
			enemy_lookup
		)
	end
end
