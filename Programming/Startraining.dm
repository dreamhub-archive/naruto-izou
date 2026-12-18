mob/var/startr
mob/var/stare
mob/var/starboost
mob/var/starbend

obj/TrainingStar
	icon = 'icons/items/Star.dmi'
	icon_state="emp"
	density=0

	verb
		Star_Training()
			set src in oview(2)
			set name = "Meditate"
			set category = "Star Training"
			set src in oview(4)
			set category = null
			if(!usr.startr)
				usr.startraning()
				usr.startr=1
			else
				if(usr.startr)
					usr << "You are already star training!"

	verb
		Stop_Star_Training()
			set src in oview(2)
			set name = "Stop"
			set category = "Star Training"
			set src in oview(4)
			set category = null
			if(usr.startr)
				usr.startraning()
				usr.startr=0
			else
				if(!usr.startr)
					usr << "You are not doing Star Training!"


mob
	proc
		startraning()

			if(prob(5))
				usr.health=0
				usr.SpawnV()
				sleep(10)
				usr.health=usr.maxhealth
				usr.startr=0
				return
			else
				usr.stare+=1
				switch(usr.stare)
					if(100)
						usr.verbs += new /mob/Jutsu/verb/Chakra_Bind
						usr.stare=0
					if(250)
						usr.verbs += new /mob/Jutsu/verb/Star_Spy
						usr.stare=0
					if(450)
						usr.verbs += new /mob/Jutsu/verb/Neck_Choke
						usr.stare=0
					if(550)
						usr.verbs += new /mob/Jutsu/verb/Star_Heal
						usr.stare=0
					if(750)
						usr.verbs += new /mob/Jutsu/verb/Kujaku_Myouhou
						usr.stare=0
					if(850)
						usr.verbs += new /mob/Jutsu/verb/Agony
						usr.stare=0

				spawn(50) usr.startraning()

obj/Star2
	name = "Star"
	icon = 'Star.dmi'
	density = 1
	Click()
		if(src in usr:contents)
			if(!usr.starboost)
				if(usr.health >= 11)
					usr << "You feel the star making you stronger, but you feel that you are going die if this keeps up."
					usr.BackUpDef = usr.Def
					usr.BackUpStr = usr.atkstr
					usr.BackUpSpeed = usr.speed
					sleep(10)
					usr.chakra*=10
					usr.stamina*=10
					usr.speed*=3
					usr.atkstr*=3
					usr.Def*=3
					usr.starbend=0
					usr.starboost=1
					usr.Starboostk()
					sleep(500)
					if(usr.starboost)
						usr.health=10
						usr.starboost=0
						usr.chakra=0
						usr.stamina=0
						usr.speed = usr.BackUpSpeed
						usr.Def = usr.BackUpDef
						usr.atkstr = usr.BackUpStr
						sleep(10)
						usr.BackUpStr=0
						usr.BackUpDef=0
						usr.BackUpSpeed=0
						usr.starbend=1
						usr << "You can't handle the effects of the star anymore."
					else
						if(!usr.starboost)
							return
				else
					if(usr.health <= 10)
						usr << "You cant handle the star in your current state."
			else
				if(usr.starboost)
					usr << "The star is already activated."

mob
	proc
		Starboostk()
			for()
				if(usr.starbend)
					return
				else
					if(!usr.starbend)
						usr.health -= 50
						if(usr.health <= 10)
							usr << "You cant handle the star anymore."
							usr.health=10
							usr.starboost=0
							usr.chakra=0
							usr.stamina=0
							usr.starbend=1
							usr.speed = usr.BackUpSpeed
							usr.Def = usr.BackUpDef
							usr.atkstr = usr.BackUpStr
							sleep(10)
							usr.BackUpStr=0
							usr.BackUpDef=0
							usr.BackUpSpeed=0
							return
						else
							spawn(500) usr.Starboostk()










