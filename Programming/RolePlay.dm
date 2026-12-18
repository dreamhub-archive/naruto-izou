var/roleplay = 0
turf/roleplay
turf/roleplay2
turf/roleplay22
turf/roleplay222
turf/roleplayshukaku
turf/roleplaykisame



mob/proc/KyuubiSave()
	if(!src.KyuubiUse)
		oview(src)<<"<small>Kyuubi has saved [src]'s life!"
		src.overlays+='kyuubi.dmi'
		src.icon_state="sharingan"
		sleep(100)
		src.overlays-='kyuubi.dmi'
		src.icon_state=""
		if(src.Cseal){return}
		if(src.MangekyouUse){return 0}
		if(src.SharinganUse){return 0}
		if(src.ByakuganUse){return 0}
		if(src.usedhero){return 0}
		if(src.Tessenka){return 0}
		if(src.shimon){return 0}
		if(src.kyomon){return 0}
		if(src.tomon){return 0}
		if(src.sheimon){return 0}
		if(src.keimon){return 0}
		if(src.shomon){return 0}
		if(src.kumon){return 0}
		if(src.kaimon){return 0}
		if(src.seimon){return 0}
		else
			if(!src.KyuubiUse)
				src.KyuubiUse = 1
				src.sexy=0
				src.BackUpStr = src.atkstr
				src.atkstr = src.atkstr * (rand(2,3))
				src.BackUpDef = src.Def
				src.Def = src.Def * (rand(2,3))
				src.BackUpSpeed = src.speed
				src.speed = src.speed * (rand(2,3))
				src.stamina = src.stamina * (rand(2,3))
				src.verbs+= new/mob/Jutsu/verb/Kyuubi2()

mob/proc/KisameStart()
	if(!roleplay)
		world<<"<b><font color=yellow>Kisame has apeared in Mist, HELP PROTECT THE VILLAGE!</font></b>"
		global.roleplay=1
		var/mob/enemy/Kisame/M2 = new/mob/enemy/Kisame (locate(/turf/roleplaykisame))
		sleep(600*3)
		if(roleplay)
			global.roleplay=0
			world<<"<b><font color=yellow>Kisame has fled.</font></b>"
			del(M2)

mob/proc/ShukakuStart()
	if(!roleplay)
		world<<"<b><font color=yellow>Shukaku has apeared in Sand, SAND PROTECT THE VILLAGE!</font></b>"
		global.roleplay=1
		var/mob/enemy/Shukaku/M2 = new/mob/enemy/Shukaku (locate(/turf/roleplayshukaku))
		sleep(600*3)
		if(roleplay)
			global.roleplay=0
			world<<"<b><font color=yellow>Shukaku has fled.</font></b>"
			del(M2)

mob/proc/KyuubiStart()
	if(!roleplay)
		world<<"<b><font color=yellow>The Nine Tails Fox (Kyuubi) is sprinting towards Konoha, ALL SHINOBI, GET READY FOR BATTLE & PROTECT THE VILLAGE! YOU HAVE 2 MINUTES</font></b>"
		global.roleplay=1
		sleep(600*2)
		world<<"<b><font color=yellow>The Nine Tails Fox (Kyuubi) has arrived in Konoha, COMMENCE THE ATTACK!</font></b>"
		var/mob/enemy/NineTails/K = new/mob/enemy/NineTails (locate(/turf/roleplay))
		sleep(600*3)
		if(roleplay)
			global.roleplay=0
			world<<"<b><font color=yellow>The Nine Tails Fox (Kyuubi) has fled.</font></b>"
			del(K)

mob/proc/RogueStart()
	if(!roleplay)
		world<<"<b><font color=red>Rogue Shinobi are gathering infront of Sand, We fear we may be attacked! SHINOBI, PREPARE TO FIGHT!</font></b>"
		global.roleplay=1
		sleep(600*2)
		world<<"<b><font color=red>The Rogues have started an attack!  Sand, COMMENCE THE ATTACK!</font></b>"
		var/mob/enemy/WildNinja/N1 = new /mob/enemy/WildNinja (locate(/turf/roleplay2))
		var/mob/enemy/WildNinja/N2 = new /mob/enemy/WildNinja (locate(/turf/roleplay2))
		var/mob/enemy/WildNinja/N3 = new /mob/enemy/WildNinja (locate(/turf/roleplay2))
		var/mob/enemy/WildNinja/N4 = new /mob/enemy/WildNinja (locate(/turf/roleplay2))
		var/mob/enemy/WildNinja/N5 = new /mob/enemy/WildNinja (locate(/turf/roleplay2))
		var/mob/enemy/WildNinja/N6 = new /mob/enemy/WildNinja (locate(/turf/roleplay2))
		var/mob/enemy/WildNinja/N7 = new /mob/enemy/WildNinja (locate(/turf/roleplay2))
		var/mob/enemy/WildNinja/N8 = new /mob/enemy/WildNinja (locate(/turf/roleplay2))
		var/mob/enemy/WildNinja/N9 = new /mob/enemy/WildNinja (locate(/turf/roleplay2))
		var/mob/enemy/WildNinja/N10 = new /mob/enemy/WildNinja (locate(/turf/roleplay2))
		var/mob/enemy/WildNinja/N11 = new /mob/enemy/WildNinja (locate(/turf/roleplay2))
		var/mob/enemy/WildNinja/N12 = new /mob/enemy/WildNinja (locate(/turf/roleplay22))
		var/mob/enemy/WildNinja/N13 = new /mob/enemy/WildNinja (locate(/turf/roleplay22))
		var/mob/enemy/WildNinja/N14 = new /mob/enemy/WildNinja (locate(/turf/roleplay22))
		var/mob/enemy/WildNinja/N15 = new /mob/enemy/WildNinja (locate(/turf/roleplay22))
		var/mob/enemy/WildNinja/N16 = new /mob/enemy/WildNinja (locate(/turf/roleplay222))
		var/mob/enemy/WildNinja/N17 = new /mob/enemy/WildNinja (locate(/turf/roleplay222))
		var/mob/enemy/WildNinja/N18 = new /mob/enemy/WildNinja (locate(/turf/roleplay222))
		var/mob/enemy/WildNinja/N19 = new /mob/enemy/WildNinja (locate(/turf/roleplay222))
		var/mob/enemy/WildNinja/N20 = new /mob/enemy/WildNinja (locate(/turf/roleplay222))
		var/mob/enemy/WildNinja/N21 = new /mob/enemy/WildNinja (locate(/turf/roleplay222))
		var/mob/enemy/WildNinja/N22 = new /mob/enemy/WildNinja (locate(/turf/roleplay222))
		var/mob/enemy/WildNinja/N23 = new /mob/enemy/WildNinja (locate(/turf/roleplay22))
		var/mob/enemy/WildNinja/N24 = new /mob/enemy/WildNinja (locate(/turf/roleplay222))
		var/mob/enemy/WildNinja/N25 = new /mob/enemy/WildNinja (locate(/turf/roleplay2))
		sleep(600*5)
		if(roleplay)
			global.roleplay=0
			world<<"<b><font color=red>The Rogues are fleeing! We are winning, keep at it!</font></b>"
			del(N1)
			del(N2)
			del(N3)
			del(N4)
			del(N5)
			del(N6)
			del(N7)
			del(N8)
			del(N9)
			del(N10)
			del(N11)
			del(N12)
			del(N13)
			del(N14)
			del(N15)
			del(N16)
			del(N17)
			del(N18)
			del(N19)
			del(N20)
			del(N21)
			del(N22)
			del(N23)
			del(N24)
			del(N25)
