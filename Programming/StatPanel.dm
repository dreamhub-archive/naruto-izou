mob
	var

		stam_meter
		chakra_meter
		health_meter
	Stat()
		if(!src.login)return
		statpanel("Stats")
		usr.health_meter = "[num2text(round(usr.health,1),7)]/[num2text(round(usr.maxhealth,1),7)]"
		usr.chakra_meter = "[num2text(round(usr.chakra,1),7)]/[num2text(round(usr.maxchakra,1),7)]"
		usr.stam_meter = "[num2text(round(usr.stamina,1),7)]/[num2text(round(usr.maxstam,1),7)]"
		stat("Rank: [usr.rank]")
		stat("Village: [usr.village]")
		stat("Clan: [usr.Clan]")
		stat("Location: [usr.x],[usr.y]")
		stat("Current Quest Objective: [usr.currentquest]")
		stat("Completed Quests: [usr.totalquests]")
		stat("")
		stat("Skills")
		stat("")
		stat("Level: [usr.level]")
		stat("Health: [usr.health_meter]")
		stat("Chakra: [usr.chakra_meter]")
		stat("Stamina: [usr.stam_meter]")
		stat("Experience:[num2text(round(usr.exp,1),50)]")
		stat("Exp Needed :[num2text(round(usr.expnext,1),50)]")
		stat("Speed: [num2text(round(usr.speed,1),7)]")
		stat("Strength: [num2text(round(usr.atkstr,1),7)]")
		stat("Defense: [num2text(round(usr.Def,1),7)]")
		stat("Kills: [num2text(round(usr.kills,1),7)]")
		stat("Deaths: [num2text(round(usr.deaths,1),7)]")
		stat("Skill Points: [num2text(round(usr.points,1),7)]")
		stat("Yen: [usr.Yen]")
		statpanel("Backpack",src.contents)
