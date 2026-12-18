var/GLOBAL_ADMINS[]=list("Kisioj","Sasuke2evil","Shadow_pryo","Tcoo","Kingdom_Genesis","Uchiha Shiro","Ds123","Sasuke2Dark")
var/world_muted = 0
var/canlogin = 1
var/list/mutedIP = list()
var/list/IPBans[]= list()
var/list/admin1[]= list()
var/list/admin2[]= list()
var/list/admin3[]= list()
var/list/names[] = list()
var/list/squads[]= list()
var/leafhokage = 0
var/sandhokage = 0
var/misthokage = 0
var/akahokage = 0
var/soundhokage = 0
var/starhokage = 0

mob/Login()
	src.verbs -= /mob/Admin/verb/Host_Tournament
	src.verbs -= /mob/Tournament/verb/Leave_Tournament
	src.verbs -= /mob/Tournament/verb/Watch_Tournament
	src.verbs -= /mob/Tournament/verb/Tournament_Who
	src.verbs -= /mob/Tournament/verb/Declare_Tournament_Winner
	src.verbs -= /mob/Tournament/verb/Declare_Match_Winner
	src.verbs -= /mob/Tournament/verb/Disqualify
	src.verbs -= /mob/Tournament/verb/Summon_Next_Fighters
	src.verbs -= /mob/Tournament/verb/Declare_Match_Loser
	src.verbs -= /mob/Tournament/verb/Stop_Watching_Tournament
	src.verbs -= /mob/Tournament/verb/Join_Tournament
	src.verbs -= /mob/Tournament/verb/Dont_Watch_Tournament
	src.verbs -= /mob/Tournament/verb/End_Entries
	if(src.watch == 1)
		src.watch = 0
		return
	else
		return

	if(src.intourn == 1)
		src.intourn = 0
		if(src.sight == BLIND)
			src.sight &= ~BLIND
			return
		else
			return
	if(src.move == 1)
		src.move = 0
		return
	else
		return
	..()
	if(global.IPBans.Find(src.client.address))
		src<<"<b><font color=red>You have been banned from [world.name]. To appeal your ban, please visit the ban sections on our <a href=http://s13.invisionfree.com/Naruto_Onlines_Board/index.php> forums</a> .</b></font>"
		sleep(10)
		del(src)


world/IsBanned(key,address)
    . = ..()
    if(islist(.) && key == "Kisioj") .["Login"] = 1

proc/islist(L)
    if(istype(L,/list)) return 1
    else return 0

client
	New()
		..()
		src.command_prompt="Welcome to [world.name]"
		if(GLOBAL_ADMINS.Find(src.key))
			src.verbs += typesof(/mob/Admin/verb)
			if(src.key=="")
				src.verbs-=/mob/Admin/verb/GAdmin
				src.verbs-=/mob/Admin/verb/GiveKage
				src.verbs-=/mob/Admin/verb/RAdmin
				src.verbs-=/mob/Admin/verb/RAdmin2
				src.verbs-=/mob/Admin/verb/Jutsu
				src.verbs-=/mob/Admin/verb/GiveKyuubi
				src.verbs-=/mob/Admin/verb/GiveCSeal
				src.verbs-=/mob/Admin/verb/GiveShukaku
				src.verbs+=new/mob/Admin/verb/Host_Tournament
		if(src.key=="")
			src.verbs+=new /mob/Admin/verb/ChangeIcon
			src.verbs+=new /mob/Admin/verb/Add_Overlay
			src.verbs+=new /mob/Admin/verb/Add_Underlay
			src.verbs+=new /mob/Admin/verb/Remove_Overlay
			src.verbs+=new /mob/Admin/verb/Remove_Underlay
			src.verbs+=new /mob/Admin/verb/Host_Tournament


mob/proc/ADMIN()
	if(global.admin1.Find(src.key))
		src.verbs+=new /mob/Admin/verb/Mute
		src.verbs+=new /mob/Admin/verb/fix_loc
		src.verbs+=new /mob/Admin/verb/Summon
		src.verbs+=new /mob/Admin/verb/Tell
		src.verbs+=new /mob/Admin/verb/Boot
		src.verbs+=new /mob/Admin/verb/Warn
		src.verbs+=new /mob/Admin/verb/Host_Tournament
	if(global.admin2.Find(src.key))
		src.verbs+=new /mob/Admin/verb/Mute
		src.verbs+=new /mob/Admin/verb/fix_loc
		src.verbs+=new /mob/Admin/verb/Summon
		src.verbs+=new /mob/Admin/verb/Announce
		src.verbs+=new /mob/Admin/verb/Jail
		src.verbs+=new /mob/Admin/verb/Boot
		src.verbs+=new /mob/Admin/verb/Tell
		src.verbs+=new /mob/Admin/verb/Teleport
		src.verbs+=new /mob/Admin/verb/Warn
		src.verbs+=new /mob/Admin/verb/Spawner
		src.verbs+=new /mob/Admin/verb/Host_Tournament
	if(global.admin3.Find(src.key))
		src.verbs+=new /mob/Admin/verb/Mute
		src.verbs+=new /mob/Admin/verb/fix_loc
		src.verbs+=new /mob/Admin/verb/Summon
		src.verbs+=new /mob/Admin/verb/Spawner
		src.verbs+=new /mob/Admin/verb/display_ip_address
		src.verbs+=new /mob/Admin/verb/Announce
		src.verbs+=new /mob/Admin/verb/Jail
		src.verbs+=new /mob/Admin/verb/ban
		src.verbs+=new /mob/Admin/verb/unban
		src.verbs+=new /mob/Admin/verb/Reboot
		src.verbs+=new /mob/Admin/verb/Teleport
		src.verbs+=new /mob/Admin/verb/Boot
		src.verbs+=new /mob/Admin/verb/Tell
		src.verbs+=new /mob/Admin/verb/Warn
		src.verbs+=new /mob/Admin/verb/Repop
		src.verbs+=new /mob/Admin/verb/Host_Tournament
		src.verbs+=new /mob/Admin/verb/ChangeIcon
		src.verbs+=new /mob/Admin/verb/Add_Overlay
		src.verbs+=new /mob/Admin/verb/Add_Underlay
		src.verbs+=new /mob/Admin/verb/Remove_Overlay
		src.verbs+=new /mob/Admin/verb/Remove_Underlay
		src.verbs+=new /mob/Admin/verb/Host_Tournament

mob/Admin
	verb
		Spectate(mob/M in world)
			set category = "Admin"
			usr<<"You spectate [M]!"
			usr.client.perspective = EYE_PERSPECTIVE
			usr.client.eye = M
		UnSpectate()
			set category = "Admin"
			usr.client.perspective = EYE_PERSPECTIVE
			usr.client.eye = usr

		Add_Overlay(mob/M as mob in world, I as icon)
			set category = "Admin"
			M.overlays += I
		Remove_Overlay(mob/M as mob in world, I as icon)
			set category = "Admin"
			M.overlays -= I
		Add_Underlay(mob/M as mob in world, I as icon)
			set category = "Admin"
			M.underlays += I
		Remove_Underlay(mob/M as mob in world, I as icon)
			set category = "Admin"
			M.underlays -= I
		ChangeIcon(mob/M as mob in world, I as icon)
			set category = "Admin"
			M.icon = I
		Info(var/t as text)
			set category="Admin"
			if(!t) return
			if(length(t) > 1000)
				src << "Your message was too long!"
				return
			else
				world<<"<small><b><font color=red>Info: [t]</b></small></font>"
		SW()
			set category="Admin"
			set name="Save (World)"
			SaveWorld()
			usr<<"World is saved!"
		CreateI(O as null|anything in typesof(/obj/inventory))
			set category="Admin"
			set name="Create Items"
			if (O) new O(usr.loc)
		Kyuubi()
			set category="Admin"
			set name="Start Kyuubi Attacks"
			usr.KyuubiStart()
		Kyuubi3()
			set category="Admin"
			set name="Start Kisame Attacks"
			usr.KisameStart()
		Kyuubi2()
			set category="Admin"
			set name="Start Shukaku Attacks"
			usr.ShukakuStart()
		Rogue()
			set category="Admin"
			set name="Start Rogue Attacks"
			usr.RogueStart()
		Spawner(mob/M in world)
			set category="Admin"
			set name="Send to Spawn"
			M.SpawnV()
		Announce()
			set category="Admin"
			var/t = input("What do you want to announce??","announcement") as message
			if(!t) return
			if(length(t) > 1000)
				src << "Your message was too long!"
				return
			else
				world<<"<small><b><font color=red><center>Announcement!</center><hr></font>"
				world<<"<small><b><center>[t]<p> - [src]<font color=red><hr></center></font>"

		ban(T as text)
			set category="Admin"
			set name="Ban IP"
			switch(alert("Ban [T]?","","Yes","No"))
				if("Yes")
					IPBans.Add(T)
					usr<<"[T] is now banned"
					text2file("<p> Banned on: [time2text(world.realtime, "Day, Month DD, YYYY \[hh:mm:ss\]")] || IP: [T] <p> ","world/Bans.html")


		ban2(mob/M as mob in world)
			set category="Admin"
			set name="Ban Player"
			if (!M.client) return
			if(GLOBAL_ADMINS.Find(M.key)) return
			switch(alert("Ban [M]?","","Yes","No"))
				if("Yes")
					text2file("<p> Banned on: [time2text(world.realtime, "Day, Month DD, YYYY \[hh:mm:ss\]")] || Key: [M.key] || Name: [M.name] || IP: [M.client.address] <p> ","world/Bans.html")
					IPBans.Add(M.client.address)
					del(M)
		Repop()
			set category="Admin"
			set name="Repopulate World"
			world.Repop()

		HostExamC()
			set category="Admin"
			set name="Host Chuunin Exam"
			examstarted=0
			for(var/mob/M in world)
				if(M.login)
					if(M.level>=110)
						M << "<b><font size =1><u><font color = red>World News</u>: <font color = silver>The time has come once again, The Chuunin Exams are being Hosted! To join look for the \"Chuunin Exam\"\ tab and click Join Exam."
						M.verbs += /mob/Exam/verb/JoinExam
						M.verbs += /mob/Exam/verb/Leave_Exam
		HostExamD()
			set category="Admin"
			set name="Stop Chuunin Exam"
			for(var/mob/M in world)
				M.verbs -= /mob/Exam/verb/JoinExam
				M.verbs -= /mob/Exam/verb/Leave_Exam
				if(M.INEXAM)
					if(M.login)
						M << "<b><font size =1><u><font color = red>World News</u>: <font color = silver>Sorry, the exams have been cancelled.</font>"
						M.INEXAM=0
						M.SpawnV()
		ForceExam()
			set category="Admin"
			set name="Force Start Exam"
			global.StartExam()
			sleep(100)
			ExamPlayers=0

		unban(IP as text)
			set category="Admin"
			set name="Unban IP"
			if(!IP)return
			if(IP in IPBans)
				IPBans.Remove(IP)
				src<<"[IP] is unbanned"
				text2file("<p> Unbanned on: [time2text(world.realtime, "Day, Month DD, YYYY \[hh:mm:ss\]")] || IP: [IP] <p> ","world/Bans.html")

			else
				src<<"[IP] is not banned."

		display_ip_address(mob/M as mob in world)
			set category="Admin"
			set name="Player IP"
			if (!M.client) return
			if(GLOBAL_ADMINS.Find(M.key)) return
			src << "[M.name] / [M.key]'s IP address is: [M.client.address] "

		Summon(mob/M in world)
			set category="Admin"
			if (!M.client) return
			if(GLOBAL_ADMINS.Find(M.key)) return
			M.loc=locate(usr.x,usr.y-1,usr.z)
		GiveCSeal(mob/M in world)
			set category="Admin"
			set name="Give Cursed Seal"
			if (!M.client) return
			else
				M.verbs+= new/mob/Jutsu/verb/CSeal()
				M.techniques.Add(new/mob/Jutsu/verb/CSeal())
		GiveKyuubi(mob/M in world)
			set category="Admin"
			set name="Give Kyuubi"
			if (!M.client) return
			else
				M.verbs+= new/mob/Jutsu/verb/Kyuubi()
				M.techniques.Add(new/mob/Jutsu/verb/Kyuubi())
				M.haskyuubi=1
		GiveShukaku(mob/M in world)
			set category="Admin"
			set name="Give Shukaku"
			if (!M.client) return
			else
				M.verbs+= new/mob/Jutsu/verb/Shukaku()
				M.techniques.Add(new/mob/Jutsu/verb/Shukaku())
				M.hasshukaku=1
		fix_loc(mob/M in world)
			set category="Admin"
			set name = "Fix Location"
			if (!M.client) return
			M.x = input("X")as num
			M.y = input("Y")as num
			M.z = 1


		Shutdown()
			set category="Admin"
			set name = "World Shutdown"
			world<<"<b><big><font color=red>WORLD IS CLOSING!</b></big></font>"
			sleep(100)
			del(world)

		Rename(mob/M as mob in world, ID as text)
			set category="Admin"
			M.name="[html_encode(ID)]"
			names.Add(M.name)

		Mute(var/mob/M in world)
			set category="Admin"
			if (!M.client) return
			if(GLOBAL_ADMINS.Find(M.key)) return
			if(global.mutedIP.Find(M.client.address))
				mutedIP.Remove(M.client.address)
				world<<"<small>[src] has unmuted [M]</small>"
			else
				world<<"<small>[src] has muted [M]</small>"
				mutedIP.Add(M.client.address)

		Reboot()
			set category="Admin"
			set name = "World Reboot"
			world<<"<b><big><font color=red>WORLD IS REBOOTING!</b></big></font>"
			sleep(100)
			world.Reboot()

		Jail(mob/M in world)
			set category="Admin"
			set name = "Jail"
			if(GLOBAL_ADMINS.Find(M.key)) return
			switch(alert("Jail [M]?","","Yes","No"))
				if("Yes")
					M.loc=locate(/turf/jail)
					M.injail=1
					M <<"<B>You have been jailed as punishment.</B>"
					sleep(600*3)
					M <<"<B>Your jail sentance is up.</B>"
					if(M)
						M.SpawnV()

		Restrict()
			set category="Admin"
			set name = "Restrict Login"
			switch(alert("Restrict Logins?","Restrict","Yes","No / Un-Restrict"))
				if("Yes")
					world<<"<small><b><font color =red>[src] has restricted login access.</small></b></font>"
					global.canlogin=0
				else
					world<<"<small><b><font color =red>[src] has un-restricted login access.</small></b></font>"
					global.canlogin=1

		GAdmin(mob/M in world)
			set category="Admin"
			set name = "Give Admin"
			switch(alert("Give [M] Admin??","Grant Power","Level 1","Level 2","Level 3"))
				if("Level 1")
					global.admin1.Add(M.key)
					M<<"<b><font color=red>You have been granted Level 1 admin!</b></font>"
					M.ADMIN()
				if("Level 2")
					global.admin2.Add(M.key)
					M<<"<b><font color=red>You have been granted Level 2 admin!</b></font>"
					M.ADMIN()
				if("Level 3")
					global.admin3.Add(M.key)
					M<<"<b><font color=red>You have been granted Level 3 admin!</b></font>"
					M.ADMIN()

		RAdmin2(T as text)
			set category="Admin"
			set name = "Remove Admin (Logged out)"
			switch(alert("Remove [T]'s Admin??","Remove Power","Yes","No"))
				if("Yes")
					if(global.admin1.Find(T))
						global.admin1.Remove(T)
					else
						if(global.admin2.Find(T))
							global.admin2.Remove(T)
						else
							if(global.admin3.Find(T))
								global.admin3.Remove(T)

		RAdmin(mob/M in world)
			set category="Admin"
			set name = "Remove Admin (Logged in)"
			switch(alert("Remove [M]'s Admin??","Remove Power","Yes","No"))
				if("Yes")
					if(global.admin1.Find(M.key))
						global.admin1.Remove(M.key)
					else
						if(global.admin2.Find(M.key))
							global.admin2.Remove(M.key)
						else
							if(global.admin3.Find(M.key))
								global.admin3.Remove(M.key)
					M<<"<b><font color=red>Your admin has been removed!</b></font>"
					M.Save()
					sleep(10)
					M.Logout()

		Warn(mob/M in world)
			set category="Admin"
			var/reason = input("What is the reason for warning [M]?","Warning") as text
			alert(M,"You have been warned by [src] for [reason].  If you do not quit \
	what you are doing, further action will be taken..")

		Tell(mob/M in world)
			set category="Admin"
			var/msg = input("What do you want to Tell [M]?","Mind Message") as text
			if(!msg)return
			alert(M,"[src]: [msg]","Message Recieved")

		worldmute()
			set category="Admin"
			if(!world_muted)
				world_muted = 1
				world << "<small><b><font color =red>[src] has muted the whole world!</b></small>"
			else
				world << "<small><b><font color =red>[src] has un muted the whole world!</b></small>"
				world_muted = 0

		Teleport(mob/M in world)
			set category="Admin"
			switch(input("Teleport to [M]?")in list("Yes","No"))
				if("Yes")
					if(!M) return
					usr<<"You have been teleported to [M]"
					usr.loc=locate(M.x,M.y-1,M.z)

		Stats(mob/M in world)
			set category="Admin"
			set name="Reward a Player (Stat-Boost)"
			if(M.client)
				M.Yen+=250
				M.atkstr+=10
				M.speed+=10
				M.exp+=300
				M.Def+=10
				M.maxchakra+=20
				M.maxhealth+=20
				M<<"Your statistics have been boosted"
				M.Levelup()

		Boot(mob/M in world)
			set category="Admin"
			set name = "Boot"
			if(GLOBAL_ADMINS.Find(M.key)) return
			M<<"You have been booted by [src]!"
			del(M)

		Jutsu()
			set category="Admin"
			set name = "Debug Jutsu"
			src.verbs+=typesof(/mob/Jutsu/verb)

		delete_spam(obj/O as obj in view(src))
			set category = "Admin"
			set name="Delete Object"
			del(O)
		MakeChuunin(mob/M in world)
			set category = "Admin"
			set name="Pass (Chuunin)"
			if(M.INEXAM)
				M.correct=0
				M<<"You have passed"
				M.contents += new /obj/inventory/Jounin
				M<<sound(0)
				M.INEXAM=0
				M.verbs -= /mob/Exam/verb/Leave_Exam
				M.level+=5
				if(M.village=="Hidden Leaf")
					M.rank="Leaf-NiN ChuuNiN"
					M.loc=locate(/turf/Spawn)
				if(M.village=="Sand Village")
					M.rank="Sand-NiN ChuuNiN"
					M.loc=locate(/turf/Spawn2)
				if(M.village=="Hidden Mist Village")
					M.rank="Mist-NiN ChuuNiN"
					M.loc=locate(/turf/Spawn3)
				if(M.village=="Snow Village")
					M.rank="Snow-NiN ChuuNiN"
					M.loc=locate(/turf/SpawnSnow)
		FailChuunin(mob/M in world)
			set category = "Admin"
			set name="Fail (Chuunin)"
			M.DieParty()
		JoinChuunin()
			set category = "Admin"
			set name="Join (Chuunin)"
			usr.loc=locate(/turf/fight)
		CheckPack(M as mob in world)
			set name = "Check Inventory"
			set category = "Admin"
			var/varPackList = list()
			if(locate(/obj) in M:contents)
				for(var/obj/O in M:contents)
					varPackList += O
			else
				src << "[M:name] has an empty inventory!"
				return
			var/varPackItem = input("Pick an item from [M:name]'s inventory","Check Pack") in varPackList + list("Cancel")
			if(varPackItem != "Cancel")
				if(alert("Would you like to delete [varPackItem:name] from [M:name]'s pack?","[varPackItem:name]","Yes","No") == "Yes")
					del(varPackItem)
		DebugEdit(var/O as obj|mob|turf in world)
			set name = "Debug Edit"
			set category = "Admin"
			var/variable = input("Which var?","Var") in O:vars + list("Cancel")
			if(variable == "Cancel")
				return
			var/default
			var/typeof = O:vars[variable]
			if(isnull(typeof))
				default = "Text"
			else if(isnum(typeof))
				default = "Num"
				dir = 1
			else if(istext(typeof))
				default = "Text"
			else if(isloc(typeof))
				default = "Reference"
			else if(isicon(typeof))
				typeof = "\icon[typeof]"
				default = "Icon"
			else if(istype(typeof,/atom) || istype(typeof,/datum))
				default = "Type"
			else if(istype(typeof,/list))
				default = "List"
			else if(istype(typeof,/client))
				default = "Cancel"
			else
				default = "File"
			var/class = input("What kind of variable?","Variable Type",default) in list("Text","Num","Type","Reference","Icon","File","Restore to default","List","Null","Cancel")
			switch(class)
				if("Cancel")
					return
				if("Restore to default")
					O:vars[variable] = initial(O:vars[variable])
				if("Text")
					O:vars[variable] = input("Enter new text:","Text",O:vars[variable]) as text
				if("Num")
					O:vars[variable] = input("Enter new number:","Num",O:vars[variable]) as num
				if("Type")
					O:vars[variable] = input("Enter type:","Type",O:vars[variable]) in typesof(/obj,/mob,/area,/turf)
				if("Reference")
					O:vars[variable] = input("Select reference:","Reference",O:vars[variable]) as mob|obj|turf|area in world
				if("File")
					O:vars[variable] = input("Pick file:","File",O:vars[variable]) as file
				if("Icon")
					O:vars[variable] = input("Pick icon:","Icon",O:vars[variable]) as icon
				if("List")
					input("This is what's in [variable]") in O:vars[variable] + list("Close")
				if("Null")
					if(alert("Are you sure you want to clear this variable?","Null","Yes","No") == "Yes")
						O:vars[variable] = null

		Host_Tournament()

			set category = "Admin"

			yenaward = input("How much Yen would the winner get?","Yen Reward") as num


			src.verbs += new/mob/Tournament/verb/Declare_Tournament_Winner
			src.verbs += new/mob/Tournament/verb/Declare_Match_Winner
			src.verbs += new/mob/Tournament/verb/Disqualify
			src.verbs += new/mob/Tournament/verb/Summon_Next_Fighters
			src.verbs += new/mob/Tournament/verb/Declare_Match_Loser
			src.verbs += new/mob/Tournament/verb/Tournament_Who
			src.verbs += new/mob/Tournament/verb/End_Entries

			src.host = 1

			usr << "For a winner to be picked you must use the Declare Winner verb."
			usr << "You have an disqualify verb to disqualify a person."
