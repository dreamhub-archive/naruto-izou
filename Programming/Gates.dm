atom/movable
	var
		shimon=0
		kyomon=0
		tomon=0
		sheimon=0
		keimon=0
		shomon=0
		kumon=0
		kaimon=0
		seimon=0


mob/Jutsu/verb/OmoteRenge(mob/M in oview(4))
	set category="Taijutsu"
	set name="Omote Renge"
	if(global.roleplay)
		usr<<"You cannot during the attack on a village..."
		return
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
	if(usr.canasshou){usr<<"You must wait a minute before using this move!";return}

	if(!usr.sexy)
		if(usr.stamina>750)
			usr.sexy=0
			sleep(10)
			if(M in oview(4))
				usr.Move(locate(M.x-1,M.y,M.z))
				view(4)<<"[usr.name]: Omote Renge!"
				usr.canasshou=1
				usr.sexy=0
				M.health-=usr.atkstr+usr.stamina/2
				usr.deathcheck(M)
				sleep(100)
				usr.canasshou=0
			else
				usr<<"[M] is out of sight!"
				usr.move=0
		else
			usr<<"Not Enough Stamina. (750 Needed)"

mob/Jutsu/verb/UraRenge(mob/M in oview(4))
	set category="Taijutsu"
	set name="Ura Renge"
	if(global.roleplay)
		usr<<"You cannot during the attack on a village..."
		return
	if(usr.canasshou){usr<<"You must wait a minute before using this move!";return}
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
		if(usr.stamina>850)
			usr.sexy=0
			sleep(10)
			if(M in oview(4))
				usr.canasshou=1
				usr.Move(locate(M.x-1,M.y,M.z))
				view(4)<<"[usr.name]: Ura Renge!"

				usr.sexy=0
				M.health-=usr.speed+usr.atkstr/2
				usr.deathcheck(M)
				sleep(100)
				usr.canasshou=0
			else
				usr<<"[M] is out of sight!"
				usr.move=0
		else
			usr<<"Not Enough Stamina. (850 Needed)"

mob/Jutsu/verb/Gate1()
	set category="Taijutsu"
	set name="Kai-mon (Initial Gate)"
	if(usr.Cseal)return 0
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
	if(!usr.kaimon)
		usr.kaimon=1
		oview(2)<<"[usr.name]: Kai-mon (Initial Gate)! UNLOCKED"
		usr<<"Gate #1: Open"
		usr.BackUpStr = usr.atkstr
		usr.BackUpDef = usr.Def
		usr.BackUpSpeed = usr.speed
		sleep(10)
		usr.stamina = usr.stamina * (rand(3,4))
		usr.sexy=0
		usr.verbs+= new /mob/Jutsu/verb/Gate2
		usr.verbs+= new /mob/Jutsu/verb/CloseGates
		usr.verbs+= new /mob/Jutsu/verb/OmoteRenge
		usr.health-=usr.health/5
		usr.stamina-=usr.stamina/3
		if(usr.health<=0)
			usr.SpawnV()
			usr.atkstr = usr.BackUpStr
			usr.Def = usr.BackUpDef
			usr.speed = usr.BackUpSpeed
			usr.stamina=0
			usr.chakra=0
			usr.health=usr.maxhealth
			usr.shimon=0
			usr.kyomon=0
			usr.tomon=0
			usr.sheimon=0
			usr.keimon=0
			usr.shomon=0
			usr.kumon=0
			usr.icon_state=""
			usr.kaimon=0
			usr.seimon=0
			usr.verbs-= new /mob/Jutsu/verb/UraRenge
			usr.verbs-= new /mob/Jutsu/verb/OmoteRenge
			usr.verbs-= new /mob/Jutsu/verb/Gate2
			usr.verbs-= new /mob/Jutsu/verb/Gate3
			usr.verbs-= new /mob/Jutsu/verb/Gate4
			usr.verbs-= new /mob/Jutsu/verb/Gate5
			usr.verbs-= new /mob/Jutsu/verb/Gate6
			usr.verbs-= new /mob/Jutsu/verb/Gate7
			usr.verbs-= new /mob/Jutsu/verb/Gate8
			usr.verbs-= new /mob/Jutsu/verb/CloseGates
			spawn(10)
				usr.health=10

mob/Jutsu/verb/Gate2()
	set category="Taijutsu"
	set name="Kyu-Mon (Heal Gate)"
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
	if(!usr.kumon&&usr.kaimon)
		usr.move=0
		usr.kumon=1
		usr<<"Gate #2: Open"
		oview(2)<<"[usr.name]: Kyu-Mon (Heal Gate)! UNLOCKED"
		usr.verbs+= new /mob/Jutsu/verb/Gate3
		usr.speed = usr.speed * (rand(2,3))
		usr.health-=usr.health/3
		usr.stamina-=usr.stamina/2
		if(usr.health<=0)
			usr.SpawnV()
			usr.atkstr = usr.BackUpStr
			usr.Def = usr.BackUpDef
			usr.speed = usr.BackUpSpeed
			usr.stamina=0
			usr.chakra=0
			usr.health=usr.maxhealth
			usr.shimon=0
			usr.kyomon=0
			usr.tomon=0
			usr.sheimon=0
			usr.keimon=0
			usr.shomon=0
			usr.icon_state=""
			usr.kumon=0
			usr.kaimon=0
			usr.seimon=0
			usr.verbs-= new /mob/Jutsu/verb/UraRenge
			usr.verbs-= new /mob/Jutsu/verb/OmoteRenge
			usr.verbs-= new /mob/Jutsu/verb/Gate2
			usr.verbs-= new /mob/Jutsu/verb/Gate3
			usr.verbs-= new /mob/Jutsu/verb/Gate4
			usr.verbs-= new /mob/Jutsu/verb/Gate5
			usr.verbs-= new /mob/Jutsu/verb/Gate6
			usr.verbs-= new /mob/Jutsu/verb/Gate7
			usr.verbs-= new /mob/Jutsu/verb/Gate8
			usr.verbs-= new /mob/Jutsu/verb/CloseGates
			spawn(10)
				usr.health=10

mob/Jutsu/verb/Gate3()
	set category="Taijutsu"
	set name="Sei-Mon (Life Gate)"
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
	if(usr.kumon&&!usr.seimon)
		usr.move=0
		usr.seimon=1
		usr<<"Gate #3: Open"
		usr.icon_state="gates"
		oview(2)<<"[usr.name]: Sei-Mon (Life Gate)! UNLOCKED"
		usr.verbs+= new /mob/Jutsu/verb/Gate4
		usr.health = usr.health * (rand(2,3))
		usr.Def = usr.Def * (rand(2,3))
		usr.verbs+= new /mob/Jutsu/verb/UraRenge



mob/Jutsu/verb/Gate4()
	set category="Taijutsu"
	set name="Sho-Mon (Harm Gate)"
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
	if(usr.seimon&&!usr.shomon)
		usr.move=0
		usr.shomon=1
		usr<<"Gate #4: Open"
		oview(2)<<"[usr.name]: Sho-Mon (Harm Gate)! UNLOCKED"
		usr.verbs+= new /mob/Jutsu/verb/Gate5
		usr.atkstr = usr.atkstr * (rand(2,3))
		usr.chakra = usr.chakra * (rand(2,3))
		usr.overlays+='gates.dmi'


mob/Jutsu/verb/Gate5()
	set category="Taijutsu"
	set name="To-Mon (Limit Gate)"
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
	if(usr.shomon&&!usr.tomon)
		usr.move=0
		usr.tomon=1
		usr<<"Gate #5: Open"
		oview(2)<<"[usr.name]: To-Mon (Limit Gate)! UNLOCKED"
		usr.verbs+= new /mob/Jutsu/verb/Gate6
		usr.stamina = usr.stamina * 2
		usr.Def = usr.Def * 2

mob/Jutsu/verb/Gate6()
	set category="Taijutsu"
	set name="Kei-Mon (View Gate)"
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
	if(usr.tomon&&!usr.keimon)
		usr.move=0
		usr.keimon=1
		usr<<"Gate #6: Open"
		oview(2)<<"[usr.name]: Kei-Mon (View Gate)! UNLOCKED"
		usr.verbs+= new /mob/Jutsu/verb/Gate7
		usr.atkstr = usr.atkstr * 2
		usr.speed = usr.speed * 2

mob/Jutsu/verb/Gate7()
	set category="Taijutsu"
	set name="Kyo-Mon (Wonder Gate)"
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
	if(usr.keimon&&!usr.kyomon)
		usr.move=0
		usr.kyomon=1
		usr<<"Gate #7: Open"
		oview(2)<<"[usr.name]: Kyo-Mon (Wonder Gate)! UNLOCKED"
		usr.verbs+= new /mob/Jutsu/verb/Gate8
		usr.chakra = usr.chakra * 2


mob/Jutsu/verb/Gate8()
	set category="Taijutsu"
	set name="Shi-Mon (Death Gate)"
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
	if(usr.kyomon&&!usr.shimon)
		usr.move=0
		usr<<"Gate #8: Open"
		usr.shimon=1
		oview(2)<<"[usr.name]: GAHHHHHHHHHHHHHH!!!!!!!!!!!!!!!!!!!"
		oview(2)<<"[usr.name]: Shi-Mon (Death Gate)! UNLOCKED"
		usr.health = usr.health * 2
		sleep(100)
		usr.health=0
		if(usr.health<=0)
			usr.health=-100
			usr.SpawnV()
			usr.atkstr = usr.BackUpStr
			usr.Def = usr.BackUpDef
			usr.speed = usr.BackUpSpeed
			usr.stamina=0
			usr.chakra=0
			usr.health=usr.maxhealth
			usr.shimon=0
			usr.kyomon=0
			usr.tomon=0
			usr.sheimon=0
			usr.keimon=0
			usr.shomon=0
			usr.kumon=0
			usr.kaimon=0
			usr.seimon=0
			usr.icon_state=""
			usr.overlays-='gates.dmi'
			usr.verbs-= new /mob/Jutsu/verb/Gate2
			usr.verbs-= new /mob/Jutsu/verb/Gate3
			usr.verbs-= new /mob/Jutsu/verb/Gate4
			usr.verbs-= new /mob/Jutsu/verb/Gate5
			usr.verbs-= new /mob/Jutsu/verb/Gate6
			usr.verbs-= new /mob/Jutsu/verb/Gate7
			usr.verbs-= new /mob/Jutsu/verb/Gate8
			usr.verbs-= new /mob/Jutsu/verb/UraRenge
			usr.verbs-= new /mob/Jutsu/verb/OmoteRenge
			usr.verbs-= new /mob/Jutsu/verb/CloseGates
			spawn(10)
				usr.health=10

mob/Jutsu/verb/CloseGates()
	set category="Taijutsu"
	set name="Close Gates"
	usr.icon_state=""
	usr.atkstr = usr.BackUpStr
	usr.Def = usr.BackUpDef
	usr.speed = usr.BackUpSpeed
	usr.stamina=0
	usr.chakra=0
	usr.health=usr.maxhealth
	usr.shimon=0
	usr.kyomon=0
	usr.tomon=0
	usr.sheimon=0
	usr.keimon=0
	usr.shomon=0
	usr.kumon=0
	usr.kaimon=0
	usr.overlays-='gates.dmi'
	usr.seimon=0
	usr.verbs-= new /mob/Jutsu/verb/UraRenge
	usr.verbs-= new /mob/Jutsu/verb/OmoteRenge
	usr.verbs-= new /mob/Jutsu/verb/Gate2
	usr.verbs-= new /mob/Jutsu/verb/Gate3
	usr.verbs-= new /mob/Jutsu/verb/Gate4
	usr.verbs-= new /mob/Jutsu/verb/Gate5
	usr.verbs-= new /mob/Jutsu/verb/Gate6
	usr.verbs-= new /mob/Jutsu/verb/Gate7
	usr.verbs-= new /mob/Jutsu/verb/Gate8
	usr.verbs-= new /mob/Jutsu/verb/CloseGates
