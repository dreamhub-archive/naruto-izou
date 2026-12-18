mob/Jutsu/verb/Stealth()
	set category = "Taijutsu"
	set name="Ninpou Meisaigakure no Jutsu"
	if(usr.bunshin){usr<<"Not while henged!";return 0}
	if(usr.rest){usr<<"Not while resting!";return 0}
	if(usr.dead){usr<<"Not while in the hospital!";return 0}
	if(usr.Cseal){usr<<"Cannot while in cursed seal!";return 0}
	if(usr.KyuubiUse){usr<<"Cannot while using special chakra!";return 0}
	if(usr.ShukakuUse){return 0}
	if(global.roleplay)
		usr<<"You cannot during the attack on a village..."
		return
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return 0}
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return 0}
	if(usr.stamina >=50)
		if(usr.invisibility)
			usr << "You are already invisible!"
		else
			view(usr)<<"[usr] vanishes!"
			usr.stamina -= 50
			usr.invisibility = 1
			var/list/O = usr.overlays.Copy()
			usr.overlays = usr.overlays.Remove(usr.overlays)
			usr.icon='none.dmi'
			usr.icon_state="none"
			sleep(100)
			usr.icon_state=""
			usr.icon='shinobi.dmi'
			usr.invisibility = 0
			usr<<"Ninpou Meisaigakure no Jutsu wears off"
			usr.overlays = O.Copy()
			view(usr)<<"[usr] appears!"
	else
		usr<<"You need more stamina! (50+)"


mob/Jutsu/verb/Summon()
	set category = "Ninjutsu"
	set name="Kuchiyose No Jutsu"
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	var/list/animal = list("Kuchiyose Inu","Kuchiyose Kaeru","Bugs","Kuchiyose Kyodaija","Kuchiyose Suraggu","None")
	var/animall = input(src) in animal
	switch(animall)
		if("Kuchiyose Kaeru")
			if(usr.summongama)
				if(usr.gamaout)
					return 0
				if(prob(50))
					if(usr.maxchakra >= 2800&&usr.rank=="[usr.village] Sannin"||usr.rank=="Hokage"||usr.rank=="Kazekage"||usr.rank=="Mizukage")
						if(usr.sexy){usr<<"You cannot summon them yet!";return}
						view(4)<<"[usr]: Kuchiyose Kaeru!"
						usr.chakra -= usr.maxchakra/2
						usr.stamina -=usr.stamina/2
						if(!usr.see_invisible){usr<<"You cannot while inside!";return 0}
						else if(usr.rest){usr<<"Not while resting!";return 0}
						else
							if(usr.dead)
								usr<<"You cannot in the hospital!"
								return 0
							else
								var/mob/enemy/Gama/M = new/mob/enemy/Gama (locate(src.x+1,src.y,src.z))
								M.owner=usr
								usr.gamaout=1
								usr<<"YOU SUMMONED GAMABUNTA!"
								M.village=usr.village
								usr.sexy=1
								sleep(100)
								usr.sexy=0
								sleep(600)
								usr.gamaout=0
								del(M)
					else
						usr<<"You need over 2,800 Chakra to summon Gamabunta + Be a Sannin!"
						return
				else
					var/mob/enemy/Gamakichi/M2 = new/mob/enemy/Gamakichi (locate(src.x+1,src.y,src.z))
					usr<<"YOU SUMMONED Gamakichi! (Gamabunta's subordinate)"
					M2.village=usr.village
					M2.owner=usr
					usr.gamaout=1
					sleep(600)
					usr.gamaout=0
					del(M2)

			else
				usr<<"You must learn to summon Gamabunta from a sacred scroll..."
		if("Kuchiyose Inu")
			if(usr.maxchakra >= 500)
				if(usr.sexy){usr<<"You cannot summon them yet!";return}
				view(4)<<"[usr]: Kuchiyose Inu!"
				usr.chakra -= usr.maxchakra/4
				usr.stamina -= usr.stamina/5
				view(4)<<"A Dog Appears!"
				var/mob/enemy/Dog/M = new/mob/enemy/Dog (locate(usr.x+1,usr.y,usr.z))
				M.owner=usr
				M.village=usr.village
				usr.sexy=1
				sleep(100)
				usr.sexy=0
				sleep(300)
				del(M)

			else
				usr<<"You need over 500 Chakra to summon Dog!"
				return

		if("Bugs")
			if(usr.Clan=="Aburame")
				if(usr.maxchakra >= 500)
					view(4)<<"[usr]: Kuchiyose No Jutsu!"
					usr.stamina -= usr.stamina/5
					view(4)<<"A Large mass of bugs Appears!"
					var/mob/enemy/BUGS/M = new/mob/enemy/BUGS (locate(usr.x+1,usr.y,usr.z))
					M.owner=usr
					M.village=usr.village
					sleep(300)
					del(M)
				else
					usr<<"You need over 500 Chakra to summon bugs!"
					return
			else
				usr<<"You are not an aburame so you can not summon bugs!"
				return
		if("Kuchiyose Kyodaija")
			if(usr.village=="Sound Village")
				if(usr.maxchakra >= 2500)
					if(usr.gamaout)return 0
					if(!usr.see_invisible){usr<<"You cannot while inside!";return 0}
					view(4)<<"[usr]: Kuchiyose Kyodaija!"
					usr.stamina -= usr.stamina/5
					usr.chakra-=500
					usr.gamaout=1
					view(4)<<"Manda appears!"
					var/mob/enemy/Manda/M = new/mob/enemy/Manda (locate(usr.x+1,usr.y,usr.z))
					M.owner=usr
					M.village=usr.village
					sleep(300)
					usr.gamaout=0
					del(M)
				else
					usr<<"You need over 2,500 Chakra to summon manda!"
					return
			else
				usr<<"You are not a sound-nin so you can not summon manda!"
				return
		if("Kuchiyose Suraggu")
			if(usr.Clan=="Aburame"||usr.village=="Hidden Mist Village"||usr.village=="Snow Village")
				if(usr.maxchakra >= 1500)
					if(usr.gamaout)return 0
					if(!usr.see_invisible){usr<<"You cannot while inside!";return 0}
					view(4)<<"[usr]: Kuchiyose Suraggu!"
					usr.stamina -= usr.stamina/5
					usr.chakra-=1500
					view(4)<<"Katsuyu appears!"
					var/mob/enemy/Katsuyu/M = new/mob/enemy/Katsuyu (locate(usr.x+1,usr.y,usr.z))
					M.owner=usr
					usr.gamaout=1
					M.village=usr.village
					sleep(300)
					usr.gamaout=0
					del(M)
				else
					usr<<"You need over 1500 Chakra to summon Katsuya!"
					return
			else
				usr<<"You are not a mist-nin/ snow-nin / or Aburame!"
				return
mob/verb/Henge_Nojutsu(mob/M in oview(3))
	set category = "Genjutsu"
	set name="Henge No Jutsu"
	if(usr.rest){usr<<"Not while resting!";return 0}
	if(usr.dead){usr<<"Not while in the hospital!";return 0}
	if(usr.invisibility)return 0
	if(M.invisibility)return 0
	if(M.name=="Kyuubi (NPC)")return 0
	if(M.name=="Gamabunta")return 0
	if(M.name=="Manda")return 0
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return 0}
	if(!usr.bunshin)
		if(usr.stamina >= 3)
			if(usr.chakra > 3)
				for (var/v in usr.vars)
					view(6) << "<font size = 2>[usr.name]:<font color = blue><i>Henge no Jutsu !!!!"
					usr.chakra -= 3
					var/list/O = usr.overlays.Copy()
					usr.overlays = usr.overlays.Remove(usr.overlays)
					tempb = usr.icon
					tempn = usr.name
					usr.icon = M.icon
					usr.icon_state=M.icon_state
					tempv = usr.vars[v]
					usr.vars[v] = M.vars[v]
					usr.overlays-=usr.overlays
					usr << "You transformed into [M.name]"
					usr.overlays+=M.overlays
					usr.stamina -= 3
					usr.bunshin = 1
					sleep(100)
					usr << "You return to normal."
					usr.overlays-=usr.overlays
					usr.vars[v] = tempv
					usr.name = tempn
					usr.icon = tempb
					sleep(10)
					usr.overlays = O.Copy()
					usr.icon_state=""
					usr.bunshin = 0
					return
			else
				usr << "You dont have enough chakra to use this move."
		else
			usr << "You are too tired to do this."
	else
		usr << "You must wait before using this move again."


mob/Jutsu/verb/Kawarimi()
	set category = "Ninjutsu"
	set name="Kawarimi No Jutsu"
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.chakra > 2)
		view() << "<font color = red>[usr.name] <font color = white>disappears and a log is in their place!"
		var/wood=new/obj/wood (locate(usr.x+1,usr.y,usr.z))
		sleep(10)
		del(wood)
		var/wood2 = new/obj/wood2 (locate(usr.x+1,usr.y,usr.z))
		usr.chakra -= 10
		usr.stamina -= 12
		usr.invisibility = 1
		usr.Move(locate(usr.x,usr.y+4,usr.z))
		sleep(30)
		usr.invisibility = 0
		sleep(20)
		usr.icon='shinobi.dmi'
		del(wood2)
	else
		usr << "You dont have enough chakra to use this move"



mob/Jutsu/verb/WaterClone()
	set category = "Ninjutsu"
	set name="Mizu Bunshin No Jutsu"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(usr.stamina <=10){usr<<"You are too tired to do this.";return}
	if(usr.clonescreated >=5){usr<<"You cant have more than 5 bunshins created.";return}
	if(usr.chakra > 10)
		var/mob/enemy/Clone/M = new/mob/enemy/Clone (locate(usr.x+1,usr.y,usr.z))
		view(6) << "<font size = 2>[usr.name]:<font color = blue><i>Water Clone no Jutsu !!!!"
		M.name = usr.name
		M.icon='shinobi.dmi'
		M.level=usr.level
		M.speed=usr.speed
		M.atkstr=usr.atkstr
		M.Def=usr.Def
		usr.clonescreated++
		flick("mizu-summon",M)
		M.icon_state = "standing"
		M.health = usr.health
		M.village=usr.village
		M.owner=usr
		usr.stamina -= usr.stamina/2
		usr.chakra -=9
		sleep(300)
		usr.clonescreated--
		del(M)
	else
		usr << "You dont have enough chakra to use this move"
		return


mob/Jutsu/verb/Oboro()
	set category = "Ninjutsu"
	set name="Oboro Bunshin no Jutsu"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(usr.stamina <=10){usr<<"You are too tired to do this.";return}
	if(usr.clonescreated >=10){usr<<"You cant have more than 10 bunshins created.";return}
	if(usr.chakra > 700)
		var/mob/enemy/Clone/M = new/mob/enemy/Clone (locate(usr.x+1,usr.y,usr.z))
		view(6) << "<font size = 2>[usr.name]:<font color = blue><i>Oboro Bunshin no Jutsu !!!!"
		M.name = usr.name
		M.icon='shinobi.dmi'
		M.level=usr.level/2
		M.speed=usr.speed/2
		M.atkstr=usr.atkstr/2
		M.Def=usr.Def/2
		usr.clonescreated++
		flick("mizu-summon",M)
		M.icon_state = "Oboro"
		M.health = usr.health/2
		M.village=usr.village
		M.owner=usr
		usr.stamina -= usr.stamina/2
		usr.chakra -=9
		sleep(300)
		usr.clonescreated--
		del(M)
	else
		usr << "You dont have enough chakra to use this move (700 Needed)"
		return

mob/Jutsu/verb/SunaBunshin()
	set category = "Ninjutsu"
	set name="Suna Bunshin no Jutsu"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(usr.stamina <=10){usr<<"You are too tired to do this.";return}
	if(usr.clonescreated >=10){usr<<"You cant have more than 10 bunshins created.";return}
	if(usr.chakra > 700)
		var/mob/enemy/Clone/M = new/mob/enemy/Clone (locate(usr.x+1,usr.y,usr.z))
		view(6) << "<font size = 2>[usr.name]:<font color = blue><i>Suna Bunshin no Jutsu !!!!"
		M.name = usr.name
		M.icon='shinobi.dmi'
		M.owner=usr
		M.level=usr.level/2
		M.speed=usr.speed/2
		M.atkstr=usr.atkstr/2
		M.Def=usr.Def/2
		usr.clonescreated++
		M.icon_state = "suna"
		M.health = usr.health/2
		M.village=usr.village
		usr.stamina -= usr.stamina/2
		usr.chakra -=9
		sleep(300)
		usr.clonescreated--
		del(M)
	else
		usr << "You dont have enough chakra to use this move (700 Needed)"
		return

mob/Jutsu/verb/SexyNojutsu(mob/M in oview(6))
	set category = "Genjutsu"
	set name="Oiroke No Jutsu"
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}
	if(!M.client)return
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.rest){usr<<"They are resting!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}
	if(!usr.sexy)
		if(usr.chakra > 3)
			view(6) << "<font size = 2>[usr.name]:<font color = blue><i>Oiroke no Jutsu !!!!"
			flick("sexy",usr)
			usr.chakra -= 3
			M.move = 1
			M << "[usr.name] has stunned you using Oiroke No Jutsu."
			usr.sexy = 1
			sleep(100)
			M.move = 0
			usr.sexy = 0
	else
		usr << "You must wait before using this move again."

mob/Jutsu/verb/Kanashibari(mob/M in oview(6))
	set category = "Ninjutsu"
	set name="Kanashibari no Jutsu"
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}

	if(!M.client)return
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}
	if(M.rest){usr<<"They are resting!";return}
	if(!usr.sexy)
		if(usr.chakra > 300)
			view(6) << "<font size = 2>[usr.name]:<font color = blue><i>Kanashibari no Jutsu !"
			usr.chakra -= usr.chakra/4
			M.move = 1
			M << "[usr.name] has stunned your body."
			usr.sexy = 1
			sleep(200)
			M.move = 0
			usr.sexy = 0
		else
			usr << "You need more chakra! (300+ Needed)"


mob/Jutsu/verb/KageBunshin_Nojutsu()
	set category = "Genjutsu"
	set name="Kage Bunshin No Jutsu"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(usr.clonescreated >=5){usr<<"You cant have more than 5 bunshins created.";return}
	if(usr.stamina <=10){usr<<"You are too tired to do this.";return}
	if(usr.chakra > 10)
		var/mob/enemy/Clone/M = new/mob/enemy/Clone (locate(usr.x+1,usr.y,usr.z))
		view(6) << "<font size = 2>[usr.name]:<font color = blue><i>Kage Bunshin no Jutsu !!!!"
		M.name = usr.name
		M.icon='shinobi.dmi'
		M.level = usr.level
		M.owner=usr
		M.icon_state="smoke"
		usr.clonescreated++
		usr.stamina -= usr.stamina/4
		usr.chakra -=9
		M.village=usr.village
		M.Def=usr.Def
		sleep(10)
		M.icon_state=""
		M.overlays = usr.overlays
		M.health = usr.health
		M.atkstr= usr.atkstr
		M.expgive = 1
		M.Def=usr.Def
		sleep(300)
		usr.clonescreated--
		del(M)
		return
	else
		usr << "You dont have enough chakra to use this move. (10)"
		return

mob/Jutsu/verb/TajuuKageBunshin_Nojutsu()
	set category = "Genjutsu"
	set name="Tajuu Kage Bunshin No Jutsu"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(usr.clonescreated >=5){usr<<"You cant have more than 5 bunshins created.";return}
	if(usr.stamina <=10){usr<<"You are too tired to do this.";return}
	if(usr.chakra > 1000)
		var/mob/enemy/Clone/M =  new/mob/enemy/Clone (locate(usr.x+1,usr.y,usr.z))
		var/mob/enemy/Clone/M2 = new/mob/enemy/Clone (locate(usr.x+3,usr.y,usr.z))
		var/mob/enemy/Clone/M3 = new/mob/enemy/Clone (locate(usr.x+2,usr.y,usr.z))
		var/mob/enemy/Clone/M4 = new/mob/enemy/Clone (locate(usr.x+1,usr.y-1,usr.z))
		var/mob/enemy/Clone/M5 = new/mob/enemy/Clone (locate(usr.x+1,usr.y+2,usr.z))
		var/mob/enemy/Clone/M6 = new/mob/enemy/Clone (locate(usr.x+1,usr.y-3,usr.z))
		var/mob/enemy/Clone/M7 = new/mob/enemy/Clone (locate(usr.x+1,usr.y+1,usr.z))

		view(6) << "<font size = 2>[usr.name]:<font color = blue><i>Tajuu Kage Bunshin no Jutsu !!!!"
		M.name = usr.name
		M.icon='shinobi.dmi'
		M.level = usr.level
		M.owner=usr
		M.icon_state="smoke"
		usr.clonescreated++
		usr.stamina -= usr.stamina/4
		usr.chakra -=1000
		M.village=usr.village
		M.Def=usr.Def
		sleep(10)
		M.icon_state=""
		M.overlays = usr.overlays
		M.health = usr.health
		M.atkstr= usr.atkstr
		M.expgive = 1
		M.Def=usr.Def
		M2.name = usr.name
		M2.icon='shinobi.dmi'
		M2.level = usr.level
		M2.owner=usr
		M2.icon_state="smoke"
		usr.clonescreated++
		usr.stamina -= usr.stamina/4
		usr.chakra -=1000
		M2.village=usr.village
		M2.Def=usr.Def
		sleep(10)
		M2.icon_state=""
		M2.overlays = usr.overlays
		M2.health = usr.health
		M2.atkstr= usr.atkstr
		M2.expgive = 1
		M2.Def=usr.Def
		M3.name = usr.name
		M3.icon='shinobi.dmi'
		M3.level = usr.level
		M3.owner=usr
		M3.icon_state="smoke"
		usr.clonescreated++
		usr.stamina -= usr.stamina/4
		usr.chakra -=1000
		M3.village=usr.village
		M3.Def=usr.Def
		sleep(10)
		M3.icon_state=""
		M3.overlays = usr.overlays
		M3.health = usr.health
		M3.atkstr= usr.atkstr
		M3.expgive = 1
		M3.Def=usr.Def
		M4.name = usr.name
		M4.icon='shinobi.dmi'
		M4.level = usr.level
		M4.owner=usr
		M4.icon_state="smoke"
		usr.clonescreated++
		usr.stamina -= usr.stamina/4
		usr.chakra -=1000
		M4.village=usr.village
		M4.Def=usr.Def
		sleep(10)
		M4.icon_state=""
		M4.overlays = usr.overlays
		M4.health = usr.health
		M4.atkstr= usr.atkstr
		M4.expgive = 1
		M4.Def=usr.Def

		M5.name = usr.name
		M5.icon='shinobi.dmi'
		M5.level = usr.level
		M5.owner=usr
		M5.icon_state="smoke"
		usr.clonescreated++
		usr.stamina -= usr.stamina/4
		usr.chakra -=1000
		M5.village=usr.village
		M5.Def=usr.Def
		sleep(10)
		M5.icon_state=""
		M5.overlays = usr.overlays
		M5.health = usr.health
		M5.atkstr= usr.atkstr
		M5.expgive = 1
		M5.Def=usr.Def
		M6.name = usr.name
		M6.icon='shinobi.dmi'
		M6.level = usr.level
		M6.owner=usr
		M6.icon_state="smoke"
		usr.clonescreated++
		usr.stamina -= usr.stamina/4
		usr.chakra -=1000
		M6.village=usr.village
		M6.Def=usr.Def
		sleep(10)
		M6.icon_state=""
		M6.overlays = usr.overlays
		M6.health = usr.health
		M6.atkstr= usr.atkstr
		M6.expgive = 1
		M6.Def=usr.Def
		M7.name = usr.name
		M7.icon='shinobi.dmi'
		M7.level = usr.level
		M7.owner=usr
		M7.icon_state="smoke"
		usr.clonescreated++
		usr.stamina -= usr.stamina/4
		usr.chakra -=1000
		M7.village=usr.village
		M.Def=usr.Def
		sleep(10)
		M7.icon_state=""
		M7.overlays = usr.overlays
		M7.health = usr.health
		M7.atkstr= usr.atkstr
		M7.expgive = 1
		M7.Def=usr.Def
		sleep(300)
		usr.clonescreated-=7
		for(var/mob/enemy/Clone/E)
			if(E.owner==src)
				del(E)
		return
	else
		usr << "You dont have enough chakra to use this move. (1000)"
		return


mob/Jutsu/verb
	sharingan(mob/M in oview(6))
		set category = "Doujutsu"
		set name = "Sharingan"
		if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
		if(usr.rest){usr<<"Not while resting!";return}
		if(usr.dead){usr<<"Not while in the hospital!";return}
		if(M.dead){usr<<"Not while in the hospital!";return}
		if(!M.client){usr<<"Not on an NPC!";return}
		if(M.npc){usr<<"Not on an NPC!";return}
		if(M.Clan=="Hyuuga"){usr<<"Their Byakugan blocks your sharingan!";return}
		if(M.iskage){usr<<"Not on a kage!";return}
		if(M.village=="Sound Village"){usr<<"Their cursed seal blocks your sharingan!";return}
		if(M.haskyuubi){usr<<"Their demon blocks your sharingan!";return}
		if(M.hasshukaku){usr<<"Their demon blocks your sharingan!";return}
		if(M.Clan=="Kaguya"){usr<<"Their powers block your sharingan!";return}
		if(usr.chakra<usr.maxchakra){usr<<"Chakra is too low!";return}
		if(usr.Cseal){src<<"You must revert from the cursed-seal before using this!";return}
		if(usr.MangekyouUse){src<<"You must revert from the mangekyou before using this!";return}
		if(M.MangekyouUse){src<<"Their Mangekyou defeats your sharingan...";return}
		if(usr.KyuubiUse){src<<"You must revert before using this!";return}
		if(usr.ShukakuUse){return 0}
		else
			if(!usr.SharinganUse)
				usr.SharinganUse = 1
				usr.icon_state="sharingan"
				usr.sexy=0
				usr.verbs+= new /mob/Jutsu/verb/sharinganrevert
				usr.techniquesBACKUP = usr.techniques.Copy()
				sleep(10)
				usr.techniques1=M.techniques.Copy()
				usr.techniques.Add(usr.techniques1)
				for (var/t in usr.techniques) usr.verbs += t
			else
				usr<<"You already are in sharingan form!"

mob/Jutsu/verb/sharinganrevert()
	set category = "Doujutsu"
	set name = "Sharingan (Revert)"
	if(usr.SharinganUse)
		for (var/t in usr.techniques) usr.verbs -= t
		sleep(10)
		usr.techniques.Remove(usr.techniques1)
		sleep(10)
		usr.techniques = usr.techniquesBACKUP.Copy()
		sleep(10)
		for (var/t in usr.techniques) usr.verbs += t
		sleep(10)
		usr<<"Sharingan Deactivated!"
		usr.SharinganUse = 0
		usr.chakra=0
		usr.icon_state=""
		usr.stamina=0
		usr.sexy=0
		usr.verbs-= new /mob/Jutsu/verb/sharinganrevert
		usr.Save()


mob
	proc
		Byakugan_skill()
			src.client.view = 8
			src.verbs+= new /mob/Jutsu/verb/Byakugan2
			src.icon_state="byakugan"
			src << "[src.name]: Byakugan!"
			src.BackUpStr = src.atkstr
			src.atkstr = src.atkstr * (rand(2,3))
			src.BackUpDef = src.Def
			src.Def = src.Def * (rand(2,3))
			src.BackUpSpeed = usr.speed
			src.speed = src.speed * (rand(2,3))
			src.stamina = src.stamina * (rand(2,3))


mob/Jutsu/verb
	Byakugan()
		set category = "Doujutsu"
		set name = "Byakugan"
		if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
		if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
		if(usr.rest){usr<<"Not while resting!";return}
		if(usr.dead){usr<<"Not while in the hospital!";return}
		if(usr.Cseal){src<<"You must revert from the cursed-seal before using this!";return}
		if(usr.KyuubiUse){src<<"You must revert before using this!";return}
		if(usr.ShukakuUse){return 0}
		if(usr.usedhero){src<<"You must revert from hero-water before using this!";return}
		if(usr.ByakuganUse){usr << "Your Byakugan is already activated!";return}
		else
			usr.ByakuganUse = 1
			spawn(1) usr.Byakugan_skill()

mob/Jutsu/verb
	Byakugan2()
		set category = "Doujutsu"
		set name = "Byakugan (Revert)"
		if(usr.ByakuganUse)
			usr.atkstr = usr.BackUpStr
			usr.Def = usr.BackUpDef
			usr.speed = usr.BackUpSpeed
			usr.ByakuganUse=0
			usr.chakra=0
			usr.stamina= 0
			usr<<"Byakugan de-actived!"
			usr.icon_state=""
			usr.verbs-= new /mob/Jutsu/verb/Byakugan2
			usr.client.view = 6
			usr.Save()

mob/Jutsu/verb/Chiyute(mob/M in oview(6))
	set category = "Ninjutsu"
	set name ="Chiyute No Jutsu"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(!usr.sexy)
		if(usr.chakra>100)

			if(M.health >= 50)
				usr<<"They don't need to be healed."
			if(M.health <= 10)
				view(4)<<"[usr.name]: Chiyute No Jutsu!"
				M.health+=M.maxhealth/2
				usr.chakra-=usr.maxchakra/2
				usr.sexy=1
				sleep(100)
				usr.sexy=0
			else
				usr<<"Their health must be under 10 to heal them."
		else
			usr<<"Not enough chakra (100 Needed)"


mob/Jutsu/verb/Souja(mob/M in get_step(usr,dir))
	set category="Ninjutsu"
	set name="Souja Sousai no Jutsu"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}
	if(!M.client)return
	if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}

	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(usr.chakra>500)
		switch(alert("Are you sure to use Souja Sousai No Jutsu on [M]? IT WILL  NEGATIVELY AFFECT YOUR STATS.","","Yes","No"))
			if("Yes")
				usr.chakra-=500
				M.move=1
				view(3)<<"[usr.name]: Its OVER!"
				view(3)<<"[usr.name]: Souja Sousai no Jutsu!!"
				M.health=0
				usr.health=0
				usr.level-=15
				usr.atkstr=usr.atkstr/5
				usr.maxchakra=usr.maxchakra/5
				usr.deathcheck(M)
				usr<<"As a side effect for using Souja Sousai no Jutsu your stats have been negatively altered."
				usr.SpawnV()
				usr.Save()
			else
				usr<<"Okay, Good choice!"
	else
		usr<<"Not enough chakra (500 Needed)"

mob/Jutsu/verb/Goukakyuu(mob/M in oview(usr,dir))
	set category = "Ninjutsu"
	set name="Goukakyuu No Jutsu"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}

	if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(!usr.sexy)
		if(usr.chakra > 350)
			usr.move=1
			usr.chakra-=usr.chakra/2
			M.move=1
			view(3)<<"[usr.name]: Goukakyuu No Jutsu!"
			M.overlays+='goukakyuu.dmi'
			M.health-=usr.chakra/3
			usr.deathcheck(M)
			sleep(100)
			usr.sexy=1
			sleep(10)
			M.overlays-='goukakyuu.dmi'
			M.move=0
			usr.move=0
			usr.sexy=0

		else
			usr<<"Not enough chakra (Need 350)"

mob/Jutsu/verb/Housenka(mob/M in oview(6))
	set category = "Ninjutsu"
	set name="Housenka no Jutsu"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}
	if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}

	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(!usr.sexy)
		if(usr.chakra > 150)
			view(3)<<"[usr.name]: Housenka no Jutsu!"
			var/obj/Housenka/O = new /obj/Housenka(usr.loc)
			walk_to(O,M.loc)
			usr.chakra-=usr.chakra/2
			M.health-=usr.chakra/3
			sleep(10)
			usr.sexy=0
			usr.deathcheck(M)
			del(O)
		else
			usr<<"Not enough chakra (Need 150)"

obj/Housenka
	icon = 'Housenka.dmi'
	density=0

mob/Jutsu/verb/Kuro(mob/M in oview(6))
	set category = "Ninjutsu"
	set name="Ninpou Kuro Tatsumaki"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}
	if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}

	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(!usr.sexy)
		if(usr.chakra > 1500)
			usr.sexy=1
			view(3)<<"[usr.name]: Ninpou Kuro Tatsumaki!"
			var/obj/Kuro/O = new /obj/Kuro(usr.loc)
			walk_to(O,M.loc)
			usr.chakra-=usr.chakra/2
			M.health-=usr.chakra/3
			sleep(10)
			usr.sexy=0
			usr.deathcheck(M)
			del(O)
		else
			usr<<"Not enough chakra (Need 1,500)"

obj/Kuro
	icon = 'Kuro.dmi'
	density=0

obj/Kakuro
	icon = 'Housenka.dmi'
	icon_state="Kakuro"
	density=0

mob/Jutsu/verb/Kakuro(mob/M in oview(6))
	set category = "Ninjutsu"
	set name="Kakuro no Jutsu"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}
	if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}

	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(!usr.sexy)
		if(usr.chakra > 250)
			usr.sexy=1
			view(3)<<"[usr.name]: Kakuro no Jutsu!"
			var/obj/Kakuro/O = new /obj/Kakuro(usr.loc)
			walk_to(O,M.loc)
			usr.chakra-=usr.chakra/2
			M.health-=usr.chakra/3
			sleep(10)
			usr.sexy=0
			usr.deathcheck(M)
			del(O)
		else
			usr<<"Not enough chakra (Need 250)"


mob/Jutsu/verb/Sabaku(mob/M in oview(3))
	set category="Ninjutsu"
	set name="Sabaku Sousou"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}
	if(!M.client)return
	if(M.npc){usr<<"Cannot attack an NPC!";return}

	if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(usr.sexy)
		usr<<"You already used this move, wait a few seconds before using it again!"
	else
		if(!usr.sexy)
			if(usr.chakra>500)
				usr.chakra-=500
				M.overlays+='sousou.dmi'
				M.move=1
				if(prob(77)&&!M.dead)
					view(3)<<"[usr.name]: Its time to die..."
					view(3)<<"[usr.name]: Sabaku Sousou!"
					sleep(10)
					M.health=0
					M.sexy=1
					sleep(10)
					M.overlays-='sousou.dmi'
					usr.deathcheck(M)
					M.sexy=0
					M.move=0
				else
					view(3)<<"[usr.name]: Its time to die..."
					view(3)<<"[usr.name]: Sabaku Sousou!"
					sleep(10)
					M.health-=M.health/2
					M.sexy=1
					sleep(10)
					M.overlays-='sousou.dmi'
					usr.deathcheck(M)
					M.sexy=0
					M.move=0

		else
			usr<<"Not enough chakra (Need 500)"


mob/Jutsu/verb/Suna()
	set category="Ninjutsu"
	set name="Suna no Muya"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(!usr.sexy)
		if(usr.chakra>550)
			usr.chakra-=550
			usr.move=1
			usr.INSUNA=1
			usr.sexy=1
			usr.overlays+='suna.dmi'
			view(3)<<"[usr.name]: Think you can touch me..."
			view(3)<<"[usr.name]: Suna no Muya!"
			sleep(100)
			usr.overlays-='suna.dmi'
			usr.move=0
			usr.INSUNA=0
			usr.sexy=0
		else
			usr<<"Not enough chakra (Need 550)"

mob/Jutsu/verb/SabakuKyuu(mob/M in oview(6))
	set category= "Ninjutsu"
	set name= "Sabaku Kyuu"
	if(global.roleplay)
		usr<<"You cannot during the attack on a village..."
		return
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}
	if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
	if(!M)return
	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(!usr.sexy)
		if(usr.chakra>150)
			M.move=1
			usr.chakra-=M.chakra/2
			usr.sexy=1
			M.health-=M.chakra/2
			M.overlays+='kyuu.dmi'
			view(3)<<"[usr.name]: Sabaku Kyuu!"
			M.INKYUU=1
			sleep(100)
			M.overlays-='kyuu.dmi'
			M.INKYUU=0
			M.move=0
			usr.sexy=0
			usr.deathcheck(M)
		else
			usr<<"Not enough chakra (Need 150)"

mob/Jutsu/verb/Hijutsu(mob/M in oview(6))
	set category="Ninjutsu"
	set name="Hijutsu Makyou Hyoushou"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}
	if(!M.client)return
	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}
	if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
	if(!usr.sexy)
		if(usr.chakra>550)
			usr.chakra-=M.chakra
			usr.sexy=1
			view(3)<<"[usr.name]: Hijutsu Makyou Hyoushou!"
			M.move=1
			usr.move=1
			M.INHIJUTSU=1
			var/obj/Mirror/A =new (locate(M.x,M.y-1,M.z))
			var/obj/Mirror/B =new (locate(M.x+1,M.y,M.z))
			var/obj/Mirror/C =new (locate(M.x,M.y+1,M.z))
			var/obj/Mirror/D =new (locate(M.x-1,M.y,M.z))
			sleep(100)
			M.health-=usr.chakra/2
			M.INHIJUTSU=0
			usr.move=0
			usr.sexy=0
			usr.deathcheck(M)
			del(A)
			del(B)
			del(C)
			del(D)
		else
			usr<<"Not enough chakra (You need 550)"

obj/Mirror
	icon = 'mirror.dmi'
	density=1


obj/Mist
	icon='mist.dmi'
	layer = MOB_LAYER+52




mob/Jutsu/verb/Kirigakure()
	set category="Ninjutsu"
	set name="Kirigakure no Jutsu"
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(global.roleplay)
		usr<<"You cannot during the attack on a village..."
		return
	if(!usr.sexy)
		if(usr.chakra>150)
			usr.chakra-=usr.chakra/2
			view(10)<<"[usr.name]: Kirigakure no Jutsu!"
			for(var/turf/T in range(6))
				var/obj/Mist/T2 = new /obj/Mist
				T.overlays+= T2
				usr.sexy=0
				for(var/mob/M in orange(6))
					if(M.INKYUU){usr<<"You cannot attack [M] They are being hit with Sabaku Kyuu";return}
					if(M.INSUNA){usr<<"You cannot break through [M]'s barrior!";return}
					if(M.INHIJUTSU){usr<<"Cannot attack, [M] is locked into Mirrors!";return}
					M.health-=M.health/3
					usr.sexy=0
					usr.deathcheck(M)
				spawn(600*2)
				T.overlays-=T2
		else
			usr<<"Not enough chakra! (Need 150)"

mob/Jutsu/verb/Rasengan(mob/M in oview(4))
	set category="Ninjutsu"
	set name="Rasengan"
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}
	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}

	if(!usr.sexy)
		if(usr.chakra>350)
			usr.chakra-=usr.chakra/2
			usr.sexy=1
			usr.icon_state="rasengan"
			usr.move=1
			sleep(10)
			if(M in oview(4))
				if(!M.dead)
					view(4)<<"[usr.name]: Rasengan!"
					usr.icon_state=""
					usr.sexy=0
					usr.move=0
					M.health-=usr.chakra
					usr.deathcheck(M)
				else
					usr<<"[M] is out of sight!"
					usr.icon_state=""
					usr.move=0
					usr.sexy=0
			else
				usr<<"[M] is out of sight!"
				usr.icon_state=""
				usr.move=0
				usr.sexy=0
		else
			usr<<"Not Enough Chakra. (Need 350)"


mob/Jutsu/verb/Chidori(mob/M in oview(3))
	set category="Ninjutsu"
	set name="Chidori"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}
	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}
	if(!usr.dead)
		if(usr.chakra>350)
			usr.chakra-=usr.chakra/2
			usr.sexy=1
			usr.icon_state="chidori"
			usr.move=1
			sleep(10)
			if(M in oview(4))
				if(!M.dead)
					view(4)<<"[usr.name]: Chidori!"
					usr.icon_state=""
					usr.sexy=0
					usr.move=0
					M.health-=usr.chakra
					usr.deathcheck(M)
				else
					usr<<"[M] is out of sight!"
					usr.icon_state=""
					usr.move=0
					usr.sexy=0
			else
				usr<<"[M] is out of sight!"
				usr.icon_state=""
				usr.move=0
				usr.sexy=0


		else
			usr<<"Not Enough Chakra. (Need 350)"




mob/Jutsu/verb/Kagemane(mob/M in oview(2))
	set category="Genjutsu"
	set name="Kagemane no Jutsu"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(M.INKAGE){usr<<"They are already being binded by a shadow!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}
	if(!M.client)return
	if(M.npc){usr<<"Cannot attack an NPC!";return}
	if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}

	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(!usr.sexy)
		if(usr.chakra>150)
			usr.chakra-=usr.chakra/3
			usr.sexy=1
			M.move=1
			usr.move=1
			M.INKAGE=1
			view(2)<<"[usr.name]: Kagemane No Jutsu!"
			usr.overlays+= image('kagemane.dmi',"tail")
			M.underlays+= image('kagemane.dmi',"head")
			sleep(300)
			M.underlays-= image('kagemane.dmi',"head")
			usr.overlays-= image('kagemane.dmi',"tail")
			M.move=0
			usr.move=0
			usr.sexy=0
			M.INKAGE=0
		else
			usr<<"Not Enough Chakra. (150 Needed)"

mob/Jutsu/verb/Suiro(mob/M in oview(1))
	set category="Ninjutsu"
	set name="Suirou no Jutsu"
	if(global.roleplay)
		usr<<"You cannot during the attack on a village..."
		return
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(M.INKAGE){usr<<"They are already being binded by a strange force!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}
	if(!M.client)return
	if(M.npc){usr<<"Cannot attack an NPC!";return}
	if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}

	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(!usr.sexy)
		if(usr.chakra>550)
			usr.chakra-=usr.chakra/3
			M.move=1
			M.INKAGE=1
			view(2)<<"[usr.name]: Suirou no Jutsu!"
			M.overlays+= 'waterprison.dmi'
			sleep(200)
			M.overlays-= 'waterprison.dmi'
			M.move=0
			usr.move=0
			M.INKAGE=0
		else
			usr<<"Not Enough Chakra. (550 Needed)"


mob/Jutsu/verb/Tessenka()
	set category="Taijutsu"
	set name="Tessenka no Mai"
	if(usr.shimon){return 0}
	if(usr.kyomon){return 0}
	if(usr.tomon){return 0}
	if(usr.sheimon){return 0}
	if(usr.keimon){return 0}
	if(usr.shomon){return 0}
	if(usr.kumon){return 0}
	if(usr.kaimon){return 0}
	if(usr.seimon){return 0}
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(usr.usedhero){usr<<"You must revert from hero-water before using this!";return}
	if(usr.Cseal){src<<"You must revert from the cursed-seal before using this!";return}
	if(usr.KyuubiUse){src<<"You must revert before using this!";return}
	if(usr.SharinganUse)return 0
	if(usr.ShukakuUse){return 0}
	if(!usr.sexy)
		if(usr.chakra>150&&!usr.Tessenka)
			usr.chakra-=150
			usr.Tessenka=1
			usr.icon_state="mai"
			view(2)<<"[usr.name]: Tessenka no Mai!"
			usr.BackUpStr = usr.atkstr
			usr.atkstr = usr.atkstr * (rand(2,3))
			usr.BackUpDef = usr.Def
			usr.Def = usr.Def * (rand(2,3))
			usr.BackUpSpeed = usr.speed
			usr.speed = usr.speed * (rand(2,3))
			usr.stamina = usr.stamina * (rand(2,3))
			usr.verbs+= new /mob/Jutsu/verb/Tessenka2

		else
			usr<<"Not Enough Chakra. (150 Needed)"

mob/Jutsu/verb/Tessenka2()
	set category="Taijutsu"
	set name="Tessenka no Mai (Revert)"
	if(usr.Tessenka)
		usr.icon_state=""
		usr.move=0
		usr.Tessenka=0
		usr.atkstr = usr.BackUpStr
		usr.Def = usr.BackUpDef
		usr.speed = usr.BackUpSpeed
		usr.stamina=0
		usr.verbs-= new /mob/Jutsu/verb/Tessenka2
		usr<<"The disease kicks in and you loose your power..."
		usr.Save()

mob/Jutsu/verb/Gatsuuga(mob/M in oview(4))
	set category="Taijutsu"
	set name="Gatsuuga"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}
	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}

	if(!usr.sexy)
		if(usr.chakra>350)
			usr.chakra-=350
			usr.sexy=1
			usr.overlays+='gatsuuga.dmi'
			sleep(10)
			if(M in oview(4))
				usr.Move(locate(M.x-1,M.y,M.z))
				view(4)<<"[usr.name]: Gatsuuga!"
				usr.icon_state=""
				usr.sexy=0
				M.health-=usr.chakra
				usr.deathcheck(M)
				usr.overlays-='gatsuuga.dmi'
			else
				usr<<"[M] is out of sight!"
				usr.overlays-='gatsuuga.dmi'
				usr.move=0
				usr.sexy=0


		else
			usr<<"Not Enough Chakra. (350 Needed)"


mob/Jutsu/verb/Suiryuudan(mob/M in oview(6))
	set category = "Ninjutsu"
	set name="Suiryuudan no Jutsu"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	else if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	else if(usr.rest){usr<<"Not while resting!";return}
	else if(usr.dead){usr<<"Not while in the hospital!";return}
	else if(M.dead){usr<<"Not while in the hospital!";return}
	else if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
	else if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	else if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
	else if(M.npc){usr<<"Cannot attack an NPC!";return}
	else if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(!usr.sexy)
		if(usr.chakra > 250)
			view(3)<<"[usr.name]: Suiryuudan no Jutsu!"
			var/mob/Suiryuudan/O = new /mob/Suiryuudan(usr.loc)
			walk_to(O,M.loc)
			usr.chakra-=usr.chakra/2
			M.health-=usr.chakra/2
			sleep(10)
			usr.sexy=0
			usr.deathcheck(M)
			del(O)
		else
			usr<<"Not enough chakra (250 Needed)"

mob/Suiryuudan
	icon = 'suiryuudan.dmi'
	icon_state="head"
	density=0
	New()
		var/image/I = image('suiryuudan.dmi',"body")
		I.pixel_y = -16
		src.overlays += I



mob/Jutsu/verb/Hyouton(mob/M in oview(6))
	set category = "Ninjutsu"
	set name="Hyouton Kokuryuu Boufuufetsu"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}
	if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}
	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}

	if(!usr.sexy)
		if(usr.chakra > 250)
			usr.sexy=1
			view(3)<<"[usr.name]: Hyouton Kokuryuu Boufuufetsu!"
			var/mob/Hyouton/O = new /mob/Hyouton(usr.loc)
			walk_to(O,M.loc)
			usr.chakra-=usr.chakra/2
			M.health-=usr.chakra/2
			sleep(10)
			usr.sexy=0
			usr.deathcheck(M)
			del(O)
		else
			usr<<"Not enough chakra (250 Needed)"

mob/Hyouton
	icon = 'BlackDragon.dmi'
	icon_state="head"
	density=0
	New()
		var/image/I = image('BlackDragon.dmi',"body")
		I.pixel_y = -16
		src.overlays += I

mob/Jutsu/verb/Ryuuka(mob/M in oview(6))
	set category = "Ninjutsu"
	set name="Ryuuka no Jutsu"
	if(!usr)return
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M in oview(usr,6))
		if(M.dead){usr<<"Not while in the hospital!";return}
		if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
		if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
		if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
		if(M.npc){usr<<"Cannot attack an NPC!";return}
		if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
		if(!usr.sexy)
			if(usr.chakra > 250)
				usr.sexy=1
				view(3)<<"[usr.name]: Ryuuka no Jutsu!"
				var/mob/Ryuuka/O = new /mob/Ryuuka(usr.loc)
				walk_to(O,M.loc)
				usr.chakra-=usr.chakra/3
				M.health-=usr.chakra/2
				sleep(10)
				usr.sexy=0
				usr.deathcheck(M)
				del(O)
			else
				usr<<"Not enough chakra (250 Needed)"

mob/Jutsu/verb/Suishou(mob/M in oview(6))
	set category = "Ninjutsu"
	set name="Hijutsu Sensatsu Suishou"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}
	if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}
	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}

	if(!usr.sexy)
		if(usr.chakra > 250)
			usr.sexy=1
			view(3)<<"[usr.name]: Hijutsu Sensatsu Suishou!"
			var/obj/Suishou/O = new /obj/Suishou(usr.loc)
			walk_to(O,M.loc)
			usr.chakra-=usr.chakra/3
			M.health-=usr.chakra/2
			sleep(10)
			usr.sexy=0
			usr.deathcheck(M)
			del(O)
		else
			usr<<"Not enough chakra (250 Needed)"

mob/Jutsu/verb/Hessendan(mob/M in oview(6))
	set category = "Taijutsu"
	set name="Hessendan"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(M in oview(6))
		if(usr.dead){usr<<"Not while in the hospital!";return}
		if(M.dead){usr<<"Not while in the hospital!";return}
		if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
		if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
		if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
		if(M.npc){usr<<"Cannot attack an NPC!";return}
		if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}

		if(!usr.sexy)
			if(usr.chakra > 500)
				usr.sexy=1
				view(3)<<"[usr.name]: Hessendan!"
				var/obj/Hessendan/O = new /obj/Hessendan(usr.loc)
				walk_to(O,M.loc)
				usr.chakra-=usr.chakra/3
				M.health-=usr.chakra/2
				sleep(10)
				usr.sexy=0
				usr.deathcheck(M)
				del(O)
			else
				usr<<"Not enough chakra (500 Needed)"


mob/Jutsu/verb/Suiton(mob/M in oview(6))
	set category = "Ninjutsu"
	set name="Suiton Teppoudama"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}
	if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}
	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}

	if(!usr.sexy)
		if(usr.chakra > 250)
			usr.sexy=1
			view(3)<<"[usr.name]: Suiton Teppoudama!"
			var/obj/Suiton/O = new /obj/Suiton(usr.loc)
			walk_to(O,M.loc)
			usr.chakra-=usr.chakra/3
			M.health-=usr.chakra/2
			sleep(10)
			usr.sexy=0
			usr.deathcheck(M)
			del(O)
		else
			usr<<"Not enough chakra (250 Needed)"

mob/Jutsu/verb/Mugen(mob/M in oview(6))
	set category = "Ninjutsu"
	set name="Mugen Sajin Daitoppa"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(M in oview(6))
		if(usr.dead){usr<<"Not while in the hospital!";return}
		if(M.dead){usr<<"Not while in the hospital!";return}
		if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
		if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
		if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
		if(M.npc){usr<<"Cannot attack an NPC!";return}
		if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
		if(!usr.sexy)
			if(usr.chakra > 550)
				usr.sexy=1
				view(3)<<"[usr.name]: Mugen Sajin Daitoppa!"
				var/obj/Mugen/O = new /obj/Mugen(usr.loc)
				walk_to(O,M.loc)
				usr.chakra-=usr.chakra/3
				M.health-=usr.chakra/2
				sleep(10)
				usr.sexy=0
				usr.deathcheck(M)
				del(O)
			else
				usr<<"Not enough chakra (550 Needed)"

obj/Mugen
	icon = 'suna.dmi'
	icon_state="suna2"
	density=0

obj/Hessendan
	icon = 'Hessedan.dmi'
	density=0

obj/Suishou
	icon = 'needles.dmi'
	icon_state="wneedles"
	density=0

obj/Suiton
	icon = 'needles.dmi'
	icon_state="bullet"
	density=0

mob/Ryuuka
	icon = 'DragonFire.dmi'
	icon_state="head"
	density=0
	New()
		var/image/I = image('DragonFire.dmi',"body")
		I.pixel_y = -16
		src.overlays += I

mob/Jutsu/verb/Kekkai(mob/M in oview(20))
	set category = "Ninjutsu"
	set name="Kekkai Chakra No jutsu"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}
	if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}
	if(!usr.sexy)
		if(usr.chakra > 250)
			usr.sexy=1
			view(3)<<"[usr.name]: Kekkai Chakra No jutsu!"
			var/obj/Kekkai/O = new /obj/Kekkai(usr.loc)
			walk_to(O,M.loc)
			if(!usr) del(O)
			del(O)
			usr.chakra-=250
			M.health-=usr.chakra/2
			usr.deathcheck(M)
			sleep(10)
			var/obj/Kekkai/O2 = new /obj/Kekkai(usr.loc)
			if(!usr) del(O)
			del(O)
			walk_to(O2,M.loc)
			usr.sexy=0

		else
			usr<<"Not enough chakra (250 Needed)"

obj/Kekkai
	icon = 'Kekkai.dmi'
	icon_state="head"
	density=0
	New()
		var/image/I = image('Kekkai.dmi')
		I.pixel_y = -16
		src.overlays += I
		sleep(100)
		del(src)




mob/Jutsu/verb/Garouga(mob/M in oview(4))
	set category="Taijutsu"
	set name="Garouga"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}
	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(!usr.sexy)
		if(usr.chakra>450)
			usr.chakra-=450
			usr.sexy=1
			usr.overlays+='garouga.dmi'
			sleep(10)
			if(M in oview(4))
				usr.Move(locate(M.x-1,M.y,M.z))
				view(4)<<"[usr.name]: Garouga!"
				usr.icon_state=""
				usr.sexy=0
				M.health-=usr.chakra
				usr.deathcheck(M)
				usr.overlays-='garouga.dmi'
			else
				usr<<"[M] is out of sight!"
				usr.overlays-='garouga.dmi'
				usr.move=0
				usr.sexy=0

		else
			usr<<"Not Enough Chakra. (450 Needed)"

mob/proc/bite()
	src << "Orochimaru attempts to bite..."
	if(prob(7))
		switch(input("You have been bitten by orochimaru.")in list("Try to Survive","Die"))
			if("Try to Survive")
				if(prob(10))
					if(!src.learn_seal)
						src.verbs+= new/mob/Jutsu/verb/CSeal()
						src.techniques.Add(new/mob/Jutsu/verb/CSeal)
						src.learn_seal = 1
						src << "You have been killed by the curse seal but you retain its power"
				else
					src<<"You have been killed by the cursed seal and failed to retain its power"

			if("Die")
				src.SpawnV()
	else
		src << "Orochimaru misses the bite as you walk through the door."
		return 0


mob/Jutsu/verb/CSeal()
	set category="Ninjutsu"
	set name="Active Cursed Seal"
	if(usr.shimon){return 0}
	if(usr.kyomon){return 0}
	if(usr.tomon){return 0}
	if(usr.sheimon){return 0}
	if(usr.keimon){return 0}
	if(usr.shomon){return 0}
	if(usr.kumon){return 0}
	if(usr.kaimon){return 0}
	if(usr.seimon){return 0}
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.Tessenka){usr<<"You must revert from Tessenka before using cursed seal!";return}
	if(usr.ByakuganUse){usr<<"You must revert from Byakugan before using cursed seal!";return}
	if(usr.SharinganUse){usr<<"You must revert from Sharingan before using cursed seal!";return}
	if(usr.usedhero){usr<<"You must revert from hero-water before using this!";return}
	if(usr.MangekyouUse){src<<"You must revert from Sharingan before saving!";return}
	if(usr.KyuubiUse){src<<"You must revert before using this!";return}
	if(usr.ShukakuUse){return 0}
	if(usr.village=="Sound Village")
		if(usr.Cseal)
			usr << "Your Cursed Seal is now deactivated!"
			usr.overlays-='cursedseal.dmi'
			usr.atkstr = usr.BackUpStr
			usr.Def = usr.BackUpDef
			usr.speed = usr.BackUpSpeed
			usr.Cseal=0
			usr.stamina= 0
			usr.icon_state=""
			return
		else
			if(!usr.sexy)
				if(usr.chakra>500)
					usr.chakra-=500
					usr.sexy=1
					usr.Cseal=1
					flick("curse-seal-form",usr)
					usr.overlays+='cursedseal.dmi'
					view(2)<<"[usr.name]: Cursed Seal Activate!"
					usr.BackUpStr = usr.atkstr
					usr.atkstr = usr.atkstr * (rand(2,3))
					usr.BackUpDef = usr.Def
					usr.Def = usr.Def * (rand(2,3))
					usr.BackUpSpeed = usr.speed
					usr.speed = usr.speed * (rand(2,3))
					usr.stamina = usr.stamina * (rand(2,3))
					sleep(10)
					usr.icon_state="curse-seal"
					usr.sexy=0
					usr.verbs+= new /mob/Jutsu/verb/CSeal2
					usr.verbs+= new /mob/Jutsu/verb/CSealForm2
			else
				usr<<"Not Enough Chakra."

mob/Jutsu/verb/CSealForm2()
	set category="Ninjutsu"
	set name="Active Stage-2 Cursed Seal"
	if(usr.shimon){return 0}
	if(usr.kyomon){return 0}
	if(usr.tomon){return 0}
	if(usr.sheimon){return 0}
	if(usr.keimon){return 0}
	if(usr.shomon){return 0}
	if(usr.kumon){return 0}
	if(usr.kaimon){return 0}
	if(usr.seimon){return 0}
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.Tessenka){usr<<"You must revert from Tessenka before using cursed seal!";return}
	if(usr.ByakuganUse){usr<<"You must revert from Byakugan before using cursed seal!";return}
	if(usr.SharinganUse){usr<<"You must revert from Sharingan before using cursed seal!";return}
	if(usr.usedhero){usr<<"You must revert from hero-water before using this!";return}
	if(usr.MangekyouUse){src<<"You must revert from Sharingan before saving!";return}
	if(usr.KyuubiUse){src<<"You must revert before using this!";return}
	if(usr.ShukakuUse){return 0}

	if(usr.Cseal&&!usr.Cseal2)
		if(usr.chakra>=2500)
			usr.icon_state="cs2"
			usr.overlays-='cursedseal.dmi'
			usr.move=0
			var/list/O = usr.overlays.Copy()
			usr.overlays = usr.overlays.Remove(usr.overlays)
			usr.chakra = usr.chakra * (rand(3,6))
			usr.stamina = usr.stamina * (rand(3,5))
			usr.health = usr.health * (rand(3,5))
			usr.Cseal=1
			usr.Cseal2=1
			usr<<"Your chakra has been forced into stage-2"
			sleep(600)
			usr.icon_state=""
			usr.overlays = O.Copy()
			usr.overlays-='cursedseal.dmi'
			usr.move=0
			usr.atkstr = usr.BackUpStr
			usr.Def = usr.BackUpDef
			usr.speed = usr.BackUpSpeed
			usr.health=usr.maxhealth
			usr.chakra=0
			usr.stamina=0
			usr.Cseal=0
			usr.Cseal2=0
			usr<<"Your chakra has drained!"
			usr.verbs-= new /mob/Jutsu/verb/CSeal2
			usr.verbs-= new /mob/Jutsu/verb/CSealForm2
			usr.Save()
		else
			usr<<"You need more chakra (2,500)!"

mob/Jutsu/verb/CSeal2()
	set category="Ninjutsu"
	set name="Deactive Cursed Seal"
	if(usr.Cseal||usr.Cseal2)
		usr.icon_state=""
		usr.overlays-='cursedseal.dmi'
		usr.move=0
		usr.atkstr = usr.BackUpStr
		usr.Def = usr.BackUpDef
		usr.speed = usr.BackUpSpeed
		usr.stamina=0
		usr.chakra=0
		usr.health=usr.maxhealth
		usr.Cseal=0
		usr.Cseal2=0
		usr<<"Your chakra has drained!"
		usr.verbs-= new /mob/Jutsu/verb/CSeal2
		usr.Save()


mob/Jutsu/verb/Asshou(mob/M in oview(1))
	set category="Taijutsu"
	set name="Asshou"
	if(global.roleplay)
		usr<<"You cannot during the attack on a village..."
		return
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.canasshou){usr<<"You must wait a minute before using this move!";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}

	var/damage = usr.atkstr/2
	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}
	view(4) <<"<font color = red><font size = 2>[src]: Asshou!</font>"
	view(4) <<"<font color = red><font size = 2>[M] took [num2text(round(damage,1),7)] damage!"
	M.health-=damage
	M.blood()
	usr.deathcheck(M)
	usr.canasshou=1
	sleep(600)
	usr.canasshou=0

mob/Jutsu/verb/Shoushitsu(mob/M in oview(1))
	set category="Taijutsu"
	set name="Shoushitsu"
	if(global.roleplay)
		usr<<"You cannot during the attack on a village..."
		return
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}

	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.canasshou){usr<<"You must wait a minute before using this move!";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}

	var/damage = usr.atkstr+usr.speed/2
	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}
	view(4) <<"<font color = red><font size = 2>[src]: Shoushitsu!</font>"
	view(4) <<"<font color = red><font size = 2>[M] took [num2text(round(damage,1),7)] damage!"
	M.health-=damage
	M.blood()
	usr.deathcheck(M)
	usr.canasshou=1
	sleep(600)
	usr.canasshou=0

mob/Jutsu/verb/Tokken(mob/M in oview(1))
	set category="Taijutsu"
	set name="Tokken"
	if(global.roleplay)
		usr<<"You cannot during the attack on a village..."
		return
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}

	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.canasshou){usr<<"You must wait a 30 seconds before using this move again!";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}

	var/damage = usr.stamina/2+usr.atkstr/2
	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}
	view(4) <<"<font color = red><font size = 2>[src]: Tokken!</font>"
	view(4) <<"<font color = red><font size = 2>[M] took [num2text(round(damage,1),7)] damage!"
	M.health-=damage
	M.blood()
	usr.deathcheck(M)
	usr.canasshou=1
	sleep(300)
	usr.canasshou=0

mob/Jutsu/verb/Houshou(mob/M in oview(1))
	set category="Taijutsu"
	set name="Houshou"
	if(global.roleplay)
		usr<<"You cannot during the attack on a village..."
		return
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}

	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.canasshou){usr<<"You must wait a 30 seconds before using this move again!";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}

	var/damage = usr.stamina/2+usr.speed/2
	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}
	view(4) <<"<font color = red><font size = 2>[src]: Houshou!</font>"
	view(4) <<"<font color = red><font size = 2>[M] took [num2text(round(damage,1),7)] damage!"
	M.health-=damage
	M.blood()
	usr.deathcheck(M)
	usr.canasshou=1
	sleep(300)
	usr.canasshou=0

mob/Jutsu/verb/Shougeki(mob/M in oview(1))
	set category="Taijutsu"
	set name="Shougeki Shou"
	if(global.roleplay)
		usr<<"You cannot during the attack on a village..."
		return
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(M in oview(6))
		if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
		if(usr.dead){usr<<"Not while in the hospital!";return}
		if(M.dead){usr<<"Not while in the hospital!";return}

		if(usr.rest){usr<<"Not while resting!";return}

		if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
		if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
		var/damage = usr.chakra/2+usr.stamina/2
		if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
		if(M.npc){usr<<"Cannot attack an NPC!";return}
		if(usr.canasshou)
			usr<<"You must wait a 30 seconds before using this move again!"
			return
		else
			view(4) <<"<font color = red><font size = 2>[src]: Shougeki Shou!</font>"
			view(4) <<"<font color = red><font size = 2>[M] took [num2text(round(damage,1),7)] damage!"
			M.health-=damage
			M.blood()
			usr.deathcheck(M)
			usr.canasshou=1
			sleep(300)
			usr.canasshou=0

mob/Jutsu/verb/Gangeki(mob/M in oview(1))
	set category="Taijutsu"
	set name="Gangeki"
	if(global.roleplay)
		usr<<"You cannot during the attack on a village..."
		return
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}

	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.canasshou){usr<<"You must wait a 30 seconds before using this move again!";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
	var/damage = usr.stamina/2
	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}
	if(usr.canasshou)
		usr<<"You must wait a 30 seconds before using this move again!"
		return
	else
		view(4) <<"<font color = red><font size = 2>[src]: Gangeki!</font>"
		view(4) <<"<font color = red><font size = 2>[M] took [num2text(round(damage,1),7)] damage!"
		M.health-=damage
		M.blood()
		usr.deathcheck(M)
		usr.canasshou=1
		sleep(300)
		usr.canasshou=0

mob/Jutsu/verb/TarenKen(mob/M in oview(1))
	set category="Taijutsu"
	set name="Taren Ken"
	if(global.roleplay)
		usr<<"You cannot during the attack on a village..."
		return
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}

	if(usr.rest){usr<<"Not while resting!";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}

	var/damage = usr.speed/2+usr.atkstr/2
	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}
	if(usr.canasshou)
		usr<<"You must wait a 30 seconds before using this move again!"
		return
	else
		view(4) <<"<font color = red><font size = 2>[src]: Taren Ken!</font>"
		view(4) <<"<font color = red><font size = 2>[M] took [num2text(round(damage,1),7)] damage!"
		M.health-=damage
		M.blood()
		usr.deathcheck(M)
		usr.canasshou=1
		sleep(300)
		usr.canasshou=0

mob/Jutsu/verb/SixFourPalmStrike(mob/M in oview(4))
	set category="Taijutsu"
	set name="64 palm-point strike"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}

	if(usr.rest){usr<<"Not while resting!";return}
	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}

	if(!usr.sexy)
		if(usr.chakra>500)
			usr.chakra-=500
			usr.sexy=1
			usr.underlays+='hyuugacircle.dmi'
			sleep(10)
			if(M in oview(9))
				view(4)<<"[usr.name]: 64 palm-point strike!"
				usr.sexy=0
				M.chakra-=M.chakra
				M.health-=M.health/4
				usr.underlays-='hyuugacircle.dmi'
				usr.deathcheck(M)
			else
				usr<<"[M] is out of sight!"
				usr.move=0
				usr.sexy=0
				usr.underlays-='hyuugacircle.dmi'

		else
			usr<<"Not enough chakra! (500 Needed)"

mob/Jutsu/verb/OnetwoEightPalmStrike(mob/M in oview(4))
	set category="Taijutsu"
	set name="128 palm-point strike"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}
	if(usr.dead==null)return
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(!usr.sexy)
		if(usr.chakra>500)
			usr.chakra-=500
			usr.sexy=1
			usr.underlays+='hyuugacircle.dmi'
			sleep(10)
			if(M in oview(9))
				view(4)<<"[usr.name]: 128 palm-point strike!"
				usr.sexy=0
				M.chakra-=M.chakra
				M.health-=usr.chakra/3
				M.health-=0
				usr.underlays-='hyuugacircle.dmi'
				usr.deathcheck(M)
			else
				usr<<"[M] is out of sight!"
				usr.underlays-='hyuugacircle.dmi'
				usr.move=0
				usr.sexy=0
		else
			usr<<"Not enough chakra! (500 Needed)"


mob/Jutsu/verb/Shikakyu(mob/M in oview(4))
	set category="Ninjutsu"
	set name="Shikakyu no Jutsu"
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}

	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}

	if(!usr.sexy)
		if(usr.chakra>450)
			usr.chakra-=450
			usr.sexy=1
			usr.overlays+='enemies.dmi'
			usr.icon_state="dog"
			sleep(10)
			if(M in oview(4))
				view(4)<<"[usr.name]: Shikakyu no Jutsu!"
				usr.icon_state=""
				usr.sexy=0
				M.health-=usr.chakra/2
				usr.deathcheck(M)
				usr.overlays-='enemies.dmi'
				usr.icon_state=""
			else
				usr<<"[M] is out of sight!"
				usr.overlays-='enemies.dmi'
				usr.icon_state=""
				usr.move=0
				usr.sexy=0

		else
			usr<<"Not Enough Chakra. (450 Needed)"






mob/Jutsu/verb/Konchuu()
	set category = "Genjutsu"
	set name = "Mushi Bunshin no Jutsu"
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}

	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.clonescreated >=7){usr<<"You cant have more than 7 bunshins created.";return}
	if(usr.stamina <=10){usr<<"You are too tired to do this.";return}
	if(usr.chakra > 10)
		var/mob/enemy/Clone/M = new/mob/enemy/Clone (locate(usr.x+1,usr.y,usr.z))
		view(6) << "<font size = 2>[usr.name]:<font color = blue><i>Mushi Bunshin no Jutsu !!!!"
		M.name = usr.name
		M.level = usr.level
		M.icon='Kekkai.dmi'
		usr.clonescreated++
		usr.stamina -= usr.stamina/4
		usr.chakra -=9
		M.atkstr=usr.atkstr
		M.Def=usr.Def
		sleep(10)
		M.owner=usr
		M.icon = usr.icon
		M.icon_state=""
		M.overlays = usr.overlays
		M.health = usr.health
		M.atkstr= usr.atkstr
		M.expgive = usr.exp
		sleep(300)
		usr.clonescreated--
		del M
		return
	else
		usr << "You dont have enough chakra to use this move."
		return

mob/Jutsu/verb/Nemurihane()
	set category="Genjutsu"
	set name="Nemurihane"
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(!usr.sexy)
		if(usr.chakra>3500)
			usr.chakra-=usr.chakra/2
			view(10)<<"[usr.name]: Nemurihane!"
			for(var/mob/M in orange(6))
				M.move=1
				M.INKAGE=1
				M<<"You are trapped in [usr]'s Nemurihane! (10 Seconds)"
				usr.sexy=0
				usr.move=0
				spawn(100)
				M.move=0
				M.INKAGE=0
		else
			usr<<"Not enough chakra (YOU NEED 3500!)"

mob/Jutsu/verb
	sharingan2()
		set category = "Doujutsu"
		set name = "Mangekyou Sharingan"
		if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
		if(usr.rest){usr<<"Not while resting!";return}
		if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
		else if(usr.chakra<usr.maxchakra){usr<<"Chakra is too low!";return}
		else if(usr.Cseal){usr<<"You must revert from the cursed-seal before using this!";return}
		else if(usr.SharinganUse){usr<<"You must revert from the sharingan before using this!";return}
		else if(usr.usedhero){usr<<"You must revert from the hero-water before using this!";return}
		else if(usr.KyuubiUse){src<<"You must revert before using this!";return}
		else if(usr.ShukakuUse){return 0}
		else
			if(!usr.MangekyouUse)
				usr.MangekyouUse = 1
				usr.icon_state="sharingan"
				oview(usr)<<"[usr]: Mangekyou Sharingan!"
				usr.sexy=0
				usr.BackUpStr = usr.atkstr
				usr.atkstr = usr.atkstr * (rand(2,3))
				usr.BackUpDef = usr.Def
				usr.Def = usr.Def * (rand(2,3))
				usr.BackUpSpeed = usr.speed
				usr.speed = usr.speed * (rand(2,3))
				usr.stamina = usr.stamina * (rand(2,3))
				usr.verbs+= new/mob/Jutsu/verb/Tsukiyomi()
				usr.verbs+= new/mob/Jutsu/verb/sharinganmr()

mob/Jutsu/verb/Tsukiyomi(mob/M in oview(6))
	set category = "Doujutsu"
	set name = "Tsukiyomi"
	if(global.roleplay)
		usr<<"You cannot during the attack on a village..."
		return
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}

	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(!usr.sexy)
		if(usr.chakra>2550)
			usr.chakra-=usr.chakra/2
			view(10)<<"[usr.name]: Tsukiyomi!"
			if(M.INKYUU){usr<<"You cannot attack [M] They are being hit with Sabaku Kyuu";return}
			if(M.INSUNA){usr<<"You cannot break through [M]'s barrior!";return}
			if(M.INHIJUTSU){usr<<"Cannot attack, [M] is locked into Mirrors!";return}
			if(M.dead){usr<<"Not while in the hospital!";return}
			M.health-=M.health/3
			M.underlays+='Tsukiyomi2.dmi'
			sleep(100)
			M.underlays-='Tsukiyomi2.dmi'
			usr.sexy=0
			usr.deathcheck(M)
		else
			usr<<"Not enough chakra (Need 2550)!"

mob/Jutsu/verb
	sharinganmr()
		set category = "Doujutsu"
		set name = "Mangekyou Sharingan (Revert)"
		if(usr.MangekyouUse)
			usr.icon_state=""
			usr.move=0
			usr.atkstr = usr.BackUpStr
			usr.Def = usr.BackUpDef
			usr.speed = usr.BackUpSpeed
			usr.stamina=0
			usr.chakra=0
			usr<<"Mangekyou has de-activated."
			usr.MangekyouUse=0
			usr.verbs-= new/mob/Jutsu/verb/Tsukiyomi()
			usr.verbs-= new/mob/Jutsu/verb/sharinganmr()



obj/Sand
	icon='ryuusa.dmi'
	layer = MOB_LAYER+52

mob/Jutsu/verb/Ryuusa()
	set category="Ninjutsu"
	set name="Ryuusa Bakuryuu"
	if(global.roleplay)
		usr<<"You cannot during the attack on a village..."
		return
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}

	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(!usr.sexy)
		if(usr.chakra>2550)
			usr.chakra-=usr.chakra/2
			view(10)<<"[usr.name]: Ryuusa Bakuryuu!"
			var/obj/Sand/T2 = new /obj/Sand
			for(var/turf/T in range(6))
				T.overlays+=T2
				for(var/mob/M in orange(6))
					if(M.INKYUU){usr<<"You cannot attack [M] They are being hit with Sabaku Kyuu";return}
					if(M.INSUNA){usr<<"You cannot break through [M]'s barrior!";return}
					if(M.INHIJUTSU){usr<<"Cannot attack, [M] is locked into Mirrors!";return}
					if(M.dead){usr<<"Not while in the hospital!";return}
					M.health-=M.health/3
					usr.sexy=0
					usr.deathcheck(M)
				spawn(600*2)
				T.overlays-=T2
		else
			usr<<"Not enough chakra (Need 2550)!"




mob/Jutsu/verb
	Kyuubi()
		set category = "Ninjutsu"
		set name = "Kyuubi"
		if(usr.shimon){return 0}
		if(usr.kyomon){return 0}
		if(usr.tomon){return 0}
		if(usr.sheimon){return 0}
		if(usr.keimon){return 0}
		if(usr.shomon){return 0}
		if(usr.kumon){return 0}
		if(usr.kaimon){return 0}
		if(usr.seimon){return 0}
		if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
		if(usr.dead){usr<<"Not while in the hospital!";return}
		if(usr.rest){usr<<"Not while resting!";return}
		if(usr.ShukakuUse){return 0}
		if(usr.invisibility)
			usr << "You are already invisible!"
			return 0
		if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
		else if(usr.chakra<usr.maxchakra){usr<<"Chakra is too low!";return}
		else if(usr.Cseal){usr<<"You must revert from the cursed-seal before using this!";return}
		else if(usr.SharinganUse){usr<<"You must revert from the sharingan before using this!";return}
		else if(usr.usedhero){usr<<"You must revert from the hero-water before using this!";return}
		else if(usr.ByakuganUse){usr<<"You must revert from the byakugan before using this!";return}
		else if(usr.MangekyouUse){usr<<"You must revert from the mangekyou sharingan before using this!";return}
		else
			if(!usr.KyuubiUse)
				usr.KyuubiUse = 1
				oview(usr)<<"[usr]: Kyuubi!"
				usr.icon_state="k"
				usr.sexy=0
				usr.health = usr.health * (rand(3,5))
				usr.BackUpStr = usr.atkstr
				usr.atkstr = usr.atkstr * (rand(5,6))
				usr.BackUpDef = usr.Def
				usr.Def = usr.Def * (rand(5,6))
				usr.BackUpSpeed = usr.speed
				usr.speed = usr.speed * (rand(5,6))
				usr.stamina = usr.stamina * (rand(5,6))
				usr.bigicon(list(src.icon,'icons/jutsu/kyuubi.dmi'))
				usr.verbs+= new/mob/Jutsu/verb/Kyuubi2()
				sleep(10)
				src.bigicon(list(src.icon,'shinobi.dmi'))

mob/Jutsu/verb
	Kyuubi2()
		set category = "Ninjutsu"
		set name = "Kyuubi (Revert)"
		if(usr.KyuubiUse)
			usr.icon_state=""
			usr.move=0
			usr.atkstr = usr.BackUpStr
			usr.Def = usr.BackUpDef
			usr.speed = usr.BackUpSpeed
			usr.stamina=0
			usr.health=usr.maxhealth
			usr.chakra=0
			usr.KyuubiUse=0
			usr<<"Kyuubi has rested."
			usr.icon = 'shinobi.dmi'
			usr.verbs-= new/mob/Jutsu/verb/Kyuubi2()
			usr.Save()

mob/Jutsu/verb
	KyuubiAka()
		set category = "Ninjutsu"
		set name = "Kyuubi"
		if(usr.shimon){return 0}
		if(usr.kyomon){return 0}
		if(usr.tomon){return 0}
		if(usr.sheimon){return 0}
		if(usr.keimon){return 0}
		if(usr.shomon){return 0}
		if(usr.kumon){return 0}
		if(usr.kaimon){return 0}
		if(usr.seimon){return 0}
		if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
		if(usr.rest){usr<<"Not while resting!";return}
		if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
		else if(usr.chakra<usr.maxchakra){usr<<"Chakra is too low!";return}
		else if(usr.Cseal){usr<<"You must revert from the cursed-seal before using this!";return}
		else if(usr.SharinganUse){usr<<"You must revert from the sharingan before using this!";return}
		else if(usr.usedhero){usr<<"You must revert from the hero-water before using this!";return}
		else if(usr.ByakuganUse){usr<<"You must revert from the byakugan before using this!";return}
		else if(usr.MangekyouUse){usr<<"You must revert from the mangekyou sharingan before using this!";return}
		else
			if(!usr.KyuubiUse)
				if(usr.rank=="Akatsuki Member"||usr.rank=="Akatsuki Elite")
					usr.KyuubiUse = 1
					oview(usr)<<"[usr]: Kyuubi!"
					usr<<"You activate your 5% of the demon kyuubi!"
					usr.sexy=0
					usr.BackUpStr = usr.atkstr
					usr.atkstr+=200
					usr.BackUpDef = usr.Def
					usr.Def +=200
					usr.BackUpSpeed = usr.speed
					usr.speed +=200
					usr.stamina +=200
					usr.icon_state="sharingan"
					usr.overlays+='kyuubi.dmi'
					usr.icon_state="sharingan"
					usr.verbs+= new/mob/Jutsu/verb/KyuubiAka2()
				else
					usr<<"You cannot use this jutsu seal..."
mob/Jutsu/verb
	KyuubiAka2()
		set category = "Ninjutsu"
		set name = "Kyuubi (Revert)"
		if(usr.KyuubiUse)
			usr.icon_state=""
			usr.move=0
			usr.atkstr = usr.BackUpStr
			usr.Def = usr.BackUpDef
			usr.speed = usr.BackUpSpeed
			usr.stamina=0
			usr.chakra=0
			usr.KyuubiUse=0
			usr<<"Your 5% of Kyuubi has rested."
			usr.overlays-='kyuubi.dmi'
			usr.verbs-= new/mob/Jutsu/verb/KyuubiAka2()
			usr.Save()

mob/Jutsu/verb
	Bugtracking(mob/M in world)
		set category = "Ninjutsu"
		set name = "Tracking (Kekkai)"
		if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
		if(usr.rest){usr<<"Not while resting!";return}
		if(M.client)
			view(3)<<"[usr.name]: Kekkai, Track down [M]!"
			var/obj/Kekkai/O = new /obj/Kekkai (src.loc)
			walk_to(O,M.loc)
			del(O)
			if(M.z==usr.z)
				view(3)<<"[usr.name]: My kekkai tell me that [M] is at [M.x],[M.y]"
			else
				view(3)<<"[usr.name]: Hmph, My kekkai could not find [M]. Odd, Indeed."

mob/Jutsu/verb/Kekkaiexp(mob/M in oview(4))
	set category="Ninjutsu"
	set name="Explode (Kekkai)"
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}

	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}
	if(!usr.sexy)
		if(usr.chakra>900)
			usr.chakra-=900
			view(6)<<"[usr.name]: Kekkai Explosion!"
			var/obj/Kekkai/O = new /obj/Kekkai(usr.loc)
			walk_to(O,M.loc)
			M.overlays += image('turfs.dmi',"explosion")
			sleep(15)
			M.overlays -= image('turfs.dmi',"explosion")
			M.health-=usr.chakra/2
			sleep(10)
			usr.deathcheck(M)
			del(O)
		else
			usr<<"You need more chakra to use this move! (900 Needed)"

mob/Jutsu/verb/Sawarabi()
	set category="Taijutsu"
	set name="Sawarabi no Mai"
	if(global.roleplay)
		usr<<"You cannot during the attack on a village..."
		return
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}

	if(!usr.sexy)
		if(usr.chakra>750)
			usr.chakra-=usr.chakra/2
			view(6)<<"[usr.name]: Sawarabi no Mai!"
			var/obj/Sawarabi/T2 = new /obj/Sawarabi
			for(var/turf/T in range(3))
				T.overlays+=T2
				for(var/mob/M in orange(3))
					if(M.INKYUU){usr<<"You cannot attack [M] They are being hit with Sabaku Kyuu";return}
					if(M.INSUNA){usr<<"You cannot break through [M]'s barrior!";return}
					if(M.INHIJUTSU){usr<<"Cannot attack, [M] is locked into Mirrors!";return}
					if(M.dead){usr<<"Not while in the hospital!";return}
					M.health-=M.health/3
					usr.sexy=0
					M.overlays+=image('Sawarbi.dmi',"kattack")
					M.overlays-=image('Sawarbi.dmi',"kattack")
					usr.deathcheck(M)
				spawn(600*2)
				T.overlays-=T2
		else
			usr<<"Not enough chakra (Need 750)!"

obj/Sawarabi
	icon='Sawarbi.dmi'
	layer = MOB_LAYER+52


mob/Jutsu/verb/KageNui()
	set category="Ninjutsu"
	set name="Kage Nui"
	if(global.roleplay)
		usr<<"You cannot during the attack on a village..."
		return
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(!usr.sexy)
		if(usr.chakra>750)
			usr.chakra-=usr.chakra/2
			view(6)<<"[usr.name]: Kage Nui!"
			for(var/mob/M in orange(6))
				if(M.INKYUU){usr<<"You cannot attack [M] They are being hit with Sabaku Kyuu";return}
				if(M.INSUNA){usr<<"You cannot break through [M]'s barrior!";return}
				if(M.INHIJUTSU){usr<<"Cannot attack, [M] is locked into Mirrors!";return}
				M.INKAGE=1
				M.move=1
				M.underlays+= image('kagemane.dmi',"head")
				sleep(600)
				M.underlays-= image('kagemane.dmi',"head")
				M.INKAGE=0
				M.move=0
				usr.deathcheck(M)
		else
			usr<<"You need more chakra (750 Needed)"



mob/Jutsu/verb/KageKubi(mob/M in oview(4))
	set category="Ninjutsu"
	set name="Kage Kubi Shibaru No Jutsu"
	if(global.roleplay)
		usr<<"You cannot during the attack on a village..."
		return
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(!usr.sexy)
		if(usr.chakra>750)
			usr.chakra-=usr.chakra/3
			view(6)<<"[usr.name]: Kage Kubi Shibaru No Jutsu!"
			M.INKAGE=1
			M.underlays+= image('kagemane.dmi',"head")
			M.health-=usr.chakra/4
			sleep(10)
			M.health-=usr.chakra/3
			sleep(10)
			M.health-=usr.chakra/2
			M.underlays-= image('kagemane.dmi',"head")
			M.INKAGE=0
			usr.deathcheck(M)
		else
			usr<<"You need more chakra to use this move! (750 Needed)"


mob/Jutsu/verb/GenryuKyuFujin()
	set category="Ninjutsu"
	set name="Genryu Kyu Fujin (Kyuubi)"
	if(global.roleplay)
		usr<<"You cannot during the attack on a village..."
		return
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(!usr.sexy)
		if(usr.chakra>2550)
			usr.chakra-=2550
			view(10)<<"[usr.name]: Genryu Kyu Fujin!"
			for(var/mob/M in range(4))
				if(M.rank=="Akatsuki Member"||M.rank=="Akatsuki Elite")
					M.chakra=0
					M.move=1
					M<<"Itachi: Lets take the bijuu now! Stand still and put your chakra into this seal."
					M.move=0
					if(prob(50))
						for(M in range(4))
							if(M.haskyuubi)
								M.move=1
								oview(M)<<"Itachi: WE ALMOST HAVE [M]'s Bijuu. PUT IN MORE CHAKRA!"
								M.move=0
								M.haskyuubi=0
								M.verbs-= /mob/Jutsu/verb/Kyuubi
								M.verbs-= /mob/Jutsu/verb/Kyuubi2
								M.techniques.Remove(new /mob/Jutsu/verb/Kyuubi)
								if(M.KyuubiUse)
									M.KyuubiUse = 0
									M.atkstr = M.BackUpStr
									M.Def = M.BackUpDef
									M.speed = M.BackUpSpeed
									M.stamina=0
									M.chakra=0
									M.health=0
									M.Save()
									usr.deathcheck(M)
								if(usr.rank=="Akatsuki Member"||usr.rank=="Akatsuki Elite")
									usr.techniques.Add(new /mob/Jutsu/verb/KyuubiAka)
									usr<<"You only get 5% of the demons power!"
									usr.verbs+= /mob/Jutsu/verb/KyuubiAka
					else
						usr<<"You failed to take the bijuu!"
		else
			usr<<"Not enough chakra (Need 2550)!"


mob/Jutsu/verb/GenryuKyuFujin2()
	set category="Ninjutsu"
	set name="Genryu Kyu Fujin (Shukaku)"
	if(global.roleplay)
		usr<<"You cannot during the attack on a village..."
		return
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(!usr.sexy)
		if(usr.chakra>2550)
			usr.chakra-=2550
			view(10)<<"[usr.name]: Genryu Kyu Fujin!"
			for(var/mob/M in range(4))
				if(M.rank=="Akatsuki Member"||M.rank=="Akatsuki Elite")
					M.chakra=0
					M.move=1
					M<<"Itachi: Lets take the bijuu now! Stand still and put your chakra into this seal."
					M.move=0
					if(prob(50))
						for(M in range(4))
							if(M.hasshukaku)
								M.move=1
								oview(M)<<"Itachi: WE ALMOST HAVE [M]'s Bijuu. PUT IN MORE CHAKRA!"
								M.move=0
								M.hasshukaku=0
								M.verbs-= /mob/Jutsu/verb/Shukaku
								M.verbs-= /mob/Jutsu/verb/Shukaku2
								M.techniques.Remove(new /mob/Jutsu/verb/Shukaku)
								if(M.KyuubiUse)
									M.KyuubiUse = 0
									M.atkstr = M.BackUpStr
									M.Def = M.BackUpDef
									M.speed = M.BackUpSpeed
									M.stamina=0
									M.chakra=0
									M.health=0
									M.Save()
									usr.deathcheck(M)
								if(usr.rank=="Akatsuki Member"||usr.rank=="Akatsuki Elite")
									usr.techniques.Add(new /mob/Jutsu/verb/ShukakuAka)
									usr<<"You only get 5% of the demons power!"
									usr.verbs+= /mob/Jutsu/verb/ShukakuAka
					else
						usr<<"You failed to take the bijuu!"
		else
			usr<<"Not enough chakra (Need 2550)!"

mob/Jutsu/verb/Kaiten(mob/M in oview(4))
	set category="Ninjutsu"
	set name="Hakkeshou: Kaiten"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(M.dead){usr<<"Not while in the hospital!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(M.INKYUU){usr<<"You cannot attack them, They are being hit with Sabaku Kyuu";return}
	if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
	if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
	if(M.npc){usr<<"Cannot attack an NPC!";return}
	if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
	if(!usr.sexy)
		if(usr.chakra>750)
			usr.chakra-=750
			usr.sexy=1
			usr.overlays+='HakkeshouKaiten.dmi'
			sleep(10)
			if(M in oview(4))
				usr.Move(locate(M.x-1,M.y,M.z))
				view(4)<<"[usr.name]: Hakkeshou Kaiten!"
				usr.icon_state=""
				usr.sexy=0
				M.health-=usr.chakra
				usr.deathcheck(M)
				usr.overlays-='HakkeshouKaiten.dmi'
			else
				usr<<"[M] is out of sight!"
				usr.overlays-='HakkeshouKaiten.dmi'
				usr.move=0
				usr.sexy=0

		else
			usr<<"Not Enough Chakra. (750 Needed)"


mob/Jutsu/verb/KageSeken()
	set category="Ninjutsu"
	set name="Kage Seken no Jutsu"
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(global.roleplay)
		usr<<"You cannot during the attack on a village..."
		return
	if(!usr.sexy)
		if(usr.chakra>1500)
			usr.chakra-=1500
			view(10)<<"[usr.name]: Kage Seken no Jutsu!"
			for(var/turf/T in range(6))
				var/obj/Night/T2 = new /obj/Night
				T.overlays+= T2
				usr.sexy=0
				for(var/mob/M in orange(6))
					if(M.INKYUU){usr<<"You cannot attack [M] They are being hit with Sabaku Kyuu";return}
					if(M.INSUNA){usr<<"You cannot break through [M]'s barrior!";return}
					if(M.INHIJUTSU){usr<<"Cannot attack, [M] is locked into Mirrors!";return}
					M.INKAGE=1
					sleep(600)
					M.INKAGE=0
					usr.deathcheck(M)
				spawn(600*2)
				T.overlays-=T2
		else
			usr<<"Not enough chakra! (Need 1,500)"


mob/Jutsu/verb
	Shukaku()
		set category = "Ninjutsu"
		set name = "Shukaku"
		if(usr.shimon){return 0}
		if(usr.kyomon){return 0}
		if(usr.tomon){return 0}
		if(usr.sheimon){return 0}
		if(usr.keimon){return 0}
		if(usr.shomon){return 0}
		if(usr.kumon){return 0}
		if(usr.kaimon){return 0}
		if(usr.seimon){return 0}
		if(usr.KyuubiUse){return 0}
		if(usr.invisibility)
			usr << "You are already invisible!"
			return 0
		if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
		if(usr.dead){usr<<"Not while in the hospital!";return}
		if(usr.rest){usr<<"Not while resting!";return}
		if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
		else if(usr.chakra<usr.maxchakra){usr<<"Chakra is too low!";return}
		else if(usr.Cseal){usr<<"You must revert from the cursed-seal before using this!";return}
		else if(usr.SharinganUse){usr<<"You must revert from the sharingan before using this!";return}
		else if(usr.usedhero){usr<<"You must revert from the hero-water before using this!";return}
		else if(usr.ByakuganUse){usr<<"You must revert from the byakugan before using this!";return}
		else if(usr.MangekyouUse){usr<<"You must revert from the mangekyou sharingan before using this!";return}
		else
			if(!usr.ShukakuUse)
				usr.ShukakuUse = 1
				oview(usr)<<"[usr]: Shukaku!"
				usr.sexy=0
				usr.health = usr.health * (rand(3,5))
				usr.BackUpStr = usr.atkstr
				usr.atkstr = usr.atkstr * (rand(5,6))
				usr.BackUpDef = usr.Def
				usr.Def = usr.Def * (rand(5,6))
				usr.BackUpSpeed = usr.speed
				usr.speed = usr.speed * (rand(5,6))
				usr.stamina = usr.stamina * (rand(5,6))
				usr.overlays+='ShukakuA.dmi'
				usr.verbs+= new/mob/Jutsu/verb/Shukaku2()
mob/Jutsu/verb
	Shukaku2()
		set category = "Ninjutsu"
		set name = "Shukaku (Revert)"
		if(usr.ShukakuUse)
			usr.icon_state=""
			usr.move=0
			usr.atkstr = usr.BackUpStr
			usr.Def = usr.BackUpDef
			usr.speed = usr.BackUpSpeed
			usr.stamina=0
			usr.health=10
			usr.chakra=0
			usr.ShukakuUse=0
			usr<<"Shukaku has rested."
			usr.overlays-='ShukakuA.dmi'
			usr.verbs-= new/mob/Jutsu/verb/Shukaku2()
			usr.Save()

mob/Jutsu/verb
	ShukakuAka()
		set category = "Ninjutsu"
		set name = "Shukaku"
		if(usr.shimon){return 0}
		if(usr.kyomon){return 0}
		if(usr.tomon){return 0}
		if(usr.sheimon){return 0}
		if(usr.keimon){return 0}
		if(usr.shomon){return 0}
		if(usr.kumon){return 0}
		if(usr.kaimon){return 0}
		if(usr.seimon){return 0}
		if(usr.KyuubiUse){return 0}
		if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
		if(usr.rest){usr<<"Not while resting!";return}
		if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
		else if(usr.chakra<usr.maxchakra){usr<<"Chakra is too low!";return}
		else if(usr.Cseal){usr<<"You must revert from the cursed-seal before using this!";return}
		else if(usr.SharinganUse){usr<<"You must revert from the sharingan before using this!";return}
		else if(usr.usedhero){usr<<"You must revert from the hero-water before using this!";return}
		else if(usr.ByakuganUse){usr<<"You must revert from the byakugan before using this!";return}
		else if(usr.MangekyouUse){usr<<"You must revert from the mangekyou sharingan before using this!";return}
		else
			if(!usr.KyuubiUse)
				if(usr.rank=="Akatsuki Member"||usr.rank=="Akatsuki Elite")
					usr.KyuubiUse = 1
					oview(usr)<<"[usr]: Shukaku!"
					usr<<"You activate your 5% of the demon Shukaku!"
					usr.sexy=0
					usr.BackUpStr = usr.atkstr
					usr.atkstr+=200
					usr.BackUpDef = usr.Def
					usr.Def +=200
					usr.BackUpSpeed = usr.speed
					usr.speed +=200
					usr.stamina +=200
					usr.icon_state="sharingan"
					usr.overlays+='ShukakuA.dmi'
					usr.verbs+= new/mob/Jutsu/verb/ShukakuAka2()
				else
					usr<<"You cannot use this jutsu seal..."
mob/Jutsu/verb
	ShukakuAka2()
		set category = "Ninjutsu"
		set name = "Shukaku (Revert)"
		if(usr.KyuubiUse)
			usr.icon_state=""
			usr.move=0
			usr.atkstr = usr.BackUpStr
			usr.Def = usr.BackUpDef
			usr.speed = usr.BackUpSpeed
			usr.stamina=0
			usr.chakra=0
			usr.KyuubiUse=0
			usr<<"Your 5% of Shukaku has rested."
			usr.verbs-= new/mob/Jutsu/verb/ShukakuAka2()
			usr.overlays-='ShukakuA.dmi'
			usr.Save()
mob/Jutsu/verb
	daisan(mob/M in oview(20))
		set category = "Ninjutsu"
		set name="Daisan no Me"
		usr<<"You watch [M]!"
		oview(3)<<"[usr]: Daisan no Me!"
		usr.client.perspective = EYE_PERSPECTIVE
		usr.client.eye = M
		M.overlays+='Daisan no Me.dmi'
		sleep(100)
		M.overlays-='Daisan no Me.dmi'
		usr.client.perspective = EYE_PERSPECTIVE
		usr.client.eye = usr

mob/Jutsu/verb
	toogme(mob/M in oview(20))
		set category = "Ninjutsu"
		set name="Toomegane no Jutsu"
		usr<<"You watch [M]!"
		oview(3)<<"[usr]: Toomegane no Jutsu!"
		usr.client.perspective = EYE_PERSPECTIVE
		usr.client.eye = M
		usr.overlays+='Toomegane no Jutsu.dmi'
		sleep(100)
		usr.overlays+='Toomegane no Jutsu.dmi'
		usr.client.perspective = EYE_PERSPECTIVE
		usr.client.eye = usr

mob/Jutsu/verb
	snowview(mob/M in oview(20))
		set category = "Ninjutsu"
		set name="SnowBird no Jutsu"
		usr<<"You watch [M]!"
		oview(3)<<"[usr]: SnowBird no Jutsu!"
		usr.client.perspective = EYE_PERSPECTIVE
		usr.client.eye = M
		usr.overlays+='SnowBird no Jutsu.dmi'
		sleep(100)
		usr.overlays+='SnowBird no Jutsu.dmi'
		usr.client.perspective = EYE_PERSPECTIVE
		usr.client.eye = usr

mob/Jutsu
	verb/Chuusuusei_Biribiri(mob/M in get_step(usr,usr.dir))
		set category = "Ninjutsu"
		set name="Chuusuusei Biribiri"
		if(usr.chakra <= 449)
			usr << "You need atleast 450 chakra to use Chuusuusei Biribiri"
			return
		else
			if(usr.chakra >= 450)
				usr.chakra -= 450
				M.Confusedtimer()

mob
	proc
		Confusedtimer()
			src << "You are confused on how to move!"
			src.confused = 1
			sleep(250)
			src << "You learn how to move right again!"
			src.confused = 0

client/Move(location, direction)
  if(src.mob.confused)
    return ..(location, pick(NORTH,SOUTH,EAST,WEST))
  return ..()


mob/Jutsu
	verb
		Karamatsu_no_Mai(mob/M in oview(4))

			set category = "Ninjutsu"
			set name="Karamatsu No Mai"
			var/defdamage = round(usr.Def / 2)
			var/damage = round((usr.atkstr * 2)+ defdamage)

			if(usr.chakra <= 799)
				usr << "You need atleast 800 chakra to do Karamatsu no Mai."
				return
			else
				if(usr.chakra >= 800)
					oview(6) << "[usr]: Karamatsu no Mai"
					usr.chakra -= 800
					M.health -= damage
					usr.deathcheck(M)
					return 0


mob/Jutsu/verb/Clematis()
	set category="Taijutsu"
	set name="Dance of the Clematis"
	if(usr.shimon){return 0}
	if(usr.kyomon){return 0}
	if(usr.tomon){return 0}
	if(usr.sheimon){return 0}
	if(usr.keimon){return 0}
	if(usr.shomon){return 0}
	if(usr.kumon){return 0}
	if(usr.kaimon){return 0}
	if(usr.seimon){return 0}
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(usr.usedhero){usr<<"You must revert from hero-water before using this!";return}
	if(usr.Cseal){src<<"You must revert from the cursed-seal before using this!";return}
	if(usr.KyuubiUse){src<<"You must revert before using this!";return}
	if(usr.SharinganUse)return 0
	if(usr.ShukakuUse){return 0}
	if(!usr.sexy)
		if(usr.chakra>1550&&!usr.Tessenka)
			usr.chakra-=150
			usr.Tessenka=1
			usr.icon_state="mai"
			view(2)<<"[usr.name]: Dance of the Clematis (Flower)!"
			usr.BackUpStr = usr.atkstr
			usr.atkstr = usr.atkstr * (rand(3,4))
			usr.BackUpDef = usr.Def
			usr.Def = usr.Def * (rand(4,3))
			usr.overlays+='Dance of the Clematis (Flower).dmi'
			usr.BackUpSpeed = usr.speed
			usr.speed = usr.speed * (rand(4,3))
			usr.stamina = usr.stamina * (rand(4,3))
			usr.verbs+= new /mob/Jutsu/verb/Clematis2
		else
			usr<<"Not Enough Chakra. (1550 Needed)"

mob/Jutsu/verb/Clematis2()
	set category="Taijutsu"
	set name="Tessenka no Mai (Revert)"
	if(usr.Tessenka)
		usr.overlays-='Dance of the Clematis (Flower).dmi'
		usr.icon_state=""
		usr.move=0
		usr.Tessenka=0
		usr.atkstr = usr.BackUpStr
		usr.Def = usr.BackUpDef
		usr.speed = usr.BackUpSpeed
		usr.stamina=0
		usr.verbs-= new /mob/Jutsu/verb/Clematis2
		usr<<"The disease kicks in and you loose your power..."
		usr.Save()


mob/Jutsu/verb/IcePrison()
	set category="Ninjutsu"
	set name="Ice Prison"
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(!usr.sexy)
		if(usr.chakra>550)
			usr.chakra-=550
			usr.move=1
			usr.INSUNA=1
			usr.sexy=1
			usr.overlays+='Ice Prison.dmi'
			view(3)<<"[usr.name]: Ice Prison!"
			var/obj/Mirror/A =new (locate(usr.x,usr.y-1,usr.z))
			var/obj/Mirror/B =new (locate(usr.x+1,usr.y,usr.z))
			var/obj/Mirror/C =new (locate(usr.x,usr.y+1,usr.z))
			var/obj/Mirror/D =new (locate(usr.x-1,usr.y,usr.z))
			A.icon='Ice Prison.dmi'
			B.icon='Ice Prison.dmi'
			C.icon='Ice Prison.dmi'
			D.icon='Ice Prison.dmi'
			sleep(100)
			usr.overlays-='Ice Prison.dmi'
			del(A)
			del(B)
			del(C)
			del(D)
			usr.move=0
			usr.INSUNA=0
			usr.sexy=0
		else
			usr<<"Not enough chakra (Need 550)"

mob/Jutsu/verb/Larch()
	set category="Taijutsu"
	set name="Dance of the Larch"
	if(usr.shimon){return 0}
	if(usr.kyomon){return 0}
	if(usr.tomon){return 0}
	if(usr.sheimon){return 0}
	if(usr.keimon){return 0}
	if(usr.shomon){return 0}
	if(usr.kumon){return 0}
	if(usr.kaimon){return 0}
	if(usr.seimon){return 0}
	if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
	if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
	if(usr.rest){usr<<"Not while resting!";return}
	if(usr.dead){usr<<"Not while in the hospital!";return}
	if(usr.usedhero){usr<<"You must revert from hero-water before using this!";return}
	if(usr.Cseal){src<<"You must revert from the cursed-seal before using this!";return}
	if(usr.KyuubiUse){src<<"You must revert before using this!";return}
	if(usr.SharinganUse)return 0
	if(usr.ShukakuUse){return 0}
	if(!usr.sexy)
		if(usr.chakra>2550&&!usr.Tessenka)
			usr.chakra-=150
			usr.Tessenka=1
			usr.icon_state="mai"
			view(2)<<"[usr.name]: Dance of the Larch!"
			usr.BackUpStr = usr.atkstr
			usr.atkstr = usr.atkstr * (rand(3,5))
			usr.BackUpDef = usr.Def
			usr.Def = usr.Def * (rand(4,5))
			usr.overlays+='Dance of the Larch.dmi'
			usr.BackUpSpeed = usr.speed
			usr.speed = usr.speed * (rand(4,5))
			usr.stamina = usr.stamina * (rand(4,5))
			usr.verbs+= new /mob/Jutsu/verb/Larch2
		else
			usr<<"Not Enough Chakra. (2,550 Needed)"

mob/Jutsu/verb/Larch2()
	set category="Taijutsu"
	set name="Tessenka no Mai (Revert)"
	if(usr.Tessenka)
		usr.overlays-='Dance of the Larch.dmi'
		usr.icon_state=""
		usr.move=0
		usr.Tessenka=0
		usr.atkstr = usr.BackUpStr
		usr.Def = usr.BackUpDef
		usr.speed = usr.BackUpSpeed
		usr.stamina=0
		usr.verbs-= new /mob/Jutsu/verb/Clematis2
		usr<<"The disease kicks in and you loose your power..."
		usr.Save()