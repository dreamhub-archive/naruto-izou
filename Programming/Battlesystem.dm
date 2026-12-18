mob/var/FinishedSS5=0

mob/proc/blood()
   src.health--
   new /obj/blood(src.loc)

mob/proc/createcorpse()
	var/obj/corpse/C = new
	C.name="[src.name]'s corpse"
	C.loc = src.loc

obj/corpse
	icon='shinobi.dmi'
	icon_state="corpse"

obj/blood
   icon = 'blood.dmi'
   New()
      ..()
      icon_state = "[rand(1,3)]"
      spawn(600)
      del(src)

mob/verb/Attack(mob/M in get_step(usr,dir))
	set category="Taijutsu"
	set name="Punch"
	var/damage = usr.atkstr/5+usr.Def
	if(M in get_step(usr,dir))
		if(!M)return
		if(src.owner==M){return 0}
		else if(src.dead){return 0}
		else if(src.INKAGE){return 0}
		else if(src.INSUNA){return 0}
		else if(src.INKYUU){return 0}
		else if(M.level<=5){src<<"You cannot attack [M], He is under level 5.";return 0}
		else if(src.level<=5){src<<"You cannot attack [M], You are under level 5.";return 0}
		else if(src.speed==M.speed) view(4) <<"<font color = red><font size = 2>[M] </font>blocks [src]'s Punch!"
		else
			if(M in get_step(usr,dir))
				if(M.INSUNA)return 0
				if(M.INKYUU)return 0
				if(src.speed<=M.speed)
					random = rand(1,3)
					if(random == 1)
						M.health--
						view(4) <<"<font color = red><font size = 2>[M] </font>Dodges [src]'s Punch easily!"
						src.deathcheck(M)
					if(random == 2)
						view(4) <<"<font color = red><font size = 2>[M] </font>Slips and [src] lands a Punch easily!"
						M.health-=damage
						M.blood()
						src.deathcheck(M)
					if(random==3)
						view(4) <<"<font color = red><font size = 2>[M] </font>blocks [src]'s Punch!"
				else
					if(src.speed>=M.speed)
						M.blood()
						view(4) <<"<font color = red><font size = 2>[src] </font>Punch's [M] for [num2text(round(damage,1),7)] damage!"
						M.health-=damage
						src.deathcheck(M)



mob/proc/deathcheck(mob/M)
	if(M.level<=40&&M.client)
		src<<"You cannot kill [M], He is under level 40."
		M.health=10
		M.SpawnV()
		return 0
	if(src.level<=40&&src.client)
		src<<"You cannot kill [M], you are under level 40."
		M.health=10
		M.SpawnV()
		return 0
	if(M.health<=0&&!M.dead)
		if(M.haskyuubi)
			if(prob(50))
				M.KyuubiSave()
				return 0
		M.DieParty()
		if(M.name==src.name)return 0
		if(M.village==src.village)
			if(!M.INEXAM)
				if(M.name=="Hatake, Kakashi (NPC)"){src<<"You can't betray [M], a comrad...";return 0 }
				if(src.village=="Sound Village"){src<<"You can't betray [M], a comrad...";return 0 }
				if(src.rank=="Missing-NiN"){src<<"You can't betray [M], a comrad...";return 0 }
				if(src.village=="Hidden Village Of Waterfall"){src<<"You can't betray [M], a comrad...";return 0 }
				if(src.rank=="Akatsuki Member"){src<<"You can't betray [M], a comrad...";return 0}
				if(src.rank=="Akatsuki Elite"){src<<"You can't betray [M], a comrad...";return 0}
				switch(alert(src, "Betray your Comrad? (You will be kicked out of the village and labeled as a missing-nin (50% Chance))", "Betray", "Betray","Leave Wounded"))
					if("Betray")
						if(M in oview(1))
							M<<"[src] has chosen to betray you."
							M.exp=src.exp/2
							src.kills ++
							src<<"<small>You have betrayed [M]!</small>"
							M.deaths ++
							src.Yen+=M.Yen
							M.Yen = 0
							M.health=src.maxhealth
							M.SpawnV()
							if(prob(50))
								src.oldvillage=src.village
								src.oldrank=src.rank
								src.village="Missing-NiN"
								src.rank="Missing-NiN"
								src<<"You have been deported out of the village for the slaughter of [M]!"
								src.SpawnV()
					if("Leave Wounded")
						src<<"You can't betray [M], a comrad..."
						M<<"[src] can't betray a comrad and leaves you wounded..."
						M.health=10
						return 0
		else
			if(M.InGuilds)
				if(M.GuildsName == src.GuildsName)
					M<<"[src] can't betray a comrad and leaves you wounded..."
					src<<"You can't betray [M], a comrad..."
					return 0

		if(M.npc)return 0
		else if(M.client)
			M.createcorpse()
			M.overlays-='suna.dmi'
			M.overlays-='sousou.dmi'
			M.overlays-='goukakyuu.dmi'
			M.overlays-='kyuu.dmi'
			M.underlays-= image('kagemane.dmi',"head")
			M.overlays-= image('kagemane.dmi',"tail")
			M.DieParty()
			M << sound(null)
			M<<"<small>[src] has killed you!</small>"
			M.SpawnV()
			M.exp=M.exp/3
			M.move=0
			M.health = M.maxhealth
			if(src.client)
				src.kills ++
				src<<"<small>You have killed [M]!</small>"
				M.deaths ++
				src.Yen+=M.Yen
				M.Yen = 0
				src.exp+=M.exp/3
				src.Levelup()
				if(src.quest7&&!src.FinishedS1)
					if(M.village=="Sound Village")
						src.totalquests +=1
						src.FinishedS1=1
						src.currentquest="None"
						src.quest7=0
						M<<"<small>[src] has killed you!</small>"
						src<<"S1 Mission completed!"
						if(src.village=="Hidden Leaf")
							src.rank="Leaf-NiN Jounin {ANBU Lieutenant}"
						if(src.village=="Sand Village")
							src.rank = "Sand-NiN Jounin {ANBU Lieutenant}"
						if(src.village=="Hidden Mist Village")
							src.rank = "Mist-NiN Jounin {ANBU Lieutenant}"
						if(src.village=="Snow Village")
							src.rank = "Snow-NiN Jounin (ANBU Liuetenant}"
						src.contents += new /obj/inventory/ANBULT
				if(src.quest8&&!src.FinishedSFinal)
					if(M.rank=="Akatsuki Member"||M.rank=="Akatsuki Elite")
						src.totalquests +=1
						src.FinishedSFinal=1
						src.currentquest="None"
						src.quest8=0
						M<<"<small>[src] has killed you!</small>"
						src<<"S Mission completed!"
						if(src.village=="Hidden Leaf")
							src.rank="Leaf-NiN Jounin {ANBU Elite}"
						if(src.village=="Sand Village")
							src.rank = "Sand-NiN Jounin {ANBU Elite}"
						if(src.village=="Hidden Mist Village")
							src.rank = "Mist-NiN Jounin {ANBU Elite}"
						if(src.village=="Snow Village")
							src.rank = "Snow-NiN Jounin (ANBU Elite}"
						src.contents += new /obj/inventory/ANBUELITE

		else
			src<<"You killed [M]!"
			if(src.quest4&&!src.FinishedA)
				if(M.name=="Momochi, Zabuza (NPC)")
					src.totalquests +=1
					src.FinishedA=1
					src.currentquest="None"
					src.quest4=0
					src.Yen+=250
					src.atkstr+=20
					src.speed+=10
					src.exp+=500
					src.maxchakra+=20
					src.maxhealth+=22
					src.Def+=20
					del(M)

			if(src.quest5&&!src.FinishedS)
				if(M.name=="Orochimaru (NPC)")
					src.totalquests +=1
					src.FinishedS=1
					src.currentquest="None"
					src.quest5=0
					src.Yen+=250
					src.atkstr+=20
					src.speed+=10
					src.exp+=500
					src.maxchakra+=20
					src.maxhealth+=22
					if(src.village=="Hidden Leaf")
						src.rank="Leaf-NiN Jounin"
					if(src.village=="Sand Village")
						src.rank = "Sand-NiN Jounin"
					if(src.village=="Hidden Mist Village")
						src.rank = "Mist-NiN Jounin"
					if(src.village=="Snow Village")
						src.rank = "Snow-NiN Jounin"
					src.Def+=20
					src.loc=locate(/turf/Sound/HallWay)
					if(prob(50))
						src<<"Orochimaru: Kabuto, HELP ME I AM INJURED"
						src<<"Orochimaru: [src], I want him to be a sound-nin."
						src.SOUNDINVITE()
					del(M)
			if(src.quest6&&!src.FinishedS2)
				if(M.name=="Gaara (NPC)")
					src.totalquests +=1
					src.FinishedS2=1
					src.currentquest="None"
					src.quest6=0
					src.Yen+=250
					src.atkstr+=200
					src.speed+=100
					src.exp+=500
					src.maxchakra+=200
					src.maxhealth+=200
					src.maxstam+=200
					if(src.village=="Hidden Leaf")
						src.rank="Leaf-NiN Jounin {ANBU GRUNT}"
					if(src.village=="Sand Village")
						src.rank = "Sand-NiN Jounin {ANBU GRUNT}"
					if(src.village=="Hidden Mist Village")
						src.rank = "Mist-NiN Jounin {ANBU GRUNT}"
					if(src.village=="Snow Village")
						src.rank="Snow-NiN Jounin {ANBU GRUNT}"

					src.Def+=20
					src.contents += new /obj/inventory/ANBUGRUNT
					del(M)

			if(src.quest9&&!src.FinishedSS5)
				if(M.name=="Sasori(NPC)")
					src.totalquests +=1
					src.FinishedSS5=1
					src.currentquest="None"
					src.quest9=0
					src.Yen+=3250
					src.atkstr+=200
					src.speed+=100
					src.exp+=500
					src.maxhealth+=200
					src.maxchakra+=200
					src.maxstam+=200
					src.Def+=200
					src.loc=locate(/turf/aka/HallWayaka)
					if(prob(30))
						src<<"Sasori: *coughs up blood* your good...*pant* "
						src<<"Sasori: [src], would you like to join Akatsuki?*cough*."
						src.SASORIINVITE()
					src << "SS5 Mission Complete!"
					del(M)


			if(usr.questkakashi&&!usr.fkakashi)
				if(M.name=="Hatake, Kakashi (NPC)")
					src.totalquests +=1
					src.questkakashi=0
					src.fkakashi=1
					src.currentquest="None"
					src.Yen+=250
					src.atkstr+=20
					src.speed+=10
					src.exp+=500
					src.maxchakra+=200
					src.maxhealth+=22
					if(prob(50))
						if(src.Clan=="Hyuuga"){src<<"You destroy kakashi's sharingan!";return}
						if(src.Clan=="Uchiha")
							src.verbs+= new /mob/Jutsu/verb/sharingan
							src.techniques.Add(new /mob/Jutsu/verb/sharingan)
							src<<"You take a kunai and cut out kakashi's sharingan eye"
							src<<"You Acquired the Sharingan."
							src.LearnedShari=1
						else
							src<<"You destroy kakashi's sharingan."
							src.LearnedShari=1
					del(M)
			if(global.roleplay)
				if(M.name=="Kyuubi (NPC)")
					if(!src.haskyuubi)
						if(prob(50)&&src.village=="Hidden Leaf")
							src<<"You have killed the kyuubi and it has been sealed inside you."
							src.verbs+= new /mob/Jutsu/verb/Kyuubi
							src.techniques.Add(new /mob/Jutsu/verb/Kyuubi)
							src<<"<b><font color=red>You gained the Kyuubi</font>"
							world<<"<b><font color=yellow>Kyuubi has been sealed into [src]!</font></b>"
							roleplay=0
							src.haskyuubi=1
							del(M)
						else
							world<<"<b><font color=yellow>Kyuubi has failed to have been sealed into [src] and has escaped!</font></b>"
							roleplay=0
							del(M)
				if(M.name=="Shukaku (NPC)")
					if(!src.hasshukaku)
						if(prob(50)&&src.village=="Sand Village")
							src<<"You have killed the Shukaku and it has been sealed inside you."
							src.verbs+= new /mob/Jutsu/verb/Shukaku
							src.techniques.Add(new /mob/Jutsu/verb/Shukaku)
							src<<"<b><font color=red>You gained Shukaku</font>"
							world<<"<b><font color=yellow>Shukaku has been sealed into [src]!</font></b>"
							roleplay=0
							src.hasshukaku=1
							del(M)
						else
							world<<"<b><font color=yellow>Shukaku has failed to have been sealed into [src] and has escaped!</font></b>"
							roleplay=0
							del(M)
				if(M.name=="Hoshigaki, Kisame (NPC)")
					if(!src.haskisame)
						if(prob(50)&&src.village=="Hidden Mist Village")
							src<<"You have killed Kisame and got his sword!"
							src.contents += new /obj/inventory/KisameSWORD
							src<<"<b><font color=red>You gained Kisame's weapon</font>"
							world<<"<b><font color=yellow>Kisame has been killed by [src]!</font></b>"
							roleplay=0
							src.haskisame=1
							del(M)
						else
							world<<"<b><font color=yellow>Kisame reflected [src]'s attack and has escaped!</font></b>"
							roleplay=0
							del(M)

			if(src.client)
				if(M.exp>=100)
					src.exp+=M.expgive
					src.Levelup()
				else
					..()
				if(istype(M,/mob/enemy/Clone))
					if(M.icon_state=="Oboro")
						var/mob/enemy/Clone/M2 = new/mob/enemy/Clone (locate(M.x+1,M.y,M.z))
						M2.icon='shinobi.dmi'
						M2.name=M.name
						M2.level=M.level/2
						M2.speed=M.speed/2
						M2.atkstr=M.atkstr/2
						M2.Def=M.Def/2
						M2.village=M.village
						M2.icon_state="Oboro"
						del(M)
						sleep(100)
						del(M2)
				if(istype(M,/mob/Pets))
					for(var/mob/Pets/P)
						if(P.owner==src)
							src.petout=0
							src.verbs -= /mob/Puppets/verb/AttackP
							src.verbs -= /mob/Puppets/verb/Follow
						del(P)
				else
					del(M)
			else
				..()
turf/SpawnH1
	weatherProof=1
turf/SpawnH2
	weatherProof=1
turf/SpawnH3
	weatherProof=1
turf/SpawnSH1
	weatherProof=1
turf/SpawnSH2
	weatherProof=1
turf/SpawnMH1
	weatherProof=1
turf/SpawnSnow
	weatherProof=1
turf/DeathBlock
	weatherProof=1
	Enter(var/atom/movable/m)
		if(m.dead)
			m<<"You must rest up for one minute before leaving the hospital!"
			return 0
		else
			return 1

mob/proc/FinishDeath()
	spawn(600)
		src.dead=0
		src<<"You are fully healed and may leave the hospital!"

mob/proc/SpawnV()
	if(!src.client)del(src)
	if(src.dead)return
	if(src.village=="Hidden Leaf")
		if(src.level<= 99)
			src.loc=locate(/turf/Spawn)
		else
			if(src.rank=="Leaf-NiN ChuuNiN")
				src.loc=locate(/turf/SpawnH1)
				src<<"You have been rescued and brought into Konoha's hospital!"
				src.see_invisible = 0
				src.sight &= ~SEE_SELF
				src.dead=1
				src<<"You must rest up for one minute before leaving the hospital!"
				src.FinishDeath()
			else
				if(prob(50))
					src.loc=locate(/turf/SpawnH2)
					src<<"You have been rescued and brought into Konoha's hospital!"
					src.see_invisible = 0
					src.sight &= ~SEE_SELF
					src.dead=1
					src<<"You must rest up for one minute before leaving the hospital!"
					src.FinishDeath()
				else
					src.loc=locate(/turf/SpawnH3)
					src.see_invisible = 0
					src.sight &= ~SEE_SELF
					src<<"You have been rescued and brought into Konoha's hospital!"
					src.dead=1
					src<<"You must rest up for one minute before leaving the hospital!"
					src.FinishDeath()

	if(src.village=="Sand Village")
		if(src.level<=100)
			src.loc=locate(/turf/Spawn2)
		else
			src.see_invisible = 0
			src.sight &= ~SEE_SELF
			if(prob(50))
				src.loc=locate(/turf/SpawnSH1)
				src<<"You have been rescued and brought into Sand's hospital!"
				src.dead=1
				src<<"You must rest up for one minute before leaving the hospital!"
				src.FinishDeath()
			else
				src.loc=locate(/turf/SpawnSH2)
				src<<"You have been rescued and brought into Sand's hospital!"
				src.dead=1
				src<<"You must rest up for one minute before leaving the hospital!"
				src.FinishDeath()

	if(src.village=="Hidden Mist Village")
		if(src.level<= 100)
			src.loc=locate(/turf/Spawn3)
		else
			src.loc=locate(/turf/SpawnMH1)
			src<<"You have been rescued and brought into Mist's hospital!"
			src.dead=1
			src<<"You must rest up for one minute before leaving the hospital!"
			src.FinishDeath()
	if(src.village=="Snow Village")
		src.loc=locate(/turf/SpawnSnow)

	else if(src.village=="Sound Village") src.loc=locate(/turf/Sound/LeaveSound)
	else if(src.village=="Missing-NiN") src.loc=locate(/turf/Akatsuki)
	else if(src.village=="Hidden Village Of Waterfall") src.loc=locate(/turf/waterfallspawn)

mob/proc/SOUNDINVITE()
	switch(alert(src, "Accept Orochimaru's invite to become a sound-nin?", "Sound-Nin", "Yes","No"))
		if("Yes")
			src.oldrank=src.rank
			sleep(10)
			src.rank="Sound-NiN Jounin"
			src.village="Sound Village"
			src << "Orochimaru attempts to bite..."
			src.oldvillage=src.village
			src.contents += new /obj/inventory/SoundCloths
			if(!src.learn_seal)
				src.verbs+= new/mob/Jutsu/verb/CSeal()
				src.techniques.Add(new/mob/Jutsu/verb/CSeal())
				src.learn_seal = 1
				src << "You have been blessed by the curse seal and you retain its power"
			src.DieParty()
			src.SpawnV()
		else
			src<<"Orochimaru: I will find you and kill you..."
mob/proc/SASORIINVITE()
	switch(alert(src, "Accept Sasori's invite to join The Akatsuki Organization?", "Join Akatsuki?", "Yes","No"))
		if("Yes")
			src.oldrank=src.rank
			sleep(10)
			src.rank="Akatsuki Member"
			src.village="Missing-NiN"
			src << "*Sasori Smiles with a Grin on his face* Wise Choice"
			src.oldvillage=src.village
			usr.contents += new /obj/inventory/AkaCloak
			usr.contents += new /obj/inventory/AkaHat
			src << "You have Joined The Akatsuki Organization!"
			src.loc=locate(/turf/aka/Leaveaka2)
		else
			src<<"Sasori: FOOL! *coughs* i will make you Regret this!! mark my words!"

mob/enemy
	density=1
	proc/move()
		for(var/mob/M in oview())
			if(get_step_away(src,M,5))
				if(!M.client)

				else
					walk_to(src,M,1,3)
			else
				continue
		spawn(20) src.move()

	proc/attackplayer()
		for(var/mob/M in oview(1))
			if(get_step_away(src,M,3))
				if(!M.client)
					continue
				else
					if(src.name=="Orochimaru (NPC)")
						if(prob(55))
							if(!src.Cseal)
								view(2)<<"[src.name]: Cursed Seal Activate!"
								src.BackUpStr = src.atkstr
								src.atkstr = src.atkstr * (rand(2,3))
								src.BackUpDef = src.Def
								src.Def = src.Def * (rand(2,3))
								src.BackUpSpeed = src.speed
								src.speed = src.speed * (rand(2,3))
								src.stamina = src.stamina * (rand(2,3))
								src.Cseal=1
								sleep(600)
								src.atkstr = src.BackUpStr
								src.Def = src.BackUpDef
								src.speed = src.BackUpSpeed
								src.Cseal=0
								view(2)<<"[src.name]'s Cursed Seal has deactivated!"
						if(prob(55))
							var/mob/enemy/Orochimaru/O = new/mob/enemy/Orochimaru (locate(src.x+1,src.y,src.z))
							view(6) << "<font size = 2>[src.name]:<font color = blue><i>Kage Bunshin no Jutsu !"
							sleep(100)
							del(O)
					if(src.name=="Gaara (NPC)")
						if(prob(25))
							M.overlays+='kyuu.dmi'
							view(3)<<"[src.name]: Sabaku Kyuu!"
							M.INKYUU=1
							sleep(100)
							M.overlays-='kyuu.dmi'
							M.INKYUU=0
							M.move=0
						if(prob(15))
							src.overlays+='suna.dmi'
							src.INSUNA=1
							src.move=1
							view(3)<<"[src.name]: Think you can touch me..."
							view(3)<<"[src.name]: Suna no Muya!"
							sleep(100)
							src.overlays-='suna.dmi'
							src.INSUNA=0
							src.move=0
						if(prob(7))
							view(3)<<"[src.name]: Its time to die..."
							view(3)<<"[src.name]: Sabaku Sousou!"
							sleep(1)
							M.health=0
							sleep(10)
							M.overlays-='sousou.dmi'
							usr.deathcheck(M)
					if(src.name=="Star Thief(NPC)")
						if(prob(25))
							M.overlays+='Star Village Jutsu 0(1).dmi'
							view(3)<<"[src.name]: Kujaku Myouhou Body Bind!"
							M.INKYUU=1
							sleep(100)
							M.overlays-='Star Village Jutsu 0(1).dmi'
							M.INKYUU=0
							M.move=0
						if(prob(15))
							src.overlays+='Star Village Jutsu 1(1).dmi'
							src.INSUNA=1
							src.move=1
							view(3)<<"[src.name]: Kujaku Myouhou!"
							view(3)<<"[src.name]: Heh.. nothing can touch me!!"
							sleep(100)
							src.overlays-='Star Village Jutsu 1(1).dmi'
							src.INSUNA=0
							src.move=0
						if(prob(7))
							view(3)<<"[src.name]: Heh... Its over.."
							view(3)<<"[src.name]: Kujaku Myouhou Neck Bind!!"
							sleep(1)
							M.health=0
							sleep(10)
							M.overlays-='Star Village Jutsu 3(1).dmi'
							usr.deathcheck(M)
						if(prob(35))
							view(3)<<"[src.name]: Kujaku Myouhou....Agony!"
							M.overlays += 'Star Village Jutsu 3(1).dmi'
							var/mob/Agony/O = new /mob/Agony(usr.loc)
							walk_to(O,M.loc)
							if(!M)del(O)
							M.health-=50
							src.deathcheck(M)
							sleep(10)
							M.overlays -= 'Star Village Jutsu 3(1).dmi'
							if(!M)del(O)
							del(O)
					if(src.name=="Haku (NPC)")
						if(prob(45))
							for(var/turf/T in range(6))
								var/obj/Mist/T2 = new /obj/Mist
								T.overlays+= T2
								for(M in orange(3))
									M.health-=M.health/3
								sleep(100)
								if(!M)T.overlays-=T2
								T.overlays-= T2
					if(src.name=="Hatake, Kakashi (NPC)")
						if(src.village==M.village){return 0}
						if(global.roleplay){return 0}
						else
							view(4)<<"[src.name]: Chidori!"
							M.health-=src.chakra/2
							src.deathcheck(M)
					if(src.name=="Dog")
						if(src.owner==M)
							return 0
						else
							M<<"<font color=red>[src] bites you!</font>"
							M.health--
					if(src.name=="Rogue Shinobi (NPC)")
						if(prob(25))
							view() << "<font color = red>[src.name] <font color = white>disappears and a log is in their place!"
							var/wood2 = new/obj/wood2 (locate(src.x+1,src.y,src.z))
							usr.Move(locate(src.x,usr.y+3,src.z))
							del(wood2)
							src.deathcheck(M)
						else if(prob(5))
							view(3)<<"[src.name]: Housenka no Jutsu!"
							var/obj/Housenka/O = new /obj/Housenka(src.loc)
							walk_to(O,M)
							sleep(10)
							del(O)
							if(!M)del(O)
							M.health-=150
							src.deathcheck(M)
						else if(prob(25))
							view(3)<<"[src.name]: Suiryuudan no Jutsu!"
							var/mob/Suiryuudan/O = new /mob/Suiryuudan(usr.loc)
							walk_to(O,M.loc)
							if(!M)del(O)
							M.health-=50
							src.deathcheck(M)
							sleep(10)
							if(!M)del(O)
							del(O)
						else if(prob(20))
							var/mob/enemy/WildNinja/W = new/mob/enemy/WildNinja (locate(src.x+1,src.y,src.z))
							view(6) << "<font size = 2>[src.name]:<font color = blue><i>Kage Bunshin no Jutsu !!!!"
							sleep(100)
							if(!M)del(W)
							del(W)
						else if(prob(10))
							view(4)<<"[src]: Kuchiyose Inu!"
							view(4)<<"A Dog Appears!"
							var/mob/enemy/Dog/D = new/mob/enemy/Dog (locate(src.x+1,src.y,src.z))
							sleep(100)
							if(!M)del(D)
							del(D)
						else
							src.Attack()
					else
						src.Attack()

					src.Attack(M)
			else
				return..()
		spawn(15) src.attackplayer()

	New()
		src.attackplayer()
		src.move()

	Clone
		dead=0
	Shukaku
		atkstr =  900000
		speed =   900000
		expgive = 900000
		health =  900000
		level =   900000
		Def =     900000
		name="Shukaku (NPC)"
		New()
			..()
			src.bigicon(list(src.icon,'Summons/Shukaku.dmi'))

	NineTails
		atkstr =  900000
		speed =   900000
		expgive = 900000
		health =  900000
		level =   900000
		Def =     900000
		name="Kyuubi (NPC)"
		New()
			..()
			src.bigicon(list(src.icon,'Summons/Kyuubi.dmi'))


	BUGS
		icon = 'icons/jutsu/Kekkai.dmi'
		atkstr = 100
		speed= 100
		health = 200
		expgive= 500
		level= 100
		Def = 150

	Dog
		icon = 'icons/enemies/enemies.dmi'
		icon_state="dog"
		atkstr = 20
		speed= 10
		health = 50
		expgive= 10
		level= 10
		Def = 25


	WildNinja
		icon = 'icons/enemies/enemies.dmi'
		icon_state="ninja"
		name="Rogue Shinobi (NPC)"
		level=100
		New()
			..()
			random=rand(1,3)
			if(random==1)
				src.atkstr = 100
				src.speed= 100
				src.health = 100
				src.expgive= 100
				src.level= 65
				src.Def = 150
				src.chakra = 500
			if(random==2)
				src.atkstr = 500
				src.speed= 400
				src.health = 600
				src.expgive= 100
				src.level= 150
				src.chakra = 600
				src.Def = 550
			if(random==3)
				src.atkstr = 200
				src.speed= 200
				src.health = 200
				src.expgive= 200
				src.level= 56
				src.Def = 250
				src.chakra = 700

	Wolf
		icon = 'icons/enemies/enemies.dmi'
		icon_state = "wolf"
		atkstr = 90
		speed= 50
		expgive = 40
		health = 40
		level= 10
		Def = 100
		name="Wolf (NPC)"


	Devil_Zabuza
		icon = 'icons/enemies/zabuza.dmi'
		name="Momochi, Zabuza (NPC)"
		icon_state = ""
		atkstr = 950
		speed= 100
		expgive = 550
		health = 550
		level= 100
		Def = 1000

	Gaara
		icon = 'icons/enemies/gaara.dmi'
		name="Gaara (NPC)"
		icon_state = ""
		atkstr = 3500
		speed= 1500
		expgive = 1550
		health = 1500
		level = 700
		Def = 4500


	Haku
		icon = 'icons/enemies/haku.dmi'
		name="Haku (NPC)"
		icon_state = ""
		atkstr = 950
		speed= 90
		expgive = 550
		health = 550
		Def = 950
		level = 99
	Orochimaru
		icon = 'icons/npcs/oro.dmi'
		name="Orochimaru (NPC)"
		icon_state = ""
		atkstr = 7500
		speed= 1500
		expgive = 7550
		health = 7700
		level = 850
		Def = 2500
		Cseal=0
	Kakashi
		icon = 'icons/npcs/kakashi.dmi'
		atkstr = 5500
		Def = 5500
		speed= 5500
		expgive = 5550
		health = 5500
		level = 900
		chakra=1000
		village="Hidden Leaf"
		name="Hatake, Kakashi (NPC)"
	Gamakichi
		icon = 'icons/npcs/Gamakichi.dmi'
		atkstr = 550
		Def = 550
		speed= 550
		expgive = 555
		health = 550
		level = 90
		chakra=10
		name="Gamakichi (NPC)"

	Gama
		atkstr = 7500
		speed= 1500
		expgive = 7550
		health = 7700
		level = 850
		Def = 2500
		level=1500
		name="Gamabunta"
		New()
			..()
			src.bigicon(list(src.icon,'gama.dmi'))
	Manda
		atkstr = 7500
		speed= 1500
		expgive = 7550
		health = 7700
		level = 850
		Def = 2500
		level=1500
		name="Manda"
		New()
			..()
			src.bigicon(list(src.icon,'Manda.dmi'))
	Kisame
		icon = 'icons/npcs/Kisame.dmi'
		atkstr = 5500
		Def = 5500
		speed= 5500
		expgive = 5550
		health = 5500
		level = 900
		chakra=1000
		name="Hoshigaki, Kisame (NPC)"
	Katsuyu
		atkstr = 7500
		speed= 1500
		expgive = 7550
		health = 7700
		level = 850
		Def = 2500
		level=1500
		name="Katsuyu"
		New()
			..()
			src.bigicon(list(src.icon,'slug.dmi'))
	Sasori
		icon = 'icons/npcs/Sasori.dmi'
		atkstr = 5500
		Def = 5500
		speed= 5500
		expgive = 5550
		health = 5500
		level = 900
		chakra=1000
		name="Sasori(NPC)"
	Sasori_Puppet
		icon = 'icons/npcs/Sasoripuppet.dmi'
		atkstr = 2250
		Def = 2250
		speed= 2250
		expgive = 5550
		health = 2500
		level = 900
		chakra=500
		name="Sasori's Puppet"
	Star_Theif
		icon = 'icons/enemies/Star Theif.dmi'
		name="Star Theif(NPC)"
		icon_state = ""
		atkstr = 7500
		speed= 1500
		expgive = 7550
		health = 7700
		level = 850
		Def = 2500
		chakra = 10000
