set rapphrases {
{"Got a letter from the govn't the other day"
"I opened it and read it - it said they were suckers"}

{"I opened the door."
"There were bitches galore, and at least a score of whores on the floor."}

{"Drive by shootin, I shot homeboy"
"Bullet in the head I shot homeboy"}

{"Which came first the chicken or the egg"
"First I egged the chicken then I ate his leg"}

{"What you wanna do? (What YOU wanna do?)"
"I got the gauge, a uzi, and the mothafuckin 22"}

{"Drivin down the street in my 64"
"Jockin the bitches, slappin the hos"}

{"I didn't even have to use my AK."
"I gotta say it was a good day."}

{"Chillin on the corner, the beats real sweet"
"Tunes in the box, the beats real sweet"}

{"Some of them try to rhyme but they can't rhyme like this"
"Some of them try to rhyme but they can't rhyme like this"
"Some of them try to rhyme but they can't rhyme like this"
"Some of them try to rhyme but they can't."}

{"Got a 10inch cock and a 9m glock"}

{"Left my wallet in El Segundo left my wallet in El Segundo"
"Gotta get it gotta gotta get it."}

{"Like a magician who draws a rabbit out a hat, son"
"I'm drawin' more, like a 44-Magnum"}

{"Phony rappers who do not write"
"Phony rappers who do not excite"
"Phony rappers, check it out, aight"}

{"While you live fables, unstable, acting very radical"
"Projecting like you're hard, when in fact you're quite vaginal"}

{"Killas be quiet, my nigga bring the riots"
"Tough talk, tough walk, that shit is tired."}

{"See some nice breasts in the West"
"Smoke some nice cess in the West"}

{"Now check it, check it out, blah, blah, blah, blah, blah, that's what he said"
"Then I came back and just fucked up his head"}

{"Aimin' to please while I'm killin' MC's"
"Imma keep on hittin' you with rough LP's"}

{"Like ham in a pan, wrap him up in Saran"
"Kidnap him and slap him up inside of a van"}

{"First you was down with the AK,"
"and now I see you on a video with Michel'le?"
"Lookin' like straight bozos."
"I saw it comin', thats why I went solo"}

{"Gang-banged by your manager, fella,"
"Gettin' money out your ass, like a mothafuckin' ReadyTeller."}

{"Right, right, what up niggaz, how y'all, it's Nasty the villian"
"I'm still writin rhymes but besides that I'm chillin"}

{"Murder was the case that they gave me"
"Dear God, I wonder can you save me?"}

{"Head away, sent away, get away Snoop's got a gun,"
"And he's lookin' for the cops who set him up in '86"}

{"I guess I gots to load the glock again."
"Hit 'im with the hollow points and watch him spin."}

{"I like big butts and I can not lie"
"You other brothers can't deny"}

{"If you wanna role in my Mercedes (yeah)"
"Then turn around"
"Stick it out"
"Even white boys got to shout"}

{"Escaped alive though the car was battered,"
"rat-a-tat-tatted and all the cops scattered,"}

{"You, can't, see, the D-O-double-G, cuz that be me"
"I'm servin um, swervin in the Coupe"
"The Lexus, flexes, from Long Beach to Texas"
"Sexist, hoes, they wanna get with this"
"Cuz Snoop Dogg is the shit, biiiiiyatch!"}

{"Rat-a-tat-tat that ASS, biiiyatch"}

{"If Jesus Christ, was shot in the head with no respect"
"We'd all have little gold guns around our neck"}

{"Keep my hair like this, got no time for Jheri curls"
"Attractin only women, got no time for little girls"}

{"Criminal minded, you've been blinded"
"Lookin for a style like mine you can't find it"}

{"Here is a bachelor comin' straight at ya."
"I see trim and bag it, take it home and rag it,"}

{"I drink Brass Monkey and I rock well"
"I got a Castle in Brooklyn - that's where I dwell"}

{"We like to hang, torture then slaughter"
"All sucker MC's, who proceed to intrude"
"E said (let em slide), say what but I'm in the mood"
"for dishin and dismissin, all those who don't listen"}

{"To maintain and explain, but never sound the same"
"And when it comes to do this, very few remain"}

{"I'm the king of rock, there is none higher"
"Sucker MC's should call me sire"
"To burn my kingdom, you must use fire"
"I won't stop rockin' till I retire"}

{"You talk about people, you don't even know"
"And you talk about places, you NEVER go"}

{"Throw your hands up in the sky"
"And wave 'em 'round from side to side"
"And if youdeserve a break tonight"
"Somebody say alright!"}

{"I am a nightmare walking psychopath talking"
"king of my jungle just a gangster stalking"}

{"I'll never get a Grammy, so fuck the G"
"All I need is  crowd, and my M-I-C"}

{"I am woman, hear me roar"
"When I grab the mic it's never a bore"}

{"Back as kids we used to kiss when we played truth or dare."
"Now she's more sophisticated, highly edu-ma-cated, not at all over-rated."
"I think I need a prayer"}

{"I got a letter from the dmv"
"the other day"
"I opened and read it"
"it said they were suckers"}

{"I checked for keys and started to step"
"What do you know, my wallet I forget"
}

{"Yo, you fourteen carat gold slum computer wizard"
"Tappin inside my rap vein causes blizzards"
"Do I like the kills for ice trife like botta digits"
"Gorillas injected with strength of eighty midgets"}

{"Yo, yo"
"Take out the rap kingpin, the black Jesus"
"I know a few niggaz sniff coke, it cause seizures"
"Peace to half-moon Caesars"
"and all the bitches in the bleachers"
"Hot weather sex on the beaches"
}

{"The bionic microphone is stacked mechanic"
"Move like a bunch of Mexicans with bandanas"
}

{"Like anchors on ships flooded wit all diamond chips"
"Back pockets: two clips - four-fifths wit rubber grips"
}

{"Scriptures hit the body like sawed off shotties" 
"Like my hair notty and my nosepiece snotty" 
"Fuck a nigga hottie, that whole pussy probably" 
"Burn like the deserts of Mogabi, for real"
}

{"Save the Princess quick"
"Because she wants the dick"
"And if you let her free"
"You"
"get"
"the pussy"
}

{"I grab my keyboard"
"I grab my glock"
"I dismount your girlfriend"
"and I mount /proc"
}

{"You ever have big dreams of makin' big green?"
"Big shot, heavy hitter on the mainstream"
"You wanna look trendy in the Bentley"
"Be a star and never act friendly"
}

# End
}

set rapenabled 1
proc pub_rapenable {nick uhost handle chan args} {
  global rapenabled
  if {![isop $nick $chan]} {
        putchan $chan  "You don't have that kind of swing."
	return 1;
  }
  if { $args == "enable" || $args == 1 } {
        set rapenabled 1
        putchan $chan  "  rap enabled"
  }
  if { $args == "disable" || $args == 0 } {
        set rapenabled 0
        putchan $chan  " rap disabled"
  }
  return 1
}

bind pub - !setrap pub_rapenable
bind pub - !rap pub_rapenable

proc pub_rap {nick uhost handle chan args} {
  global rapphrases botnick channel rapenabled
  if {$rapenabled} {
    set i [rand [llength $rapphrases]]
    set outputiz [lindex $rapphrases $i]
#   putchan $chan  "len: $length i: $i"
    foreach line $outputiz {
      putserv "PRIVMSG $chan :** $line"
    }
  }
}

bind pubm - "* rap *" pub_rap
bind pubm - "rap *" pub_rap
bind pubm - "* rap" pub_rap

putlog "- rap.tcl loaded"
