-- NinohCraft Madagasikara: starter content for Luanti.
-- Uses the engine's bundled fallback texture so the game is self-contained.
local tex = "unknown_node.png"
local textures = {
	tany = "unknown_node.png^[colorize:#80512F:150",
	ahitra = "unknown_node.png^[colorize:#3D9B45:170",
	vato = "unknown_node.png^[colorize:#858B8D:130",
	fasika = "unknown_node.png^[colorize:#D9BD82:170",
	hazo = "unknown_node.png^[colorize:#754321:170",
	ravina = "unknown_node.png^[colorize:#278A43:180",
	rano = "unknown_node.png^[colorize:#258DC2:190",
	tanimbary = "unknown_node.png^[colorize:#9DAE45:150",
	baobab = "unknown_node.png^[colorize:#79502F:170",
	zebu = "unknown_node.png^[colorize:#9B6840:170",
	taxi_brousse = "unknown_node.png^[colorize:#E2C64C:170",
}

local function node(name, description, groups, tiles)
	minetest.register_node("ninohcraft:" .. name, {
		description = description,
		tiles = tiles or {textures[name] or tex},
		groups = groups or {cracky = 3},
		sounds = nil,
	})
end

node("tany", "Tany Malagasy", {crumbly = 3, soil = 1})
node("ahitra", "Ahitra Maitso", {crumbly = 3, soil = 1, spreading_dirt_type = 1})
node("vato", "Vato", {cracky = 3, stone = 1})
node("fasika", "Fasika", {crumbly = 3, falling_node = 1})
node("hazo", "Hazo", {choppy = 2, flammable = 2, oddly_breakable_by_hand = 1})
node("ravina", "Ravina", {snappy = 3, leaves = 1, flammable = 2})
node("rano", "Rano", {liquid = 3, puts_out_fire = 1}, {tex})

minetest.register_node("ninohcraft:tanimbary", {
	description = "Tanimbary",
	tiles = {textures.tanimbary},
	groups = {crumbly = 3, soil = 1},
})

minetest.register_craftitem("ninohcraft:vary", {
	description = "Vary",
	inventory_image = tex,
})

minetest.register_craftitem("ninohcraft:voankazo", {
	description = "Voankazo",
	inventory_image = tex,
})

minetest.register_craft({
	output = "ninohcraft:tanimbary",
	recipe = {
		{"ninohcraft:tany", "ninohcraft:tany"},
		{"ninohcraft:tany", "ninohcraft:tany"},
	},
})

minetest.register_on_newplayer(function(player)
	player:set_pos({x = 0, y = 8, z = 0})
	minetest.chat_send_player(player:get_player_name(),
		" Tongasoa eto Madagasikara! Exploreo ny tanimbary sy ny vohitra.")
end)

minetest.register_on_joinplayer(function(player)
	player:hud_add({
		hud_elem_type = "text",
		position = {x = 0.5, y = 0.04},
		offset = {x = 0, y = 0},
		text = "ALJA BOT | NINOHCRAFT MADAGASIKARA",
		number = 0xF4D35E,
		scale = {x = 100, y = 20},
		alignment = {x = 0, y = 0},
	})
end)


-- Cinematique d'ouverture NINOHCRAFT : scenes animees avant le menu.
local intro_sessions = {}
local intro_counter = 0
local function show_intro_scene(player, scene, token)
	local name = player:get_player_name()
	local fs = "formspec_version[4]size[13,8.5]"
		.. "bgcolor[#050B16;true]"
		.. "box[0.15,0.15;12.7,8.2;#101D2B]"
		.. "box[0.15,0.15;12.7,0.42;#05080F]"
		.. "box[0.15,7.93;12.7,0.42;#05080F]"
		.. "style_type[label;font=bold;textcolor=#64C9FF]"
	if scene == 1 then
		fs = fs .. "box[0.55,0.85;11.9,5.95;#183B46]"
			.. "box[0.55,4.65;11.9,2.15;#28513B]"
			.. "box[0.55,5.7;11.9,1.1;#47704A]"
			.. "style_type[label;font=bold;textcolor=#EAF7FF]"
			.. "label[2.0,1.45;MADAGASIKARA]"
			.. "style_type[label;font=normal;textcolor=#D7E8F2]"
			.. "label[2.0,2.05;Nosy iray, tontolo iray, tantara maro...]"
			.. "label[2.0,6.2;NY NOSY MAITSO - NY DIA MANOMBOKA]"
	elseif scene == 2 then
		fs = fs .. "box[0.55,0.85;11.9,5.95;#243D2D]"
			.. "box[0.55,3.2;11.9,3.6;#78904B]"
			.. "box[0.55,4.25;11.9,0.45;#B2B86A]"
			.. "box[1.0,5.0;2.0,1.8;#8B603B]"
			.. "box[3.3,5.0;2.0,1.8;#8B603B]"
			.. "box[5.6,5.0;2.0,1.8;#8B603B]"
			.. "style_type[label;font=bold;textcolor=#F4E5B5]"
			.. "label[1.15,1.5;FIANARANA NY TANY]"
			.. "style_type[label;font=normal;textcolor=#FFFFFF]"
			.. "label[1.15,2.15;Tanimbary, vohitra ary tendrombohitra no miandry anao.]"
			.. "label[1.15,6.25;TANIMBARY - VOHITRA - ALA]"
	else
		fs = fs .. "box[0.55,0.85;11.9,5.95;#263C50]"
			.. "box[0.55,4.7;11.9,2.1;#344C3C]"
			.. "box[2.0,3.6;5.0,1.0;#D6B34F]"
			.. "box[2.45,3.15;1.1,0.65;#D6B34F]"
			.. "box[5.3,3.15;1.1,0.65;#D6B34F]"
			.. "style_type[label;font=bold;textcolor=#F4D99A]"
			.. "label[1.15,1.5;NY FIAINANA MALAGASY]"
			.. "style_type[label;font=normal;textcolor=#FFFFFF]"
			.. "label[1.15,2.15;Manorena, mikaroka ary mamorona ny tantaranao.]"
			.. "label[1.15,6.2;NY TANTARANAO NO MANOMBOKA ETO]"
	end
	fs = fs .. "style_type[label;font=bold;textcolor=#FFFFFF]"
		.. "label[4.8,0.35;NINOHCRAFT CINEMATIC INTRO]"
		.. "style_type[label;font=normal;textcolor=#B9CDE0]"
		.. "label[5.3,7.35;SEHO " .. tostring(scene) .. " / 3]"
		.. "style[skip;bgcolor=#D6AA55;textcolor=#101820;border=false]"
		.. "button[10.15,7.12;2.1,0.62;skip;HIALA]"
	minetest.show_formspec(name, "ninohcraft:intro", fs)
	if scene < 3 then
		minetest.after(3.2, function()
			local current = minetest.get_player_by_name(name)
			if current and intro_sessions[name] == token then show_intro_scene(current, scene + 1, token) end
		end)
	else
		minetest.after(3.2, function()
			local current = minetest.get_player_by_name(name)
			if current and intro_sessions[name] == token then intro_sessions[name] = nil; show_main_menu(current) end
		end)
	end
end

function show_main_menu(player)
	local name = player:get_player_name()
	local fs = "formspec_version[4]size[13,8.5]"
		.. "bgcolor[#0B1512;true]"
		.. "box[0.18,0.18;12.64,8.14;#14231C]"
		.. "box[0.35,0.35;12.3,1.55;#203A2B]"
		.. "box[0.62,0.62;1.05,1.05;#C99B4A]"
		.. "style_type[label;font=bold;textcolor=#17251B]"
		.. "label[0.91,0.92;AB]"
		.. "style_type[label;font=bold;textcolor=#F4D99A]"
		.. "label[2.0,0.65;ALJA BOT STUDIO]"
		.. "style_type[label;font=normal;textcolor=#DDE8DF]"
		.. "label[2.02,1.12;FAMORONANA LALAO - TRAIKEFA MALAGASY]"
		.. "box[0.65,2.18;11.7,0.035;#B98B45]"
		.. "box[0.65,2.55;11.7,3.15;#1D3026]"
		.. "style_type[label;font=bold;textcolor=#F4D99A]"
		.. "label[1.05,2.92;NINOHCRAFT]"
		.. "label[1.05,3.42;MADAGASIKARA]"
		.. "style_type[label;font=normal;textcolor=#F2F5F1]"
		.. "label[1.08,4.12;Tongasoa eto amin'ny tontolo malagasy iray feno zava-baovao.]"
		.. "label[1.08,4.58;Mikaroka vohitra, tanimbary, ala sy tendrombohitra.]"
		.. "label[1.08,5.02;Manangana trano gasy ary fantaro ny kolontsaina Malagasy.]"
		.. "box[0.65,5.95;3.72,0.88;#263F30]"
		.. "box[4.63,5.95;3.72,0.88;#263F30]"
		.. "box[8.61,5.95;3.74,0.88;#263F30]"
		.. "style_type[label;font=bold;textcolor=#EACB83]"
		.. "label[1.05,6.12;FIKAROHANA]"
		.. "label[5.02,6.12;FAMORONANA]"
		.. "label[9.02,6.12;FIRAISANA]"
		.. "style_type[label;font=normal;textcolor=#DDE8DF]"
		.. "label[1.05,6.48;Mahita toerana]"
		.. "label[5.02,6.48;Manorina tontolo]"
		.. "label[9.02,6.48;Kolontsaina]"
		.. "style[hanomboka;bgcolor=#D5AA59;textcolor=#14231C;border=false]"
		.. "button[4.0,7.08;5.0,0.82;hanomboka;HANOMBOKA NY LALAO]"
		.. "style_type[label;font=normal;textcolor=#AFC2B4]"
		.. "label[3.55,8.03;NINOHCRAFT  |  VITA AMIN'NY ALJA BOT STUDIO]"
	minetest.show_formspec(name, "ninohcraft:welcome", fs)
end

minetest.register_on_joinplayer(function(player)
	intro_counter = intro_counter + 1
	local token = intro_counter
	intro_sessions[player:get_player_name()] = token
	minetest.after(0.8, function()
		local current = minetest.get_player_by_name(player:get_player_name())
		if current and intro_sessions[player:get_player_name()] == token then show_intro_scene(current, 1, token) end
	end)
end)

minetest.register_on_player_receive_fields(function(player, formname, fields)
	if formname == "ninohcraft:intro" and fields.skip then
		intro_sessions[player:get_player_name()] = nil
		show_main_menu(player)
		return true
	elseif formname == "ninohcraft:welcome" and fields.hanomboka then
		minetest.close_formspec(player:get_player_name(), formname)
		minetest.chat_send_player(player:get_player_name(), "Mirary lalao mahafinaritra! Tongasoa eto Madagasikara.")
		return true
	end
end)

-- Malagasy landmarks and vehicles: low-poly OBJ meshes bundled with this game.
local function mesh_node(name, description, model, groups)
	minetest.register_node("ninohcraft:" .. name, {
		description = description,
		drawtype = "mesh",
		mesh = "models/" .. model .. ".obj",
		tiles = {textures[name] or tex},
		paramtype = "light",
		paramtype2 = "facedir",
		groups = groups or {cracky = 2},
		selection_box = {type = "fixed", fixed = {-0.5, -0.5, -0.5, 0.5, 0.5, 0.5}},
		collision_box = {type = "fixed", fixed = {-0.5, -0.5, -0.5, 0.5, 0.5, 0.5}},
	})
end

mesh_node("trano_gasy", "Trano Gasy", "trano_gasy", {choppy = 2, flammable = 2})
mesh_node("ravinala", "Ravinala", "ravinala", {snappy = 2, flammable = 2})
mesh_node("baobab", "Baobab", "baobab", {choppy = 2, flammable = 2})
mesh_node("zebu", "Omby Zebu", "zebu", {snappy = 2})
mesh_node("taxi_brousse", "Taxi-brousse Malagasy", "taxi_brousse", {cracky = 2})

minetest.register_craft({
	output = "ninohcraft:trano_gasy",
	recipe = {{"ninohcraft:hazo", "ninohcraft:hazo", "ninohcraft:hazo"},
	          {"ninohcraft:hazo", "", "ninohcraft:hazo"},
	          {"ninohcraft:hazo", "ninohcraft:hazo", "ninohcraft:hazo"}},
})

-- Simple Malagasy landscape: rolling highlands, a broad rice-plain and scattered trees.
minetest.register_on_generated(function(minp, maxp, seed)
	if maxp.y < -8 or minp.y > 40 then return end
	local vm, emin, emax = minetest.get_mapgen_object("voxelmanip")
	if not vm then return end
	local area = VoxelArea:new({MinEdge = emin, MaxEdge = emax})
	local data = vm:get_data()
	local c_tany = minetest.get_content_id("ninohcraft:tany")
	local c_ahitra = minetest.get_content_id("ninohcraft:ahitra")
	local c_vato = minetest.get_content_id("ninohcraft:vato")
	local c_rano = minetest.get_content_id("ninohcraft:rano")
	local c_hazo = minetest.get_content_id("ninohcraft:hazo")
	local c_ravina = minetest.get_content_id("ninohcraft:ravina")
	local water_level = 2
	for z = minp.z, maxp.z do
		for x = minp.x, maxp.x do
			local hill = math.floor(5 * math.sin(x / 34) + 4 * math.cos(z / 29))
			local height = 5 + hill
			local rice_plain = math.abs(math.sin(x / 80) * math.cos(z / 70)) < 0.22
			if rice_plain then height = 3 end
			for y = minp.y, math.min(maxp.y, height) do
				local vi = area:index(x, y, z)
				if y == height then
					data[vi] = rice_plain and c_tany or c_ahitra
				elseif y < height - 4 then
					data[vi] = c_vato
				else
					data[vi] = c_tany
				end
			end
			if height < water_level then
				for y = height + 1, math.min(maxp.y, water_level) do
					data[area:index(x, y, z)] = c_rano
				end
			end
			-- Small tree clusters, kept away from the central spawn area.
			if math.abs(x) + math.abs(z) > 18 and math.abs(x * 13 + z * 7) % 97 == 0 and height > water_level then
				for y = height + 1, height + 4 do
					if area:contains(x, y, z) then data[area:index(x, y, z)] = c_hazo end
				end
				for dz = -2, 2 do
					for dx = -2, 2 do
						for dy = 3, 5 do
							local tx, ty, tz = x + dx, height + dy, z + dz
							if area:contains(tx, ty, tz) and math.abs(dx) + math.abs(dz) < 4 then
								data[area:index(tx, ty, tz)] = c_ravina
							end
						end
					end
				end
			end
		end
	end
	vm:set_data(data)
	vm:write_to_map()
end)
