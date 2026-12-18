mob
	Pets
		Dog
			icon = 'icons/enemies/enemies.dmi'
			icon_state="dog"
			New()
				spawn() StartAI()
			proc/StartAI()
				for(var/mob/M in oview(src))
					if(src.owner == M) walk_to(src,M,2)
					else if(src.village==M.village) return
					else src.Attack(M)



mob/Jutsu/verb/SummonPet()
	set category="Ninjutsu"
	set name = "Summon Pet"
	if(usr.petout){usr<<"Your pet is already summoned!";return}
	var/mob/Pets/Dog/E = new /mob/Pets/Dog (locate(usr.x+1,usr.y,usr.z))
	E.owner=usr
	E.name="[usr]'s Dog"
	E.village=usr.village
	E.Clan=usr.Clan
	E.rank=usr.rank
	E.level=usr.level
	E.chuuninexam=usr.chuuninexam
	E.atkstr=usr.atkstr
	E.Def=usr.Def
	usr<<"[E.name] was summoned!"
	usr.petout=1
