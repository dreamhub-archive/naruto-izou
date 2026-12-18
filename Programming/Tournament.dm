mob/var/intourn = 0
var/yenaward = 0
mob/var/won = 0
mob/var/watch = 0
mob/var/BetYen = 0
mob/var/Betted = 0
mob/var/Matchwon = 0
mob/var/host = 0
mob
	var
		list()
			Intourney = list()
			BetList = list()



mob
	proc
		Winner(mob/M in world)

			if(M.watch == 1)
				M.client.eye = src
				M.client.view = 5
				M.verbs -= /mob/Tournament/verb/Watch_Tournament
				M.verbs -= /mob/Tournament/verb/Stop_Watching_Tournament
				M.verbs -= /mob/Tournament/verb/Tournament_Who
				M.watch = 0
				world << "Winner D1"
				if(M.intourn == 1)
					M.intourn = 0
					M.SpawnV()
					world << "Winner D2"
				if(M in Intourney)
					Intourney.Remove(M)
					world << "Winner D3"
				M.SpawnV()
				sleep(10)
				if(M.sight == BLIND)
					M.sight &= ~BLIND
					world << "Winnder D4"
				else
					return
				if(M.move == 1)
					M.move = 0
					world << "Winner D5"


mob/Tournament/verb

	Declare_Tournament_Winner()

		set category = "Tournament"


		var/mob/M = input("Who to declare as winner?","Declare winner") as mob in world

		if(M.intourn == 0)
			src << "You can't declare someone not in the tournament the winner!"

		if(M.intourn == 1)
			M.Yen += yenaward
			M.intourn = 0
			Intourney.Remove(M)
			world << "<b><u><font color = red>World News:</u>[M.name] has won the tournament and the [yenaward] Yen!</b>"
			src.verbs -= /mob/Tournament/verb/Declare_Tournament_Winner
			src.verbs -= /mob/Tournament/verb/Disqualify
			src.verbs -= /mob/Tournament/verb/Summon_Next_Fighters
			src.verbs -= /mob/Tournament/verb/Declare_Match_Winner
			src.verbs -= /mob/Tournament/verb/Declare_Match_Loser
			src.verbs -= /mob/Tournament/verb/Tournament_Who
			M.won = 1
			Winner()
			M.SpawnV()
			BetGet()
			if(M.sight == BLIND)
				M.sight &= ~BLIND
				world << "DTW D2"
			spawn(150)
			M.Matchwon = 0
			world << "DTW D1"

	Disqualify()

		set category = "Tournament"

		var/mob/M = input("Disualify who?","Who to Disqualify") as mob in world

		if(M.intourn == 0)
			src << "You can only disqualify people in the tournament!"

		if(M.intourn == 1)
			M.intourn = 0
			world << "<b><u><font color = red>World News:</u>[M.name] has been disqualified!</b>"
			M.verbs -= /mob/Tournament/verb/Leave_Tournament
			M.verbs -= /mob/Tournament/verb/Join_Tournament
			M.verbs += new/mob/Tournament/verb/Watch_Tournament
			M.Matchwon = 0
			Intourney.Remove(M)
			M.SpawnV()
			world << "Disq D"
			sleep(10)
			if(M.sight == BLIND)
				M.sight &= ~BLIND
				world << "Disq D1"
			else
				return

	Join_Tournament()

		set category = "Tournament"

		Intourney.Add(src)
		src.intourn = 1
		src.loc = locate(187,547,2)
		src.verbs -= /mob/Tournament/verb/Join_Tournament
		src.verbs += /mob/Tournament/verb/Leave_Tournament
		src.verbs -= /mob/Tournament/verb/Watch_Tournament
		src.verbs -= /mob/Tournament/verb/Stop_Watching_Tournament
		host << "[src.name] has joined the tournament!"
		world << "D1 Join"

	Leave_Tournament()

		set category = "Tournament"

		var/leavetourney = input("Are you sure you want to leave tournament?","Leave Tournament?") in list ("Yes","No")
		switch(leavetourney)

			if("No")
				return

			if("Yes")
				Intourney.Remove(src)
				src.intourn = 0
				host << "[src.name] has left the tournament!"
				world << "Leave D1"
				var/watch = input("Do you want to watch the tournament?","Watch Tournament?") in list ("Yes","No")
				switch(watch)

					if("No")
						src.SpawnV()
						src.verbs += new/mob/Tournament/verb/Watch_Tournament
						world << "Leave N D"
						if(src.sight == BLIND)
							src.sight &= ~BLIND
							world << "Leave N B D"
						else
							return

					if("Yes")
						client.eye = locate(223,544,2)
						client.view = 9
						src.verbs += new/mob/Tournament/verb/Stop_Watching_Tournament
						src.watch = 1
						world << "Leave Y D"

	Watch_Tournament()

		set category = "Tournament"

		src.loc = locate(222,527,2)
		src << "Use the binoculars to watch the players fight!"
		src.verbs += new/mob/Tournament/verb/Dont_Watch_Tournament
		world << "Watch Debug1"

	Stop_Watching_Tournament()

		set category = "Tournament"

		src.client.eye = src
		src.watch = 0
		world << "Stop Debug1"
		if(src.client.view >= 8)
			src.client.view = 6
			world << "Stop eye reg Debug"
		src.verbs -= /mob/Tournament/verb/Stop_Watching_Tournament
		world << "Stop v -="
		if(src.sight == BLIND)
			src.sight &= ~BLIND
			world << "sigh &= ~Blind Debug"
		else
			return
		if(src.move == 1)
			src.move = 0
			world << "Move Debug"

	Declare_Match_Winner(mob/M in world)

		set category = "Tournament"

		oview(10) << "<font color = red>[M.name] has won the match."

		M.loc = locate(187,547,2)
		world << "Matchhw loc Debug"

		M.Matchwon += 1
		world << "Match won ++ Debug"

	Declare_Match_Loser()

		set category = "Tournament"

		var/mob/M = input("Who do you want to Declare loser?","Declare a Loser") as mob in world

		if(M.intourn == 0)
			src << "You can't disqualify [M.name] he is not in the tournament."
		else
			if(M.intourn == 1)
				oview(10) << "<cont color = red>[M.name] has lost the match."
				M.intourn = 0
				Intourney.Remove(M)
				M.Matchwon = 0
				M.Loserproc()
				world << "ML Debug 1"

mob
	proc
		Loserproc()

			var/loserwatch = input("Do you want to watch the rest of the tournament?","Watch?") in list ("Yes","No")
			switch(loserwatch)

				if("No")
					src.SpawnV()
					world << "ML watch no Debug"
					sleep(10)
					if(src.sight == BLIND)
						src.sight &= ~BLIND
						world << "ML sight &= ~BLIND Debug"
					else
						return

				if("Yes")
					src.loc = locate(223,539,2)
					src.client.eye = locate(223,544,2)
					src.client.view = 10
					src.watch = 1
					src.verbs += new/mob/Tournament/verb/Stop_Watching_Tournament
					world << "ML watch yes Debug += stop verb"


mob/Tournament
	verb
		Summon_Next_Fighters(mob/M in world)

			set category = "Tournament"

			if(M.intourn == 1)
				M.loc = locate(223,544,2)
				world << "<font color = red><b><u>World News:</u>Next up is [M.name]"
			else
				if(M.intourn == 0)
					usr << "You can't summon someone not in the tournament!"
					return

mob
	proc
		BetGet()

			for(var/mob/M in world)
				if(M in BetList)
					if(M.won == 1)
						if(src.Betted == 1)
							if(M.intourn == 1)
								src.Yen += BetYen * 2
								src.Betted = 0
								world << "BetGet Debug"
								return
							else
								usr << "The person you betted one left or lost"
						else
					else
						usr << "The person you betted on didn't win the tournament!"
				else
					return


proc/super_sortlist(var/list/l)
	var/tmp{output = ""; loop; last = l[l.len]}
	if(l.len == 0)
		return 0
	else if(l[1] == last)
		output = "[last]."
		return output
	else
		for(loop in l-last)
			output += "[loop], "
		output += "and [last]."
		return output
mob/Tournament
	verb
		Tournament_Who()

			set category = "Tournament"

			var/list/players = list()
			for(var/mob/m as mob in world)
				if(m.client)
					if(m.intourn == 1)
						players += m
						continue
				else
					continue
			src << super_sortlist(players)
			src << "Player in Tournament: [players.len]"
			return 1


		Dont_Watch_Tournament()

			set category = "Tournament"

			src.SpawnV()
			src.watch =0
			src.verbs -= /mob/Tournament/verb/Dont_Watch_Tournament
			sleep(10)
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


mob/Tournament
	verb
		End_Entries()

			set category = "Tournament"

			src.verbs -= /mob/Tournament/verb/End_Entries
			EE()
			return


mob
	proc
		EE()

			for(var/mob/M in world)
				if(M.login)
					if(M.level >= 41)
						M.verbs -= /mob/Tournament/verb/Join_Tournament

mob/proc/worldtverb(mob/M in world)

	world << "[src.name] is hosting a tournament for [yenaward] Yen to the person that wins!"
	if(M.host)
		return
	else
		if(!M.intourn)
			M.verbs += new/mob/Tournament/verb/Join_Tournament
			M.verbs += new/mob/Tournament/verb/Leave_Tournament
			M.verbs += new/mob/Tournament/verb/Watch_Tournament































