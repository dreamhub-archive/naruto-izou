obj/inventory
	Weights
		name = "Weights"
		icon = 'Weights.dmi'
		var/worn = 0
		Click()
			if(usr.level>=125)
				if(src in usr.contents)
					if(src.worn)
						src.worn = 0
						usr.overlays -= 'Weights.dmi'
						usr.Move_Delay = 0
						usr.Weights = 0
						usr << "You remove the [src.name]."
					else
						src.worn = 1
						usr.overlays += 'Weights.dmi'
						usr << "You wear the [src.name]."
						usr.Move_Delay = 13
						usr.Weights = 1
			else
				usr<<"You must be over level 125 to use these weights!"

		verb/Drop()
			set category=null
			if(src.worn)
				usr<<"Can't drop when equipped!"
			else
				view(3)<<"[usr] drops [src.name]."
				src.Move(usr.loc)
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."

mob/Move()
	if(!src.move)
		..()
	else if(src.INKYUU)return 0
	else if(src.INSUNA)return 0
	else if(src.INHIJUTSU)return 0
	else if(src.move) return 0
	else if(src.dead) return 0

mob/Move()
	..()
	var/image/I
	. = ..()
	if(.)
		if(I)
			switch(dir)
				if(NORTH)pixel_y = -16
				else if(SOUTH)pixel_y = -16
				else if(EAST||WEST) src.icon_state=""
mob/Move()
	..()
	if(src.health<=0)
		src.SpawnV()
		src.DieParty()
		spawn(10)
			src.health=10
	else
		if(src.health<=9)
			src.blood()
mob/Move()
	..()
	if(src.client)
		if(src.Weights)
			if(!src.see_invisible){src<<"You must take off while inside!";return 0}
			else if(src.rest){src<<"Not while resting!";return 0}
			else
				if(src.dead)
					src<<"You must take off the weights before you can enter the hostpital!"
					src.SpawnV()
					return 0
				else
					if(src.stamina<=5)
						src<<"You must rest to continue!"
						return 0
					else
						if(!src.dead)
							sleep(src.Move_Delay)
							src.exp+=8
							src.stamina-=3
							src.Levelup()
							..()


mob/verb/Rest()
	set category = "Taijutsu"
	if(usr.INKYUU)return 0
	else if(usr.INSUNA)return 0
	else if(usr.INHIJUTSU)return 0
	else if(usr.INKAGE)return 0
	else if(usr.SharinganUse)return 0
	else if(usr.Cseal)return 0
	else if(usr.ByakuganUse)return 0
	else if(usr.KyuubiUse)return 0
	else if(src.ShukakuUse){return 0}
	else if(usr.Tessenka)return 0
	else if(usr.MangekyouUse)return 0
	else if(usr.shimon){return 0}
	else if(usr.kyomon){return 0}
	else if(usr.tomon){return 0}
	else if(usr.sheimon){return 0}
	else if(usr.keimon){return 0}
	else if(usr.shomon){return 0}
	else if(usr.kumon){return 0}
	else if(usr.kaimon){return 0}
	else if(usr.seimon){return 0}
	else if(!usr.rest)
		usr.overlays+='rest.dmi'
		usr << "You begin to rest"
		usr.rest = 1
		usr.move=1
		usr.rest()
		return


mob/proc/rest()
	if(src.rest)
		src.stamina=src.maxstam/5
		src.chakra=src.maxchakra/5
		sleep(100)
		if(usr.INKYUU)return 0
		else if(usr.INSUNA)return 0
		else if(usr.INHIJUTSU)return 0
		else if(usr.INKAGE)return 0
		else if(usr.SharinganUse)return 0
		else if(usr.Cseal)return 0
		else if(usr.ByakuganUse)return 0
		else if(usr.KyuubiUse)return 0
		else if(src.ShukakuUse){return 0}
		else if(usr.Tessenka)return 0
		else if(usr.MangekyouUse)return 0
		else if(usr.shimon){return 0}
		else if(usr.kyomon){return 0}
		else if(usr.tomon){return 0}
		else if(usr.sheimon){return 0}
		else if(usr.keimon){return 0}
		else if(usr.shomon){return 0}
		else if(usr.kumon){return 0}
		else if(usr.kaimon){return 0}
		else if(usr.seimon){return 0}
		else
			src.stamina=src.maxstam
			src.chakra=src.maxchakra
			src<<"You are done resting."
			usr.rest=0
			usr.icon_state=""
			usr.overlays-='rest.dmi'
			usr.move=0



obj/training
	TreeStump
		icon = 'turfs.dmi'
		icon_state = "stump"
		density = 1
		var/HIT=0
		verb
			PunchIT()
				set name = "Hit"
				set category = "Training"
				set src in oview(1)
				if(usr.rest)
					usr << "<B>You can't now!"
					return
				if(usr.stamina <= 5)
					usr << "<B>You are too tired"
					return
				else
					if(src.HIT>=500)
						view(3)<<"CRACK, CRUNCH! yoru arms are becomeing stonger then ever...You have broken the log^^"
						del(src)
					if(!usr.rest)
						src.HIT++
						usr.stamina--
						usr.GIVEXP()
						if(!usr)return
						usr.Levelup()

obj/training
	KunaiStump
		icon = 'turfs.dmi'
		icon_state = "stump2"
		density = 1
		var/HIT=0
		dir=NORTH
		verb
			KunaiThrowitYeah()
				set name = "Throw Kunai"
				set category = "Training"
				set src in oview(1)
				if(usr.rest)
					usr << "<B>You can't now!"
					return
				if(usr.stamina <= 5)
					usr << "<B>You are too tired"
					return
				else
					if(src.HIT>=1500)
						view(src)<<"CRACK, CRUNCH! Your throwing arm is becomeing stonger then ever...You have broken the log^^"
						del(src)
					if(!usr.rest)
						src.HIT++
						var/obj/projc/Kunai/K = new (usr.loc)
						walk(K,src.dir,src)
						sleep(5)
						del(K)
						if(!usr)return
						usr.stamina--
						usr.GIVEXP()
						if(!usr)return
						usr.Levelup()



mob/verb/Water_Walk()
	set category=null
	set hidden=1
	if(src.allow_waterwalk)
		src.allow_waterwalk=0
		src<<"You stop converting chakra to your feet."
	else
		src.allow_waterwalk = 1
		src<<"You start converting chakra to your feet."

turf/water
	icon = 'turfs.dmi'
	icon_state="water"
	density=0
	New()
		src.density=0
	Enter(mob/M)
		if(istype(M) && M.allow_waterwalk)
			M.Walk()
			return ..()
		else if(!istype(M)) del(M)
	Exit(mob/M)
		if(istype(M) && M.allow_waterwalk)
			return ..()


turf
	water2
		icon_state="water"
		density = 1

mob/proc/Walk()
	if(!src.rest)
		if(src.stamina<5)
			src<<"You are out of Stamina, you must rest to continue."
			src.move=1
			return 0
		var/random = rand(1,3)
		if(random == 1)
			src.stamina --
			usr.GIVEXP()
			src.Levelup()
		if(random == 2)
			src.stamina -= 2
		if(random == 3)
			usr.GIVEXP()
			src.Levelup()

