#define HOUR	36000

turf/LAMPZ
	Lamptop
		icon = 'turfs.dmi'
		icon_state = "lamp1"
		layer = MOB_LAYER+55
		weatherProof=1
		luminosity=6


turf/LAMP
	Lampbot
		icon = 'turfs.dmi'
		icon_state = "lamp2"
		weatherProof=1
		density=1
		layer = MOB_LAYER+55

turf/LAMP/Area
	luminosity=6
	weatherProof=1




proc/DAYNIGHT()
	while(world)
		sleep(HOUR*3)
		var/obj/Night/O = new /obj/Night
		world<<"<b><font color=red>Night falls over the land.</b></font>"
		for(var/turf/T in world)
			if(!T.weatherProof) T.overlays += O
			else
				if(istype(T,/turf/LAMPZ))
					T.overlays -= O
					T.icon='turfs.dmi'
					T.icon_state="lit"
		sleep(HOUR*3)
		for(var/turf/T in world)
			if(!T.weatherProof) T.overlays -= O
			if(istype(T,/turf/LAMPZ))
				T.overlays -= O
				T.icon='turfs.dmi'
				T.icon_state="lamp1"
		world<<"<b><font color=red>The morning sun rises.</b></font>"

obj/Night
	icon='mist.dmi'
	icon_state="night"
	layer = MOB_LAYER+52
