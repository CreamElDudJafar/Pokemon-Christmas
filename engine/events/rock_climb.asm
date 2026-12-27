UseRockClimb::
	opentext
	writetext RockClimbWallText
	waitbutton
	setval ROCK_CLIMB
	special CheckPartyForMove
	iffalse .Done
	writetext AskUseRockClimbText
	yesorno
	iffalse .Done
	checkflag ENGINE_EARTHBADGE
	iffalse .NeedBadge
	writetext UsedRockClimbText
	waitbutton
	closetext
	readvar VAR_FACING
	iftrue .ClimbUp

.ClimbDown:
	special SurfStartStep
	applymovement PLAYER, wMovementBuffer
	readmem wTileDown
	ifequal COLL_WALL, .ClimbDown
	special SurfStartStep
	applymovement PLAYER, wMovementBuffer
	end

.ClimbUp:
	special SurfStartStep
	applymovement PLAYER, wMovementBuffer
	readmem wTileUp
	ifequal COLL_WALL, .ClimbUp
	special SurfStartStep
	applymovement PLAYER, wMovementBuffer
	end

.Done:
	closetext
	end

.NeedBadge:
	writetext RockClimbBadgeText
	waitbutton
	closetext
	end

RockClimbWallText:
	text "A #MON might be"
	line "able to climb it."
	done

AskUseRockClimbText:
	text "Would you like to"
	line "use ROCK CLIMB?"
	done

RockClimbBadgeText:
	text "No! A new BADGE is"
	line "required!"
	done

UsedRockClimbText:
	text "Used ROCK CLIMB!"
	done
