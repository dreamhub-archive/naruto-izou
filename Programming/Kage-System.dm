var/village1
var/village2
var/iswar=0
var/snowhokage

mob/Admin
	verb
		GiveKage(mob/M as mob in world)
			set category="Admin"
			set name="Give Kage"
			if (!M.client) return
			M.tempname=M.name
			if(M.village=="Hidden Leaf")
				if(leafhokage)return
				M.oldrank=M.rank
				M.rank = "Hokage"
				M.contents += new /obj/inventory/Hokage
				leafhokage=1
				M.oldvillage=M.village
				M.FinishKage()
			if(M.village=="Sand Village")
				if(sandhokage)return
				M.oldrank=M.rank
				M.rank = "KazeKage"
				M.contents += new /obj/inventory/Kazekage
				sandhokage=1
				M.oldvillage=M.village
				M.FinishKage()
			if(M.village=="Hidden Mist Village")
				if(misthokage)return
				M.oldrank=M.rank
				M.rank = "Mizukage"
				M.contents += new /obj/inventory/Mizukage
				misthokage=1
				M.oldvillage=M.village
				M.FinishKage()
			if(M.village=="Snow Village")
				if(snowhokage)return
				M.oldrank=M.rank
				M.rank = "Snow-NiN Feudal Lord"
				snowhokage=1
				M.oldvillage=M.village
				M.FinishKage()
			if(M.village=="Sound Village")
				if(soundhokage)return
				M.oldrank=M.rank
				M.rank = "Otokage"
				soundhokage=1
				M.oldvillage=M.village
				M.FinishKage()
			if(M.village=="Hidden Star")
				if(starhokage)return
				M.oldrank=M.rank
				M.rank = "Hoshikage"
				starhokage=1
				M.oldvillage=M.village
				M.FinishKage()
			if(M.village=="Hidden Village Of Waterfall")
				M.oldrank=M.rank
				M.rank = "TakiKage"
				M.oldvillage=M.village
				M.FinishKage()

mob/proc/FinishKage()
	world<<"<small><font color=red>[src] is now [src.rank] of [src.village]!</font></small>"
	src.name="[src.tempname] ([src.rank])"
	src.iskage=1
	src.verbs += typesof(/mob/Kage/verb)

mob/Kage
	verb
		KageChat(msg as text)
			set category="Kage"
			set name="Announce to Village"
			if(!msg) return
			msg = "[html_encode(msg)]"
			msg = "[copytext(msg,5,000)]"
			if(world_muted){usr << "The world is muted.";return}
			if(usr.iskage)
				for(var/mob/M in world)
					if(M.login)
						if(M.village==usr.village)
							M<<"<small><b><font color=white>[usr] ([usr.village]) has announced: [msg] </b></font></small>"

mob/Kage
	verb
		KageWar()
			set category="Kage"
			set name="Declare War"
			if(!usr.iskage)return
			switch(input("Declare war on what village?","WAR!",text) in list ("Konoha","Mist","Sand","Snow","Sound","Star","Hidden Village Of Waterfall"))
				if("Konoha")
					if(src.village=="Hidden Leaf")return
					world<<"<small><font color=red>[src.village] has declared war on Konoha!</font></small>"
					village1=src.village
					village2="Hidden Leaf"
					iswar=1
				if("Sand")
					if(src.village=="Sand Village")return
					world<<"<small><font color=red>[src.village] has declared war on Sand village!</font></small>"
					village1=src.village
					village2="Sand Village"
					iswar=1
				if("Mist")
					if(src.village=="Hidden Mist Village")return
					world<<"<small><font color=red>[src.village] has declared war on Mist village!</font></small>"
					village1=src.village
					village2="Hidden Mist Village"
					iswar=1
				if("Snow")
					if(src.village=="Snow Village")return
					world<<"<small><font color=red>[src.village] has declared war on Snow village!</font></small>"
					village1=src.village
					village2="Snow Village"
					iswar=1
				if("Sound")
					if(src.village=="Sound Village")return
					world<<"<small><font color=red>[src.village] has declared war on Sound village!</font></small>"
					village1=src.village
					village2="Sound Village"
					iswar=1
				if("Star")
					if(src.village=="Hidden Star")return
					world<<"<small><font color=red>[src.village] has declared war on Star village!</font></small>"
					village1=src.village
					village2="Hidden Star"
					iswar=1
				if("Hidden Village Of Waterfall")
					if(src.village=="Hidden Star")return
					world<<"<small><font color=red>[src.village] has declared war on Waterfall village!</font></small>"
					village1=src.village
					village2="Hidden Village Of Waterfall"
					iswar=1





mob/Kage
	verb
		Kagekick(mob/M in world)
			set category="Kage"
			set name="Exile-Nin"
			if(!usr.iskage)return
			if(usr.village==M.village)
				switch(alert("Exile [M]?","Exile!.","Yes","No"))
					if("Yes")
						M.oldvillage=M.village
						M.oldrank=M.rank
						sleep(10)
						M.village="Missing-Nin"
						M.rank="Missing-Nin"
						M<<"You have been kicked out of the village by the order of your kage!"
						M.SpawnV()
mob/Kage
	verb
		KageINV(mob/M in world)
			set category="Kage"
			set name="Restore-Nin"
			if(!usr.iskage)return
			if(usr.village==M.oldvillage)
				switch(alert("Restore [M]?","Un Exile!.","Yes","No"))
					if("Yes")
						if(M.oldvillage==usr.village)
							M.village=M.oldvillage
							M.rank=M.oldrank
							M<<"You have been brought back to the village by the order of your kage!"
							M.SpawnV()
			else
				usr<<"You cannot!"
mob/Kage
	verb
		KageWar2()
			set category="Kage"
			set name="UnDeclare War"
			if(!usr.iskage)return
			if(iswar)
				switch(alert("UnDeclare war on what village?","WAR!.","Yes","No"))
					if("Yes")
						if(src.village==village1)
							world<<"<small><font color=red>[src.village] has un-declared war on [village2]!</font></small>"
							iswar=0
							village1=0
							village2=0
						if(src.village==village2)
							world<<"<small><font color=red>[src.village] has un-declared war on [village1]!</font></small>"
							iswar=0
							village1=0
							village2=0

mob/Kage
	verb
		KageWar3()
			set category="Kage"
			set name="Surrender (War)"
			if(!usr.iskage)return
			if(iswar)
				switch(alert("Surrender?","WAR!.","Yes","No"))
					if("Yes")
						world<<"<small><font color=red>[src.village] has surrendered in the war!</font></small>"
						if(src.village==village1){world<<"<small><font color=red>[village2] has won the war!</font></small>"}
						if(src.village==village2){world<<"<small><font color=red>[village1] has won the war!</font></small>"}
						iswar=0
						village1=0
						village2=0
	verb
		TakeKage()
			set category="Kage"
			set name="Resign Kage"
			if(!usr.iskage)return
			for(var/obj/inventory/Hokage/H in src.contents)del(H)
			for(var/obj/inventory/Kazekage/H2 in src.contents)del(H2)
			for(var/obj/inventory/Mizukage/H3 in src.contents)del(H3)
			if(src.village=="Hidden Leaf")
				src.rank=src.oldrank
				leafhokage=0
				world<<"<small><font color=red>[src] has resigned their kage status!</font></small>"
				src.name="[src.tempname]"
				src.verbs -= /mob/Kage/verb/TakeKage
				src.verbs -= /mob/Kage/verb/KageWar2
				src.verbs -= /mob/Kage/verb/KageWar
				src.verbs -= /mob/Kage/verb/KageWar3
				src.verbs -= /mob/Kage/verb/KageChat
				src.verbs -= /mob/Kage/verb/Kagekick
				src.verbs -= /mob/Kage/verb/KageINV
				src.rank=src.oldrank
				src.iskage=0
			if(src.village=="Sand Village")
				src.rank=src.oldrank
				src.contents -= new /obj/inventory/Kazekage
				sandhokage=0
				world<<"<small><font color=red>[src] has resigned their kage status!</font></small>"
				src.name="[src.tempname]"
				src.verbs -= /mob/Kage/verb/TakeKage
				src.verbs -= /mob/Kage/verb/KageINV
				src.verbs -= /mob/Kage/verb/KageWar2
				src.verbs -= /mob/Kage/verb/KageWar
				src.verbs -= /mob/Kage/verb/KageWar3
				src.verbs -= /mob/Kage/verb/KageChat
				src.verbs -= /mob/Kage/verb/Kagekick
				src.rank=src.oldrank
				src.iskage=0
			if(src.village=="Hidden Mist Village")
				src.rank=src.oldrank
				src.contents -= new /obj/inventory/Mizukage
				misthokage=0
				world<<"<small><font color=red>[src] has resigned their kage status!</font></small>"
				src.name="[src.tempname]"
				src.rank=src.oldrank
				src.verbs -= /mob/Kage/verb/TakeKage
				src.verbs -= /mob/Kage/verb/KageWar2
				src.verbs -= /mob/Kage/verb/KageINV
				src.verbs -= /mob/Kage/verb/KageWar
				src.verbs -= /mob/Kage/verb/KageWar3
				src.verbs -= /mob/Kage/verb/KageChat
				src.verbs -= /mob/Kage/verb/Kagekick
				src.iskage=0
			if(src.village=="Snow Village")
				src.rank=src.oldrank
				snowhokage=0
				world<<"<small><font color=red>[src] has resigned their feudal lord status!</font></small>"
				src.name="[src.tempname]"
				src.rank=src.oldrank
				src.verbs -= /mob/Kage/verb/TakeKage
				src.verbs -= /mob/Kage/verb/KageWar2
				src.verbs -= /mob/Kage/verb/KageINV
				src.verbs -= /mob/Kage/verb/KageWar
				src.verbs -= /mob/Kage/verb/KageWar3
				src.verbs -= /mob/Kage/verb/KageChat
				src.verbs -= /mob/Kage/verb/Kagekick
				src.iskage=0
			if(src.village=="Sound Village")
				src.rank=src.oldrank
				soundhokage=0
				world<<"<small><font color=red>[src] has resigned their kage status!</font></small>"
				src.name="[src.tempname]"
				src.rank=src.oldrank
				src.verbs -= /mob/Kage/verb/TakeKage
				src.verbs -= /mob/Kage/verb/KageWar2
				src.verbs -= /mob/Kage/verb/KageINV
				src.verbs -= /mob/Kage/verb/KageWar
				src.verbs -= /mob/Kage/verb/KageWar3
				src.verbs -= /mob/Kage/verb/KageChat
				src.verbs -= /mob/Kage/verb/Kagekick
				src.iskage=0
			if(src.village=="Hidden Star")
				src.rank=src.oldrank
				starhokage=0
				world<<"<small><font color=red>[src] has resigned their kage status!</font></small>"
				src.name="[src.tempname]"
				src.rank=src.oldrank
				src.verbs -= /mob/Kage/verb/TakeKage
				src.verbs -= /mob/Kage/verb/KageWar2
				src.verbs -= /mob/Kage/verb/KageINV
				src.verbs -= /mob/Kage/verb/KageWar
				src.verbs -= /mob/Kage/verb/KageWar3
				src.verbs -= /mob/Kage/verb/KageChat
				src.verbs -= /mob/Kage/verb/Kagekick
				src.iskage=0
			if(src.village=="Hidden Village Of Waterfall")
				src.rank=src.oldrank
				starhokage=0
				world<<"<small><font color=red>[src] has resigned their kage status!</font></small>"
				src.name="[src.tempname]"
				src.rank=src.oldrank
				src.verbs -= /mob/Kage/verb/TakeKage
				src.verbs -= /mob/Kage/verb/KageWar2
				src.verbs -= /mob/Kage/verb/KageINV
				src.verbs -= /mob/Kage/verb/KageWar
				src.verbs -= /mob/Kage/verb/KageWar3
				src.verbs -= /mob/Kage/verb/KageChat
				src.verbs -= /mob/Kage/verb/Kagekick
				src.iskage=0






/obj/inventory
	Hokage
		name = "Hokage Clothing"
		icon = 'icons/player/Hokagehat.dmi'
		var/worn = 0
		Click()
			if(src.worn)
				src.worn = 0
				usr.overlays -= 'icons/player/hokagecloak.dmi'
				usr.overlays -= 'icons/player/Hokagehat.dmi'
				usr << "You remove the [src.name]."
			else
				src.worn = 1
				usr.overlays += 'icons/player/hokagecloak.dmi'
				usr.overlays += 'icons/player/Hokagehat.dmi'
				usr << "You wear the [src.name]."


/obj/inventory
	Kazekage
		name = "Kazekage Clothing"
		icon = 'icons/player/kazekagehat.dmi'
		var/worn = 0
		Click()
			if(src.worn)
				src.worn = 0
				usr.overlays -= 'icons/player/kazekagecloak.dmi'
				usr.overlays -= 'icons/player/kazekagehat.dmi'
				usr << "You remove the [src.name]."
			else
				src.worn = 1
				usr.overlays += 'icons/player/kazekagecloak.dmi'
				usr.overlays += 'icons/player/kazekagehat.dmi'
				usr << "You wear the [src.name]."

/obj/inventory
	Mizukage
		name = "Mizukage Clothing"
		icon = 'icons/player/Mizukagehat.dmi'
		var/worn = 0
		Click()
			if(src.worn)
				src.worn = 0
				usr.overlays -= 'icons/player/mizukagecloak.dmi'
				usr.overlays -= 'icons/player/Mizukagehat.dmi'
				usr << "You remove the [src.name]."
			else
				src.worn = 1
				usr.overlays += 'icons/player/mizukagecloak.dmi'
				usr.overlays += 'icons/player/Mizukagehat.dmi'
				usr << "You wear the [src.name]."
