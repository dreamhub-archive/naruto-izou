mob/Puppets
	verb
		AttackP(mob/M in oview(4))
			set category="Puppets"
			set name="Attack"
			if(usr.INHIJUTSU){usr<<"Cannot attack, You are locked into Mirrors!";return}
			if(usr.INKAGE){usr<<"You are being binded by a strange force!";return}
			if(usr.rest){usr<<"Not while resting!";return}
			if(M.INSUNA){usr<<"You cannot break through their barrior!";return}
			if(M.INHIJUTSU){usr<<"Cannot attack, They are locked into Mirrors!";return}
			if(M.npc){usr<<"Cannot attack an NPC!";return}
			if(M.level<=5){usr<<"Cannot attack shinobi under level 5!";return}
			var/damage = usr.atkstr/5+usr.Def/2
			if(!usr)return
			if(usr.canasshou)
				usr<<"You just attacked, wait 10 seconds..."
				return 0
			else
				if(usr.petout)
					M.health-=damage
					usr.canasshou=1
					view(4)<<"[usr.name]'s Puppet Attacks [M]!"
					usr.deathcheck(M)
					sleep(100)
					usr.canasshou=0
mob/Puppets
	verb
		Follow()
			set category="Puppets"
			set name="Follow Me"
			for(var/mob/Pets/Puppet/P)
				if(P.owner==usr)
					P.followner=1
					P.StartAI()




mob
	Pets
		Puppet
			icon = 'icons/enemies/puppet.dmi'
			New()
				spawn() StartAI()
			proc/StartAI()
				for(var/mob/M in oview(src,6))
					if(src.followner)
						if(src.owner == M)
							walk_to(src,M,6)



/obj/inventory
	Puppet
		name = "Puppet"
		icon = 'icons/enemies/puppet.dmi'
		Click()
			if(usr.allow_waterwalk)
				usr<<"You cannot put your puppet out at this time..."
				return 0
			else
				if(usr.petout)
					usr << "You put away the [src.name]."
					usr.petout=0
					usr.verbs -= /mob/Puppets/verb/AttackP
					usr.verbs -= /mob/Puppets/verb/Follow
					for(var/mob/Pets/Puppet/P)
						if(P.owner==usr)
							del(P)
				else
					usr << "You put out the [src.name]."
					usr.verbs += typesof(/mob/Puppets/verb)
					var/mob/Pets/Puppet/E=new(locate(usr.x+1,usr.y,usr.z))
					E.owner=usr
					E.name="[usr.name]'s Puppet"
					usr.petsummon=1
					E.level=usr.level
					E.village=usr.village
					E.Clan=usr.Clan
					E.rank=usr.rank
					E.chuuninexam=usr.chuuninexam
					E.atkstr=usr.atkstr
					E.Def=usr.Def
					usr.petout=1
		verb/Get()
			set src in oview(1)
			Move(usr)
			view(3)<<"[usr] picks up [src.name]."
		verb/Drop()
			set category=null
			if(usr.petout)
				usr<<"Can't drop when puppet is out!"
			else
				view(3)<<"[usr] drops [src.name]."
				src.Move(usr.loc)