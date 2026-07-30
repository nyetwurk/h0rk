# bind pub - !seen pub:seen

# respond to "scrim" on a channel :)
set annoying 0
proc pub_scrimmage {nick uhost hand chan text} {
  global annoying
    if { $annoying } {
putchan $chan "\[I'm 12\] would be happy to play your clan.  Please email fruit@im12.curtisfong.org for info."
}
return 1
}
bind pubm - "*scrim*" pub_scrimmage


# respond to "match" on a channel :)
proc pub_match {nick uhost hand chan text} {
  global annoying
  if { $annoying } {
    putchan $chan "\[I'm 12\] would be happy to play a match with your clan, as long as it is at least 12v12, tp11, rj2, one round on each team's server.  Please email fruit@im12.curtisfong.org for info."
  }
  return 1
}

proc pub_matchenable {nick uhost handle chan args} {
  global annoying
  if {![isop $nick $chan]} {
        putchan $chan  "You don't have that kind of swing."
        return 1;
  }
  if { $args == "enable" || $args == 1 } {
        set annoying 1
	putchan $chan  " match annoyance enabled"
  }
  if { $args == "disable" || $args == 0 } {
	set annoying 0
	putchan $chan  " match annoyance disabled"
  }
  return 1
}
bind pub - !match pub_matchenable
bind pubm - "*match*" pub_match


#proc pub_password {nick uhost handle chan args} {
#  if { $chan == "#sesame" } {
#	putchan $nick "im12/dontgive has been our password for AEONS, get a clue"
#     }
#}
#bind pubm -  "*password*" pub_password


#proc pub_flashfxp {nick uhost handle chan args} {
#  if { $chan == "#sesame" } {
#	putchan $nick "im12.curtisfong.org/flashfxp.zip <- dl BEFORE you ask why you can't connect to the ftp. ssl=auth, 66.43.110.52 2112"
#     }
#}
#bind pubm -  "*connect*" pub_flashfxp


proc pub_conan {nick uhost handle chan args} {
        putchan $chan "To CRUSH your enemies"
        putchan $chan "And see them driven before you"
        putchan $chan "And to hear the lamentations of the women."
}
bind pubm - "*what is best in life*" pub_conan


proc msg_emote {nick uhost handle arg} {
    set chan [lindex $arg 0]
    set arg [lrange $arg 1 end]
    if {[isop $nick $chan]} {
      do_emote $chan $arg
    }
}
bind msg - "emote" msg_emote

proc do_emote {chan arg} {
    putserv [concat "PRIVMSG $chan :ACTION $arg"]
}

set exarenabled 1
proc pub_exarenable {nick uhost handle chan args} {
  global exarenabled
  if {![isop $nick $chan]} {
        putchan $chan  "You don't have that kind of swing."
        return 1;
  }
  if { $args == "enable" || $args == 1 } {
        set exarenabled 1
        putchan $chan  " 3 >< 4 /%   3/|/48|_3|) !!1!!!"
  }
  if { $args == "disable" || $args == 0 } {
        set exarenabled 0
        putchan $chan  " bah. exar disabled"
  }
  return 1
}

bind pub - !exar pub_exarenable
bind pubm - "*exar*" pub_exar

set exarphrases {
"Mmm...kruncky snipe flavor Exar favorite"
"peeekeyboo silly sniper type...i fight you more now"
"Exar is come for you eneny snipe coward!"
"hey come back and finish fights chickens shits!"
"CP6 is secure"
"haha i good kill you in fight now you dead in pieces"
"the enemy is fight like little girl!"
"Exar is crack you like peanut shell!!"
"Yoink say: I am kick ass like gang member!"
"my shots are so much powerful!!"
"i had shoot go boom now you all chunky red stuff"
"you die me again make Exar anger kill soldier types"
"you gay sissy type snipr monkey cum"
"Exar pay b1llz with much sk1llz"
"Lame whinny girl want more me frag them"
"HAHAHA i had killed you now you is dead and not alive"
"Teamate guy person, meet in eneny well and we go fight enemy with much badness"
"HEHE i dance like your leesbian mom and you not hit me for much time"
"i hide near door open, kill sniper type now"
"I throw much grenades and kill all eney types"
"i have lowerd ping and fight with many talent"
"Fairy gayman faggy player, i had killed you before"
"Many enemy stoped me, now been i ass kicking"
"Bastard fast man run past i will kill you nuff very soon"
"stop Exar and you get pasted all red and die too"
"st0p run away old lady person, i wish to fight yous and win"
"i have dodged your shoot you many times, i kickass much"
"I throw many things at door and hopes you step on explosion and die much times"
"Exar no like queer ass raping enemies types, git anger and fight now"
"LOL HAHAHA you are dead now...i had win"
}

proc pub_exar {nick uhost handle chan args} {
  global exarphrases botnick channel exarenabled
 if {$exarenabled} {
  set outputiz [lindex $exarphrases [rand [llength $exarphrases]]]
  putserv "PRIVMSG $chan :Exar: $outputiz"
 }
}

bind pub - !yoink pub_yoinkenable
set yoinkenabled 1
proc pub_yoinkenable {nick uhost handle chan args} {
  global yoinkenabled
  if {![isop $nick $chan]} {
        putchan $chan  "You don't have that kind of swing."
        return 1;
  }
  if { $args == "enable" || $args == 1 } {
        set yoinkenabled 1
        putchan $chan  "  )' <> / /\\/ /< \[/ '/77 12\]  3N48L3D !!1!!!"
  }
  if { $args == "disable" || $args == 0 } {
        set yoinkenabled 0
        putchan $chan  " yoink disabled"
  }
  return 1
}
bind pub - !yoink pub_yoinkenable
bind pubm - "*y0ink*" pub_yoink
bind pubm - "*yoink*" pub_yoink

set yoinkphrases {
  "Yoink is so many money!"
  "Yoink is crack you like lobster craw!"
  "You no mess with Yoink!"
  "Hey! Come back here and finish fight, you chickens shits!"
  "Yoink no know fear!"
  "Yoink loves Tracey! (this week)"
  "I am kick ass like gang member!"
  "So much enemy snipe!  yoink is take care of its!"
  "you look like a stupid"
  "Yoink is come for you, enemy snipe coward!"
  "So much trick spy!  chix digging it!"
  "crunchy enemy snipe!  is yoink's favor flavor!"
  "Nlay-a m'ho gou cho-ah!  Dim gai-a!"
  "M'ho ban fat le :-("
  "ooooOOOOoooOOo, such p!mp bowl ha!rcu+"
  "Flag very dangerous, need defensive!"
  "Outgoing enemy having flag.  Not to let out!"
  "I having flag, soon to go up enemy ramps!"
  "The enemy is fight like little girl!"
  "You move like a pregnant yak!"
  "Please to holding still while Yoink kicking your ass!"
  "How big were her breasts? I don't remember. That's not like me to forget."
  "Yoink's got the power in his pants and thats where it counts."
  "Baby, take a ride on the Yoinkomatic!"
}

proc pub_yoink {nick uhost handle chan args} {
  global yoinkphrases botnick channel yoinkenabled
 if {$yoinkenabled} {
  set outputiz [lindex $yoinkphrases [rand [llength $yoinkphrases]]]
  putserv "PRIVMSG $chan :Yoink: $outputiz"
 }
}

set yoinkenabled 1
proc pub_yoinkenable {nick uhost handle chan args} {
  global yoinkenabled
  if {![isop $nick $chan]} {
        putchan $chan  "You don't have that kind of swing."
        return 1;
  }
  if { $args == "enable" || $args == 1 } {
        set yoinkenabled 1
        putchan $chan  "  )' <> / /\\/ /< \[/ '/77 12\]  3N48L3D !!1!!!"
  }
  if { $args == "disable" || $args == 0 } {
        set yoinkenabled 0
        putchan $chan  " yoink disabled"
  }
  return 1
}
bind pub - !yoink pub_yoinkenable
bind pubm - "*y0ink*" pub_yoink
bind pubm - "*yoink*" pub_yoink


proc pub_yoink {nick uhost handle chan args} {
  global yoinkphrases botnick channel yoinkenabled
 if {$yoinkenabled} {
  set outputiz [lindex $yoinkphrases [rand [llength $yoinkphrases]]]
  putserv "PRIVMSG $chan :Yoink: $outputiz"
 }
}

set fdenabled 1
proc pub_fdenable {nick uhost handle chan args} {
  global fdenabled
  if {![isop $nick $chan]} {
        putchan $chan  "You don't have that kind of swing."
        return 1;
  }
  if { $args == "enable" || $args == 1 } {
        set fdenabled 1
        putchan $chan "fd enabled"
  }
  if { $args == "disable" || $args == 0 } {
        set fdenabled 0
        putchan $chan "fd disabled"
  }
  return 1
}
bind pub - !fd pub_fdenable

set fdphrases {
      "WHAT IS THAT???!!"
      "I gots the flaggtgggg!!1!!!!1!"
      "Fat Dragon Rulllsss!"
      "Dont shot me!!"
      "stupd lavaweigler"
      "<BrackenStocktonMalone>: why do you think i tried gay its much better in many ways"
      "you gay bleder!"
      "scoot is GAY"
      "hahahahahahaha fagoty fag fag youre a liesbeen!"
      "btw i hate you"
      "its me dont shot"
      "im confusd. i wont play with no gay fags."
      "MM1: I am hiding in the enemy flag room! dont tell!"
      "wil go to the bridge and jump up and down so you no who i am and you no not to shot me ok?"
      "Fat Dragon[12]: i gotsss a clannN!!!11!!"
      "I AM THE FAT DRAGON!!!!IAM THE REEL MOTHERFUKERK!!!!!!!!!"
      "you meen like scool? i can ? i don lik scool they say hey you Fat Dragon what is this and i say NO WHAT IS THAT!!!!!  and they say youre gets an f and i say ok F YOU!!!  HAHAHAHAHA!"
      "yea, you gay fag! use pipboms!"
      "yea! you didiot!"
      "!: IAM THE FAT DRAGON!!!!!!!!!!!!!!!!!!!!!!!!! OK?"
      "HAHAHHAHAHHAHAHA im funy! youre get it????"    
      "snipr you gay monkey"
}

proc pub_fatdragon {nick uhost handle chan args} {
  global fdphrases botnick channel fdenabled
   set outputiz [lindex $fdphrases [rand [llength $fdphrases]]]
   if {$fdenabled} {
        putserv "PRIVMSG $chan : $outputiz"
   }
}
bind pubm - "*fat*dragon*" pub_fatdragon
bind pubm - "*f47 dr4g0n*" pub_fatdragon
bind pubm - "*lava*weigler*" pub_fatdragon
bind pubm - "*bleder*" pub_fatdragon
bind pubm - "*monkey*" pub_fatdragon
bind pubm - "*lesbian*" pub_fatdragon
bind pubm - "*lesbien*" pub_fatdragon
bind pubm - "*liesbeen*" pub_fatdragon
bind pubm - "*gay*" pub_fatdragon

set buzzenabled 1
proc pub_buzzenable {nick uhost handle chan args} {
  global buzzenabled
  if {![isop $nick $chan]} {
        putchan $chan  "You don't have that kind of swing."
        return 1;
  }
  if { $args == "enable" || $args == 1 } {
        set buzzenabled 1
        putchan $chan  " Buzz enabled. Prepare to be owned."
  }
  if { $args == "disable" || $args == 0 } {
        set buzzenabled 0
        putchan $chan  " gay. buzz disabled"
  }
  return 1
}

bind pub - !buzzcut pub_buzzenable
bind pub - !buzz pub_buzzenable
bind pubm - "*buzz*" pub_buzz
bind pubm - "*yawn*" pub_buzz
bind pubm - "*werd*" pub_buzz
bind pubm - "*kenzo*" pub_buzz

set buzzphrases {
 "ave ping of 34"
 "groan"
 "uhnm"
 "so like"
 "hehe"
 "whew at least you guys arent lpbs"
 "gl"
 "sigh"
 "woulda had u but tf2.5+ u cant fire when not on the ground ;p"
 "fu"
 "so gay"
 "hehe"
 "wtf"
 "YES"
 "feh"
 "laf"
 "yawn"
 "laf"
 "hehe"
 "god"
 "must be roug"
 "hahahhaahh"
 "sigh"
 "rlaf"
 "lame"
 "fu"
 "heh"
 "werd"
 "gay"
 "yawn" 
 "owned"
 "reet dming for 16 hours straight really helps my tf skillz"
 "300 ping owns"
 "awesome frag"
 "chuckle"
 "directly"
 " still get mad in cs jsut not like that cuz I'm not being OPRESSED in cs like I was in tf ;)"
 "dont fuckin camp me"
 "dont fuckni cam,p"
 "dood awesome frag"
 "dude"
 "dudfe waht hte fuvkl gert the ufck off me"
 "fuck"
 "fucking get off me"
 "g1"
 "gay"
 "get off my fucking battlemetn"
 "good one"
 "heh"
 "how you shot me in the back and stuff"
 "i laugh directly at you."
 "its bound to t"
 "laf"
 "nice"
 "nice!"
 "omg"
 "reet"
 "rofdl"
 "seriouskly"
 "seropis;y dude get off me"
 "stop being gay"
 "that owqned"
 "that was rad"
 "u make that up yourself?"
 "what"
 "I used to RAPE dudes"
}

proc pub_buzz {nick uhost handle chan args} {
  global buzzphrases botnick channel buzzenabled
  if {$buzzenabled} {
   set outputiz [lindex $buzzphrases [rand [llength $buzzphrases]]]
   putserv "PRIVMSG $chan :$outputiz"
  }
}

putlog "- hork.tcl loaded"

