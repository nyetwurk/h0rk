set basesphrases {
{"In the year 2084. War was beginning"}
{"Captain: What happen?"}
{"Mechanic: Someone set up us the bomb"}
{"Operator: We get signal"}
{"Captain: What!"}
{"Operator: Main screen turn on."}

{"Captain: It's you!!"}
{"Cats: How are you gentlemen!!"}
{"Cats: All your base are belong to us"}
{"Cats: You are on the way to destruction"}

{"Captain: What you say?"}
{"Cats: You have no chance to survive make your time"}
{"Cats: Ha ha ha ...."}
{"Operator: Captain!!"}

{"Captain: Take off every 'ZIG'!!"}
{"Captain: Move 'ZIG'."}
{"Captain: For great justice."}
}

set basesenabled 1
proc pub_basesenable {nick uhost handle chan args} {
  global basesenabled
  if {![isop $nick $chan]} {
        putchan $chan  "You don't have that kind of swing."
	return 1;
  }
  if { $args == "enable" || $args == 1 } {
        set basesenabled 1
        putchan $chan  "  bases enabled"
  }
  if { $args == "disable" || $args == 0 } {
        set basesenabled 0
        putchan $chan  " bases disabled"
  }
  return 1
}

bind pub - !setbases pub_basesenable
bind pub - !bases pub_basesenable

proc pub_bases {nick uhost handle chan args} {
  global basesphrases botnick channel basesenabled
  if {$basesenabled} {
    set i [rand [llength $basesphrases]]
    set outputiz [lindex $basesphrases $i]
#   putchan $chan  "len: $length i: $i"
    foreach line $outputiz {
      putserv "PRIVMSG $chan :** $line"
    }
  }
}

bind pubm - "* bases" pub_bases
bind pubm - "* bases *" pub_bases
bind pubm - "bases *" pub_bases
bind pubm - "* base" pub_bases
bind pubm - "* base *" pub_bases
bind pubm - "base *" pub_bases
bind pubm - "* fob" pub_bases
bind pubm - "* fob *" pub_bases
bind pubm - "fob *" pub_bases

putlog "- bases.tcl loaded"
