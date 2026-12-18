turf
	name="MechaCloud's Naruto"
	var/weatherProof = 0
	icon='turfs.dmi'
	path
		icon_state="path"
	grass
		icon_state="grass"
		New()
			var/list/grass= list("grass","grass2","grass3")
			src.icon_state="[pick(grass)]"

	leafgrass
		icon_state="grass4"
	snow
		icon_state="snow"
	ICE
		icon_state="ICE"
		density=1
	paper
		icon_state="paper"
		weatherProof=1
		density=1
	leafs
		icon_state="leafsign"
		density=1
	sands
		icon_state="sandsign"
		density=1
	mists
		icon_state="mistsign"
		density=1
	snowman
		icon_state="snowman"
		density=1
	ices
		icon_state="ices"
		density=1
	mistgrass
		icon_state="mistgrass"
	mistfloor
		icon_state="mistfloor"
	cliff
		icon_state="cliff"
		density = 1
		New()
			var/list/cliff= list("cliff","cliff2")
			src.icon_state="[pick(cliff)]"
	metal1
		icon_state="metal1"
		density = 1
	metal2
		icon_state="metal2"
		density = 1
	Cactus1
		icon_state="cactus1"
		density = 1
	Cactus2
		icon_state="cactus2"
		density = 1
	cavewall
		icon_state="cave wall"
		density = 1
	caveroof
		icon_state="cave wall"
		density = 0
		layer = MOB_LAYER+52
	caverock
		icon_state="rocks"
		density = 1
	caverock2
		icon_state="rocks2"
		density = 1
	cavespike
		icon_state="spikey"
		density = 1
	sound_pillar
		icon_state="sound_pillar"
		density = 1
	sound_road
		icon_state="sound_road"
		density = 0
	sound_torch
		weatherProof=1
		icon_state="torch"
		density = 1

	woodfloor
		icon_state="woodfloor"
		weatherProof=1
	rock
		icon_state="rock"
		density = 1
	tablel
		icon_state="tablel"
		weatherProof=1
		density = 1
	tabler
		icon_state="tabler"
		weatherProof=1
		density = 1
	tablem
		icon_state="tablem"
		weatherProof=1
		density = 1
	steps
		icon_state="steps"
	wall
		icon_state="wall"
		weatherProof=1
		density = 1
	chalkboardl
		icon_state="chalkboardl"
		weatherProof=1
		density = 1
	chalkboardr
		icon_state="chalkboardr"
		weatherProof=1
		density = 1
	tournboard1
		icon_state="tourny1"
		weatherProof=1
		density = 1
	tournboard2
		icon_state="tourny2"
		weatherProof=1
		density = 1
	tournboard3
		icon_state="tourny3"
		weatherProof=1
		density = 1
	arena
		icon_state = "arena"
		weatherProof=1
		density = 0
	wfall
		icon_state="wfall"
		density=1
	bridgeup
		icon_state = "bridgeup"
		density = 0
	bridge
		icon_state = "bridge"
		density = 0
	bridge2
		icon_state = "bridgetop"
		density = 1
	bridge3
		icon_state = "bridgedown"
		density = 1
	bridge4
		icon_state = "b1"
		density = 1
	bridge5
		icon_state = "b2"
		density = 1
	stones
		icon_state = "stones"
		density = 0
	water
		icon_state = "water"
		density = 1
	cliff
		icon_state = "cliff"
		density = 1
	sand
		icon_state = "sand"
		density = 0
	sign
		icon_state = "sign"

		density = 1
	door
		icon_state = "door"
		density = 1
	roof
		icon_state = "roof"
		weatherProof=1
		density = 1

	enterleft
		icon_state = "enter-left"
		density = 1
	topenterleft
		icon_state = "top-enterleft"
		density = 1
	topenterright
		icon_state = "top-enterright"
		density = 1
	sand
		icon_state = "sand"
	enterright
		icon_state = "enter-right"
		density = 1
	c1
		icon_state = "corner1"
		density = 1
	c2
		icon_state = "corner2"
		density = 1
	chair
		icon_state = "chair"
		weatherProof=1
		density = 0
	Poison_sign
		icon_state = "poisonsign"
		density = 1
	Poison_gas
		icon_state = "poisongas"
		density = 0
		layer = MOB_LAYER+52

		Entered(mob/M)
			if(istype(M))
				if(!M.ga_eq)
					M.health=0
					M.SpawnV()
					sleep(10)
					M.health = M.maxhealth

	Binoculars

		icon = 'turfs.dmi'
		icon_state = "bino"

		density = 1

		verb

			Watch_Arena()

				set src in oview(3)
				set category = null

				if(usr.watch == 0)
					usr.client.eye = locate(223,544,2)
					usr.client.view = 8
					usr.client:perspective = EYE_PERSPECTIVE
					usr.watch = 1
					src.verbs += new/mob/Tournament/verb/Stop_Watching_Tournament
					src.verbs -= /mob/Tournament/verb/Dont_Watch_Tournament
					return
				else
					if(usr.watch == 1)
						usr << "You are already watching someone!"
						return

			Watch_Fighter(mob/M in world)

				set src in oview(3)
				set category = null

				if(M.intourn == 1)
					if(usr.watch == 0)
						if(M == usr)//if you look at yourself it will do this
							usr.client:perspective = MOB_PERSPECTIVE//this sets the client perspective to the usr, making the eye black when out of range(dont really know why you would want that on at all really).
						else//if its not you it will do this
							usr.client:perspective = EYE_PERSPECTIVE//this sets the client perspective to the usr eye, making the eye not go black if out of range.
						usr.client:eye = M
						usr.watch = 1
						src.verbs += new/mob/Tournament/verb/Stop_Watching_Tournament
						src.verbs -= /mob/Tournament/verb/Dont_Watch_Tournament
						return
					else
						if(usr.watch == 1)
							usr << "You are already watching someone!"
							return
				else
					if(M.intourn == 0)
						usr << "You can only watch people in the tourney!"
						return
turf/treesB
	Entered(mob/M)
		if(ismob(M))
			if(M.client)
				if(istype(M) && M.allow_waterwalk)
					src.layer = M.layer
					src.layer -= 1
					M.Walk()
				else
					src.layer = M.layer
					src.layer += 1
	tree1
		icon = 'tree.dmi'
		icon_state = "tree1"
		density = 1
	tree2
		icon = 'tree.dmi'
		icon_state = "tree2"
		density = 1
	tree3
		icon = 'tree.dmi'
		icon_state = "tree3"
		layer = MOB_LAYER+52
	tree4
		icon = 'tree.dmi'
		icon_state = "tree4"
		layer = MOB_LAYER+52
turf/treestop
	Entered(mob/M)
		if(ismob(M))
			if(M.client)
				if(istype(M) && M.allow_waterwalk)
					src.layer = M.layer
					src.layer -= 1
					M.Walk()
				else
					src.layer = M.layer
					src.layer += 1
	tree5
		icon = 'tree.dmi'
		icon_state = "tree5"
		layer = MOB_LAYER+52
	tree6
		icon = 'tree.dmi'
		icon_state = "tree6"
		layer = MOB_LAYER+52
	tree7
		icon = 'tree.dmi'
		icon_state = "tree7"
		layer = MOB_LAYER+52
	tree8
		icon = 'tree.dmi'
		icon_state = "tree8"
		layer = MOB_LAYER+52




turf/GeninBlock
	Enter(var/atom/movable/m)
		if(istype(m,/obj/projc/Kunai)) del m
		else if(istype(m,/obj/projc/Shuriken)) del m
		else if(istype(m,/obj/projc/Needle)) del m
		else if(istype(m,/obj/Housenka)) del m
		else if(m.level>= 39) return 1
		else usr << "<i>Only shinobi above level 40 may leave The Village!"
		return 0

turf/GeninBlock2
	Enter(var/atom/movable/m)
		if(istype(m,/obj/projc/Kunai)) del m
		else if(istype(m,/obj/projc/Shuriken)) del m
		else if(istype(m,/obj/projc/Needle)) del m
		else if(istype(m,/obj/Housenka)) del m
		else if(m.level>= 99) return 1
		else usr << "<i>Only shinobi above level 100 are allowed in this part of the village!"
		return 0



turf/Academy
	weatherProof=1
	Enter(var/atom/movable/m)
		if(istype(m,/obj/projc/Kunai)) del m
		else if(istype(m,/obj/projc/Shuriken)) del m
		else if(istype(m,/obj/projc/Needle)) del m
		else if(istype(m,/obj/Housenka)) del m
		else if(m.chuuninexam) return 1
		else if(!m.chuuninexam) m << "<i>Your exam needs to be taken!"
		return 0

turf/Clans/Uchiha
	Enter(var/atom/movable/m)
		if(istype(m,/obj/projc/Kunai)) del m
		else if(istype(m,/obj/projc/Shuriken)) del m
		else if(istype(m,/obj/projc/Needle)) del m
		else if(istype(m,/obj/Housenka)) del m
		else
			m<<"Welcome to the Uchiha Village"
			return 1

turf/Clans/Hyuuga
	Enter(var/atom/movable/m)
		if(istype(m,/obj/projc/Kunai)) del m
		else if(istype(m,/obj/projc/Shuriken)) del m
		else if(istype(m,/obj/projc/Needle)) del m
		else if(istype(m,/obj/Housenka)) del m
		else
			m<<"Welcome to the Hyuuga's Village"
			return 1

turf/Clans/Inuzuka
	Enter(var/atom/movable/m)
		if(istype(m,/obj/projc/Kunai)) del m
		else if(istype(m,/obj/projc/Shuriken)) del m
		else if(istype(m,/obj/projc/Needle)) del m
		else if(istype(m,/obj/Housenka)) del m
		else
			m<<"Welcome to the Inuzuka's Village"
			return 1


turf/Clans/Nara
	Enter(var/atom/movable/m)
		if(istype(m,/obj/projc/Kunai)) del m
		else if(istype(m,/obj/projc/Shuriken)) del m
		else if(istype(m,/obj/projc/Needle)) del m
		else if(istype(m,/obj/Housenka)) del m
		else
			m<<"Welcome to the Nara's Village"
			return 1

turf/Clans/Aburame
	Enter(var/atom/movable/m)
		if(istype(m,/obj/projc/Kunai)) del m
		else if(istype(m,/obj/projc/Shuriken)) del m
		else if(istype(m,/obj/projc/Needle)) del m
		else if(istype(m,/obj/Housenka)) del m
		else
			m<<"Welcome to the Aburame's Village"
			return 1

turf
	NPCBLOCK
		Enter(mob/M)
			if(istype(M,/obj/projc/Kunai)) del M
			else if(istype(M,/obj/projc/Shuriken)) del M
			else if(istype(M,/obj/projc/Needle)) del M
			else if(istype(M,/obj/Housenka)) del M
			else if(istype(M,/mob/enemy)) return 0
			else if(istype(M,/mob/Pets)){return 1}
			else return 1

turf
	MissingBlock
		Enter(mob/M)
			if(global.roleplay)
				return 1
			else
				if(M.village=="Missing-NiN")
					M<<"Missing-NiN are not permitted to enter this village."
					return 0
				else
					return 1

turf
	MissingSecret
		Enter(mob/M)
			if(M.rank=="Akatsuki Member"||M.rank=="Akatsuki Elite")
				if(M.level>=500)
					M<<"You enter the secret passage way into konoha that Uchiha, Itachi (NPC) has built."
					return 1
				else
					M<<"Gotta be over level 500 to use Itachi's Tunnel..."
					return 0
			else
				return 0

area
    house
        Entered(mob/M)
            if(ismob(M))
                M.see_invisible = 0
                M.sight &= ~SEE_SELF
        Exited(mob/M)
            if(ismob(M))
                M.see_invisible = 1
                M.sight &= ~SEE_SELF


area/SNOW
	Entered(mob/M)
		if(ismob(M))
			M<<"You see the snow country..."
obj
	roof
		icon = 'house.dmi'
		icon_state = "roof"
		invisibility = 1
		layer = MOB_LAYER+52

obj
	Gate
		icon = 'turfs.dmi'
		icon_state = "enter-left"
		layer = MOB_LAYER+52


turf/House
	roof
		icon = 'house.dmi'
		icon_state = "roof"
		weatherProof=1
		density=1
	window
		icon = 'house.dmi'
		icon_state = "Window"
		weatherProof=1
		density=1
	door
		icon = 'house.dmi'
		icon_state = "door"
		weatherProof=1
		density=0
		Entered(mob/M)
			src.icon_state="floor"
			sleep(100)
			src.icon_state="door"

	BottomMWall
		icon = 'house.dmi'
		icon_state = "BottomMWall"
		weatherProof=1
		density=0
	BottomRWall
		icon = 'house.dmi'
		icon_state = "BottomRWall"
		weatherProof=1
		density=0
	middle
		icon = 'house.dmi'
		icon_state = "house6"
		weatherProof=1
		density=1
	roofl
		icon = 'house.dmi'
		icon_state = "roofl"
		layer = MOB_LAYER+52
	roofr
		icon = 'house.dmi'
		icon_state = "roofr"
		layer = MOB_LAYER+52
	rooft
		icon = 'house.dmi'
		icon_state = "rooft"
		layer = MOB_LAYER+52
turf
	soundBlock
		Enter(mob/M)
			if(global.roleplay)
				return 1
			else
				if(M.village=="Missing-NiN")
					M<<"Missing-NiN are not permitted to enter this village."
					return 0
				if(M.village=="Sound Village")
					return 0
				else
					return 1
turf/Sound

	sound1
		icon = 'turfs.dmi'
		icon_state = "sound1"
		density=1
	sound2
		icon = 'turfs.dmi'
		icon_state = "sound2"
		density=1
	sound3
		icon = 'turfs.dmi'
		icon_state = "sound3"
		density=1
	sound4
		icon = 'turfs.dmi'
		icon_state = "sound4"
		density=1
	sound5
		icon = 'turfs.dmi'
		icon_state = "sound5"
		density=1
	sound6
		icon = 'turfs.dmi'
		icon_state = "sound6"
		density=1
	sound7
		icon = 'turfs.dmi'
		icon_state = "sound7"
		density=1
	sound8
		icon = 'turfs.dmi'
		icon_state = "sound8"
		density=1
	sound9
		icon = 'turfs.dmi'
		icon_state = "sound9"
		density=1
	sound10
		icon = 'turfs.dmi'
		icon_state = "sound10"
		density=1
	sound11
		icon = 'turfs.dmi'
		icon_state = "sound11"
		density=1
	sound12
		icon = 'turfs.dmi'
		icon_state = "sound12"
		density=1
	EnterSound
		Enter(atom/A)
			if(istype(A,/obj/projc/Kunai)) del A
			if(istype(A,/mob/))
				usr << sound('Orochimaru-s_theme.mid')
				if(usr.village == "Sound Village") usr.loc=locate(/turf/Sound/LeaveSound)
				else if(usr.quest5&&!usr.FinishedS) usr.loc=locate(/turf/Sound/Oro)
				else usr.loc=locate(/turf/Sound/HallWay)

			if(!istype(A,/mob/))
				del(A)
	LeaveSound
		Enter(atom/A)
			if(istype(A,/mob/)) usr.loc=locate(/turf/Sound/EnterSound); usr<<sound(0)
			if(!istype(A,/mob/)) del(A)
	Oro
		weatherProof=1

	HallWay
		Enter(atom/A)
			if(istype(A,/mob/)) usr.loc=locate(/turf/Sound/EnterSound); usr<<sound(0)
			if(!istype(A,/mob/)) del(A)

	NOPE
		weatherProof=1
		Enter(atom/A)
			if(istype(A,/mob/))
				usr<<"TURN BACK..."
				return 1
/turf/aka
	Enteraka2
		Enter(atom/A)
			if(istype(A,/obj/projc/Kunai)) del A
			if(istype(A,/mob/))
				if(usr.rank == "Akatsuki Member") usr.loc=locate(/turf/aka/Leaveaka2)
				else if(usr.rank == "Akatsuki Elite") usr.loc=locate(/turf/aka/Leaveaka2)
				else if(usr.quest9&&!usr.FinishedSS5) usr.loc=locate(/turf/aka/Sas)
				else usr.loc=locate(/turf/aka/HallWayaka)

			if(!istype(A,/mob/))
				del(A)
	Leaveaka2
		Enter(atom/A)
			if(istype(A,/mob/)) usr.loc=locate(/turf/aka/Enteraka2); usr<<sound(0)
			if(!istype(A,/mob/)) del(A)
	Sas
		weatherProof=1

	HallWayaka
		Enter(atom/A)
			if(istype(A,/mob/)) usr.loc=locate(/turf/aka/Enteraka2); usr<<sound(0)
			if(!istype(A,/mob/)) del(A)
	Akawarning
		weatherProof=1
		Enter(atom/A)
			if(istype(A,/mob/))
				usr<<"NO Revealing the location of this Akatsuki Hq or you WILL be banned..."
				return 1
/turf/star
	Enterstar
		Enter(atom/A)
			if(istype(A,/obj/projc/Kunai)) del A
			if(istype(A,/mob/))
				if(usr.village == "Hidden Star") usr.loc=locate(/turf/star/Leavestar)
				else if(usr.questStar1&&!usr.FinishedStar1) usr.loc=locate(/turf/star/Steal)

			if(!istype(A,/mob/))
				del(A)
	Leavestar
		Enter(atom/A)
			if(istype(A,/mob/)) usr.loc=locate(/turf/star/Enterstar); usr<<sound(0)
			if(!istype(A,/mob/)) del(A)
	Steal
		weatherProof=1
/turf/theif
	Entertheif
		Enter(atom/A)
			if(istype(A,/obj/projc/Kunai)) del A
			if(istype(A,/mob/))
				if(usr.questStar2&&!usr.FinishedStar2) usr.loc=locate(/turf/theif/fight)
	fight
		weatherProof=1

turf/Akat
	Akat1
		icon = 'turfs.dmi'
		icon_state = "akat1"
		density=1
	Akat2
		icon = 'turfs.dmi'
		icon_state = "akat2"
		density=1
	Akat3
		icon = 'turfs.dmi'
		icon_state = "akat3"
		density=1
turf/waterfallspawn
turf/Akatsuki
turf/Akatsuki2
	weatherProof=1
	Enter(atom/A)
		if(istype(A,/mob/)) usr.loc=locate(/turf/AkatskiEnter)
turf/AkatskiEnter
	weatherProof=1
	Enter(atom/A)
		if(istype(A,/mob/))
			if(istype(A,/obj/projc/Kunai)) del A
			if(usr.rank == "Akatsuki Member") usr.loc=locate(/turf/Akatsuki2)
			if(usr.rank == "Akatsuki Elite") usr.loc=locate(/turf/Akatsuki2)

turf/CaveEnt
	Enter(atom/A)
		if(istype(A,/mob/)) usr.loc=locate(/turf/CaveEx)
		if(!istype(A,/mob/)) del(A)
turf/CaveEx
	Enter(atom/A)
		if(istype(A,/mob/)) usr.loc=locate(/turf/CaveEnt)
		if(!istype(A,/mob/)) del(A)
turf/NoWeather
	weatherProof=1
	density=1
turf/jail
	weatherProof=1
turf/HiddenWaterfallEnt
	Enter(atom/A)
		if(istype(A,/mob/)) usr.loc=locate(/turf/HiddenWaterfallEx)
		if(!istype(A,/mob/)) del(A)
turf/HiddenWaterfallEx
	Enter(atom/A)
		if(istype(A,/mob/)) usr.loc=locate(/turf/HiddenWaterfallEnt)
		if(!istype(A,/mob/)) del(A)
turf/tournament
	tournament
		density=0
turf/tournamentwatch
	tournamentw
		density=0
turf/tournamententer
	tournamente
		density=0
turf/soundsecretent
	Enter(atom/A)
		if(istype(A,/mob/)) usr.loc=locate(/turf/soundsecretex)
		if(!istype(A,/mob/)) del(A)
turf/soundsecretex
	Enter(atom/A)
		if(istype(A,/mob/)) usr.loc=locate(/turf/soundsecretent)
		if(!istype(A,/mob/)) del(A)
turf/AlexEnt
	Enter(atom/A)
		if(istype(A,/mob/)) usr.loc=locate(/turf/AlexEx)
		if(!istype(A,/mob/)) del(A)
turf/AlexEx
	Enter(atom/A)
		if(istype(A,/mob/)) usr.loc=locate(/turf/AlexEnt)
		if(!istype(A,/mob/)) del(A)

turf/fakestarhalf
	icon = 'icons/items/Star.dmi'
	icon_state="sl"
	density=1

turf/fakestarhalf2
	icon = 'icons/items/Star.dmi'
	icon_state="sr"
	density=1