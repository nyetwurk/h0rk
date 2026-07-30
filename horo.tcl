set horoenabled 1

set horophrases {
{ aquarius {
"Jan 21-Feb 19"
"You will discover that your mother is not your mother, but your adoptive mother. This will make you sad...but no one will give a rats ass. Kill yourself."}}

{ pisces {
"Feb 20-Mar 20"
"You are very silly and naked."}}

{ aries {
"Mar 21-Apr 20"
"It is you sister's birthday on the 29th of March, but you hate her guts because she gets all the guys. Since you are male, you know that you are a degenerate. Kill yourself."}} 

{ taurus {
"Apr 21-May 20"
"You are a fucking pathetic whore. Your mother is a whore and so is your aunt Sally. Why don't you come over to my place so I can make it all better....bitch."}}

{ gemini {
"May 21-June21"
"The chicks will be all over you. Be sure to tell them that you enjoy filthy itchy rectum sex. They will like this.  Also tell them that all women should shut up and stay in the kitchen."}}

{ cancer {
"June22-July22"
"Your subscription to Cosmo will expire. You will panic because you will miss the issue titled 'How to be a Modern, Self Sufficient Woman, and Yet Dress Like a Whore'."}}

{ leo {
"July 23-Aug 22"
"Fireworks are in the air. Well, not really, but you will get shot at a 7-11 while buying the latest issue of Hustler.  Your family will remember you as a filthy pig."}}

{ virgo {
"Aug 23-Sept 22"
"Animal magnetism will draw you to your next significant other. Unfortunately, it is a goat. You make me sick."}}

{ libra {
"Sep 23-Oct 22"
"You will always be stupid and worthless."}}

{ scorpio {
"Oct 23-Nov 22"
"Your membership to NAMBLA will be revoked because they find out you once dated a 16 year old. Stay away from those older boys if you want to get back in."}}

{ sagittarius {
"Nov 23-Dec 21"
"You will locate that bitch who made fun of you in the fifth grade and cut her up into little pieces...then store her in mason jars."}}

{ capricorn {
"Dec 22-Jan 20"
"You will be turned down for that job at Target for being \"over qualified\". Well...that's what you tell the family.  Actually, you are an inbred dumbass with only 50% of your DNA intact."}}
}

proc pub_horoenable {nick uhost handle chan args} {
  global horoenabled
# if {![isop $nick $chan]} {
#       putchan $chan  "You don't have that kind of swing."
#	return 1;
# }
  if { $args == "enable" || $args == 1 } {
        set horoenabled 1
        putchan $chan  "  horo enabled"
  }
  if { $args == "disable" || $args == 0 } {
        set horoenabled 0
        putchan $chan  " horo disabled"
  }
  return 1
}
bind pub - !horo pub_horoenable

proc pub_horo {nick uhost handle chan args} {
  global horophrases botnick channel horoenabled
  if {$horoenabled} {
    foreach entry $horophrases {
	if { [string tolower "$args"] == [lindex $entry 0] } {
	    set outputiz [lindex $entry 1]
	    foreach line $outputiz {
	      putserv "PRIVMSG $chan :** $line"
	    }
	}
    }
  }
}

bind pub - !horoscope pub_horo

putlog "- horo.tcl loaded"
