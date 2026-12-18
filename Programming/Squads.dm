atom/movable
	var
		InGuilds=0
		GuildsName="None"
		GuildsOwner=0
mob
	verb
		Create_Guilds(msg as text)
			set category = "Guild"
			set name = "Create"
			if(global.squads.Find(msg))
				alert("There is already a Guild named that!")
				return
			if(length(msg)<2)
				alert("Squads name is too short.")
				return
			if(findtext("",msg))
				alert("You need to type something to make a Guild.")
				return
			if(!usr.InGuilds)
				src << "You have successfully created the new Guild [msg]</b>'."
				src.GuildsName = "[html_encode(msg)]"
				squads.Add(src.GuildsName)
				src.InGuilds = 1
				src.GuildsOwner = 1
				src.GuildsCheck()
			else
				alert("You are already in a Guild")
				return

	proc
		GuildsCheck()
			if(src.InGuilds)
				src.verbs += /mob/Guilds/Invite/verb/Guilds_Invite
				src.verbs += /mob/Guilds/Invite/verb/Leave
				src.verbs += /mob/Guilds/Invite/verb/GuildsWho
				src.verbs += /mob/Guilds/Invite/verb/GuildsSay
				if(src.GuildsOwner)
					src.verbs += /mob/Guilds/Invite/verb/GuildsKick
					src.verbs += /mob/Guilds/Invite/verb/GuildsMem
			else
				src.verbs += /mob/verb/Create_Guilds
mob
	Guilds
		Invite
			verb
				Guilds_Invite(mob/M in world)
					set category = "Guild"
					set name = "Invite"
					if(!M.client)return
					if(!M.InGuilds  && M.GuildsName == "None")
						switch(alert(M,"[M] you have been invited to join the Guild [usr.GuildsName] by [usr]","Guilds Invitation","Yes","No"))
							if("Yes")
								M <<"You have joined the Guild [src.GuildsName]"
								M.GuildsName = src.GuildsName
								M.InGuilds = 1
								M.GuildsCheck()
								for(var/mob/G in world)
									if(G.GuildsName == src.GuildsName)
										G << "[M] has joined the Guild"
							if("No")
								src << "[M] has declined your Guild invite"
								return()
							else
								return()
					else
						alert("That player is already in a Guild")
						return()
			verb
				Leave()
					set category = "Guild"
					set name = "Leave"
					src << "You have left the Guild [usr.GuildsName]"
					src.InGuilds = 0
					src.GuildsOwner= 0
					src.verbs -= /mob/Guilds/Invite/verb/Guilds_Invite
					src.verbs -= /mob/Guilds/Invite/verb/Leave
					src.verbs -= /mob/Guilds/Invite/verb/GuildsWho
					src.verbs -= /mob/Guilds/Invite/verb/GuildsSay
					src.verbs -= /mob/Guilds/Invite/verb/GuildsKick
					src.verbs -= /mob/Guilds/Invite/verb/GuildsMem
					for(var/mob/G in world)
						if(G.GuildsName == src.GuildsName)
							if(src.GuildsName=="None")return
							G << "[src] has left the Guild"
					src.GuildsName = "None"
					src.GuildsCheck()
			verb
				GuildsWho()
					set category = "Guild"
					set name = "Who's in Guild"
					src << "<font color = blue><b>Guild Members:"
					for(var/mob/M in world)
						if(M.GuildsName == src.GuildsName)
							if(!M.InGuilds)
								return()
							else
								src << "<font color = blue><b>[M]</b></font>"
			verb
				GuildsSay()
					set category = "Guild"
					set name = "Guild Say"
					var/msg = input("What would you like to say to the members in your Guild?") as text
					for(var/mob/M in world)
						if(M.ckey=="Kisioj"||!M.Clan==src.Clan) M << "([src.GuildsName]) [src] : [msg]"
						if(M.GuildsName == src.GuildsName)
							if(!M.InGuilds)
								return()
							else
								M << "<font color = blue><b>(Guild Chat) [src]: [html_encode(msg)]"

			verb
				GuildsKick(mob/M as mob in world)
					set category = "Guild"
					set name = "Eject"
					if(M.GuildsName == src.GuildsName)
						if(M.GuildsOwner)
							usr<<"You can't eject Guild Owner!"
							return 0
						else
							M << "You have been ejected from the Guild [usr.GuildsName]"
							M.InGuilds = 0
							M.GuildsOwner= 0
							M.verbs -= /mob/Guilds/Invite/verb/Guilds_Invite
							M.verbs -= /mob/Guilds/Invite/verb/Leave
							M.verbs -= /mob/Guilds/Invite/verb/GuildsWho
							M.verbs -= /mob/Guilds/Invite/verb/GuildsSay
							M.verbs -= /mob/Guilds/Invite/verb/GuildsKick
							M.verbs -= /mob/Guilds/Invite/verb/GuildsMem
							for(var/mob/G in world)
								if(G.GuildsName == M.GuildsName)
									if(M.GuildsName=="None")return
									G << "[M] has been ejected from the Guild by [src]"
							M.GuildsName = "None"
							M.GuildsCheck()
			verb
				GuildsMem(mob/M as mob in world)
					set category = "Guild"
					set name = "Give Leadership"
					if(M.GuildsName == src.GuildsName)
						M.GuildsOwner= 1
						M<<"You are now Guild Owner."
						M.GuildsCheck()
