var/examstarted
var/ExamPlayers
turf/exam
turf/examroom
	weatherProof=1
turf/fight
	weatherProof=1


proc
	StartExam()
		for(var/mob/M in world)
			if(M.login)
				M.verbs -= /mob/Exam/verb/JoinExam
				M.verbs -= /mob/Exam/verb/Leave_Exam
				if(M.INEXAM)
					M.verbs += /mob/Exam/verb/Leave_Exam
					M<<"SIT DOWN AND BE QUIET! The Exam has started...Good luck!"
				global.examstarted=1



mob/Exam
	verb
		Leave_Exam()
			set category = "Chuunin Exams"
			if(usr.INEXAM)
				usr.DieParty()

mob/Exam
	verb
		JoinExam()
			set category = "Chuunin Exams"
			if(usr.rank == "Leaf-Nin Jounin {ANBU Lieutenant}"){usr<<"You already took the chuunin exam!";return}
			else if(usr.rank == "Sand-Nin Jounin {ANBU Lieutenant}"){usr<<"You already took the chuunin exam!";return}
			else if(usr.rank == "Sand-Nin Jounin {ANBU Elite}"){usr<<"You already took the chuunin exam!";return}
			else if(usr.rank == "Mist-Nin Jounin {ANBU Elite}"){usr<<"You already took the chuunin exam!";return}
			else if(usr.rank == "Snow-Nin Jounin {ANBU Elite}"){usr<<"You already took the chuunin exam!";return}
			else if(usr.rank == "Leaf-Nin Jounin {ANBU Elite}"){usr<<"You already took the chuunin exam!";return}
			else if(usr.rank == "Mist-Nin Jounin {ANBU Lieutenant}"){usr<<"You already took the chuunin exam!";return}
			else if(usr.rank == "Leaf-Nin Jounin {ANBU Lieutenant}"){usr<<"You already took the chuunin exam!";return}
			else if(usr.rank == "Snow-Nin Jounin {ANBU Lieutenant}"){usr<<"You already took the chuunin exam!";return}
			else if(usr.rank == "Missing-Nin"){usr<<"You can't even take the exams!";return}
			else if(usr.rank == "Sand-Nin Chuunin"){usr<<"You already took the chuunin exam!";return}
			else if(usr.rank == "Mist-Nin Chuunin"){usr<<"You already took the chuunin exam!";return}
			else if(usr.rank == "Leaf-Nin Chuunin"){usr<<"You already took the chuunin exam!";return}
			else if(usr.rank == "Sand-Nin Jounin"){usr<<"You already took the chuunin exam!";return}
			else if(usr.rank == "Mist-Nin Jounin"){usr<<"You already took the chuunin exam!";return}
			else if(usr.rank == "Leaf-Nin Jounin"){usr<<"You already took the chuunin exam!";return}
			else if(usr.rank == "Snow-Nin Jounin"){usr<<"You already took the chuunin exam!";return}
			else if(usr.rank == "Snow-Nin Chuunin"){usr<<"You already took the chuunin exam!";return}
			else if(usr.rank == "Sound-Nin Jounin"){usr<<"You already took the chuunin exam!";return}
			else if(usr.rank == "Leaf-Nin Jounin {ANBU GRUNT}"){usr<<"You already took the chuunin exam!";return}
			else if(usr.rank == "Sand-Nin Jounin {ANBU GRUNT}"){usr<<"You already took the chuunin exam!";return}
			else if(usr.rank == "Mist-Nin Jounin {ANBU GRUNT}"){usr<<"You already took the chuunin exam!";return}
			else if(usr.rank == "Snow-Nin Jounin {ANBU GRUNT}"){usr<<"You already took the chuunin exam!";return}

			else if(usr.rank == "Akatsuki Member"||usr.rank=="Akatsuki Elite"){usr<<"You already took the chuunin exam!";return}
			else if(usr.rank == "[usr.village] Sannin")return
			else if(usr.village=="Hidden Village Of Waterfall")return
			else if(usr.dead){usr<<"You are in the hospital healing!";return}
			else if(usr.INEXAM)return
			else if(usr.petout){usr<<"You cannot while your pet / puppet is out!";return}
			else if(usr.level<=150){usr<<"You are too weak. You must be level 150 or higher...go train loser...";return 0}
			if(usr.chuuninexam)
				if(ExamPlayers>=9)
					ExamPlayers=0
					global.StartExam()
					return 0
				if(ExamPlayers<=9)
					ExamPlayers++
					usr << sound(null)
					usr.INEXAM=1
					usr.loc=locate(/turf/examroom)
			else
				usr << "You have to graduate first."


obj
	HScroll
		icon = 'icons/items/quest/scroll.dmi'
		icon_state="heaven"
		name = "Heaven Scroll"
		density = 1
		verb
			Get()
				set src in oview(1)
				if(usr.hasheaven)return
				usr << "Congrats you found the heaven Scroll!"
				usr.hasheaven=1
				switch(alert("Do you really want to read from the scroll?","[src]:","Yes","No"))
					if("Yes")
						if(usr.rank == "Leaf-Nin Chuunin")del(src)
						if(usr.rank == "Sand-Nin Chuunin")del(src)
						if(usr.rank == "Mist-Nin Chuunin")del(src)
						if(usr.INEXAM)
							usr.DieParty()
							usr.health = usr.maxhealth
							del(src)
				del(src)



obj
	EScroll
		icon = 'icons/items/quest/scroll.dmi'
		icon_state="earth"
		name = "earth Scroll"
		density = 1
		verb
			Get()
				set src in oview(1)
				if(usr.hasearth)return
				usr << "Congrats you found the Earth Scroll!"
				usr.hasearth=1
				switch(alert("Do you really want to read from the scroll?","[src]:","Yes","No"))
					if("Yes")
						if(usr.rank == "Leaf-Nin Chuunin")del(src)
						if(usr.rank == "Sand-Nin Chuunin")del(src)
						if(usr.rank == "Mist-Nin Chuunin")del(src)
						if(usr.INEXAM)
							usr.DieParty()
							usr.health = usr.maxhealth
							del(src)

				del(src)
turf
	Tower
		Enter(mob/m)
			if(!m.hasearth)
				m<<"You don't have the earth scroll"
				return
			if(!m.hasheaven)
				m<<"You don't have the heaven scroll"
				return
			if(m.hasearth)
				if(m.hasheaven)
					m.hasearth=0
					m.hasheaven=0
					m<<sound(0)
					if(prob(7))
						m.SOUNDINVITE()
					else
						m<<"You have escaped from orochimaru...If he bit you...It could have been fatal!"
					m.loc=locate(/turf/fight)
					m<<"You have passed Test #2, Get ready for Test #3 (Fight your Opponent, Wait for a MGM to match you up. If you don't listen to him you will automatically fail.)"




mob
	proc
		DieParty()
			if(src.INEXAM)
				src.INEXAM=0
				src.hasearth=0
				src.hasheaven=0
				src.correct=0
				src.taking=0
				src.verbs -= /mob/Exam/verb/Leave_Exam
				src<<"You have failed the exam!"
				spawn() src.SpawnV()



turf/Exam/Paper
	density=1
	weatherProof=1
	Click()
		if(!examstarted){usr<<"Exam hasn't started yet...";return}
		if(usr.taking){usr<<"You are already taking the test...";return}
		else
			sleep(1)
			usr.taking=1
			usr<<"You start the written exam!"
			switch(input("Question #1: Who is a part of the sound 5?", "Chuunin Exam - Written Test",text) in list ("A - Uzumaki","B - Uzumake","C - Uzimaki","Cheat"))
				if("A - Tayuya")
					usr<<"Question #1: Correct!";usr.correct++
				if("B - Uchiha Itachi")
					usr<<"Question #1: Failed!"
				if("C - Jeriaya")
					usr<<"Question #1: Failed!"
				if("Cheat")
					if(prob(50))
						usr<<"You where able to steal the answer without being caught!"
						usr.correct++
					else
						usr<<"SHIT YOU GOT CAUGHT! You have been kicked out of the exams!"
						usr.DieParty()
			if(!usr.INEXAM)return
			switch(input("Question #2: What orginization is Kakuzu in?", "Chuunin Exam - Written Test",text) in list ("A - ShadowBunshin No Jutsu","B - KageBunshin No Jutsu","C - NarutoBunshin No Jutsu","Cheat"))
				if("A - Sound orginization")
					usr<<"Question #2: Failed!"
				if("B - Akatsuki")
					usr<<"Question #2: Correct!";usr.correct++
				if("C - Hidden Waterfall orginization")
					usr<<"Question #2: Failed!"
				if("Cheat")
					if(prob(50))
						usr<<"You where able to steal the answer without being caught!"
						usr.correct++
					else
						usr<<"SHIT YOU GOT CAUGHT! You have been kicked out of the exams!"
						usr.DieParty()
			if(!usr.INEXAM)return
			switch(input("Question #3: Sasuke is an only child.", "Chuunin Exam - Written Test",text) in list ("A - False","B - True","Cheat"))
				if("A - False")
					usr<<"Question #3: Correct!";usr.correct++
				if("B - True")
					usr<<"Question #3: Failed!"
				if("Cheat")
					if(prob(50))
						usr<<"You where able to steal the answer without being caught!"
						usr.correct++
					else
						usr<<"SHIT YOU GOT CAUGHT! You have been kicked out of the exams!"
						usr.DieParty()
			if(!usr.INEXAM)return
			switch(input("Question #4: What is a nickname of the Uchiha clan?", "Chuunin Exam - Written Test",text) in list ("A - Arrogant","B - Genuises","Cheat"))
				if("A - Arrogant")
					usr<<"Question #3: Failed!"
				if("B - Genuises")
					usr<<"Question #3: Correct!";usr.correct++
				if("Cheat")
					if(prob(50))
						usr<<"You where able to steal the answer without being caught!"
						usr.correct++
					else
						usr<<"SHIT YOU GOT CAUGHT! You have been kicked out of the exams!"
						usr.DieParty()
			if(!usr.INEXAM)return
			switch(input("Question #4: Who / What is the Devil of the Hidden Mist's tool?", "Chuunin Exam - Written Test",text) in list ("A - Haku","B - Sword","Cheat"))
				if("B - Sword")
					usr<<"Question #3: Failed!"
				if("A - Haku")
					usr<<"Question #3: Correct!";usr.correct++
				if("Cheat")
					if(prob(50))
						usr<<"You where able to steal the answer without being caught!"
						usr.correct++
					else
						usr<<"SHIT YOU GOT CAUGHT! You have been kicked out of the exams!"
						usr.DieParty()
			if(!usr.INEXAM)return
			if(usr.correct<=3)
				usr.DieParty()
			if(usr.correct>=4)
				usr<<"You have passed Test #1, Get ready for Test #2 (FIND THE HEAVEN & EARTH SCROLLS IN THE FORBIDDEN FOREST OF DEATH....And one more thing...JUST DONT DIE!)"
				usr.loc=locate(/turf/exam)
				usr << sound('fight.mid',1)
mob/Tournament
	verb
		Jointournament()
			set category = "World Tournament"
			if(usr.dead){usr<<"You are in the hospital healing!";return}
			else if(usr.INEXAM)return
			else if(usr.petout){usr<<"You cannot while your pet / puppet is out!";return}
			else if(usr.level<=39){usr<<"You are too weak. You must be level 40 or higher.";return 0}
			if(usr.chuuninexam)
				if(ExamPlayers>10)
					ExamPlayers=0
					global.StartExam()
					return 0
				if(ExamPlayers<=9)
					ExamPlayers++
					usr << sound(null)
					usr.INEXAM=1
					usr.loc=locate(/turf/tournament)