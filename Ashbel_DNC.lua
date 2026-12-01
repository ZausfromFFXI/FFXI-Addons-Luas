---------------------------------------------------------------------------------------------------
-- Author: Ashbel of Quetz
---------------------------------------------------------------------------------------------------

---------------------------------------------------------------------------------------------------
-- Initialization
---------------------------------------------------------------------------------------------------

function get_sets()
    mote_include_version = 2
    include('Mote-Include.lua')
end

---------------------------------------------------------------------------------------------------
-- Setup
---------------------------------------------------------------------------------------------------

function job_setup()
		no_swap_gear = S{"Warp Ring", "Dim. Ring (Dem)", "Dim. Ring (Holla)", "Dim. Ring (Mea)",}
		lockstyleset = 19
end

function user_setup()

    send_command('unbind f9')
    send_command('unbind f10')
	state.WeaponSet = M{'Mpu','Twashtar','Aeneas','Tauret'}
    state.WSMode = M{'MidBuff','ATTCap'}
    send_command('bind f9 gs c cycle WeaponSet')
    send_command('bind f10 gs c cycle WSMode')
	select_default_macro_book()
	set_lockstyle()

end

---------------------------------------------------------------------------------------------------
-- Cleanup
---------------------------------------------------------------------------------------------------

function user_unload()

    send_command('unbind f9')
    send_command('unbind f10')

end

---------------------------------------------------------------------------------------------------
-- Reusable Gear
---------------------------------------------------------------------------------------------------

gear = {}

-- gear.TP_Cape = {} name="Senuna's Mantle",-- augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Store TP"+10','Damage taken-5%'} -- }
-- gear.DA_TP_Cape={}
-- gear.STRWSD_Cape = {} -- name="Senuna's Mantle",-- augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','Weapon skill damage +10%','Damage taken-5%'}-- }
-- gear.Crit_Cape = {}-- name="Senuna's Mantle",-- augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','Crit.hit rate+10','Damage taken-5%'}-- }
-- gear.INT_Cape = {}
-- gear.FC_Cape ={}
   gear.DEX_WSD_Cape = { name="Senuna's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','Weapon skill damage +10%','Damage taken-5%',}}
   
---------------------------------------------------------------------------------------------------
-- Weapon Sets
---------------------------------------------------------------------------------------------------

function init_gear_sets()

    sets.weapons = {}

    sets.weapons.Mpu = {
        main="Mpu Gandring",
        sub="Fusetto +3",
    }

    sets.weapons.Twashtar = {
        main="Twashtar",
        sub="Fusetto +3",
    }

    sets.weapons.Aeneas = {
        main="Aeneas",
        sub="Fusetto +3",
    }

    sets.weapons.Tauret = {
        main="Tauret",
        sub="Gleti's Knife",
    }

---------------------------------------------------------------------------------------------------
-- Idle
---------------------------------------------------------------------------------------------------

    sets.idle = {
	ammo="Yamarang",
    head="Null Masque",
    body="Adamantite Armor",
    hands="Turms Mittens +1",
    legs="Horos Tights +3",
    feet="Turms Leggings +1",
    neck="Warder's Charm +1",
    waist="Plat. Mog. Belt",
    left_ear="Infused Earring",
    right_ear="Odnowa Earring +1",
    left_ring="Shneddick Ring",
    right_ring="Murky Ring",
    back="Null Shawl",
        -- idle gear
    }

---------------------------------------------------------------------------------------------------
-- Engaged
---------------------------------------------------------------------------------------------------

    sets.engaged = { --STP/DT/Haste 69/46/
			ammo="Coiste Bodhar",
			head="Maculele Tiara +3", 
			body="Malignance Tabard", --9
			hands="Malignance Gloves", --5
			legs="Malignance Tights",  --7
			feet="Macu. Toe Sh. +3", --10
			neck={ name="Etoile Gorget +2", augments={'Path: A',}},
			waist="Sweordfaetels +1",
			left_ear="Alabaster Earring", --5
			right_ear="Sherida Earring",
			left_ring="Chirich Ring +1",
			right_ring="Chirich Ring +1",
			back={ name="Senuna's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','Weapon skill damage +10%','Damage taken-5%',}}, --10
        -- tp gear
    }

---------------------------------------------------------------------------------------------------
-- Waltz
---------------------------------------------------------------------------------------------------

    sets.precast.Waltz = { --Waltz potency 50%/ Waltz Received Potency 19%
	ammo="Staunch Tathlum +1",
    head="Horos Tiara +3",
    body="Maxixi Casaque +4",
    hands="Macu. Bangles +2",
    legs="Nyame Flanchard",
    feet="Maxixi Toe Shoes +4",
    neck={ name="Etoile Gorget +2", augments={'Path: A',}},
    waist="Plat. Mog. Belt",
    left_ear="Alabaster Earring",
    right_ear="Odnowa Earring +1",
    left_ring="Murky Ring",
    right_ring="Defending Ring",
    back={ name="Toetapper Mantle", augments={'"Store TP"+1','"Dual Wield"+2','"Rev. Flourish"+10','Weapon skill damage +1%',}},
		}	-- potency gear

    sets.precast.WaltzSelf = set_combine(sets.precast.Waltz,{
			head="Mummu Bonnet +2",
			body="Maxixi Casaque +3",
		})-- self healing pieces


---------------------------------------------------------------------------------------------------
-- Job Abilities
---------------------------------------------------------------------------------------------------
sets.precast.JA = {}
sets.precast.Flourish1 = {}
sets.precast.Flourish2 = {}
sets.precast.Flourish3 = {}

sets.precast.JA['Trance'] = {head="Horos Tiara +3"}
sets.precast.JA['No Foot Rise'] = {body="Horos Casaque +3"}
sets.precast.Step = {head="Maxixi Tiara +4", hands="Maxixi Bangles +4", feet="Horos T. Shoes +3",}
-- sets.precast.Waltz = {body="Maxixi Casaque +3"}
sets.precast.Samba = {head="Maxixi Tiara +4"}
sets.precast.Jig = {legs="Horos Tights +3", feet="Maxixi Toe Shoes +3"}
sets.precast.Flourish1['Violent Flourish'] = {}
sets.precast.Flourish1['Animated Flourish'] = {}
sets.precast.Flourish2['Reverse Flourish'] = {hands="Macu. Bangles +3", back="toetapper mantle"}
sets.precast.Flourish3['Climactic Flourish'] = {head="Maculele Tiara +3"}
---------------------------------------------------------------------------------------------------
-- Base WS
---------------------------------------------------------------------------------------------------

    sets.precast.WS = {
        neck="Fotia Gorget",
        waist="Fotia Belt",
    }

---------------------------------------------------------------------------------------------------
-- Rudra's
---------------------------------------------------------------------------------------------------

    sets.precast.WS['Rudra\'s Storm'] = {
    ammo="Coiste Bodhar",
    head="Maculele Tiara +3",
    neck="Etoile Gorget +2",
    ear1="Moonshade Earring",
    ear2="Sherida Earring",
    body="Nyame Mail",
    hands="Nyame Gauntlets",
    ring1="Ilabrat Ring",
    ring2="Regal Ring",
    back={name="Senuna's Mantle"},
    waist="Kentarch Belt +1",
    legs="Nyame Flanchard",
    feet="Nyame Sollerets",
	back=gear.DEX_WSD_Cape
        -- MidBuff
    }

   sets.precast.WS['Rudra\'s Storm'].ATTCap = set_combine(sets.precast.WS['Rudra\'s Storm'],{
    ammo="Crepuscular Pebble",
    ear2="Macu. Earring +1",
    body="Gleti's Cuirass",
    ring1="Epaminondas's Ring",
}) -- ATTCap

---------------------------------------------------------------------------------------------------
-- Evisceration
---------------------------------------------------------------------------------------------------

    sets.precast.WS['Evisceration'] = {
		ammo="Charis Feather",
		head="Blistering Sallet +1",
		neck="Etoile Gorget +2",
		body="Gleti's Cuirass",
		hands="Gleti's Gauntlets",
		legs="Gleti's Breeches",
		feet="Gleti's Boots",
		ear1="Odr Earring",
		ear2="Macu. Earring +1",
		ring1="Gere Ring",
		ring2="Regal Ring",
		waist="Fotia Belt",
		back=gear.DEX_WSD_Cape --DEX, Crit Rate
		}  --MidBuff

    sets.precast.WS['Evisceration'].ATTCap = set_combine(sets.precast.WS['Evisceration'],{
		ammo="Charis Feather",
		head="Blistering Sallet +1",
		neck="Etoile Gorget +2",
		body="Gleti's Cuirass",
		hands="Gleti's Gauntlets",
		legs="Gleti's Breeches",
		feet="Gleti's Boots",
		ear1="Odr Earring",
		ear2="Macu. Earring +1",
		ring1="Gere Ring",
		ring2="Regal Ring",
		waist="Fotia Belt",
		back=gear.DEX_WSD_Cape --DEX, Crit Rate
                
            }) -- ATTCap

---------------------------------------------------------------------------------------------------
-- Pyrrhic Kleos
---------------------------------------------------------------------------------------------------

    sets.precast.WS['Pyrrhic Kleos'] = {
    }

    sets.precast.WS['Pyrrhic Kleos'].ATTCap =
        set_combine(
            sets.precast.WS['Pyrrhic Kleos'],
            {
            })

---------------------------------------------------------------------------------------------------
-- Exenterator
---------------------------------------------------------------------------------------------------

    sets.precast.WS['Exenterator'] = {
    }

    sets.precast.WS['Exenterator'].ATTCap =
        set_combine(
            sets.precast.WS['Exenterator'],
            {
            })

---------------------------------------------------------------------------------------------------
-- Aeolian Edge
---------------------------------------------------------------------------------------------------

    sets.precast.WS['Aeolian Edge'] = {
		ammo="Ghastly Tathlum +1",
		head="Nyame Helm",
		neck="Baetyl Pendant",
		body="Nyame Mail",
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard",
		feet="Nyame Sollerets",
		ear1="Moonshade Earring",
		ear2="Friomisi Earring",
		ring1="Cornelia's Ring",
		ring2="Shiva Ring +1",
		waist="Orpheus's Sash",
		back=gear.DEX_WSD_Cape --INT, Weapon Skill Damage
		}  
        -- Magical WS set
		
---------------------------------------------------------------------------------------------------
-- Ruthless
---------------------------------------------------------------------------------------------------

    sets.precast.WS['Ruthless Stroke'] = {
			--ammo="Coiste Bodhar",
			ammo="C. Palug Stone",
			head="Maculele Tiara +3",
			neck="Etoile Gorget +2",
			body="Nyame Mail",
			hands="Maxixi Bangles +4",
			legs="Nyame Flanchard",
			feet="Nyame Sollerets",
			ear1="Moonshade Earring",
			ear2="Sherida Earring",
			--ear2="Hoxne Earring",
			ring1="Cornelia's Ring",
			ring2="Regal Ring",
			waist="Sailfi Belt +1",
			back="Alabaster Mantle",
			--back={name="Senuna's Mantle"},
    } --MidBuff
    sets.precast.WS['Ruthless Stroke'].ATTCap = set_combine(sets.precast.WS['Ruthless Stroke'],{
    ammo="Crepuscular Pebble",
    neck="Etoile Gorget +2",
    ear2="Macu. Earring +1",
    ring1="Epaminondas's Ring",
    waist="Kentarch Belt +1",
    legs="Maculele Tights +3",
}) -- ATTCap

---------------------------------------------------------------------------------------------------
-- Shark Bite
---------------------------------------------------------------------------------------------------
sets.precast.WS['Shark Bite'] = {}
---------------------------------------------------------------------------------------------------
-- Dancing Edge
---------------------------------------------------------------------------------------------------
sets.precast.WS['Dancing Edge'] = {}
end
---------------------------------------------------------------------------------------------------
-- Weapon Cycle
---------------------------------------------------------------------------------------------------

function job_state_change(field,new,old)

    if field == 'WeaponSet' then
        add_to_chat(122,'Weapon: '..new)
        handle_equipping_gear(player.status)
    end


    if field == 'WSMode' then
        add_to_chat(122,'WS Mode: '..new)
    end

end

---------------------------------------------------------------------------------------------------
-- Use Current Weapon During Idle
---------------------------------------------------------------------------------------------------

function customize_idle_set(idleSet)

    idleSet =
        set_combine(
            idleSet,
            sets.weapons[state.WeaponSet.value])

    return idleSet

end

---------------------------------------------------------------------------------------------------
-- Use Current Weapon During TP
---------------------------------------------------------------------------------------------------

function customize_melee_set(meleeSet)

    meleeSet =
        set_combine(
            meleeSet,
            sets.weapons[state.WeaponSet.value])

    return meleeSet

end

---------------------------------------------------------------------------------------------------
-- Auto Presto
---------------------------------------------------------------------------------------------------

function job_pretarget(spell,action,spellMap,eventArgs)

    if spell.type == 'Step' then
		local recasts = windower.ffxi.get_ability_recasts()
		if player.main_job_level >= 77 and recasts[236] < 1 then
				cast_delay(1.1)
			send_command('input /ja "Presto" <me>')

        end
    end

end

---------------------------------------------------------------------------------------------------
-- WS Mode Handling
---------------------------------------------------------------------------------------------------

function job_post_precast(spell,action,spellMap,eventArgs)

    if spell.type == 'WeaponSkill' then

        local mode = state.WSMode.value

        if sets.precast.WS[spell.english]
        and sets.precast.WS[spell.english][mode] then

            equip(
                sets.precast.WS[spell.english][mode]
            )

        end
    end

end

---------------------------------------------------------------------------------------------------
-- Job and Gear Functions
---------------------------------------------------------------------------------------------------
function job_update(cmdParams,eventArgs)

    handle_equipping_gear(player.status)

end
-- function job_pretarget(spell, action, spellMap, eventArgs)
    -- if spell.type == 'Step' then
        -- local allRecasts = windower.ffxi.get_ability_recasts()
        -- local prestoCooldown = allRecasts[236]
        -- --local under3FMs = not buffactive['Finishing Move 3'] and not buffactive['Finishing Move 4'] and not buffactive['Finishing Move 5']

        -- if player.main_job_level >= 77 and prestoCooldown < 1 then --and under3FMs then
            -- cast_delay(1.1)
            -- send_command('input /ja "Presto" <me>')
        -- end
    -- end
-- end						

function select_default_macro_book()
    -- Default macro set/book: (set, book)
    if player.sub_job == 'WAR' then
        set_macro_page(4, 19)
    elseif player.sub_job == 'THF' then
        set_macro_page(6, 19)
    elseif player.sub_job == 'NIN' then
        set_macro_page(3, 19)
    elseif player.sub_job == 'DRG' then
        set_macro_page(2, 19)
    elseif player.sub_job == 'SAM' then
        set_macro_page(5, 19)
    else
        set_macro_page(1, 19)
    end
end

function set_lockstyle()
    send_command('wait 3;input /lockstyleset ' .. lockstyleset)
end