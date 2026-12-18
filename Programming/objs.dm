obj
	wood2
		icon = 'turfs.dmi'
		icon_state = "wood2"
		density = 1

obj
	wood
		icon = 'turfs.dmi'
		icon_state = "wood"
		density = 1

turf/Entered(O)
	for(var/obj/note/Obj in src.contents)
		Obj.Trigger(O)
	..()

obj/note
	icon = 'turfs.dmi'
	icon_state = "note"
	proc/Trigger(mob/m)
		if(istype(m,/obj/projc/Kunai)) del m
		else if(istype(m,/obj/projc/Shuriken)) del m
		else if(istype(m,/obj/projc/Needle)) del m
		else if(istype(m,/obj/Housenka)) del m
		else
			if(m.health>=1&&m.client)
				m << "BOOM!"
				view(4)<<"[m] stepped on an exploding note!"
				overlays += image('turfs.dmi',"explosion")
				sleep(15)
				overlays -= image('turfs.dmi',"explosion")
				m.health-=m.health/2
				m.deathcheck(src)
			del src


obj
	ScrollLearning
		icon = 'icons/items/quest/scroll.dmi'
		icon_state="learn"
		name = "Intelligence Scroll"
		density = 1
		var/hit=0
		Click()
			if(src.hit){usr<<"You are already reading it! (Wait 30 seconds)";return 0}
			if(usr.level>=200)
				switch(alert("Do you really want to read from the scroll?","[src]:","Yes","No"))
					if("Yes")
						random = rand(1,50)
						if(random == 9)
							usr<<"You gain 10 exp!"
							usr.exp+=10
							del(src)
						if(random == 5)
							usr<<"You gain 20 exp!"
							usr.exp+=20
							del(src)
						else
							usr.exp+=30
							usr.move=1
							usr<<"You gain 30 exp!"
							src.hit=1
							sleep(300)
							usr.move=0
							src.hit=0
			else
				usr<<"Must be over level 200!"



obj
	Scroll
		icon = 'icons/items/quest/scroll.dmi'
		name = "Forbidden Scroll of Seals"
		density = 1
		verb
			Get()
				set src in oview(1)
				set category = null
				if(usr.FinishedC)return
				Move(usr)
				usr << "You picked up the [src.name]"
			readit()
				set name = "Read the Forbidden Scroll of Seals"
				if(usr.FinishedC)del(src)
				if(!usr.quest2)del(src)
				switch(alert("Do you really want to read from the scroll?","[src]:","Yes","No"))
					if("Yes")
						usr << "You begin to practice Kage bunshin no Jutsu"
						random = rand(1,10)
						if(random == 10)
							if(usr.quest2&&!src.FinishedC)
								usr.currentquest = "None"
								usr.FinishedC=1
								usr << "You have learned to use Kage bunshin no jutsu and passed the quest!"
								usr.verbs+=new/mob/Jutsu/verb/KageBunshin_Nojutsu()
								usr.techniques.Add(new/mob/Jutsu/verb/KageBunshin_Nojutsu())
								usr.hasbunshin=1
								usr.level+=5
								usr.exp+=500
								usr.totalquests +=1
								usr.quest2=0
								usr<<"You have passed this mission!"
								src.loc=locate(482,337,1)
						else
							usr << "You have failed to learn Kage bunshin no jutsu"



obj
	GamaScroll
		icon = 'icons/items/quest/scroll.dmi'
		icon_state="gama"
		name = "Forbidden Summons"
		density = 1
		verb
			Get()
				set src in oview(1)
				set category = null
				if(usr.learnedgama)return
				Move(usr)
				usr << "You picked up the [src.name]"
			readit()
				set name = "Read the Scroll"
				switch(alert("Do you really want to read from the scroll?","[src]:","Yes","No"))
					if("Yes")
						usr << "You begin to practice..."
						if(!usr.learnedgama)
							if(prob(10))
								usr << "You have learned to summon Gamabunta!"
								usr.summongama=1
								usr.learnedgama=1
								del(src)
						else
							usr << "You have failed to learn the ways of Gamabunta..."
							del(src)
					else del(src)
