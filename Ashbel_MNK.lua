
-------------------------------------------------------------------------------------------------------------------
-- Monk (MNK) GearSwap Lua
-- Requires: GearSwap + Mote-Include.lua
-- Features:
--   Idle / engaged sets
--   Footwork, Impetus, and combined Footwork + Impetus sets
--   Job ability precast sets
--   Weaponskill sets
--   Defensive / hybrid gear
--   Automatic buff updates
--   Macro book selection and Lockstyle 101
-------------------------------------------------------------------------------------------------------------------

function get_sets()
    mote_include_version = 2
    include('Mote-Include.lua')
end

-------------------------------------------------------------------------------------------------------------------
-- JOB SETUP
-------------------------------------------------------------------------------------------------------------------

function job_setup()
    state.Buff.Footwork = buffactive.Footwork or false
    state.Buff.Impetus = buffactive.Impetus or false
end

-------------------------------------------------------------------------------------------------------------------
-- USER SETUP
-------------------------------------------------------------------------------------------------------------------

function user_setup()
    state.OffenseMode:options('Normal', 'Acc')
    state.HybridMode:options('Normal', 'DT')
    state.WeaponskillMode:options('Normal', 'Acc')
    state.PhysicalDefenseMode:options('PDT', 'MDT', 'MEVA')

    select_default_macro_book()
end

-------------------------------------------------------------------------------------------------------------------
-- EQUIPMENT SETS
-------------------------------------------------------------------------------------------------------------------

function init_gear_sets()


	--------------------------------------
    -- Start defining the sets
    --------------------------------------

    ----------------------------------------
    -- IDLE
    ----------------------------------------

    sets.idle = {
        ammo="Staunch Tathlum +1",
        head="Malignance Chapeau",
        body="Malignance Tabard",
        hands="Malignance Gloves",
        legs="Malignance Tights",
        feet="Malignance Boots",
        neck="Loricate Torque +1",
        waist="Carrier's Sash",
        left_ear="Infused Earring",
        right_ear="Etiolation Earring",
        left_ring="Defending Ring",
        right_ring="Shneddick Ring",
        back="Moonbeam Cape",
    }

   sets.Enmity={ammo="Sapeience orb",
		head="Halitus helm", neck="Unmoving collar +2", ear1="Cryptic earring", ear2="Friomisi earring",
		body="Emet harness +1", hands="Kurys gloves", ring1="Provocare ring", ring2="Eihwaz ring",
		back="Fravashi mantle", legs="zoar subligar +1", feet="Rager ledelsens +1",
	
	
	}

    ----------------------------------------
    -- STANDARD ENGAGED / TP
    ----------------------------------------

    sets.engaged = {
			ammo="Coiste Bodhar",
			head="Malignance Chapeau",
			body="Mpaca's Doublet",
			hands="Malignance Gloves",
			legs="Bhikku Hose +3",
			feet="Mpaca's Boots",
			neck={ name="Mnk. Nodowa +2", augments={'Path: A',}},
			waist="Moonbow Belt +1",
			left_ear="Mache Earring +1",
			right_ear="Sherida Earring",
			left_ring="Niqmaddu Ring",
			right_ring="Gere Ring",
			back={ name="Segomo's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
	
	
        -- ammo="Coiste Bodhar",
        -- head="Mpaca's Cap",
        -- body="Mpaca's Doublet",
        -- hands="Adhemar Wristbands +1",
        -- legs="Mpaca's Hose",
        -- feet="Mpaca's Boots",
        -- neck="Lissome Necklace",
        -- waist="Moonbow Belt +1",
        -- left_ear="Sherida Earring",
        -- right_ear="Schere Earring",
        -- left_ring="Niqmaddu Ring",
        -- right_ring="Gere Ring",
        -- back="Segomo's Mantle",
    }

    -- Accuracy-focused TP
    sets.engaged.Acc = set_combine(sets.engaged, {
        neck="Combatant's Torque",
        waist="Olseni Belt",
    })

    -- Damage-taken reduction while engaged
    sets.engaged.DT = set_combine(sets.engaged, {
        ammo="Staunch Tathlum +1",
        neck="Loricate Torque +1",
        left_ring="Defending Ring",
    })

    sets.engaged.Acc.DT = set_combine(sets.engaged.Acc, sets.engaged.DT)

    ----------------------------------------
    -- FOOTWORK TP SETS
    ----------------------------------------

    -- Applied while Footwork is active by itself.
    -- Adjust kick-attack gear to match your inventory.
    sets.engaged.Footwork = set_combine(sets.engaged, {
        feet="Anchorite's Gaiters +3",
        legs="Bhikku Hose +3",
    })

    sets.engaged.Footwork.Acc = set_combine(sets.engaged.Acc, {
        feet="Anchorite's Gaiters +3",
        legs="Hesychast's Hose +1",
    })

    ----------------------------------------
    -- IMPETUS TP SETS
    ----------------------------------------

    -- The Empyrean body is particularly relevant to Impetus.
    sets.engaged.Impetus = set_combine(sets.engaged, {
        body="Bhikku Cyclas +3",
    })

    sets.engaged.Impetus.Acc = set_combine(sets.engaged.Acc, {
        body="Bhikku Cyclas +3",
    })

    ----------------------------------------
    -- FOOTWORK + IMPETUS TOGETHER
    ----------------------------------------

    -- This takes precedence when both buffs are active.
    sets.engaged.FootworkImpetus = set_combine(
        sets.engaged.Impetus,
        {
            feet="Anchorite's Gaiters +3",
            legs="Bhikku Hose +3",
        }
    )

    sets.engaged.FootworkImpetus.Acc = set_combine(
        sets.engaged.Impetus.Acc,
        {
            feet="Anchorite's Gaiters +3",
            legs="Hesychast's Hose +1",
        }
    )

    ----------------------------------------
    -- JOB ABILITIES
    ----------------------------------------

    sets.precast.JA = {}

    sets.precast.JA['Hundred Fists'] = {
        legs="Hesychast's Hose +3",
    }

    sets.precast.JA['Boost'] = {
        hands="Anchorite's Gloves +3", waist="ask sash"
    }

    sets.precast.JA['Dodge'] = {
        head="Anchorite's Crown +1",
    }

    sets.precast.JA['Focus'] = {
        head="Anchorite's Crown +1",
    }

    sets.precast.JA['Counterstance'] = {
        feet="Hesychast's Gaiters +1",
    }

    sets.precast.JA['Footwork'] = {
        feet="Anchorite's Gaiters +3	",
    }

    sets.precast.JA['Formless Strikes'] = {
        body="Hesychast's Cyclas",
    }

    sets.precast.JA['Mantra'] = {
        feet="Hesychast's Gaiters +1",
    }

    sets.precast.JA['Impetus'] = {
        body="Bhikku Cyclas +3",
    }

    ----------------------------------------
    -- WEAPONSKILLS
    ----------------------------------------

    -- General physical weaponskill set
    sets.precast.WS = {
        ammo="Knobkierrie",
        head="Mpaca's Cap",
        body="Mpaca's Doublet",
        hands="Mpaca's Gloves",
        legs="Mpaca's Hose",
        feet="Mpaca's Boots",
        neck="Fotia Gorget",
        waist="Fotia Belt",
        left_ear="Moonshade Earring",
        right_ear="Sherida Earring",
        left_ring="Niqmaddu Ring",
        right_ring="Regal Ring",
        back="Segomo's Mantle",
    }

    sets.precast.WS.Acc = set_combine(sets.precast.WS, {
        neck="Combatant's Torque",
        waist="Olseni Belt",
    })

    -- Victory Smite: multi-hit critical-hit WS
    sets.precast.WS["Victory Smite"] = set_combine(sets.precast.WS, {
        head="Mpaca's Cap",
        body="Mpaca's Doublet",
    })

    -- Shijin Spiral: physical WS with accuracy considerations
    sets.precast.WS["Shijin Spiral"] = set_combine(sets.precast.WS, {
        neck="Fotia Gorget",
        waist="Fotia Belt",
    })

    -- Dragon's Kick
    sets.precast.WS["Dragon's Kick"] = set_combine(sets.precast.WS, {
        feet="Anchorite's Gaiters +1",
        neck="Fotia Gorget",
        waist="Fotia Belt",
    })

    -- Tornado Kick
    sets.precast.WS["Tornado Kick"] = set_combine(sets.precast.WS, {
        feet="Anchorite's Gaiters +1",
        neck="Fotia Gorget",
        waist="Fotia Belt",
    })

    -- Asuran Fists
    sets.precast.WS["Asuran Fists"] = set_combine(sets.precast.WS, {
        neck="Fotia Gorget",
        waist="Fotia Belt",
    })

    -- Howling Fist
    sets.precast.WS["Howling Fist"] = set_combine(sets.precast.WS, {
        neck="Fotia Gorget",
        waist="Fotia Belt",
    })

    -- Raging Fists
    sets.precast.WS["Raging Fists"] = set_combine(sets.precast.WS, {
        neck="Fotia Gorget",
        waist="Fotia Belt",
    })

    ----------------------------------------
    -- FOOTWORK WEAPONSKILL ADJUSTMENTS
    ----------------------------------------

    -- These are additional pieces applied when Footwork is active.
    -- The rest of the selected WS set is retained.
    sets.FootworkWS = {
        feet="Anchorite's Gaiters +1",
    }

    ----------------------------------------
    -- IMPETUS WEAPONSKILL ADJUSTMENTS
    ----------------------------------------

    -- Empyrean body is an important Impetus option.
    -- The body bonus is most valuable when Impetus has built
    -- sufficient accuracy/critical-hit potential.
    sets.ImpetusWS = {
        body="Bhikku Cyclas +3",
    }

    ----------------------------------------
    -- DEFENSE
    ----------------------------------------

    sets.defense = {}

    sets.defense.PDT = {
        ammo="Staunch Tathlum +1",
        head="Malignance Chapeau",
        body="Malignance Tabard",
        hands="Malignance Gloves",
        legs="Malignance Tights",
        feet="Malignance Boots",
        neck="Loricate Torque +1",
        left_ring="Defending Ring",
        right_ring="Gelatinous Ring +1",
        back="Moonbeam Cape",
    }

    sets.defense.MDT = set_combine(sets.defense.PDT, {
        neck="Warder's Charm +1",
    })

    sets.defense.MEVA = set_combine(sets.defense.MDT, {
        neck="Warder's Charm +1",
    })

end

-------------------------------------------------------------------------------------------------------------------
-- AUTOMATIC MELEE SET SELECTION
-------------------------------------------------------------------------------------------------------------------

function customize_melee_set(meleeSet)

    local footwork = buffactive['Footwork']
    local impetus = buffactive['Impetus']

    -- Both buffs active
    if footwork and impetus then
        if state.OffenseMode.value == 'Acc' then
            meleeSet = set_combine(
                meleeSet,
                sets.engaged.FootworkImpetus.Acc
            )
        else
            meleeSet = set_combine(
                meleeSet,
                sets.engaged.FootworkImpetus
            )
        end

    -- Footwork only
    elseif footwork then
        if state.OffenseMode.value == 'Acc' then
            meleeSet = set_combine(
                meleeSet,
                sets.engaged.Footwork.Acc
            )
        else
            meleeSet = set_combine(
                meleeSet,
                sets.engaged.Footwork
            )
        end

    -- Impetus only
    elseif impetus then
        if state.OffenseMode.value == 'Acc' then
            meleeSet = set_combine(
                meleeSet,
                sets.engaged.Impetus.Acc
            )
        else
            meleeSet = set_combine(
                meleeSet,
                sets.engaged.Impetus
            )
        end
    end

    return meleeSet
end

-------------------------------------------------------------------------------------------------------------------
-- WEAPONSKILL LOGIC
-------------------------------------------------------------------------------------------------------------------

function job_post_precast(spell, action, spellMap, eventArgs)

    if spell.type ~= 'WeaponSkill' then
        return
    end

    local footwork = buffactive['Footwork']
    local impetus = buffactive['Impetus']

    -- Footwork gear is applied to kick-oriented WS.
    if footwork and (
        spell.english == "Dragon's Kick"
        or spell.english == "Tornado Kick"
    ) then
        equip(sets.FootworkWS)
    end

    -- Impetus body bonus for selected WS.
    if impetus and (
        spell.english == "Victory Smite"
        or spell.english == "Howling Fist"
    ) then
        equip(sets.ImpetusWS)
    end

    -- Both active: keep the Footwork kick adjustment and
    -- Impetus body when using a relevant kick WS.
    if footwork and impetus and (
        spell.english == "Dragon's Kick"
        or spell.english == "Tornado Kick"
    ) then
        equip(sets.FootworkWS)
        equip(sets.ImpetusWS)
    end
end

-------------------------------------------------------------------------------------------------------------------
-- BUFF CHANGES
-------------------------------------------------------------------------------------------------------------------

function job_buff_change(buff, gain)

    if buff == 'Footwork' or buff == 'Impetus' then
        -- Refresh the appropriate TP set whenever either buff changes.
        if player.status == 'Engaged' then
            handle_equipping_gear(player.status)
        end
    end

end

-------------------------------------------------------------------------------------------------------------------
-- STATUS / UPDATE
-------------------------------------------------------------------------------------------------------------------

function job_update(cmdParams, eventArgs)
    handle_equipping_gear(player.status)
end

-------------------------------------------------------------------------------------------------------------------
-- DEFAULT MACRO BOOK AND LOCKSTYLE
-------------------------------------------------------------------------------------------------------------------

function select_default_macro_book()

    set_macro_page(1, 2)

    -- Change this to your preferred Monk lockstyle set.
    send_command('wait 2; input /lockstyleset 101')

end
