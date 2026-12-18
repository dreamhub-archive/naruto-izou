
mob
	NPC
		Doctor
			icon = 'icons/enemies/enemies.dmi'
			icon_state="doctor"
			name="Medical Ninja (NPC)"
			npc=1
			verb/Talk()
				set src in oview(1)
				set category = "Commands"
				if(usr.Clan=="Uchiha")return 0
				if(usr.Clan=="Hyuuga")return 0
				switch(input("Would you like to buy a sharingan eye ball","??",text) in list ("Yes","No..."))
					if("Yes")
						if(usr.Yen <= 499999&&usr.rank=="Hidden Leaf Sannin")
							usr << "<b>You need 500,000 Yen and must be a Leaf-Nin Sannin!"
						if(usr.Yen >= 500000&&usr.rank=="Hidden Leaf Sannin")
							if(!usr.LearnedShari)
								usr << "<b>The medical ninja slices your eye out with a kunai and implants a uchiha eye in your eye socket!"
								usr.Yen -= 500000
								if(prob(90))
									usr<<"Your body rejects the eye and it falls out."
									usr<<"The medical ninja replaces your old eyeball back and says no refunds."
								else
									usr.verbs+= new /mob/Jutsu/verb/sharinganhalf
									usr.techniques.Add(new /mob/Jutsu/verb/sharinganhalf)
									usr<<"Your body adapts to the one sharingan eye that the med-nin gave you!!"
									usr.LearnedShari=1

mob/Jutsu/verb
	sharinganhalf(mob/M in oview(6))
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
				sleep(100)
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
					usr<<"Chakra depleted"
			else
				usr<<"You already are in sharingan form!"