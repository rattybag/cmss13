/// A deleted queen eye left in a hud runtimes the next time a xeno with a client is deleted
/datum/unit_test/queen_eye_leaves_huds

/datum/unit_test/queen_eye_leaves_huds/Run()
	var/mob/living/carbon/xenomorph/queen/queen = allocate(/mob/living/carbon/xenomorph/queen)
	queen.mount_ovipositor()
	var/mob/hologram/queen/eye = new(queen.loc, queen)
	TEST_ASSERT(!QDELETED(eye), "queen eye was deleted as soon as it was made")

	var/datum/mob_hud/status_hud = GLOB.huds[MOB_HUD_XENO_STATUS]
	TEST_ASSERT(eye in status_hud.hudmobs, "queen eye was not added to the xeno status hud")

	qdel(eye)
	for(var/datum/mob_hud/hud in GLOB.huds)
		TEST_ASSERT(!(eye in hud.hudmobs), "deleted queen eye is still in [hud.type] hudmobs")
		TEST_ASSERT(!(eye in hud.hudusers), "deleted queen eye is still in [hud.type] hudusers")
