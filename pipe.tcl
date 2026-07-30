set pipeenabled 1
set pipemax 3

foreach c [channels] {
  global pipelist
  set c [string tolower $c]
  set pipelist($c) 0
}

proc lay_pipe {chan nick} {
  global pipeenabled pipelist pipemax
  if {!$pipeenabled} return;
  if { $pipelist($chan) < $pipemax } {
      if { [ rand 3 ] == 0 } {
	  putquick "PRIVMSG $chan :BOOOOOM!"
	  putkick $chan $nick "$nick accidentally ambushes himself while laying pipebombs!"
	  defuse_pipe $chan
      } else {
	  set pipelist($chan) [ expr $pipelist($chan) + 1 ]
	  putchan $chan "pipes in $chan: $pipelist($chan)/$pipemax"
      }
  }
}

proc defuse_pipe {chan} {
  global pipeenabled pipelist pipemax
  if {!$pipeenabled} return;
  if { $pipelist($chan) > 0 } {
      set pipelist($chan) [ expr $pipelist($chan) - 1 ]
      putchan $chan "pipes in $chan: $pipelist($chan)/$pipemax"
  }
}

proc num_pipe {chan} {
  global pipelist
  return $pipelist($chan)
}

proc det_pipe {chan nick} {
  global pipelist botnick
  if { $pipelist($chan) } {
      putquick "PRIVMSG $chan :BOOOOOM!"
      if { [ rand 2 ] == 0 } {
	  if { $nick == $botnick } {
	      putkick $chan $nick "$nick ambushes himself with his own pipebombs!"
	  } else {
	      putkick $chan $nick "$nick is caught by ${botnick}'s pipebomb trap!"
	  }
      } else {
	  if { $nick == $botnick } {
	      putchan $chan "$nick almost blew himself up."
	  } else {
	      putchan $chan "$nick narrowly avoided ${botnick}'s pipebomb trap."
	  }
      }
      defuse_pipe $chan
  }
}

proc pub_pipeenable {nick uhost handle chan args} {
  global pipeenabled pipelist pipemax
  set chan [string tolower $chan]

  if { $args == "status" } {
        if { $pipeenabled } {
	    putchan $chan "pipes are enabled"
	} else {
	    putchan $chan "pipes are disabled"
	}
	putchan $chan "$pipelist($chan)/$pipemax pipe(s) lying at ${chan}'s entrance"
        return 1;
  }

  if {![isop $nick $chan]} {
        putchan $chan "You don't have that kind of swing."
        return 1;
  }

  if { $args == "enable" } {
        set pipeenabled 1
        putchan $chan "pipe enabled."
  } elseif { $args == "disable" } {
        set pipeenabled 0
        putchan $chan "pipe disabled."
  } elseif { $args == "lay" } {
	lay_pipe $chan $nick;
  } elseif { $args == "defuse" } {
	defuse_pipe $chan;
  } else {
        putchan $chan "usage: !pipe \[lay|defuse|enable|disable|status\]"
  }

  return 1
}

proc join_pipe {nick uhost handle chan} {
  global pipeenabled
  set chan [string tolower $chan]
  if {$pipeenabled} {
      det_pipe $chan $nick
  }
  return 0
}

bind pub - !pipe pub_pipeenable
bind join - * join_pipe

putlog "- pipe.tcl loaded"
