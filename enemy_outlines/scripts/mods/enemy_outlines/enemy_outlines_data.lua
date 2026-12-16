local mod = get_mod("enemy_outlines")

return {
	name = mod:localize("mod_name"),
	description = mod:localize("mod_description"),
	is_togglable = true,
	options = {
		widgets = {
			{
				setting_id = "group_general",
				type = "group",
				tab = mod:localize("tab_general"),
				sub_widgets = {
					{
						setting_id = "only_targeting_me",
						type = "checkbox",
						default_value = false,
						title = "title_only_targeting_me",
						tooltip = "desc_only_targeting_me",
					},
					{
						setting_id = "max_distance",
						type = "numeric",
						default_value = 30,
						range = { 0, 50 },
						decimals_number = 0,
						step_size_value = 1,
						title = "title_max_distance",
						tooltip = "desc_max_distance",
					},
				},
			},
			{
				setting_id = "group_aimed",
				tab = mod:localize("tab_general"),
				type = "group",
				sub_widgets = {
					{
						setting_id = "outline_aimed",
						type = "checkbox",
						default_value = true,
						title = "title_outline_aimed",
					},
					{
						setting_id = "aimed_ignore_distance_limit",
						type = "checkbox",
						default_value = true,
						title = "title_aimed_ignore_distance_limit",
						tooltip = "desc_aimed_ignore_distance_limit",
					},
					{
						setting_id = "aimed_color",
						type = "color",
						has_alpha = true,
						default_value = { 255, 255, 255, 255 },
						title = "title_color",
					},
				},
			},
			{
				setting_id = "group_human_bosses",
				tab = mod:localize("tab_enemy_colors"),
				type = "group",
				sub_widgets = {
					{
						setting_id = "outline_human_bosses",
						type = "checkbox",
						default_value = true,
						title = "title_outline_human_bosses",
					},
					{
						setting_id = "human_boss_color",
						type = "color",
						has_alpha = true,
						default_value = { 255, 255, 50, 100 },
						title = "title_color",
					},
				},
			},
			{
				setting_id = "group_monsters",
				tab = mod:localize("tab_enemy_colors"),
				type = "group",
				sub_widgets = {
					{
						setting_id = "outline_monsters",
						type = "checkbox",
						default_value = true,
						title = "title_outline_monsters",
					},
					{
						setting_id = "monster_color",
						type = "color",
						has_alpha = true,
						default_value = { 255, 255, 0, 0 },
						title = "title_color",
					},
				},
			},
			{
				setting_id = "group_disablers",
				tab = mod:localize("tab_enemy_colors"),
				type = "group",
				sub_widgets = {
					{
						setting_id = "outline_disablers",
						type = "checkbox",
						default_value = true,
						title = "title_outline_disablers",
					},
					{
						setting_id = "disabler_color",
						type = "color",
						has_alpha = true,
						default_value = { 255, 0, 255, 0 },
						title = "title_color",
					},
				},
			},
			{
				setting_id = "group_ranged_specials",
				tab = mod:localize("tab_enemy_colors"),
				type = "group",
				sub_widgets = {
					{
						setting_id = "outline_ranged_specials",
						type = "checkbox",
						default_value = true,
						title = "title_outline_ranged_specials",
					},
					{
						setting_id = "ranged_special_color",
						type = "color",
						has_alpha = true,
						default_value = { 255, 0, 255, 255 },
						title = "title_color",
					},
				},
			},
			{
				setting_id = "group_snipers",
				tab = mod:localize("tab_enemy_colors"),
				type = "group",
				sub_widgets = {
					{
						setting_id = "outline_snipers",
						type = "checkbox",
						default_value = true,
						title = "title_outline_snipers",
					},
					{
						setting_id = "sniper_color",
						type = "color",
						has_alpha = true,
						default_value = { 255, 255, 0, 255 },
						title = "title_color",
					},
				},
			},
			{
				setting_id = "group_poxbursters",
				tab = mod:localize("tab_enemy_colors"),
				type = "group",
				sub_widgets = {
					{
						setting_id = "outline_poxbursters",
						type = "checkbox",
						default_value = true,
						title = "title_outline_poxbursters",
					},
					{
						setting_id = "poxburster_color",
						type = "color",
						has_alpha = true,
						default_value = { 255, 255, 255, 0 },
						title = "title_color",
					},
				},
			},
			{
				setting_id = "group_ranged_elites",
				tab = mod:localize("tab_enemy_colors"),
				type = "group",
				sub_widgets = {
					{
						setting_id = "outline_ranged_elites",
						type = "checkbox",
						default_value = true,
						title = "title_outline_ranged_elites",
					},
					{
						setting_id = "ranged_elite_color",
						type = "color",
						has_alpha = true,
						default_value = { 255, 0, 0, 255 },
						title = "title_color",
					},
				},
			},
			{
				setting_id = "group_melee_elites",
				tab = mod:localize("tab_enemy_colors"),
				type = "group",
				sub_widgets = {
					{
						setting_id = "outline_melee_elites",
						type = "checkbox",
						default_value = true,
						title = "title_outline_melee_elites",
					},
					{
						setting_id = "melee_elite_color",
						type = "color",
						has_alpha = true,
						default_value = { 255, 81, 53, 146 },
						title = "title_color",
					},
				},
			},
			{
				setting_id = "group_crushers_maulers",
				tab = mod:localize("tab_enemy_colors"),
				type = "group",
				sub_widgets = {
					{
						setting_id = "outline_crushers_maulers",
						type = "checkbox",
						default_value = true,
						title = "title_outline_crushers_maulers",
					},
					{
						setting_id = "crushers_maulers_color",
						type = "color",
						has_alpha = true,
						default_value = { 255, 255, 80, 0 },
						title = "title_color",
					},
				},
			},
			{
				setting_id = "group_shooters",
				tab = mod:localize("tab_enemy_colors"),
				type = "group",
				sub_widgets = {
					{
						setting_id = "outline_shooters",
						type = "checkbox",
						default_value = false,
						title = "title_outline_shooters",
					},
					{
						setting_id = "shooters_color",
						type = "color",
						has_alpha = true,
						default_value = { 255, 245, 245, 135 },
						title = "title_color",
					},
				},
			},
			{
				setting_id = "group_chaff",
				tab = mod:localize("tab_enemy_colors"),
				type = "group",
				sub_widgets = {
					{
						setting_id = "outline_chaff",
						type = "checkbox",
						default_value = false,
						title = "title_outline_chaff",
					},
					{
						setting_id = "chaff_color",
						type = "color",
						has_alpha = true,
						default_value = { 255, 105, 55, 20 },
						title = "title_color",
					},
				},
			},
			{
				setting_id = "group_game_highlights",
				tab = mod:localize("tab_game_highlights"),
				type = "group",
				sub_widgets = {
					{
						setting_id = "show_pings",
						type = "checkbox",
						default_value = true,
						title = "title_show_pings",
					},
					{
						setting_id = "show_events",
						type = "checkbox",
						default_value = true,
						title = "title_show_events",
					},
					{
						setting_id = "show_remaining_enemies",
						type = "checkbox",
						default_value = true,
						title = "title_show_remaining_enemies",
					},
				},
			},
			{
				setting_id = "group_ability_highlights",
				tab = mod:localize("tab_game_highlights"),
				type = "group",
				sub_widgets = {
					{
						setting_id = "show_focus_target",
						type = "checkbox",
						default_value = true,
						title = "title_show_focus_target",
					},
					{
						setting_id = "show_executioners_stance",
						type = "checkbox",
						default_value = true,
						title = "title_show_executioners_stance",
					},
					{
						setting_id = "show_novitiate_taunt",
						type = "checkbox",
						default_value = true,
						title = "title_show_novitiate_taunt",
					},
					{
						setting_id = "show_disrupt_destiny",
						type = "checkbox",
						default_value = true,
						title = "title_show_disrupt_destiny",
					},
					{
						setting_id = "show_execution_order",
						type = "checkbox",
						default_value = true,
						title = "title_show_execution_order",
					},
					{
						setting_id = "show_verispex",
						type = "checkbox",
						default_value = true,
						title = "title_show_verispex",
					},
					{
						setting_id = "show_companion_orders",
						type = "checkbox",
						default_value = true,
						title = "title_show_companion_orders",
					},
					{
						setting_id = "show_desperado",
						type = "checkbox",
						default_value = true,
						title = "title_show_desperado",
					},
					{
						setting_id = "show_target_prioritization",
						type = "checkbox",
						default_value = true,
						title = "title_show_target_prioritization",
					},
				},
			},
		},
	},
}
