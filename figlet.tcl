set figlet 1

proc pub_figlet {nick uhost handle chan arg} {
  global botnick channel figlet
  if {$figlet && $arg > 0} {
    set result [split [exec /usr/bin/figlet -w 73 <<$arg ] \n]
    foreach l $result {
	putserv "PRIVMSG $chan :$l"
    }
  }
}

bind pub - !figlet pub_figlet

putlog "- figlet.tcl loaded"
