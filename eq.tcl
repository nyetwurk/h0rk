set eqenabled 1

proc pub_eqenable {nick uhost handle chan args} {
  global eqenabled
  if {![isop $nick $chan]} {
        putchan $chan  "You don't have that kind of swing."
        return 1;
  }
  if { $args == "enable" || $args == 1 } {
        set eqenabled 1
        putchan $chan  "Now Loading... Please Wait."
  }
  if { $args == "disable" || $args == 0 } {
        set eqenabled 0
        putchan $chan  "It will take you about 5 seconds to prepare your camp."
  }
  return 1
}

set spellphrases {
  "LIGHTNING BOLT!"
  "FLICKERING FLAME!"
  "FIREBALL!"
  "ICE COMET!"
  "THUNDER STRIKE!"
  "INFERNO SHOCK!"
}

proc cast {chan nick} {
  global spellphrases

  set spell [lindex $spellphrases [rand [llength $spellphrases]]]
  do_emote $chan "begins to cast a spell..."
  if { [ rand 2 ] == 0 } {
    putserv "KICK $chan $nick :$spell"
    } else {
    putchan $chan "$nick resists $spell!"
  }
}

proc pub_eq {nick uhost handle chan args} {
  global eqenabled
  set chan [string tolower $chan]
  if {$eqenabled} {
      cast $chan $nick
  }
  return 0
}


bind pub - !eq pub_eqenable
bind pubm - "eq *" pub_eq
bind pubm - "* eq" pub_eq
bind pubm - "* eq *" pub_eq

putlog "- eq.tcl loaded"
