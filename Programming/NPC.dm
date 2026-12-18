
mob
	NPC
		WaterFallNin
			icon = 'icons/enemies/enemies.dmi'
			icon_state="ninja"
			name="Waterfall-Nin (NPC)"
			npc=1
			verb/Talk()
				set src in oview(1)
				set category = "Commands"
				if(usr.rank == "Akatsuki Member"){usr<<"[src]: Akatsuki, please leave us in peace!";return}
				if(usr.rank == "Akatsuki Elite"){usr<<"[src]: Akatsuki, please leave us in peace!";return}

				else if(usr.rank == "[usr.village] Sannin")return
				else if(usr.village == "Hidden Village of Waterfall")return
				else
					if(usr.rank == "Missing-Nin"&&usr.village=="Missing-Nin")
						usr<<"[src]: Hey! I see your a Missing-Nin. Would you like to join our village?"
						switch(input("Would you like to join our village","??",text) in list ("Yes","No..."))
							if("Yes")
								if(!usr.waterfalltalk)
									usr.Yen+=20
									usr.atkstr+=20
									usr.speed+=20
									usr.exp+=50
									usr.Def+=10
									usr.maxstam+=10
									usr.maxchakra+=20
									usr.waterfalltalk=1
									usr.maxhealth+=20
									usr.currentquest = "None"
									usr.quest5 = 0
									usr.rank="Waterfall-Nin"
									usr.village="Hidden Village Of Waterfall"
									usr.contents += new /obj/inventory/HeroWater
									usr.level+=5
							if("No")usr<<"What? Okay.."
					else usr<<"Must be a Missing-Nin"
mob
	NPC
		Akatsuki2
			npc = 1
			icon = 'icons/npcs/akamob.dmi'
			name="Uchiha, Itachi (NPC)"
			verb/Talk()
				set src in oview(3)
				set category = "Commands"
				if(usr.rank == "Akatsuki Member"||usr.rank=="Akatsuki Elite")
					usr.verbs += /mob/Jutsu/verb/GenryuKyuFujin
					usr.verbs += /mob/Jutsu/verb/GenryuKyuFujin2
					usr<<"[src.name]: Take this technique to steal a bijuu. Also, Use the tunnel I built to enter konoha."



mob
	NPC
		Orochimaru
			icon = 'icons/npcs/Oro.dmi'
			name="Orochimaru (NPC)"
			npc=1
			verb/Talk()
				set src in oview(1)
				set category = "Commands"
				if(usr.village=="Sound Village")
					switch(input("Would You Like A Mission","Orochimaru",text) in list ("Yes","Nevermind"))
						if("Yes")
							if(usr.fkakashi){usr<<"You already took this mission!";return}
							usr << "<font color = red><font size = 2>Mission Obtained"
							usr.currentquest = "Assassinate Hatake, Kakashi"
							usr<<"Venture to Konoha and assassinate Hatake, Kakashi. If you accomplish this you may be able to steal his sharingan! (Uchiha Clan only)"
							usr.questkakashi = 1

mob
	NPC
		RogueShinobi
			icon = 'icons/enemies/enemies.dmi'
			icon_state="ninja"
			name="Missing-Nin (NPC)"
			npc=1
			verb/Talk()
				set src in oview(1)
				set category = "Commands"
				if(usr.rank == "Missing-Nin"){usr<<"[src]: You are stupid, why did you become a missing-nin...";return}
				else if(usr.rank == "Akatsuki Elite"){usr<<"[src]: Akatsuki, please leave us in peace!";return}
				else if(usr.rank == "Akatsuki Member"){usr<<"[src]: Akatsuki, eh?";return}
				else if(usr.rank == "Sound-Nin Jounin"){usr<<"[src]: You will die, filthy sound.";return}
				else if(usr.rank == "Leaf-Nin Genin"){usr<<"[src]: Go away you, come back when your not Genin";return}
				else if(usr.rank == "Sand-Nin Genin"){usr<<"[src]: Go away you, come back when your not Genin";return}
				else if(usr.rank == "Mist-Nin Genin"){usr<<"[src]: Go away you, come back when your not Genin";return}
				else if(usr.rank == "Leaf-Nin Jounin {ANBU GRUNT}"){usr<<"[src]: Go away you damn ANBU.";return}
				else if(usr.rank == "Sand-Nin Jounin {ANBU GRUNT}"){usr<<"[src]: Go away you damn ANBU.";return}
				else if(usr.rank == "Mist-Nin Jounin {ANBU GRUNT}"){usr<<"[src]: Go away you damn ANBU.";return}
				else if(usr.rank == "Leaf-Nin Jounin {ANBU Lieutenant}"){usr<<"[src]: Go away you damn ANBU.";return}
				else if(usr.rank == "Sand-Nin Jounin {ANBU Lieutenant}"){usr<<"[src]: Go away you damn ANBU.";return}
				else if(usr.rank == "Mist-Nin Jounin {ANBU Lieutenant}"){usr<<"[src]: Go away you damn ANBU.";return}
				else if(usr.rank == "Sand-Nin Jounin {ANBU Elite}"){return}
				else if(usr.rank == "Mist-Nin Jounin {ANBU Elite}"){return}
				else if(usr.rank == "Leaf-Nin Jounin {ANBU Elite}"){return}
				else if(usr.rank == "Leaf-Nin Jounin"){usr<<"[src]: Go away.";return}
				else if(usr.rank == "Sand-Nin Jounin"){usr<<"[src]: Go away.";return}
				else if(usr.rank == "Mist-Nin Jounin"){usr<<"[src]: Go away.";return}
				else if(usr.rank == "[usr.village] Sannin")return
				else if(usr.village=="Hidden Village Of Waterfall")return
				else
					if(usr.level>=350)
						usr<<"[src]: HEY,HEY [usr]! If you abandon your village and become a Missing-Nin I'll add 200+ to all your stats (. However, You won't be able to become a Jounin or join the Sound-Village.) The only choice for your future is Akatsuki and thats if THEY ACCEPT YOU. (20% chance)."
						switch(input("Would you like to abandon your village","Become a Missing-Nin",text) in list ("Yes","No..."))
							if("Yes")
								if(!usr.missingtalk)
									usr.Yen+=200
									usr.oldvillage="None"
									usr.atkstr+=200
									usr.speed+=200
									usr.exp+=500
									usr.currentquest = "None"
									usr.quest5 = 0
									usr.Def+=100
									usr.maxstam+=100
									usr.maxchakra+=200
									usr.missingtalk=1
									usr.maxhealth+=200
									usr.rank="Missing-Nin"
									usr.village="Missing-Nin"
									usr.level+=50
							if("No")usr<<"What? You don't want a super-stat boost? Alright..."
					else usr<<"Must be over level 350"
mob
	NPC
		Akatsuki
			npc = 1
			icon = 'icons/npcs/akamob.dmi'
			name="Akatsuki Inviter (NPC)"
			verb/Talk()
				set src in oview(3)
				set category = "Commands"
				if(usr.Cseal){usr<<"You must revert from the cursed-seal before using this!";return}
				if(usr.MangekyouUse){usr<<"You must revert from the mangekyou before using this!";return}
				if(usr.KyuubiUse){usr<<"You must revert before using this!";return}
				if(usr.ShukakuUse){return 0}
				if(usr.SharinganUse){usr<<"You must revert from Sharingan before using this!";return}
				if(usr.ByakuganUse){usr<<"You must revert from byakugan before using this!";return}
				if(usr.shimon){usr<<"Cannot in gates!";return 0}
				if(usr.kyomon){usr<<"Cannot in gates!";return 0}
				if(usr.tomon){usr<<"Cannot in gates!";return 0}
				if(usr.sheimon){usr<<"Cannot in gates!";return 0}
				if(usr.keimon){usr<<"Cannot in gates!";return 0}
				if(usr.shomon){usr<<"Cannot in gates!";return 0}
				if(usr.kumon){usr<<"Cannot in gates!";return 0}
				if(usr.kaimon){usr<<"Cannot in gates!";return 0}
				if(usr.seimon){usr<<"Cannot in gates!";return 0}
				if(usr.rank == "Akatsuki Elite"){usr<<"[src]: Akatsuki Elite!";return}
				if(usr.rank == "Akatsuki Member"){usr<<"[src]: Muhawawawa... ";return}
				else if(usr.akasked){usr<<"[src]: You had your chance, now scram!";return}
				else if(usr.rank == "Leaf-Nin Genin"){usr<<"[src]: Go away you, come back when your not Genin";return}
				else if(usr.rank == "Sand-Nin Genin"){usr<<"[src]: Go away you, come back when your not Genin";return}
				else if(usr.rank == "Mist-Nin Genin"){usr<<"[src]: Go away you, come back when your not Genin";return}
				else if(usr.rank == "Sound-Nin Jounin"){usr<<"[src]: You will die, filthy sound.";return}
				else if(usr.rank == "Leaf-Nin Jounin {ANBU GRUNT}"){usr<<"[src]: Go away you damn ANBU.";return}
				else if(usr.rank == "Sand-Nin Jounin {ANBU GRUNT}"){usr<<"[src]: Go away you damn ANBU.";return}
				else if(usr.rank == "Mist-Nin Jounin {ANBU GRUNT}"){usr<<"[src]: Go away you damn ANBU.";return}
				else if(usr.rank == "Leaf-Nin Jounin {ANBU Lieutenant}"){usr<<"[src]: Go away you damn ANBU.";return}
				else if(usr.rank == "Sand-Nin Jounin {ANBU Lieutenant}"){usr<<"[src]: Go away you damn ANBU.";return}
				else if(usr.rank == "Mist-Nin Jounin {ANBU Lieutenant}"){usr<<"[src]: Go away you damn ANBU.";return}
				else if(usr.rank == "Sand-Nin Jounin {ANBU Elite}"){return}
				else if(usr.rank == "Mist-Nin Jounin {ANBU Elite}"){return}
				else if(usr.rank == "Leaf-Nin Jounin {ANBU Elite}"){return}
				else if(usr.rank == "[usr.village] Sannin")return
				else if(usr.village=="Hidden Village Of Waterfall")return
				if(usr.chuuninexam)
					if(prob(50))
						if(usr.level>=250)
							if(!usr.akasked)
								switch(input("Would you like to join Akatsuki","Akatsuki Invite",text) in list ("Yes","No..."))
									if("Yes")
										if(usr.rank == "Leaf-Nin Jounin")
											if(usr.kills>=500)
												usr.Yen+=250
												usr.atkstr+=200
												usr.speed+=100
												usr.exp+=500
												usr.maxchakra+=200
												usr.maxhealth+=200
												usr.maxstam+=200
												usr.Def+=200
												usr.rank="Akatsuki Member"
												usr.contents += new /obj/inventory/AkaCloak
												usr.contents += new /obj/inventory/AkaHat
												usr.village="Missing-Nin"
											else
												usr<<"[src]: You must have 500 kills and be Jounin!"
										if(usr.rank == "Mist-Nin Jounin")
											if(usr.kills>=500)
												usr.Yen+=250
												usr.atkstr+=200
												usr.speed+=100
												usr.exp+=500
												usr.maxchakra+=200
												usr.maxhealth+=200
												usr.maxstam+=200
												usr.Def+=200
												usr.rank="Akatsuki Member"
												usr.contents += new /obj/inventory/AkaCloak
												usr.contents += new /obj/inventory/AkaHat
												usr.village="Missing-Nin"
											else
												usr<<"[src]: You must have 500 kills and be Jounin!"

										if(usr.rank == "Sand-Nin Jounin")
											if(usr.kills>=500)
												usr.Yen+=250
												usr.atkstr+=200
												usr.speed+=100
												usr.exp+=500
												usr.maxchakra+=200
												usr.maxhealth+=200
												usr.maxstam+=200
												usr.Def+=200
												usr.rank="Akatsuki Member"
												usr.contents += new /obj/inventory/AkaCloak
												usr.contents += new /obj/inventory/AkaHat
												usr.village="Missing-Nin"
											else
												usr<<"[src]: You must have 500 kills and be Jounin!"
										if(usr.rank == "Snow-Nin Jounin")
											if(usr.kills>=500)
												usr.Yen+=250
												usr.atkstr+=200
												usr.speed+=100
												usr.exp+=500
												usr.maxchakra+=200
												usr.maxhealth+=200
												usr.maxstam+=200
												usr.Def+=200
												usr.rank="Akatsuki Member"
												usr.contents += new /obj/inventory/AkaCloak
												usr.contents += new /obj/inventory/AkaHat
												usr.village="Missing-NiN"
											else
												usr<<"[src]: You must have 500 kills and be Jounin!"
										if(usr.rank == "Star-Nin Jounin")
											if(usr.kills>=500)
												usr.Yen+=250
												usr.atkstr+=200
												usr.speed+=100
												usr.exp+=500
												usr.maxchakra+=200
												usr.maxhealth+=200
												usr.maxstam+=200
												usr.Def+=200
												usr.rank="Akatsuki Member"
												usr.contents += new /obj/inventory/AkaCloak
												usr.contents += new /obj/inventory/AkaHat
												usr.village="Missing-Nin"
											else
												usr<<"[src]: You must have 500 kills and be Jounin!"
										if(usr.rank == "Missing-Nin")
											if(usr.kills>=500)
												usr.Yen+=250
												usr.atkstr+=200
												usr.speed+=100
												usr.exp+=500
												usr.maxchakra+=200
												usr.maxhealth+=200
												usr.maxstam+=200
												usr.Def+=200
												usr.rank="Akatsuki Member"
												usr.contents += new /obj/inventory/AkaCloak
												usr.contents += new /obj/inventory/AkaHat
												usr.village="Missing-Nin"
											else
												usr<<"[src]: You must have 500 kills!"
							else
								usr<<"[src]: Scram... We don't want you (Already got asked)!"
								usr.akasked=1
						else
							usr<<"[src]: Scram... We don't want you! (Not level 250)"
					else
						usr<<"[src]: Scram... We don't want you! (50% Chance, remember?)"
						usr.akasked=1


mob
	Cat
		npc = 1
		icon = 'icons/enemies/enemies.dmi'
		icon_state="cat"
		name="Stray Cat"
		verb/Grab()
			set src in oview(3)
			set category = "Commands"
			if(usr.currentquest == "Meow")
				alert("You got Mizuki's Cat!")
				usr.gotcat=1
			else
				oview(5)<<"[src]: Meow!"


mob
	NPC
		Baber
			npc = 1
			icon = 'icons/npcs/Moegi.dmi'
			name="Barber (NPC)"
			verb/Cut()
				set src in oview(3)
				set category = "Commands"
				set name="Cut my Hair"
				if(!usr.taking)
					usr.overlays.Cut()
					usr.underlays.Cut()
					usr.taking=1
					switch(input("Hello! What hair style?", "Shinobi Baber Shop",text) in list ("Bald","Shikamaru","Afro","Sasuke","Short","Spikey Short","Long","Orochimaru","Temari","Mohawk","Kakashi"))
						if("Short")
							var/cred = input("How much red do you want in your [src]? (255 is the highest #)") as num
							var/cgreen = input("How much green do you want in your [src]? (255 is the highest #)") as num
							var/cblue = input("How much blue do you want in your [src]? (255 is the highest #)") as num
							if(cred>255){usr<<"The color red is over 255, The number cannot go over 255!";return}
							if(cgreen>255){usr<<"The color green is over 255, The number cannot go over 255!";return}
							if(cblue>255){usr<<"The color blue is over 255, The number cannot go over 255!";return}
							src.customred = cred
							src.customgreen = cgreen
							src.customblue = cblue
							var/custom = 'hair/hair_short.dmi'
							custom += rgb(src.customred,src.customgreen,src.customblue)
							usr.overlays += custom
							usr.taking=0
						if("Spikey Short")
							var/cred = input("How much red do you want in your [src]? (255 is the highest #)") as num
							var/cgreen = input("How much green do you want in your [src]? (255 is the highest #)") as num
							var/cblue = input("How much blue do you want in your [src]? (255 is the highest #)") as num
							if(cred>255){usr<<"The color red is over 255, The number cannot go over 255!";return}
							if(cgreen>255){usr<<"The color green is over 255, The number cannot go over 255!";return}
							if(cblue>255){usr<<"The color blue is over 255, The number cannot go over 255!";return}
							src.customred = cred
							src.customgreen = cgreen
							src.customblue = cblue
							var/custom = 'hair/hair_spikey.dmi'
							custom += rgb(src.customred,src.customgreen,src.customblue)
							usr.overlays += custom
							usr.taking=0
						if("Long")
							var/cred = input("How much red do you want in your [src]? (255 is the highest #)") as num
							var/cgreen = input("How much green do you want in your [src]? (255 is the highest #)") as num
							var/cblue = input("How much blue do you want in your [src]? (255 is the highest #)") as num
							if(cred>255){usr<<"The color red is over 255, The number cannot go over 255!";return}
							if(cgreen>255){usr<<"The color green is over 255, The number cannot go over 255!";return}
							if(cblue>255){usr<<"The color blue is over 255, The number cannot go over 255!";return}
							src.customred = cred
							src.customgreen = cgreen
							src.customblue = cblue
							var/custom = 'hair/hair_long.dmi'
							custom += rgb(src.customred,src.customgreen,src.customblue)
							usr.overlays += custom
							usr.taking=0

						if("Bald")
							usr.taking=0
							return 0
						if("Kakashi")
							var/cred = input("How much red do you want in your [src]? (255 is the highest #)") as num
							var/cgreen = input("How much green do you want in your [src]? (255 is the highest #)") as num
							var/cblue = input("How much blue do you want in your [src]? (255 is the highest #)") as num
							if(cred>255){usr<<"The color red is over 255, The number cannot go over 255!";return}
							if(cgreen>255){usr<<"The color green is over 255, The number cannot go over 255!";return}
							if(cblue>255){usr<<"The color blue is over 255, The number cannot go over 255!";return}
							src.customred = cred
							src.customgreen = cgreen
							src.customblue = cblue
							var/custom = 'hair/kakashi.dmi'
							custom += rgb(src.customred,src.customgreen,src.customblue)
							usr.overlays += custom
							usr.taking=0
						if("Mohawk")
							var/cred = input("How much red do you want in your [src]? (255 is the highest #)") as num
							var/cgreen = input("How much green do you want in your [src]? (255 is the highest #)") as num
							var/cblue = input("How much blue do you want in your [src]? (255 is the highest #)") as num
							if(cred>255){usr<<"The color red is over 255, The number cannot go over 255!";return}
							if(cgreen>255){usr<<"The color green is over 255, The number cannot go over 255!";return}
							if(cblue>255){usr<<"The color blue is over 255, The number cannot go over 255!";return}
							src.customred = cred
							src.customgreen = cgreen
							src.customblue = cblue
							var/custom = 'hair/hair_mohawk.dmi'
							custom += rgb(src.customred,src.customgreen,src.customblue)
							usr.overlays += custom
							usr.taking=0
						if("Temari")
							var/cred = input("How much red do you want in your [src]? (255 is the highest #)") as num
							var/cgreen = input("How much green do you want in your [src]? (255 is the highest #)") as num
							var/cblue = input("How much blue do you want in your [src]? (255 is the highest #)") as num
							if(cred>255){usr<<"The color red is over 255, The number cannot go over 255!";return}
							if(cgreen>255){usr<<"The color green is over 255, The number cannot go over 255!";return}
							if(cblue>255){usr<<"The color blue is over 255, The number cannot go over 255!";return}
							src.customred = cred
							src.customgreen = cgreen
							src.customblue = cblue
							var/custom = 'hair/hair_temari.dmi'
							custom += rgb(src.customred,src.customgreen,src.customblue)
							usr.overlays += custom
							usr.taking=0
						if("Orochimaru")
							var/cred = input("How much red do you want in your [src]? (255 is the highest #)") as num
							var/cgreen = input("How much green do you want in your [src]? (255 is the highest #)") as num
							var/cblue = input("How much blue do you want in your [src]? (255 is the highest #)") as num
							if(cred>255){usr<<"The color red is over 255, The number cannot go over 255!";return}
							if(cgreen>255){usr<<"The color green is over 255, The number cannot go over 255!";return}
							if(cblue>255){usr<<"The color blue is over 255, The number cannot go over 255!";return}
							src.customred = cred
							src.customgreen = cgreen
							src.customblue = cblue
							var/custom = 'hair/hair_orochimaru.dmi'
							custom += rgb(src.customred,src.customgreen,src.customblue)
							usr.overlays += custom
							usr.taking=0
						if("Sasuke")
							var/cred = input("How much red do you want in your [src]? (255 is the highest #)") as num
							var/cgreen = input("How much green do you want in your [src]? (255 is the highest #)") as num
							var/cblue = input("How much blue do you want in your [src]? (255 is the highest #)") as num
							if(cred>255){usr<<"The color red is over 255, The number cannot go over 255!";return}
							if(cgreen>255){usr<<"The color green is over 255, The number cannot go over 255!";return}
							if(cblue>255){usr<<"The color blue is over 255, The number cannot go over 255!";return}
							src.customred = cred
							src.customgreen = cgreen
							src.customblue = cblue
							var/custom = 'hair/hair_sasuke.dmi'
							custom += rgb(src.customred,src.customgreen,src.customblue)
							usr.overlays += custom
							usr.taking=0
						if("Afro")
							var/cred = input("How much red do you want in your [src]? (255 is the highest #)") as num
							var/cgreen = input("How much green do you want in your [src]? (255 is the highest #)") as num
							var/cblue = input("How much blue do you want in your [src]? (255 is the highest #)") as num
							if(cred>255){usr<<"The color red is over 255, The number cannot go over 255!";return}
							if(cgreen>255){usr<<"The color green is over 255, The number cannot go over 255!";return}
							if(cblue>255){usr<<"The color blue is over 255, The number cannot go over 255!";return}
							src.customred = cred
							src.customgreen = cgreen
							src.customblue = cblue
							var/custom = 'hair/hair_afro.dmi'
							custom += rgb(src.customred,src.customgreen,src.customblue)
							usr.overlays += custom
							usr.taking=0
						if("Shikamaru")
							var/cred = input("How much red do you want in your [src]? (255 is the highest #)") as num
							var/cgreen = input("How much green do you want in your [src]? (255 is the highest #)") as num
							var/cblue = input("How much blue do you want in your [src]? (255 is the highest #)") as num
							if(cred>255){usr<<"The color red is over 255, The number cannot go over 255!";return}
							if(cgreen>255){usr<<"The color green is over 255, The number cannot go over 255!";return}
							if(cblue>255){usr<<"The color blue is over 255, The number cannot go over 255!";return}
							src.customred = cred
							src.customgreen = cgreen
							src.customblue = cblue
							var/custom = 'hair/hair_shikamaru.dmi'
							custom += rgb(src.customred,src.customgreen,src.customblue)
							usr.overlays += custom
							usr.taking=0

mob/proc/QUESTS()
	if(usr.rank == "Missing-Nin"){usr<<"GET OUT!";return}
	if(usr.rank == "Akatsuki Member"){usr<<"GET OUT";return}
	if(usr.rank == "Akatsuki Elite"){usr<<"Akatsuki, please leave us in peace!";return}
	if(usr.rank == "Sound-Nin Jounin"){usr<<"Get out, you!";return}
	if(usr.village=="Hidden Village Of Waterfall"){usr<<"Why hello...";return}
	switch(input("Would You Like A Mission?","Missions",text) in list ("SS","S","A","B","C","D","Star"))
		if("SS")
			if(usr.rank == "Snow-Nin Genin"){usr<<"You dont Qualify for this Mission!";return}
			if(usr.rank == "Leaf-Nin Genin"){usr<<"You dont Qualify for this Mission!";return}
			if(usr.rank == "Mist-Nin Genin"){usr<<"You dont Qualify for this Mission!";return}
			if(usr.rank == "Sand-Nin Genin"){usr<<"You dont Qualify for this Mission!";return}
			switch(input("Which SS RANK MISSION?","Missions",text) in list ("SS0 (Not implimented)","SS1 (Not implimented)","SS2 (Not implimented)","SS3 (Not implimented)","SS4 (Not implimented)","SS5 (Kill Sasori)"))
				if("SS5 (Kill Sasori)")
					if(usr.level>=1050&&!usr.quest9)
						if(usr.rank == "[usr.village] Sannin")
							if(usr.FinishedSFinal&&!usr.FinishedSS5)
								usr << "<font color = red><font size = 2>SS(5)-Rank Mission Obtained"
								usr.currentquest = "Kill Sasori"
								usr<<"Kill Sasori! If you accomplish this you will be able to take the next S++ Mission."
								usr.quest9 = 1
							else
								usr<<"You dont Qualify for this Mission (Level 1050 and Sannin) or you Already accepted it."
						else
							usr<<"You dont Qualify for this Mission (Level 1050 and Sannin) or you Already accepted it."
		if("S")
			if(usr.rank == "Snow-Nin Genin"){usr<<"You dont Qualify for this Mission!";return}
			if(usr.rank == "Leaf-Nin Genin"){usr<<"You dont Qualify for this Mission!";return}
			if(usr.rank == "Mist-Nin Genin"){usr<<"You dont Qualify for this Mission!";return}
			if(usr.rank == "Sand-Nin Genin"){usr<<"You dont Qualify for this Mission!";return}
			switch(input("Which S RANK MISSION?","Missions",text) in list ("S0 (Kill an Akatsuki)","S1 (Kill a Sound-Nin)","S2 (Kill Gaara of the Sand)","S3 (Kill Orochimaru)"))
				if("S0 (Kill an Akatsuki)")
					if(usr.level>=750&&!usr.quest8)
						if(usr.FinishedSFinal){usr<<"You already finished this quest!";return}
						if(usr.rank == "Leaf-Nin Jounin {ANBU Lieutenant}")
							if(usr.FinishedS1&&!usr.FinishedSFinal)
								usr << "<font color = red><font size = 2>S(0)-Rank Mission Obtained"
								usr.currentquest = "Kill an Akatsuki Member"
								usr<<"Kill an akatsuki! If you accomplish this I will make your rank ANBU Elite."
								usr.quest8 = 1
							else
								usr<<"You dont Qualify for this Mission (Level 750 and ANBU Lieutenant) or you Already accepted it."
						else
							usr<<"You dont Qualify for this Mission (Level 750 and ANBU Lieutenant) or you Already accepted it."
						if(usr.rank == "Sand-Nin Jounin {ANBU Lieutenant}")
							if(usr.FinishedS1&&!usr.FinishedSFinal)
								usr << "<font color = red><font size = 2>S(0)-Rank Mission Obtained"
								usr.currentquest = "Kill an Akatsuki Member"
								usr<<"Kill an akatsuki! If you accomplish this I will make your rank ANBU Elite."
								usr.quest8 = 1
							else
								usr<<"You dont Qualify for this Mission (Level 750 and ANBU Lieutenant) or you Already accepted it."
						else
							usr<<"You dont Qualify for this Mission (Level 750 and ANBU Lieutenant) or you Already accepted it."
						if(usr.rank == "Mist-Nin Jounin {ANBU Lieutenant}")
							if(usr.FinishedS1&&!usr.FinishedSFinal)
								usr << "<font color = red><font size = 2>S(0)-Rank Mission Obtained"
								usr.currentquest = "Kill an Akatsuki Member"
								usr<<"Kill an akatsuki! If you accomplish this I will make your rank ANBU Elite."
								usr.quest8 = 1
							else
								usr<<"You dont Qualify for this Mission (Level 750 and ANBU Lieutenant) or you Already accepted it."
						else
							usr<<"You dont Qualify for this Mission (Level 750 and ANBU Lieutenant) or you Already accepted it."
						if(usr.rank == "Snow-Nin Jounin {ANBU Lieutenant}")
							if(usr.FinishedS1&&!usr.FinishedSFinal)
								usr << "<font color = red><font size = 2>S(0)-Rank Mission Obtained"
								usr.currentquest = "Kill an Akatsuki Member"
								usr<<"Kill an akatsuki! If you accomplish this I will make your rank ANBU Elite."
								usr.quest8 = 1
							else
								usr<<"You dont Qualify for this Mission (Level 750 and ANBU Lieutenant) or you Already accepted it."
						if(usr.rank == "Star-Nin Jounin {ANBU Lieutenant}")
							if(usr.FinishedS1&&!usr.FinishedSFinal)
								usr << "<font color = red><font size = 2>S(0)-Rank Mission Obtained"
								usr.currentquest = "Kill an Akatsuki Member"
								usr<<"Kill an akatsuki! If you accomplish this I will make your rank ANBU Elite."
								usr.quest8 = 1
							else
								usr<<"You dont Qualify for this Mission (Level 750 and ANBU Lieutenant) or you Already accepted it."
						else
							usr<<"You dont Qualify for this Mission (Level 750 and ANBU Lieutenant) or you Already accepted it."
				if("S1 (Kill a Sound-Nin)")
					if(usr.level>=450&&!usr.quest7)
						if(usr.FinishedS1){usr<<"You already finished this quest!";return}
						if(usr.rank == "Leaf-Nin Jounin {ANBU GRUNT}")
							if(!usr.FinishedS1&&usr.FinishedS2)
								usr << "<font color = red><font size = 2>S(1)-Rank Mission Obtained"
								usr.currentquest = "Kill a Sound-Nin"
								usr<<"Venture to the sound and kill a sound-nin. If you accomplish this I will make your rank ANBU Lieutenant."
								usr.quest7 = 1
							else
								usr<<"You dont Qualify for this Mission (Level 450 and ANBU GRUNT) or you Already accepted it."
						else
							usr<<"You dont Qualify for this Mission (Level 450 and ANBU GRUNT) or you Already accepted it."
						if(usr.rank == "Snow-Nin Jounin {ANBU GRUNT}")
							if(!usr.FinishedS1&&usr.FinishedS2)
								usr << "<font color = red><font size = 2>S(1)-Rank Mission Obtained"
								usr.currentquest = "Kill a Sound-Nin"
								usr<<"Venture to the sound and kill a sound-nin. If you accomplish this I will make your rank ANBU Lieutenant."
								usr.quest7 = 1
							else
								usr<<"You dont Qualify for this Mission (Level 450 and ANBU GRUNT) or you Already accepted it."
						else
							usr<<"You dont Qualify for this Mission (Level 450 and ANBU GRUNT) or you Already accepted it."
						if(usr.rank == "Sand-Nin Jounin {ANBU GRUNT}")
							if(!usr.FinishedS1&&usr.FinishedS2)
								usr << "<font color = red><font size = 2>S(1)-Rank Mission Obtained"
								usr.currentquest = "Kill a Sound-Nin"
								usr<<"Venture to the sound and kill a Sound-Nin. If you accomplish this I will make your rank ANBU Lieutenant."
								usr.quest7 = 1
							else
								usr<<"You dont Qualify for this Mission (Level 450 and ANBU GRUNT) or you Already accepted it."
						else
							usr<<"You dont Qualify for this Mission (Level 450 and ANBU GRUNT) or you Already accepted it."

						if(usr.rank == "Mist-Nin Jounin {ANBU GRUNT}")
							if(!usr.FinishedS1&&usr.FinishedS2)
								usr << "<font color = red><font size = 2>S(1)-Rank Mission Obtained"
								usr.currentquest = "Kill a Sound-Nin"
								usr<<"Venture to the sound and kill a Sound-Nin. If you accomplish this I will make your rank ANBU Lieutenant."
								usr.quest7 = 1
							else
								usr<<"You dont Qualify for this Mission (Level 450 and ANBU GRUNT) or you Already accepted it."

						if(usr.rank == "Star-Nin Jounin {ANBU GRUNT}")
							if(!usr.FinishedS1&&usr.FinishedS2)
								usr << "<font color = red><font size = 2>S(1)-Rank Mission Obtained"
								usr.currentquest = "Kill a Sound-Nin"
								usr<<"Venture to the sound and kill a Sound-Nin. If you accomplish this I will make your rank ANBU Lieutenant."
								usr.quest7 = 1
							else
								usr<<"You dont Qualify for this Mission (Level 450 and ANBU GRUNT) or you Already accepted it."
						else
							usr<<"You dont Qualify for this Mission (Level 450 and ANBU GRUNT) or you Already accepted it."


				if("S2 (Kill Gaara of the Sand)")
					if(usr.level>=350&&!usr.quest6)
						if(usr.FinishedS2){usr<<"You already finished this quest!";return}
						if(usr.rank == "Leaf-Nin Jounin")
							if(usr.FinishedS)
								usr << "<font color = red><font size = 2>S(21)-Rank Mission Obtained"
								usr.currentquest = "Kill Gaara"
								usr<<"Venture to the sand and kill Gaara. If you accomplish this I will make your rank ANBU Grunt."
								usr.quest6 = 1
							else
								usr<<"You dont Qualify for this Mission (Level 350 and Jounin) or you Already accepted it."
						else usr<<"You dont Qualify for this Mission (Level 350 and Jounin) or you Already accepted it."
						if(usr.rank == "Snow-Nin Jounin")
							if(usr.FinishedS)
								usr << "<font color = red><font size = 2>S(21)-Rank Mission Obtained"
								usr.currentquest = "Kill Gaara"
								usr<<"Venture to the sand and kill Gaara. If you accomplish this I will make your rank ANBU Grunt."
								usr.quest6 = 1
							else
								usr<<"You dont Qualify for this Mission (Level 350 and Jounin) or you Already accepted it."
						else usr<<"You dont Qualify for this Mission (Level 350 and Jounin) or you Already accepted it."

						if(usr.rank == "Sand-Nin Jounin")
							if(usr.FinishedS)
								usr << "<font color = red><font size = 2>S(2)-Rank Mission Obtained"
								usr.currentquest = "Kill Gaara"
								usr<<"Venture to the sand and kill Gaara. If you accomplish this I will make your rank ANBU Grunt."
								usr.quest6 = 1
							else
								usr<<"You dont Qualify for this Mission (Level 350 and Jounin) or you Already accepted it."
						else usr<<"You dont Qualify for this Mission (Level 350 and Jounin) or you Already accepted it."


						if(usr.rank == "Mist-Nin Jounin")
							if(usr.FinishedS)
								usr << "<font color = red><font size = 2>S(2)-Rank Mission Obtained"
								usr.currentquest = "Kill Gaara"
								usr<<"Venture to the sand and kill Gaara. If you accomplish this I will make your rank ANBU Grunt."
								usr.quest6 = 1
							else
								usr<<"You dont Qualify for this Mission (Level 350 and Jounin) or you Already accepted it."

						if(usr.rank == "Star-Nin Jounin")
							if(usr.FinishedS)
								usr << "<font color = red><font size = 2>S(2)-Rank Mission Obtained"
								usr.currentquest = "Kill Gaara"
								usr<<"Venture to the sand and kill Gaara. If you accomplish this I will make your rank ANBU Grunt."
								usr.quest6 = 1
							else
								usr<<"You dont Qualify for this Mission (Level 350 and Jounin) or you Already accepted it."
						else usr<<"You dont Qualify for this Mission (Level 350 and Jounin) or you Already accepted it."


				if("S3 (Kill Orochimaru)")
					if(usr.level>=200&&!usr.quest5)
						if(usr.FinishedS){usr<<"You already finished this quest!";return}
						if(usr.rank == "Leaf-Nin Chuunin")
							if(usr.FinishedA)
								usr << "<font color = red><font size = 2>S(3)-Rank Mission Obtained"
								usr.currentquest = "Kill Orochimaru"
								usr<<"Venture to the Hidden sound and kill Orochimaru. If you accomplish this I will make your rank Jounin."
								usr.quest5 = 1
							else
								usr<<"You dont Qualify for this Mission (Level 200 and ChuuNiN) or you Already accepted it."
						else usr<<"You dont Qualify for this Mission (Level 200 and ChuuNiN) or you Already accepted it."
						if(usr.rank == "Snow-Nin Chuunin")
							if(usr.FinishedA)
								usr << "<font color = red><font size = 2>S(3)-Rank Mission Obtained"
								usr.currentquest = "Kill Orochimaru"
								usr<<"Venture to the Hidden sound and kill Orochimaru. If you accomplish this I will make your rank Jounin."
								usr.quest5 = 1
							else
								usr<<"You dont Qualify for this Mission (Level 200 and ChuuNiN) or you Already accepted it."
						else usr<<"You dont Qualify for this Mission (Level 200 and ChuuNiN) or you Already accepted it."


						if(usr.rank == "Sand-Nin Chuunin")
							if(usr.FinishedA)
								usr << "<font color = red><font size = 2>S(3)-Rank Mission Obtained"
								usr.currentquest = "Kill Orochimaru"
								usr<<"Venture to the Hidden sound and kill Orochimaru. If you accomplish this I will make your rank Jounin."
								usr.quest5 = 1
							else
								usr<<"You dont Qualify for this Mission (Level 200 and ChuuNiN) or you Already accepted it."
						else usr<<"You dont Qualify for this Mission (Level 200 and ChuuNiN) or you Already accepted it."

						if(usr.rank == "Mist-Nin Chuunin")
							if(usr.FinishedA)
								usr << "<font color = red><font size = 2>S(3)-Rank Mission Obtained"
								usr.currentquest = "Kill Orochimaru"
								usr<<"Venture to the Hidden sound and kill Orochimaru. If you accomplish this I will make your rank Jounin."
								usr.quest5 = 1
							else
								usr<<"You dont Qualify for this Mission (Level 200 and ChuuNiN) or you Already accepted it."
						if(usr.rank == "Star-Nin Chuunin")
							if(usr.FinishedA)
								usr << "<font color = red><font size = 2>S(3)-Rank Mission Obtained"
								usr.currentquest = "Kill Orochimaru"
								usr<<"Venture to the Hidden sound and kill Orochimaru. If you accomplish this I will make your rank Jounin."
								usr.quest5 = 1
							else
								usr<<"You dont Qualify for this Mission (Level 200 and ChuuNiN) or you Already accepted it."
						else usr<<"You dont Qualify for this Mission (Level 200 and ChuuNiN) or you Already accepted it."

		if("A")
			if(src.level>=149&&!src.quest4)
				if(src.FinishedB)
					if(src.FinishedA)return
					if(src.rank == "Sand-Nin Chuunin")
						src << "<font color = red><font size = 2>A-Rank Mission Obtained"
						src.currentquest = "Kill Momochi,Zabuza"
						src<<"Venture to the Hidden Mist and kill Momochi,Zabuza."
						src.quest4 = 1
					else
						src<<"You dont Qualify for this Mission (Level 100 & Chuunin) or you Already accepted it."

					if(usr.rank == "Mist-Nin Chuunin")
						src << "<font color = red><font size = 2>A-Rank Mission Obtained"
						src.currentquest = "Kill Momochi,Zabuza"
						src<<"Venture to the Hidden Mist and kill Momochi,Zabuza."
						src.quest4 = 1
					else
						src<<"You dont Qualify for this Mission (Level 100 & Chuunin) or you Already accepted it."
					if(usr.rank == "Snow-Nin Chuunin")
						src << "<font color = red><font size = 2>A-Rank Mission Obtained"
						src.currentquest = "Kill Momochi,Zabuza"
						src<<"Venture to the Hidden Mist and kill Momochi,Zabuza."
						src.quest4 = 1
					else
						src<<"You dont Qualify for this Mission (Level 100 & Chuunin) or you Already accepted it."

					if(usr.rank == "Leaf-Nin Chuunin")
						src << "<font color = red><font size = 2>A-Rank Mission Obtained"
						src<<"Venture to the Hidden Mist and kill Momochi,Zabuza."
						src.currentquest = "Kill Momochi,Zabuza"
						src.quest4 = 1
					else
						src<<"You dont Qualify for this Mission (Level 100 & Chuunin) or you Already accepted it."
					if(usr.rank == "Star-Nin Chuunin")
						src << "<font color = red><font size = 2>A-Rank Mission Obtained"
						src<<"Venture to the Hidden Mist and kill Momochi,Zabuza."
						src.currentquest = "Kill Momochi,Zabuza"
						src.quest4 = 1
					else
						src<<"You dont Qualify for this Mission (Level 100 & Chuunin) or you Already accepted it."

				else
					src<<"You dont Qualify for this Mission (Level 100 & Chuunin) or you Already accepted it."
		if("Star")
			if(usr.rank == "Snow-Nin Genin"){usr<<"You dont Qualify for this Mission!";return}
			if(usr.rank == "Leaf-Nin Genin"){usr<<"You dont Qualify for this Mission!";return}
			if(usr.rank == "Mist-Nin Genin"){usr<<"You dont Qualify for this Mission!";return}
			if(usr.rank == "Sand-Nin Genin"){usr<<"You dont Qualify for this Mission!";return}
			switch(input("Which Star MISSION?","Missions",text) in list ("Star1 (Steal The Star)","Star2 (Protect the Star)"))
				if("Star1 (Steal The Star)")
					if(usr.level>=110&&!usr.questStar1)
						if(usr.FinishedStar2){usr<<"You already finished this quest!";return}
						if(usr.rank == "Leaf-Nin Chuunin")
							if(usr.FinishedStar2&&!usr.FinishedStar1)
								usr << "<font color = red><font size = 2>Star 1 Mission Obtained"
								usr.currentquest = "Steal The Star"
								usr<<"Steal the Star! If you accomplish this you Will Get the Legendary Star"
								usr.questStar1 = 1
							else
								usr<<"You dont Qualify for this Mission (Level 110 and Chuunin) or you Already accepted it."
						else
							usr<<"You dont Qualify for this Mission (Level 110 and Chuunin)or you Already accepted it."
					if(usr.level>=110&&!usr.questStar1)
						if(usr.FinishedStar2){usr<<"You already finished this quest!";return}
						if(usr.rank == "Snow-Nin Chuunin")
							if(usr.FinishedStar2&&!usr.FinishedStar1)
								usr << "<font color = red><font size = 2>Star 1 Mission Obtained"
								usr.currentquest = "Steal The Star"
								usr<<"Steal the Star! If you accomplish this you Will Get the Legendary Star"
								usr.questStar1 = 1
							else
								usr<<"You dont Qualify for this Mission (Level 110 and Chuunin) or you Already accepted it."
						else
							usr<<"You dont Qualify for this Mission (Level 110 and Chuunin)or you Already accepted it."
					if(usr.level>=110&&!usr.questStar1)
						if(usr.FinishedStar2){usr<<"You already finished this quest!";return}
						if(usr.rank == "Sand-Nin Chuunin")
							if(usr.FinishedStar2&&!usr.FinishedStar1)
								usr << "<font color = red><font size = 2>Star 1 Mission Obtained"
								usr.currentquest = "Steal The Star"
								usr<<"Steal the Star! If you accomplish this you Will Get the Legendary Star"
								usr.questStar1 = 1
							else
								usr<<"You dont Qualify for this Mission (Level 110 and Chuunin) or you Already accepted it."
						else
							usr<<"You dont Qualify for this Mission (Level 110 and Chuunin)or you Already accepted it."
					if(usr.level>=110&&!usr.questStar1)
						if(usr.FinishedStar2){usr<<"You already finished this quest!";return}
						if(usr.rank == "Mist-Nin Chuunin")
							if(usr.FinishedStar2&&!usr.FinishedStar1)
								usr << "<font color = red><font size = 2>Star 1 Mission Obtained"
								usr.currentquest = "Steal The Star"
								usr<<"Steal the Star! If you accomplish this you Will Get the Legendary Star"
								usr.questStar1 = 1
							else
								usr<<"You dont Qualify for this Mission (Level 110 and Chuunin) or you Already accepted it."
						else
							usr<<"You dont Qualify for this Mission (Level 110 and Chuunin)or you Already accepted it."
				if("Star2 (Protect the Star)")
					if(usr.level>=110&&!usr.questStar2)
						if(usr.FinishedStar2){usr<<"You already finished this quest!";return}
						if(usr.rank == "Leaf-Nin Chuunin")
							usr << "<font color = red><font size = 2>Star 2 Mission Obtained"
							usr.currentquest = "Protect The Star"
							usr<<"Protect the Star! Star Village Needs Some Help!"
							usr.questStar2 = 1
						else
							usr<<"You dont Qualify for this Mission (Level 110 and Chuunin) or you Already accepted it."
					else
						usr<<"You dont Qualify for this Mission (Level 110 and Chuunin) or you Already accepted it."
					if(usr.level>=110&&!usr.questStar2)
						if(usr.FinishedStar2){usr<<"You already finished this quest!";return}
						if(usr.rank == "Snow-Nin Chuunin")
							usr << "<font color = red><font size = 2>Star 2 Mission Obtained"
							usr.currentquest = "Protect The Star"
							usr<<"Protect the Star! Star Village Needs Some Help!"
							usr.questStar2 = 1
						else
							usr<<"You dont Qualify for this Mission (Level 110 and Chuunin) or you Already accepted it."
					else
						usr<<"You dont Qualify for this Mission (Level 110 and Chuunin) or you Already accepted it."
					if(usr.level>=110&&!usr.questStar2)
						if(usr.FinishedStar2){usr<<"You already finished this quest!";return}
						if(usr.rank == "Sand-Nin Chuunin")
							usr << "<font color = red><font size = 2>Star 2 Mission Obtained"
							usr.currentquest = "Protect The Star"
							usr<<"Protect the Star! Star Village Needs Some Help!"
							usr.questStar2 = 1
						else
							usr<<"You dont Qualify for this Mission (Level 110 and Chuunin) or you Already accepted it."
					else
						usr<<"You dont Qualify for this Mission (Level 110 and Chuunin) or you Already accepted it."
					if(usr.level>=110&&!usr.questStar2)
						if(usr.FinishedStar2){usr<<"You already finished this quest!";return}
						if(usr.rank == "Mist-Nin Chuunin")
							usr << "<font color = red><font size = 2>Star 2 Mission Obtained"
							usr.currentquest = "Protect The Star"
							usr<<"Protect the Star! Star Village Needs Some Help!"
							usr.questStar2 = 1
						else
							usr<<"You dont Qualify for this Mission (Level 110 and Chuunin) or you Already accepted it."
					else
						usr<<"You dont Qualify for this Mission (Level 110 and Chuunin) or you Already accepted it."
		if("B")
			if(src.level>=59&&!src.quest3)
				if(src.FinishedC)
					if(src.FinishedB)return
					src << "<font color = red><font size = 2>B-Rank Mission Obtained"
					src.currentquest = "Find Tazuna"
					src<<"Find Tazuna in the Mist and make sure he is alright from Haku and Momochi,Zabuza"
					src.quest3 = 1
				else
					src<<"You dont Qualify for this Mission (Level 60) or you Already accepted it."

		if("C")
			if(src.level>=44&&!src.quest2)
				if(src.FinishedD)
					if(src.FinishedC)return
					src << "<font color = red><font size = 2>C-Rank Mission Obtained"
					src.currentquest = "Scroll of Forbidden Seals"
					src<<"Goto the Mountains then Find and return the  Scroll of Forbidden Seals to me,you may read it and learn Kagebunshin When you do you pass this mission. Please note it is near the sound village, this is dangerous. Be careful!"
					src.quest2 = 1
			else
				src<<"You dont Qualify for this Mission. (Level 45) or you Already accepted it."
		if("D")
			if(usr.level>= 29&&!usr.quest1)
				if(usr.FinishedD)return
				usr << "<font color = red><font size = 2>D-Rank Mission Obtained"
				usr.currentquest = "Meow"
				usr<<"Find and return the cat that belongs to Mizuki. Give it to him"
				usr.quest1 = 1
			else
				usr<<"You dont Qualify for this Mission. (Level 30) or you Already accepted it."


mob/NPC/Jounin
	icon = 'icons/npcs/Iruka.dmi'
	icon_state = "sit"
	name="Jounin (NPC)"
	npc = 1
	verb/Talk()
		set src in oview(2)
		set category = "Commands"
		switch(alert("Take the Exam or Quest?","Choose","Exam","Quests","Nevermind"))
			if("Quests")
				if(usr.chuuninexam) usr.QUESTS()
			if("Exam")
				if(usr.chuuninexam)return
				if(!usr.firsttalk)
					usr.firsttalk = 1
					usr << "You need to pass this test to advance to the Genin Level."
					usr << "For your first test. You have to transform yourself into an exact duplicate of me using your Henge nojutsu technique."
					usr << "While transformed talk to me."
				if(usr.firsttalk)
					if(!usr.bunshin)
						usr <<"<font color = silver>You must transform yourself before you talk to me to pass. dont try to cheat."
					if(usr.bunshin)
						usr.chuuninexam=1
						usr.bunshin = 1
						usr.firsttalk = 1
						usr << "<font color = silver>Well done. You have advanced to  Genin Here is a backpack full of Ninja equipment. Also, your head protecter!"
						usr.gtest = 1
						usr.chuuninexam=1
						usr.contents += new /obj/inventory/Headband
						usr.kunais=4
						usr.Shurikens=2
						usr.needles=10
						if(usr.village=="Hidden Leaf")
							usr.rank = "Leaf-Nin Genin"
						if(usr.village=="Sand Village")
							usr.rank = "Sand-Nin Genin"
						if(usr.village=="Hidden Mist Village")
							usr.rank = "Mist-Nin Genin"
						if(usr.village=="Snow Village")
							usr.rank = "Snow-Nin Genin"




mob/NPC/Mizuki
	icon = 'icons/npcs/Mizuki.dmi'
	icon_state = ""
	name="Mizuki (NPC)"
	npc = 1
	verb/Talk()
		set src in oview(2)
		set category = "Commands"
		if(usr.FinishedD)
			usr<<"Mizuki: Greetings their [usr]. My cat ran away again, I'll just talk to the local jounins about it..."
			return
		if(!usr.gotcat)
			usr << "Mizuki Sighs"
			return
		if(!usr.FinishedD&&usr.gotcat)
			usr << "Mizuki: You got my Cat!"
			usr.FinishedD=1
			usr.totalquests +=1
			usr.currentquest="None"
			usr.quest1=0
			usr.gotcat=0
			usr.Yen+=2
			usr.atkstr+=1
			usr.speed+=1
			usr.exp+=5
			usr.maxchakra+=2
			usr.maxhealth+=2
			usr.Def+=2

mob/NPC/Tazuna
	icon = 'icons/turfs/turfs.dmi'
	icon_state = "tazuna"
	name="Tazuna (NPC)"
	npc = 1
	verb/Talk()
		set src in oview(2)
		set category = "Commands"
		if(!usr.quest3)
			usr << "Tazuna:....What....."
		if(usr.quest3)
			usr << "Tazuna: Thank God your here, yes im safe, thanks for checking"
			usr.totalquests +=1
			usr.FinishedB=1
			usr.currentquest="None"
			usr.quest3=0
			usr.Yen+=250
			usr.atkstr+=20
			usr.speed+=10
			usr.exp+=100
			usr.maxchakra+=20
			usr.maxhealth+=22
			usr.Def+=20

obj/NPC/RamenBowl
	icon = 'icons/items/ramen.dmi'
	icon_state = ""
	npc = 1
	verb/BuyRamen()
		set src in oview(2)
		set category = "Commands"
		set name="Eat Ramen"
		if(!usr.Weights)
			usr << "You eat the ramen and feel refreshed!"
			usr.health=usr.maxhealth
			usr.chakra=usr.maxchakra
			usr.stamina=usr.maxstam

mob/NPC/Banker
	icon='icons/npcs/Moegi.dmi'
	icon_state=""
	name="Banker (NPC)"
	npc = 1
	verb
		Access_Bank()
			set category = "Commands"
			set src in oview(1)
			if(usr.Cseal){usr<<"You must revert from the cursed-seal before using this!";return}
			if(usr.MangekyouUse){usr<<"You must revert from the mangekyou before using this!";return}
			if(usr.KyuubiUse){usr<<"You must revert before using this!";return}
			if(usr.ShukakuUse){return 0}
			if(usr.SharinganUse){usr<<"You must revert from Sharingan before using this!";return}
			if(usr.ByakuganUse){usr<<"You must revert from byakugan before using this!";return}
			if(usr.shimon){usr<<"Cannot in gates!";return 0}
			if(usr.kyomon){usr<<"Cannot in gates!";return 0}
			if(usr.tomon){usr<<"Cannot in gates!";return 0}
			if(usr.sheimon){usr<<"Cannot in gates!";return 0}
			if(usr.keimon){usr<<"Cannot in gates!";return 0}
			if(usr.shomon){usr<<"Cannot in gates!";return 0}
			if(usr.kumon){usr<<"Cannot in gates!";return 0}
			if(usr.kaimon){usr<<"Cannot in gates!";return 0}
			if(usr.seimon){usr<<"Cannot in gates!";return 0}
			else
				var/A = input("Welcome [usr]","Banker")in list("Deposit Yen","Withdraw Yen","Lend","Cancel")
				if(A == "Deposit Yen")
					var/D = input("How much Yen you want to deposit?","Deposit Yen") as num
					D = round(D)
					if(D > usr.Yen || isnull(D))
						usr << "You dont have that much to deposit."
					else if(D <= 0)
						usr << "Can't deposit less than 1."
						return
					else
						usr.BankedYen += D
						usr.Yen -= D
				if(A == "Withdraw Yen")
					alert("You have [usr.BankedYen] Yen in your account")
					var/W = input("How much Yen you want to Withdraw?","Withdraw Yen") as num
					W = round(W)
					if(W > usr.BankedYen || isnull(W))
						usr << "You dont have that much to withdraw."
					else if(W <= 0)
						usr << "Can't withdraw less than 1."
						return
					else
						usr.BankedYen -= W
						usr.Yen += W
				if(A == "Lend")
					usr<<"Choose a player to lend money to..."
					usr.verbs+= new /mob/Bank/verb/Lend
				if(A == "Cancel")
					usr << "Thank you. Come again!"
					return
		CheckBalance()
			set category = "Commands"
			set src in oview(1)
			usr << "You have [usr.BankedYen] in the bank."

mob/Bank/verb/Lend(mob/M as mob in world)
   set category = "Commands"
   if(M==usr) return
   if(!usr.Yen){usr<<"You have no yen to lend [M]!"; return}
   var/lending=input(usr,"How much YEN?","Lend") as num
   if(lending>usr.Yen){usr<<"You don't have that much Yen!";return}
   if(lending<=0){usr<<"Zero? You can't give zero Yen!";return}
   usr.Yen-=lending
   M.Yen+=lending
   usr<<"You lend [M] [lending] yen!"
   M<<"[usr] lended you [lending] yen!"
   usr.verbs-= new /mob/Bank/verb/Lend


mob
	NPC
		Asuma
			icon = 'turfs.dmi'
			icon_state = "store"
			npc = 1
			name="Store Clerk (NPC)"
			verb
				Buy()
					set src in oview(3)
					set category = "Commands"
					switch(input("Hello! What do you wish to buy?", "Shinobi Shop",text) in list ("Sandals","Stealth Robe","Medical Kit","Shades","10 Kunai's","30 Needles","3 WindMill Shurikens","Exploding Note","Exploding Kunai"))
						if("Sandals")
							if(usr.Yen <= 14)
								usr << "<b>You need 15 Yen!"
							if(usr.Yen >= 15)
								usr << "<b>You get Sandals!"
								usr.contents += new /obj/inventory/Sandals
								usr.Yen -= 15
						if("Shades")
							if(usr.Yen <= 14)
								usr << "<b>You need 15 Yen!"
							if(usr.Yen >= 15)
								usr << "<b>You get Shades"
								usr.contents += new /obj/inventory/Shades
								usr.Yen -= 15
						if("10 Kunai's")
							if(usr.Yen <= 34)
								usr << "<b>You need 35 Yen!"
							if(usr.Yen >= 35)
								usr << "<b>You get 10 Kunai!"
								usr.kunais+=10
								usr.Yen -= 35
						if("30 Needles")
							if(usr.Yen <= 54)
								usr << "<b>You need 55 Yen!"
							if(usr.Yen >= 55)
								usr << "<b>You get 30 Needles!"
								usr.needles+=30
								usr.Yen -= 55
						if("3 WindMill Shurikens")
							if(usr.Yen <= 149)
								usr << "<b>You need 150 Yen!"
							if(usr.Yen >= 150)
								usr << "<b>You get 3 WindMill Shurikens!"
								usr.Shurikens+=3
								usr.Yen -= 150
						if("Medical Kit")
							if(usr.Yen <= 49)
								usr << "<b>You need 50 Yen!"
							if(usr.Yen >= 50)
								usr << "<b>You get a Medical Kit"
								usr.contents += new /obj/inventory/Medkit
								usr.Yen -= 50
						if("Stealth Robe")
							if(usr.Yen <= 49)
								usr << "<b>You need 50 Yen!"
							if(usr.Yen >= 50)
								usr << "<b>You get a Stealth Robe"
								usr.contents += new /obj/inventory/robe
								usr.Yen -= 50
						if("Exploding Note")
							if(!usr.BUYTRAPS) usr<<"Traps are too advanced for you!"
							if(usr.BUYTRAPS)
								if(usr.Yen <= 9)
									usr << "<b>You need 10 Yen!"
								if(usr.Yen >= 10)
									usr << "<b>You get 5 Exploding Notes"
									usr.contents += new /obj/inventory/Note
									usr.Yen -= 10
									usr.notes+=5
						if("Exploding Kunai")
							if(usr.Yen <= 49)
								usr << "<b>You need 50 Yen!"
							if(usr.Yen >= 50)
								usr << "<b>You get an Exploding Kunai"
								usr.ekunais++
								usr.Yen -= 50



mob
	NPC
		Rogue
			icon = 'enemies.dmi'
			icon_state = "ninja"
			npc = 1
			name="Rogue Seller (NPC)"
			verb
				Buy()
					set src in oview(3)
					set category = "Commands"
					switch(input("Hey you! I have some rare merchandise...", "Shinobi Rare Items Shop",text) in list ("Custom Gloves","Haku Clothing","Kakashi Headband","Intelligence Scroll","Training Weights","Big Hat","Naruto Outfit","Custom Shirt","Custom Pants","Wearable Shuriken","Demon Brother's Clothes","Gas Mask",""))
						if("Training Weights")
							if(usr.Yen <= 1499)
								usr << "<b>You need 1500 Yen!"
							if(usr.Yen >= 1500)
								usr << "<b>You get Training Weights!"
								usr.contents += new /obj/inventory/Weights
								usr.Yen -= 1500
						if("Big Hat")
							if(usr.Yen <= 149)
								usr << "<b>You need 150 Yen!"
							if(usr.Yen >= 150)
								usr << "<b>You get a Big Hat!"
								usr.contents += new /obj/inventory/BigHat
								usr.Yen -= 150
						if("Naruto Outfit")
							if(usr.Yen <= 64)
								usr << "<b>You need 65 Yen!"
							if(usr.Yen >= 65)
								usr << "<b>You get a Naruto Outfit!"
								usr.contents += new /obj/inventory/narutooutfit
								usr.Yen -= 65
						if("Custom Shirt")
							if(usr.Yen <= 164)
								usr << "<b>You need 165 Yen!"
							if(usr.Yen >= 165)
								usr << "<b>You get a custom shirt!"
								usr.contents += new /obj/inventory/Shirt
								usr.Yen -= 165
						if("Custom Pants")
							if(usr.Yen <= 164)
								usr << "<b>You need 165 Yen!"
							if(usr.Yen >= 165)
								usr << "<b>You get a custom pants!"
								usr.contents += new /obj/inventory/Pants
								usr.Yen -= 165
						if("Wearable Shuriken")
							if(usr.Yen <= 164)
								usr << "<b>You need 165 Yen!"
							if(usr.Yen >= 165)
								usr << "<b>You get a wearable Shuriken!"
								usr.contents += new /obj/inventory/Shuriken
								usr.Yen -= 165
						if("Intelligence Scroll")
							if(usr.Yen <= 564)
								usr << "<b>You need 565 Yen!"
							if(usr.Yen >= 565)
								usr << "<b>You get a new scroll!"
								usr.contents += new /obj/ScrollLearning
								usr.Yen -= 565
						if("Kakashi Headband")
							if(usr.Yen <= 564)
								usr << "<b>You need 565 Yen!"
							if(usr.Yen >= 565)
								usr << "<b>You get a new headband!"
								usr.contents += new /obj/inventory/KH
								usr.Yen -= 565
						if("Haku Clothing")
							if(usr.Yen <= 1499)
								usr << "<b>You need 1500 Yen!"
							if(usr.Yen >= 1500)
								usr << "<b>You get a haku clothing!"
								usr.Yen -= 1500
								usr.contents += new /obj/inventory/HakuCloth
								usr.contents += new /obj/inventory/HakuMask
						if("Custom Gloves")
							if(usr.Yen <= 149)
								usr << "<b>You need 1500 Yen!"
							if(usr.Yen >= 150)
								usr << "<b>You get a custom gloves!"
								usr.Yen -= 150
								usr.contents += new /obj/inventory/Gloves
						if("Demon Brother's Clothes")
							if(usr.Yen <= 2499)
								usr << "<b>You need 2500 Yen!"
							if(usr.Yen >= 2500)
								usr << "<b>You get the demon brother's clothes!"
								usr.Yen -= 2500
								usr.contents += new /obj/inventory/Demoncloak
								usr.contents += new /obj/inventory/Demonheadband
						if("Gas Mask")
							if(usr.Yen <= 7799)
								usr << "<b>You need 7800 Yen!"
							if(usr.Yen >= 7800)
								usr << "<b>You get a Gas Mask"
								usr.contents += new /obj/inventory/GasMask
								usr.Yen -= 7800


mob
	NPC
		Sasori
			icon = 'icons/npcs/sasori.dmi'
			npc = 1
			name="Akasuna Sasori (NPC)"
			verb
				Buy()
					set src in oview(3)
					set category = "Commands"
					switch(input("Hey you! I have this puppet I made...", "Puppets",text) in list ("Buy","No"))
						if("Buy")
							if(usr.Yen <= 49999)
								usr << "<b>You need 50000 Yen!"
							if(usr.Yen >= 50000)
								usr << "<b>You get a Puppet!"
								usr.contents += new /obj/inventory/Puppet
								usr.Yen -= 50000

mob
	NPC
		BetTaker

			name = "Bet Taker (NPC)"
			icon = 'Bet taker.dmi'
			density = 1

			level = 1
			New()
			src.Names()

			verb/Bet()
				set src in oview(6)
				set category = "Commands"

				if(src.Betted == 1)
					src << "You can only bet on one person."
					return
				else

					if(src.icon == 'Bet taker.dmi')
						if(src.Betted == 0)
							src << "Bet Taker (NPC): Hey [usr.name] are you sure you feel like betting today?"
							var/betq = input("Do you want to bet today?","Bet?") in list ("Yes","No")
							switch(betq)

								if("No")
									usr << "Bet Taker (NPC): Ok see you again!"
									return

								if("Yes")
									usr << "How much do you want to bet?"
									var/Betwho = input("Who do you want to bet on?","Bet Yen") as mob in world

									src.BetList.Add(Betwho)

									BetYen = input("How much Yen do you want to bet on [Betwho]?","Bet Yen") as num

									if(BetYen <= 0)
										src << "You can't bet 0 Yen!"
										return
									else
										if(BetYen >= 1)
											src << "You bet [BetYen] Yen on [Betwho]."
											src.Yen -= BetYen
											src.Betted = 1
											return
mob
	NPC
		Boatcaptian
			icon = 'Bet taker.dmi'
			npc = 1
			name="Boat Captian(NPC)"