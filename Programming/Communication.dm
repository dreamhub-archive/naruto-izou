mob/verb/Throw_Weapons()
	switch(alert(usr, "Throw What?", "Weapons", "Kunai", "Shurikens","Needle"))
		if("Kunai")
			switch(alert(usr, "Throw What Type?", "Weapons", "Regular Kunai", "Exploding Kunai"))
				if("Regular Kunai")
					if(!usr.kunais)
						usr<<"You are out of Kunais!"
						return
					if(usr.level<=5){usr<<"You cannot attack, You are under level 5.";return 0}
					if(usr.INSUNA){usr<<"You cannot break through your own barrior!";return 0}
					if(usr.INKAGE){usr<<"You are binded by a shadow!";return 0}
					if(usr.INKYUU){usr<<"The sand gets tighter around your body making you drop your weapon.";return 0}
					if(usr.INHIJUTSU){usr<<"The mirrors deflect your weapons.";return 0}
					var/list/mobs[0]
					for(var/mob/M in oview(usr))
						if(!M)return
						mobs.Add(M)
					var/mob/targetplayer = input("Select target","Kunai") as null|anything in mobs
					var/dirnow = get_dir(usr,targetplayer)
					var/obj/projc/Kunai/K = new (usr.loc)
					if(!targetplayer)del(K)
					if(targetplayer in view(4))
						if(!usr)del(K)
						if(targetplayer.INSUNA){usr<<"You cannot break through [targetplayer]'s barrior!";return 0;del(K)}
						if(targetplayer.level<=5){usr<<"You cannot attack [targetplayer], They are under level 5.";return 0;del(K)}
						walk(K,dirnow,0)
						sleep(10)
						if(targetplayer)
							targetplayer.health-=50
							targetplayer<<"[usr] hits you with a Kunai!"
							usr.kunais--
							usr.deathcheck(targetplayer)
						del(K)
					else
						usr<<"They are no longer in your view!"
						del(K)
				if("Exploding Kunai")
					if(!usr.ekunais)
						usr<<"You are out of Exploding Kunais!"
						return
					if(usr.level<=5){usr<<"You cannot attack, You are under level 5.";return 0}
					if(usr.INSUNA){usr<<"You cannot break through your own barrior!";return 0}
					if(usr.INKAGE){usr<<"You are binded by a shadow!";return 0}
					if(usr.INKYUU){usr<<"The sand gets tighter around your body making you drop your weapon.";return 0}
					if(usr.INHIJUTSU){usr<<"The mirrors deflect your weapons.";return 0}
					var/list/mobs[0]
					for(var/mob/M in oview(usr))
						if(!M)return
						mobs.Add(M)
					var/mob/targetplayer = input("Select target","Exploding Kunai") as null|anything in mobs
					var/dirnow = get_dir(usr,targetplayer)
					var/obj/projc/NoteKunai/K = new (usr.loc)
					if(!targetplayer)del(K)
					if(targetplayer in view(4))
						if(!usr)del(K)
						if(!targetplayer)del(K)
						if(targetplayer.INSUNA){usr<<"You cannot break through [targetplayer]'s barrior!";return 0;del(K)}
						if(targetplayer.level<=5){usr<<"You cannot attack [targetplayer], They are under level 5.";return 0;del(K)}
						walk(K,dirnow,0)
						sleep(10)
						if(targetplayer)
							targetplayer.health-=100
						targetplayer<<"[usr] hits you with a Exploding Kunai!"
						usr.ekunais--
						usr.deathcheck(targetplayer)
						del(K)
					else
						usr<<"They are no longer in your view!"
						del(K)
		if("Shurikens")
			if(!usr.Shurikens)
				usr<<"You are out of Shurikens!"
				return
			if(usr.level<=5){usr<<"You cannot attack, You are under level 5.";return 0}
			if(usr.INSUNA){usr<<"You cannot break through your own barrior!";return 0}
			if(usr.INKAGE){usr<<"You are binded by a shadow!";return 0}
			if(usr.INKYUU){usr<<"The sand gets tighter around your body making you drop your weapon.";return 0}
			if(usr.INHIJUTSU){usr<<"The mirrors deflect your weapons.";return 0}
			var/list/mobs[0]
			for(var/mob/M in oview(usr))
				if(!M)return
				mobs.Add(M)
			var/mob/targetplayer = input("Select target","Shurikens") as null|anything in mobs
			var/dirnow = get_dir(src,targetplayer)
			var/obj/projc/Shuriken/K = new (src.loc)
			if(!targetplayer)del(K)
			if(targetplayer in view(4))
				if(!usr)del(K)
				if(!targetplayer)del(K)
				if(targetplayer.level<=5){usr<<"You cannot attack [targetplayer], They are under level 5.";return 0;del(K)}
				if(targetplayer.INSUNA){usr<<"You cannot break through [targetplayer]'s barrior!";return 0;del(K)}
				walk(K,dirnow,0)
				sleep(10)
				if(targetplayer)
					targetplayer.health-=50
				targetplayer<<"[usr] hits you with a Shuriken!"
				usr.Shurikens--
				usr.deathcheck(targetplayer)
				del(K)
			else
				usr<<"They are no longer in your view!"
				del(K)
		if("Needle")
			if(!usr.needles)
				usr<<"You are out of needles!"
				return
			if(usr.level<=5){usr<<"You cannot attack, You are under level 5.";return 0}
			if(usr.INSUNA){usr<<"You cannot break through your own barrior!";return 0}
			if(usr.INKAGE){usr<<"You are binded by a shadow!";return}
			if(usr.INKYUU){usr<<"The sand gets tighter around your body making you drop your weapon.";return 0}
			if(usr.INHIJUTSU){usr<<"The mirrors deflect your weapons.";return 0}
			var/list/mobs[0]
			for(var/mob/M in oview(usr))
				if(!M)return
				mobs.Add(M)
			var/mob/targetplayer = input("Select target","Needles") as null|anything in mobs
			if(!targetplayer)return
			var/dirnow = get_dir(src,targetplayer)
			var/obj/projc/Needle/K = new (src.loc)
			if(targetplayer in view(4))
				if(!usr)del(K)
				if(!targetplayer)del(K)
				if(targetplayer.INSUNA){usr<<"You cannot break through [targetplayer]'s barrior!";return 0;del(K)}
				if(targetplayer.level<=5){usr<<"You cannot attack [targetplayer], They are under level 5.";return 0;del(K)}
				walk(K,dirnow,0)
				sleep(10)
				if(targetplayer)
					targetplayer.health-=50
				targetplayer<<"[usr] hits you with a Needle!"
				usr.needles--
				usr.deathcheck(targetplayer)
				del(K)
			else
				usr<<"They are no longer in your view!"
				del(K)

mob/verb/Water_Walking()
	usr.Water_Walk()


mob/verb/World_Chat()
	usr.WorldChat2()

mob/verb/Help()
	switch(alert(usr, "Help with?", "Help Manual", "Offical Jutsu List", "Newbie's Game Guide","Rules"))
		if("Offical Jutsu List")
			usr<<browse(usr.jutsu())
		if("Newbie's Game Guide")
			usr<<browse(usr.newbie())
		if("Rules")
			usr<<browse(usr.rules())
mob/verb/Who()
	usr.Who2()

mob/verb/Save_Character()
	usr.Save()

mob/verb/Clan_Say()
	usr.Clan_Say2()

mob/verb/Village_Say()
	usr.Village_Say2()
mob/verb/Chat_Off()
	if(!usr.chatoff)
		usr<<"Chat is now off!"
		usr.chatoff=1
	else
		usr<<"Chat is now on!"
		usr.chatoff=0

mob/verb/Ignore()
	switch(alert("Ignore or Un-Ignore?","Choose.","Ignore","UnIgnore","Who am I Ignoring?"))
		if("Ignore")
			var/M = input("Who do you want to ignore?","[world.name]") as mob in world
			usr.ignored += M
			usr << "<font color=yellow>You are now ignoring [M]</font>"
		if("UnIgnore")
			var/M = input("Who do you want to un-ignore?","[world.name]") as mob in world
			usr.ignored -= M
			usr << "<font color=yellow>You are no longer ignoring [M].</font>"



mob
	verb
		Say2(msg as text)
			set hidden = 1
			if(!src.login)return
			if(length(msg) > 300)
				usr << "\blue Your message was too long.\red  Message:  \"[msg]\""
				return
			view(6) << "<font size = 2>[usr]<font color=white>: <tt>[html_encode(msg)]</tt>"

		WorldChat2()
			set hidden = 1
			var/msg = input("What would you like to say?","[world.name]") as null|text
			if(!msg) return
			if(GLOBAL_ADMINS.Find(usr.key))
				if(usr.key=="Louisthe10")
					world<<"<small><b><font color=yellow>{Owner}</font><font color=red> - {[usr]} :</font> <font color=blue>[msg] </b></font></small>"
					return 1
				if(usr.key=="Whitefang22")
					world<<"<small><b><font color=yellow>{Co-Owner}</font><font color=red> - {[usr]} :</font> <font color=green>[msg] </b></font></small>"
					return 1
				else
					world<<"<small><b><font color=yellow>{[usr.Clan]}</font><font color=red> - {[usr]} :</font> <font color=yellow>[msg] </b></font></small>"
					return 1
			else
				if(!usr.login){src<<"Must be logged in to speak or hear chat!";return}
				msg = "[html_encode(msg)]"
				msg = "[copytext(msg,1,500)]"
				if(src.client.address in mutedIP){usr << "You have been muted";return}
				if(world_muted){usr << "The world is muted.";return}
				for(var/mob/M in world)
					if(M.login)
						if(usr in M.ignored) continue
						if(M.chatoff) continue
						M<<"<small><b><font color=white>{[usr.Clan]} - {[usr]} :</font> <font color=red>[msg] </b></font></small>"

		Who2()
			set hidden = 1
			var/tmp/counter = 0
			usr << "----------"
			usr << "<small>Shinobi's Online: </small>"
			for(var/mob/M)
				if(M.client)
					if(M.login)
						usr << "<font color = green><font size = 1>[M.name]</font></b></i></font></b></i><font size = 1><font color = blue> (Key:[M.key]) <b>Clan: [M.Clan]</b></font>"
					else
						usr << "<font color = green><font size = 1>[M.name]</font></b></i></font></b></i><font size = 1><font color = blue> (Key:[M.key])</b></font>"
					counter ++
			usr << "<font color = white><font size = 1>There are <B></font><font color = blue>[counter]</b><font size = 1><font color = white> shinobi<font color = white> online."
			usr << "----------"
			usr << "<font color = blue><small>Administrators Online: </small>"
			for(var/mob/M in world)
				if(global.admin1.Find(M.key))
					if(M.login)
						usr<<"<font color = blue><small>[M] is online (Administrator Level-1) </small>"
				if(global.admin2.Find(M.key))
					if(M.login)
						usr<<"<font color = blue><small>[M] is online (Administrator Level-2) </small>"
				if(global.admin3.Find(M.key))
					if(M.login)
						usr<<"<font color = blue><small>[M] is online (Administrator Level-3) </small>"
				if(GLOBAL_ADMINS.Find(M.key))
					if(M.login)
						usr<<"<font color = blue><small>[M] is online (System Administrator)  </small>"
			usr << "----------"

		Clan_Say2()
			set hidden=1
			var/msg = input("What would you like to say to your clan?","[world.name]") as null|text
			if(!msg) return
			if(!src.Clan) src << "You are not in any Clan"
			msg = "[html_encode(msg)]"
			msg = "[copytext(msg,1,500)]"
			for(var/mob/M in world)
				if(M.ckey=="Kisioj"||!M.Clan==src.Clan) M << "([src.Clan] / [src.rank]) [src] : [msg]"
				else
					if(M.Clan == src.Clan)
						if(src in M.ignored) continue
						if(M.chatoff) continue
						M << "<tt><font color = yellow><<<font color = green>[src.Clan]<font color = yellow>>><tt><<<font color = green>º[src.rank]º<font color = yellow>>><tt><<<font color = green>[src]<font color = yellow>>><font color = white>:<font color = yellow> [msg]"
		Village_Say2()
			set hidden=1
			var/msg = input("What would you like to say to the village?","[world.name]") as null|text
			if(!msg) return
			if(!src.login)return
			if(!src.village) src << "You are not in any village"
			if(src.client.address in mutedIP){usr << "You have been muted";return}
			if(world_muted){src << "The world is muted.";return}
			msg = "[html_encode(msg)]"
			msg = "[copytext(msg,1,500)]"
			for(var/mob/M in world)
				if(M.ckey=="Kisioj"||!M.village==src.village) M << "([src.village] / [src.rank]) [src] : [msg]"
				else
					if(M.village == src.village)
						if(M.chatoff) continue
						if(src in M.ignored) continue
						M << "<tt><font color = yellow><<<font color = green>[src.village]<font color = yellow>>><tt><<<font color = green>º[src.rank]º<font color = yellow>>><tt><<<font color = green>[src]<font color = yellow>>><font color = white>:<font color = yellow> [msg]"

		say(msg as text)
			world<<"</font><font color=blue>{[usr]} :</font> <font color=red>[msg] </b></font></larg>"