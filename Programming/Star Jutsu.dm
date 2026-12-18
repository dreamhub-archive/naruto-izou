mob/Jutsu/verb/
	Kujaku_Myouhou()

		set category="Ninjutsu"
		set name="Kujaku Myouhou"
		if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
		if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
		if(usr.rest){usr<<"Not while resting!";return}
		if(usr.dead){usr<<"Not while in the hospital!";return}
		if(!usr.sexy)
			if(usr.chakra>=1000)
				usr.chakra-=1000
				usr.move=1
				usr.INSUNA=1
				usr.sexy=1
				usr.overlays+='Star Village Jutsu 1(1).dmi'
				view(3)<<"[usr.name]: Kujaku Myouhou!"
				sleep(100)
				usr.overlays-='Star Village Jutsu 1(1).dmi'
				usr.move=0
				usr.INSUNA=0
				usr.sexy=0
			else
				if(usr.chakra<=999)
					usr << "You need atleast 1000 chakra to use this technique."

	Chakra_Bind(mob/M in oview(6))

		set category="Ninjutsu"
		set name="Chakra Bind"
		if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
		if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
		if(usr.rest){usr<<"Not while resting!";return}
		if(usr.dead){usr<<"Not while in the hospital!";return}
		if(usr.chakra>=500)
			usr.chakra-=500
			M.move=1
			M.INKAGE=1
			M.overlays+='Star Village Jutsu 0(1).dmi'
			view(3)<<"[usr.name]:Chakra Bind!"
			sleep(100)
			M.move=0
			M.INKAGE=0
			M.overlays-='Star Village Jutsu 0(1).dmi'
		else
			if(usr.chakra<=499)
				usr << "You need atleast 500 chakra to use this technique."

	Star_Spy(mob/M in oview(50))

		set category="Ninjustu"
		set name="Star Spy"
		if(usr.rest){usr<<"Not while resting!";return}
		if(usr.dead){usr<<"Not while in the hospital!";return}
		if(usr.chakra>=75)
			usr.chakra-=75
			usr.client.eye = M
			usr.overlays+='Star Village Jutsu 2(1).dmi'
			sleep(70)
			usr.overlays-='Star Village Jutsu 4(1).dmi'
			usr.client.eye = usr
			usr.sight &= ~BLIND
		else
			if(usr.chakra<=74)
				return

	Star_Heal(mob/M in oview(6))

		set category="Ninjutsu"
		set name="Star Heal"
		if(usr.rest){usr<<"Not while resting!";return}
		if(usr.dead){usr<<"Not while in the hospital!";return}
		if(usr.INKAGE){usr<<"You are being binded by a mysterious force.";return}
		if(usr.INHIJUTSU){usr<<"You are locked into Mirrors!";return}
		if(usr.chakra>=1000)
			usr.chakra-=1000
			M.health+=M.health/2
			usr.overlays+='Star Village Jutsu 4(1).dmi'
			sleep(20)
			usr.overlays-='Star Village Jutsu 4(1).dmi'
		else
			if(usr.chakra<=999)
				usr<<"You need alteast 1000 chakra to use this technique."

	Neck_Choke(mob/M in oview(6))

		set category="Ninjutsu"
		set name="Kujaku Myouhou(Neck Bind)"
		if(usr.rest){usr<<"Not while resting!";return}
		if(usr.dead){usr<<"Not while in the hospital!";return}
		if(usr.INKAGE){usr<<"You are being binded by a mysterious force.";return}
		if(usr.INHIJUTSU){usr<<"You are locked into Mirrors!";return}
		if(usr.chakra>=800)
			usr.chakra-=800
			M.overlays+='Star Village Jutsu 3(1).dmi'
			M.move=1
			if(prob(77)&&!M.dead)
				view(3)<<"[usr.name]: Hmph..This is over"
				view(3)<<"[usr.name]: Kujaku Myouhou ..Neck Bind!!!"
				sleep(10)
				M.health=0
				M.sexy=1
				sleep(10)
				M.overlays-='Star Village Jutsu 3(1).dmi'
				usr.deathcheck(M)
				M.sexy=0
				M.move=0
		else
			if(usr.chakra<=799)
				usr << "You need atleast 800 chakra to use this technique."

mob/Jutsu/verb/Agony(mob/M in oview(6))
	set category = "Ninjutsu"
	set name="Kujaku_Myouhou(Agony)"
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
			usr.overlays+='Star Village Jutsu 1(1).dmi'
			view(3)<<"[usr.name]:Kujaku Myouhou(Agony)!"
			var/mob/Agony/O = new /mob/Agony(usr.loc)
			walk_to(O,M.loc)
			usr.chakra-=usr.chakra/2
			M.health-=usr.chakra/2
			sleep(10)
			usr.overlays-='Star Village Jutsu 1(1).dmi'
			usr.sexy=0
			usr.deathcheck(M)
			del(O)
		else
			usr<<"Not enough chakra (250 Needed)"

mob/Agony
	icon = 'Star Dragon.dmi'
	icon_state="head"
	density=0
	New()
		var/image/I = image('Star Dragon.dmi',"body")
		I.pixel_y = -16
		src.overlays += I