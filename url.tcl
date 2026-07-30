package require mysqltcl

set urlenabled 1

set my_handle [::mysql::connect -host localhost -user h0rk -password b0rkonh0rk -db redirect]

proc pub_urlenable {nick uhost handle chan args} {
  global urlenabled my_handle
  if {![isop $nick $chan]} {
        putchan $chan  "You don't have that kind of swing."
        return 1;
  }
  if { $args == "enable" || $args == 1 } {
        set urlenabled 1
	set my_handle [::mysql::connect -host localhost -user h0rk -password b0rkonh0rk -db redirect]
        putchan $chan  " url enabled"
  }
  if { $args == "disable" || $args == 0 } {
        set urlenabled 0
	::mysql::close $my_handle
        putchan $chan " url disabled"
  }
  return 1
}
bind pub - !url pub_urlenable
bind pub - !addurl pub_addurl
bind pubm - "*http://*" pub_addurl
bind pubm - "*https://*" pub_addurl

proc pub_addurl {nick uhost handle chan args} {
    global botnick channel urlenabled my_handle
    if {$urlenabled} {
	set args [split [lindex $args 0]]
	foreach arg $args {
	    if { [string match "*nyet.org*" $arg] } {
	    	continue
	    }
	    if { $nick == "megahal" } {
	    	continue
	    }
	    if { [string match "http://*" $arg] || [string match "https://*" $arg] } {
		if { [::mysql::ping $my_handle ] == 0 } {
		    set my_handle [::mysql::connect -host localhost -user h0rk -password b0rkonh0rk -db redirect]
		}
		if { [::mysql::ping $my_handle ] == 0 } {
		    putchan $chan "SQL server not responding"
		}
		set query "SELECT Id,Irc_Nickname,TO_DAYS(NOW())-TO_DAYS(Date_Created) as Elapsed FROM urls WHERE md5_of_url=md5('$arg')"
		set res [::mysql::sel $my_handle $query -list]
		set numrows [llength $res]

		if { $numrows == 0 } {
		    set query "INSERT INTO urls SET Referer='$chan', Irc_Nickname='$nick', url='$arg', date_created=NOW(), md5_of_url=md5('$arg')"
		    ::mysql::exec $my_handle $query
		    set query "SELECT Id,Irc_Nickname FROM urls WHERE md5_of_url=md5('$arg')"
		    set res [::mysql::sel $my_handle $query -list]
		}

		foreach row $res {
		    set row_id [lindex $row 0]
		    set row_nick [lindex $row 1]
		    set elapsed [lindex $row 2]
		    set orig $arg
		    if { $numrows != 0 } {
			if { $nick == $row_nick } {
			    putchan $chan "http://$row_id.nyet.org/"
			} else {
			    set msg "repost, bitch: http://$row_id.nyet.org/ -- $row_nick owned u, welcome to $elapsed days ago."
			    #putchan $chan "$msg"
			    putserv "KICK $chan $nick :$msg"
			}
		    } else {
			if {[string length $arg] > 30} {
			    set orig "[string range $arg 0 30]..."
			}
			putchan $chan "http://$row_id.nyet.org/ => $orig"
		    }
		    set query "UPDATE urls SET Date_Accessed=NOW() where id='$row_id'";
		    ::mysql::exec $my_handle $query
		}
	    }
	}
    }
    return 1
}

putlog "- url.tcl loaded"

