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


-- Pejy fandraisana voaravaka amin'ny endrika studio.
minetest.register_on_joinplayer(function(player)
	local name = player:get_player_name()
	local fs = "formspec_version[4]size[12,8]"
		.. "bgcolor[#101A16;true]"
		.. "box[0.25,0.25;11.5,7.5;#182820]"
		.. "box[0.4,0.4;11.2,1.45;#243D2D]"
		.. "style_type[label;font=bold;textcolor=#F4D98B]"
		.. "label[4.35,0.72;ALJA BOT STUDIO]"
		.. "style_type[label;font=normal;textcolor=#FFFFFF]"
		.. "label[3.05,1.28;MANOLORANA NY NINOHCRAFT MADAGASIKARA]"
		.. "box[0.8,2.15;10.4,0.04;#C69B4B]"
		.. "style_type[label;textcolor=#F4D98B]"
		.. "label[1.15,2.65;TONGASOA ETO MADAGASIKARA]"
		.. "style_type[label;textcolor=#E6EEE8]"
		.. "label[1.15,3.25;Mikaroka tanimbary, vohitra, ala sy tendrombohitra.]"
		.. "label[1.15,3.75;Manangana trano gasy ary fantaro ny zava-boahary Malagasy.]"
		.. "box[1.15,4.55;9.7,0.85;#243D2D]"
		.. "label[1.45,4.82;Lalao • Famoronana • Fikarohana]"
		.. "style_type[button;bgcolor=#B98B3E;textcolor=#101A16;border=false]"
		.. "button[3.65,6.05;4.7,0.85;hanomboka;HANOMBOKA NY LALAO]"
		.. "style_type[button]"
		.. "style_type[label;textcolor=#AFC2B4]"
		.. "label[4.25,7.25;NINOHCRAFT  |  VITA AMIN'NY ALJA BOT STUDIO]"
	minetest.show_formspec(name, "ninohcraft:welcome", fs)
end)

minetest.register_on_player_receive_fields(function(player, formname, fields)
	if formname == "ninohcraft:welcome" and fields.hanomboka then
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
