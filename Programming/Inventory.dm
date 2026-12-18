/obj/inventory
	snowclothes
		name = "Snow Jacket"
		icon = 'icons/player/snow clothes.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/snow clothes.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'icons/player/snow clothes.dmi'
					usr << "You wear the [src.name]."
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."
/obj/inventory
	hyuugaoutfit
		name = "Hyuuga outfit"
		icon = 'icons/player/Hyuuga Karuson.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/Hyuuga Karuson.dmi'
					usr << "You take off the [src.name]."
				else
					if(usr.Clan == "Hyuuga")
						src.worn = 1
						usr.overlays += 'icons/player/Hyuuga Karuson.dmi'
						usr << "You put on the [src.name]."
					else
						usr<<"Dude you have to be a part of this clan to wear this man..."
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."
	Kibasoutfit
		name = "Inuzuka outfit"
		icon = 'icons/player/Kiba.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/Kiba.dmi'
					usr << "You Take off the [src.name]."
				else
					if(usr.Clan == "Inuzuka")
						src.worn = 1
						usr.overlays += 'icons/player/Kiba.dmi'
						usr << "You wear the [src.name]."
					else
						usr<<"You are not in this clan, You can't wear it!"
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."

	Headband
		name = "Shinobi Head Protecter"
		icon = 'icons/player/headband.dmi'
		var/worn = 0
		Click()
			if(src.worn)
				src.worn = 0
				src.headband=0
				usr.overlays -= 'icons/player/headband.dmi'
				usr << "You remove the [src.name]."
			else
				src.worn = 1
				src.headband=1
				usr.overlays += 'icons/player/headband.dmi'
				usr << "You wear the [src.name]."

	Shades
		name = "Shades"
		icon = 'icons/player/Shades.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/Shades.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'icons/player/Shades.dmi'
					usr << "You wear the [src.name]."
		verb/Drop()
			set category=null
			if(src.worn)
				usr<<"Can't drop when equipped!"
			else
				view(3)<<"[usr] drops [src.name]."
				src.Move(usr.loc)
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."

	Sandals
		name = "Sandals"
		icon = 'icons/player/blacksandels.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/blacksandels.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'icons/player/blacksandels.dmi'
					usr << "You wear the [src.name]."
		verb/Drop()
			set category=null
			if(src.worn)
				usr<<"Can't drop when equipped!"
			else
				view(3)<<"[usr] drops [src.name]."
				src.Move(usr.loc)
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."

	BigHat
		name = "Big Hat"
		icon = 'icons/player/Big Hat.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/Big Hat.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'icons/player/Big Hat.dmi'
					usr << "You wear the [src.name]."
		verb/Drop()
			set category=null
			if(src.worn)
				usr<<"Can't drop when equipped!"
			else
				view(3)<<"[usr] drops [src.name]."
				src.Move(usr.loc)
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."


	GaaraOutfit
		name = "Sand Gourd"
		icon = 'icons/player/Garra Gourd.dmi'
		icon_state="pic"
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/Garra Gourd.dmi'
					usr << "You remove the [src.name]."
				else
					if(usr.Clan == "Non Clan")
						src.worn = 1
						usr.overlays += 'icons/player/Garra Gourd.dmi'
						usr << "You wear the [src.name]."
					else
						usr<<"You are not in this clan, You can't wear it!"


		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."


	shinosoutfit
		name = "Aburame Outfit"
		icon = 'icons/player/Shino Out Fit.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/Shino Out Fit.dmi'
					usr << "You remove the [src.name]."
				else
					if(usr.Clan=="Aburame")
						src.worn = 1
						usr.overlays += 'icons/player/Shino Out Fit.dmi'
						usr << "You wear the [src.name]."
					else
						usr<<"You are not in this clan, You can't wear it!"
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."


	sasukeoutfit
		name = "Uchiha Outfit"
		icon = 'icons/player/Sasuke Outfit.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/Sasuke Outfit.dmi'
					usr << "You remove the [src.name]."
				else
					if(usr.Clan=="Uchiha")
						src.worn = 1
						usr.overlays += 'icons/player/Sasuke Outfit.dmi'
						usr << "You wear the [src.name]."
					else
						usr<<"You are not in this clan, You can't wear it!"
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."

	narutooutfit
		name = "Naruto Outfit"
		icon = 'icons/player/Naruto.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/Naruto.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'icons/player/Naruto.dmi'
					usr << "You wear the [src.name]."
		verb/Drop()
			set category=null
			if(src.worn)
				usr<<"Can't drop when equipped!"
			else
				view(3)<<"[usr] drops [src.name]."
				src.Move(usr.loc)
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."

	robe
		name = "Stealth Robe"
		icon = 'icons/player/Robe.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/Robe.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'icons/player/Robe.dmi'
					usr << "You wear the [src.name]."
		verb/Drop()
			set category=null
			if(src.worn)
				usr<<"Can't drop when equipped!"
			else
				view(3)<<"[usr] drops [src.name]."
				src.Move(usr.loc)
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."


	Demoncloak
		name = "Demon Brother's cloak & claw"
		icon = 'icons/player/Demoncloak.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/Demoncloak.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'icons/player/Demoncloak.dmi'
					usr << "You wear the [src.name]."
		verb/Drop()
			set category=null
			if(src.worn)
				usr<<"Can't drop when equipped!"
			else
				view(3)<<"[usr] drops [src.name]."
				src.Move(usr.loc)
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."
	Demonheadband
		name = "Demon Brother's headband (double horned)"
		icon = 'icons/player/Demonband1.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/Demonband1.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'icons/player/Demonband1.dmi'
					usr << "You wear the [src.name]."
		verb/Drop()
			set category=null
			if(src.worn)
				usr<<"Can't drop when equipped!"
			else
				view(3)<<"[usr] drops [src.name]."
				src.Move(usr.loc)
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."
	Medkit
		name = "Medical Kit"
		icon = 'icons/player/med.dmi'
		Click()
			if(src in usr.contents)
				if(usr.maxhealth<=150)
					if(usr.health<=49)
						usr.health+=20
						oview(6)<<"[usr] uses [src.name]"
						del(src)
				else
					if(usr.health<=usr.maxhealth)
						usr.health+=10
						oview(6)<<"[usr] uses [src.name]"
						del(src)
		verb/Drop()
			set category=null
			src.Move(usr.loc)
			view(3)<<"[usr] drops [src.name]."
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."



	Jounin
		name = "ChuuNiN Vest"
		icon = 'icons/player/jsuit.dmi'
		icon_state="J"
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/jsuit.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'icons/player/jsuit.dmi'
					usr << "You wear the [src.name]."
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."

	ANBUGRUNT
		name = "ANBU Grunt Mask"
		icon = 'icons/player/anbumask.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/anbumask.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'icons/player/anbumask.dmi'
					usr << "You wear the [src.name]."
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."

	ANBULT
		name = "ANBU Mask (2)"
		icon = 'icons/player/anbu_mask_02.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/anbu_mask_02.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'icons/player/anbu_mask_02.dmi'
					usr << "You wear the [src.name]."
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."

	ANBUELITE
		name = "ANBU Cloak"
		icon = 'icons/player/ANBUattacksuit.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/ANBUattacksuit.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'icons/player/ANBUattacksuit.dmi'
					usr << "You wear the [src.name]."
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."

	Yenny
		name = "Yen"
		icon = 'icons/player/Yen.dmi'
		Click()
			switch(alert("Do what with yen?","Choose...","How much?","Lend","Nevermind"))
				if("How much?")
					usr<<"You have [usr.Yen] Yen!"
				if("Lend")
					usr<<"Go to the banker to lend players money!"

	Shirt
		name = "Customizable Shirt"
		icon = 'icons/player/shirt.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					var/custom = 'icons/player/shirt.dmi'
					custom += rgb(src.customred,src.customgreen,src.customblue)
					usr.overlays -= custom
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					var/custom = 'icons/player/shirt.dmi'
					custom += rgb(src.customred,src.customgreen,src.customblue)
					usr.overlays += custom
					usr << "You wear the [src.name]."
		verb/Drop()
			set category=null
			if(src.worn)
				usr<<"Can't drop when equipped!"
			else
				view(3)<<"[usr] drops [src.name]."
				src.Move(usr.loc)
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."
		verb/SetCustomColor()
			set category=null
			var/cred = input("How much red do you want in your [src]? (255 is the highest #)") as num
			var/cgreen = input("How much green do you want in your [src]? (255 is the highest #)") as num
			var/cblue = input("How much blue do you want in your [src]? (255 is the highest #)") as num
			if(cred>255){usr<<"The color red is over 255, The number cannot go over 255!";return}
			if(cgreen>255){usr<<"The color green is over 255, The number cannot go over 255!";return}
			if(cblue>255){usr<<"The color blue is over 255, The number cannot go over 255!";return}
			src.customred = cred
			src.customgreen = cgreen
			src.customblue = cblue


	Pants
		name = "Customizable Pants"
		icon = 'icons/player/pants.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					var/custom = 'icons/player/pants.dmi'
					custom += rgb(src.customred,src.customgreen,src.customblue)
					usr.overlays -= custom
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					var/custom = 'icons/player/pants.dmi'
					custom += rgb(src.customred,src.customgreen,src.customblue)
					usr.overlays += custom
					usr << "You wear the [src.name]."
		verb/Drop()
			set category=null
			if(src.worn)
				usr<<"Can't drop when equipped!"
			else
				view(3)<<"[usr] drops [src.name]."
				src.Move(usr.loc)
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."
		verb/SetCustomColor()
			set category=null
			var/cred = input("How much red do you want in your [src]? (255 is the highest #)") as num
			var/cgreen = input("How much green do you want in your [src]? (255 is the highest #)") as num
			var/cblue = input("How much blue do you want in your [src]? (255 is the highest #)") as num
			if(cred>255){usr<<"The color red is over 255, The number cannot go over 255!";return}
			if(cgreen>255){usr<<"The color green is over 255, The number cannot go over 255!";return}
			if(cblue>255){usr<<"The color blue is over 255, The number cannot go over 255!";return}
			src.customred = cred
			src.customgreen = cgreen
			src.customblue = cblue


	Shuriken
		name = "Giant Shuriken"
		icon = 'icons/player/Shuriken.dmi'
		var/worn = 0
		icon_state="s"
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/Shuriken.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'icons/player/Shuriken.dmi'
					usr << "You wear the [src.name]."
		verb/Drop()
			set category=null
			if(src.worn)
				usr<<"Can't drop when equipped!"
			else
				view(3)<<"[usr] drops [src.name]."
				src.Move(usr.loc)
		verb/Get()
			set src in oview(1)
			Move(usr)

	AkaCloak
		name = "Akatsuki Cloak"
		icon = 'icons/player/akacloak.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/akacloak.dmi'
					usr << "You remove the [src.name]."
				else
					if(usr.village=="Missing-NiN")
						src.worn = 1
						usr.overlays += 'icons/player/akacloak.dmi'
						usr << "You wear the [src.name]."
					else
						del(src)
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."
	AkaHat
		name = "Akatsuki Hat"
		icon = 'icons/player/akahat.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/akahat.dmi'
					usr << "You remove the [src.name]."
				else
					if(usr.village=="Missing-NiN")
						src.worn = 1
						usr.overlays += 'icons/player/akahat.dmi'
						usr << "You wear the [src.name]."
					else
						del(src)
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."


	HeroWater
		name = "Hero Water"
		icon = 'icons/player/waterglass.dmi'
		Click()
			if(src in usr.contents)
				if(usr.Tessenka){src<<"You must revert from Tessenka before this!";return 0}
				if(usr.ByakuganUse){src<<"You must revert from Byakugan before this!";return 0}
				if(usr.SharinganUse){src<<"You must revert from Sharingan before this!";return 0}
				if(usr.MangekyouUse){src<<"You must revert from Sharingan before this!";return 0}
				if(usr.Cseal){src<<"You must revert from the cursed-seal before this!";return 0}
				if(usr.KyuubiUse){src<<"You must revert before this!";return 0}
				if(usr.ShukakuUse){return 0}
				if(usr.shimon){usr<<"Cannot in gates!";return 0}
				if(usr.kyomon){usr<<"Cannot in gates!";return 0}
				if(usr.tomon){usr<<"Cannot in gates!";return 0}
				if(usr.sheimon){usr<<"Cannot in gates!";return 0}
				if(usr.keimon){usr<<"Cannot in gates!";return 0}
				if(usr.shomon){usr<<"Cannot in gates!";return 0}
				if(usr.kumon){usr<<"Cannot in gates!";return 0}
				if(usr.kaimon){usr<<"Cannot in gates!";return 0}
				if(usr.seimon){usr<<"Cannot in gates!";return 0}
				if(usr.Clan=="Uchiha") del(src)
				if(!usr.usedhero&&usr.stamina>=5)
					usr.usedhero=1
					if(usr.village=="Hidden Village Of Waterfall")
						if(usr.Cseal){usr<<"You must revert from the cursed-seal before using this!";return 0}
						if(usr.MangekyouUse){usr<<"You must revert from the mangekyou before using this!";return 0}
						if(usr.KyuubiUse){usr<<"You must revert before using this!";return 0}
						if(usr.ShukakuUse){return 0}
						if(usr.SharinganUse){usr<<"You must revert from Sharingan before using this!";return 0}
						if(usr.ByakuganUse){usr<<"You must revert from byakugan before using this!";return 0}
						else
							usr<<"You drink the hero water!"
							sleep(10)
							usr.stamina = usr.stamina * (rand(4,5))
							usr.chakra = usr.chakra * (rand(4,5))
							sleep(300)
							usr<<"The hero water wears off!"
							usr.stamina=0
							usr.chakra=0
							sleep(300)
							usr.usedhero=0
					else
						usr<<"You can't drink this, you are not a water-fall native!"
						usr.usedhero=0
						del(src)
						..()

				else
					usr<<"You already drank the water!"
					..()



	SnowChakra
		name = "Chakra Control Suit"
		icon = 'icons/player/chakra armor.dmi'
		Click()
			if(src in usr.contents)
				if(usr.Tessenka){src<<"You must revert from Tessenka before this!";return 0}
				if(usr.ByakuganUse){src<<"You must revert from Byakugan before this!";return 0}
				if(usr.SharinganUse){src<<"You must revert from Sharingan before this!";return 0}
				if(usr.MangekyouUse){src<<"You must revert from Sharingan before this!";return 0}
				if(usr.Cseal){src<<"You must revert from the cursed-seal before this!";return 0}
				if(usr.KyuubiUse){src<<"You must revert before this!";return 0}
				if(usr.ShukakuUse){return 0}
				if(usr.shimon){usr<<"Cannot in gates!";return 0}
				if(usr.kyomon){usr<<"Cannot in gates!";return 0}
				if(usr.tomon){usr<<"Cannot in gates!";return 0}
				if(usr.sheimon){usr<<"Cannot in gates!";return 0}
				if(usr.keimon){usr<<"Cannot in gates!";return 0}
				if(usr.shomon){usr<<"Cannot in gates!";return 0}
				if(usr.kumon){usr<<"Cannot in gates!";return 0}
				if(usr.kaimon){usr<<"Cannot in gates!";return 0}
				if(usr.seimon){usr<<"Cannot in gates!";return 0}
				if(usr.Clan=="Uchiha") del(src)
				if(!usr.usedhero&&usr.stamina>=5)
					usr.usedhero=1
					if(usr.village=="Snow Village")
						if(usr.Cseal){usr<<"You must revert from the cursed-seal before using this!";return 0}
						if(usr.MangekyouUse){usr<<"You must revert from the mangekyou before using this!";return 0}
						if(usr.KyuubiUse){usr<<"You must revert before using this!";return 0}
						if(usr.ShukakuUse){return 0}
						if(usr.SharinganUse){usr<<"You must revert from Sharingan before using this!";return 0}
						if(usr.ByakuganUse){usr<<"You must revert from byakugan before using this!";return 0}
						else
							usr<<"You activate the suit!"
							sleep(10)
							usr.overlays+='chakra armor.dmi'
							usr.stamina = usr.stamina * (rand(4,5))
							usr.chakra = usr.chakra * (rand(4,5))
							usr.usedhero=1
							sleep(300)
							usr.overlays-='chakra armor.dmi'
							usr<<"The core over heats in the suit."
							usr.stamina=0
							usr.chakra=0
							sleep(300)
							usr.usedhero=0
				else
					usr<<"You already activated the suit!"
					..()


	naaraoutfit
		name = "Nara Clothing"
		icon = 'icons/player/Nara outfit Karuson.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/Nara outfit Karuson.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'icons/player/Nara outfit Karuson.dmi'
					usr << "You wear the [src.name]."
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."
	sandoutfit
		name = "Sand Clothing"
		icon = 'icons/player/Sand Karuson.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/Sand Karuson.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'icons/player/Sand Karuson.dmi'
					usr << "You wear the [src.name]."
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."

	leeoutfit
		name = "Maito Suit"
		icon = 'icons/player/Maito Karuson.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/Maito Karuson.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'icons/player/Maito Karuson.dmi'
					usr << "You wear the [src.name]."
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."

/obj/inventory
	HakuCloth
		name = "Haku outfit"
		icon = 'icons/player/Haku Clothes.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/Haku Clothes.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'icons/player/Haku Clothes.dmi'
					usr << "You wear the [src.name]."
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."

/obj/inventory
	HakuMask
		name = "Haku Mask"
		icon = 'icons/player/Haku mask2.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/Haku mask2.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'icons/player/Haku mask2.dmi'
					usr << "You wear the [src.name]."
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."

/obj/inventory
	SoundCloths
		name = "Sound outfit"
		icon = 'icons/player/Sound Cloths.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/Sound Cloths.dmi'
					usr << "You remove the [src.name]."
				else
					if(usr.village == "Sound Village")
						src.worn = 1
						usr.overlays += 'icons/player/Sound Cloths.dmi'
						usr << "You wear the [src.name]."
					else
						usr<<"You are not in this village, You can't wear it!"
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."

/obj/inventory
	KaguyaCloths
		name = "Kaguya Cloths"
		icon = 'icons/player/Kaguya Clothes.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/Kaguya Clothes.dmi'
					usr << "You remove the [src.name]."
				else
					if(usr.Clan == "Kaguya")
						src.worn = 1
						usr.overlays += 'icons/player/Kaguya Clothes.dmi'
						usr << "You wear the [src.name]."
					else
						usr<<"You are not in this clan, You can't wear it!"
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."
/obj/inventory
	KH
		name = "Kakashi Headband"
		icon = 'icons/player/KakashiBand.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'icons/player/KakashiBand.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'icons/player/KakashiBand.dmi'
					usr << "You wear the [src.name]."
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."

	KisameSWORD
		name = "Kisame's Sword"
		icon = 'icons/player/KisamesSword.dmi'
		icon_state="kissme"
		Click()
			if(src in usr.contents)
				if(usr.Tessenka){src<<"You must revert from Tessenka before this!";return 0}
				if(usr.ByakuganUse){src<<"You must revert from Byakugan before this!";return 0}
				if(usr.SharinganUse){src<<"You must revert from Sharingan before this!";return 0}
				if(usr.MangekyouUse){src<<"You must revert from Sharingan before this!";return 0}
				if(usr.Cseal){src<<"You must revert from the cursed-seal before this!";return 0}
				if(usr.KyuubiUse){src<<"You must revert before this!";return 0}
				if(usr.ShukakuUse){return 0}
				if(usr.shimon){usr<<"Cannot in gates!";return 0}
				if(usr.kyomon){usr<<"Cannot in gates!";return 0}
				if(usr.tomon){usr<<"Cannot in gates!";return 0}
				if(usr.sheimon){usr<<"Cannot in gates!";return 0}
				if(usr.keimon){usr<<"Cannot in gates!";return 0}
				if(usr.shomon){usr<<"Cannot in gates!";return 0}
				if(usr.kumon){usr<<"Cannot in gates!";return 0}
				if(usr.kaimon){usr<<"Cannot in gates!";return 0}
				if(usr.seimon){usr<<"Cannot in gates!";return 0}
				if(!usr.usedhero&&usr.stamina>=5)
					usr.usedhero=1
					if(usr.Cseal){usr<<"You must revert from the cursed-seal before using this!";return 0}
					if(usr.MangekyouUse){usr<<"You must revert from the mangekyou before using this!";return 0}
					if(usr.KyuubiUse){usr<<"You must revert before using this!";return 0}
					if(usr.ShukakuUse){return 0}
					if(usr.SharinganUse){usr<<"You must revert from Sharingan before using this!";return 0}
					if(usr.ByakuganUse){usr<<"You must revert from byakugan before using this!";return 0}
					else
						usr<<"You activate the sealed chakra in Kisame's sword.!"
						sleep(10)
						usr.overlays+='icons/player/KisamesSword.dmi'
						usr.stamina = usr.stamina * (rand(4,5))
						usr.chakra = usr.chakra * (rand(4,5))
						sleep(300)
						usr.overlays-='icons/player/KisamesSword.dmi'
						usr<<"The swords chakra feed wears off!"
						usr.stamina=0
						usr.chakra=0
						sleep(300)
						usr.usedhero=0

				else
					usr<<"You already activated this!"
					..()



	Gloves
		name = "Customizable Gloves"
		icon = 'icons/player/Custom Gloves.dmi'
		var/worn = 0
		Click()
			if(src in usr.contents)
				if(src.worn)
					src.worn = 0
					var/custom = 'icons/player/Custom Gloves.dmi'
					custom += rgb(src.customred,src.customgreen,src.customblue)
					usr.overlays -= custom
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					var/custom = 'icons/player/Custom Gloves.dmi'
					custom += rgb(src.customred,src.customgreen,src.customblue)
					usr.overlays += custom
					usr << "You wear the [src.name]."
		verb/Drop()
			set category=null
			if(src.worn)
				usr<<"Can't drop when equipped!"
			else
				view(3)<<"[usr] drops [src.name]."
				src.Move(usr.loc)
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."
		verb/SetCustomColor()
			set category=null
			var/cred = input("How much red do you want in your [src]? (255 is the highest #)") as num
			var/cgreen = input("How much green do you want in your [src]? (255 is the highest #)") as num
			var/cblue = input("How much blue do you want in your [src]? (255 is the highest #)") as num
			if(cred>255){usr<<"The color red is over 255, The number cannot go over 255!";return}
			if(cgreen>255){usr<<"The color green is over 255, The number cannot go over 255!";return}
			if(cblue>255){usr<<"The color blue is over 255, The number cannot go over 255!";return}
			src.customred = cred
			src.customgreen = cgreen
			src.customblue = cblue

/obj/inventory
	GasMask

		name="Gas Mask"
		icon = 'icons/items/gasmask.dmi'

		Click()
			if(src in usr:contents)
				if(usr.ga_eq == 0)
					if(usr.ga == 0)
						usr.overlays += 'gasmask.dmi'
						usr << "You have equiped the: <u>[src]</u>."
						suffix = "(Worn)"
						usr.ga = 1
						usr.ga_eq = 1
						src.equiped = 1
				else
					if(usr.ga == 1)
						if(src.equiped == 1)
							usr.overlays -= 'gasmask.dmi'
							usr << "You have unequiped the: <u>[src]</u>."
							suffix = null
							usr.ga = 0
							usr.ga_eq = 0
							src.equiped = 0
						else
							usr << "Error: </b>You may only have one of: <u>[src.name]</u> equiped."
							return



