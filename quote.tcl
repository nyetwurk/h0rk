#######################################
# Quote.tcl by KuNgFo0 (www.eggfaq.com)

#VERSION 0.6
#DESCRIPTION Stores quotes in a file and plays them back randomly on command to the channels you set.

# Set the next line as the flag required to use the commands
# ("-" lets anyone use)
set quote_flag "-"
# Set the next line as the channels you want to run in
set quote_chans "#sesame"
# Set the next line as the file to use to store the quotes
set quote_file "quote.txt"
# Set the next line as the command you want to access the quotes with
set quote_command "!quote"
# Set the next line as the number of minutes between random quote
# topic sets - 0 to disable
set quote_topic 0

proc validnum {num} {
 return [expr [scan $num "%f%s" a b] == 1 ? 1 : 0]
}

proc pub_quote {nick uhost hand chan arg} {
 global quote_command quote_chans quote_data
 if {(([lsearch -exact [string tolower $quote_chans] [string tolower $chan]] != -1) || ($quote_chans == "*")) && (![matchattr $hand b])} {
  set command [string tolower [join [lrange [split $arg] 0 0]]]
  set arg     [join [lrange [split $arg] 1 end]]
  switch -exact -- $command {
   "add" {
    if {$arg == ""} { putserv "PRIVMSG $chan :$nick - Usage: $quote_command $command <quote text>" } \
    elseif {[lsearch -exact [string tolower $quote_data] [string tolower $arg]] != -1} { putserv "PRIVMSG $chan :$nick - Error: Quote already exists" } \
    else {
     lappend quote_data $arg
     if {[quote_save]} { putserv "PRIVMSG $chan :$nick - Quote added" } \
     else { putserv "PRIVMSG $chan :$nick - Error: Could not save quote file" }
    }
   }
   "delete" -
   "remove" {
    if {$arg == ""} { putserv "PRIVMSG $chan :$nick - Usage: $quote_command $command <quote text|quote #>" } \
    else {
     if {[validnum $arg]} {
      if {[lindex $quote_data $arg] != ""} { set quote_temp $arg } \
      else { set quote_temp -1 }
     } else { set quote_temp [lsearch -exact [string tolower $quote_data] [string tolower $arg]] }
     if {$quote_temp == -1} { putserv "PRIVMSG $chan :$nick - Error: Quote doesn't exist" } \
     else {
      set quote_data [lreplace $quote_data $quote_temp $quote_temp]
      if {[quote_save]} { putserv "PRIVMSG $chan :$nick - Quote removed" } \
      else { putserv "PRIVMSG $chan :$nick - Error: Could not save quote file" }
     }
    }
   }
   "search" -
   "find" {
    if {$arg == ""} { putserv "PRIVMSG $chan :$nick - Usage: $quote_command $command <quote string>" } \
    else {
     set quote_found 0
     foreach quote_temp $quote_data {
      if {([string match *[string tolower $arg]* [string tolower $quote_temp]]) && ([incr quote_found] <= 5)} { putserv "PRIVMSG $chan :$quote_temp" }
     }
     putserv "PRIVMSG $chan :$nick - $quote_found quote(s) found"
    }
   }
   "stats" -
   "status" -
   "statistics" { putserv "PRIVMSG $chan :$nick - There are [llength $quote_data] quotes stored ([string length [join $quote_data \n]] bytes)" }
   default {
    if {[validnum $command]} {
     if {[lindex $quote_data $command] != ""} { putserv "PRIVMSG $chan :[lindex $quote_data $command]" } \
     else { putserv "PRIVMSG $chan :$nick - Error: Quote #$command doesn't exist" }
    } elseif {$command == ""} { putserv "PRIVMSG $chan :[quote_rand]" } \
    else { putserv "PRIVMSG $chan :$nick - Error: Unknown command" }
   }
  }
 }
}

proc quote_rand {} {
 global quote_data quote_wdata
 if {![llength $quote_data]} { set quote_temp "Error: No quotes exist" } \
 else {
  if {![llength $quote_wdata]} { set quote_wdata $quote_data }
  set quote_temp  [lindex $quote_wdata [set quote_num [rand [llength $quote_wdata]]]]
  set quote_wdata [lreplace $quote_wdata $quote_num $quote_num]
 }
 return $quote_temp
}

proc quote_save {} {
 global quote_file quote_data quote_wdata
 if {![catch {open $quote_file w} fileid]} {
  puts $fileid [string trim [join $quote_data \n] \n]
  close $fileid
  set quote_wdata $quote_data
  return 1
 } else {
  putlog "Error: Could not save quote file $quote_file"
  return 0
 }
}

proc time_quote {} {
 global quote_chans quote_topic
 if {$quote_topic != 0} {
  foreach chan $quote_chans { putserv "TOPIC $chan :[quote_rand]" }
 }
 if {![string match *time_quote* [timers]]} { timer $quote_topic time_quote }
}

bind pub $quote_flag|$quote_flag $quote_command pub_quote

set quote_data ""
if {[file exists $quote_file]} {
 if {![catch {open $quote_file r} fileid]} {
  set quote_data [split [string trim [read $fileid] \n] \n]
  close $fileid
 } else { putlog "Error: Could not load quote file $quote_file" }
}
set quote_wdata $quote_data
if {($quote_topic != 0) && (![string match *time_quote* [timers]])} { timer $quote_topic time_quote }

putlog "*** Quote.tcl 0.6 by KuNgFo0 loaded"
