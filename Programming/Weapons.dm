

obj/inventory
	Note
		name = "Exploding Note"
		icon = 'turfs.dmi'
		icon_state = "note"
		Click()
			if(!usr.notes) del(src)
			if(usr.allow_waterwalk)
				usr<<"Can't while converting chakra to your feet!"
				return
			usr<<"You set an exploding note down!"
			new /obj/note (locate(usr.x,usr.y,usr.z))
			usr.notes--



obj
	projc
		Kunai
			name = "Kunai"
			icon = 'icons/items/kunai.dmi'

		Shuriken
			name = "Shuriken"
			icon = 'icons/items/Shurikens.dmi'

		Needle
			name = "Throwing Needles"
			icon = 'Throwing Needle.dmi'


		NoteKunai
			name = "Exploding Kunai"
			icon = 'kunai.dmi'
			icon_state = "note"

