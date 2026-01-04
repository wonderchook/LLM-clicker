-- Claude macOS UI automation: simpler keyboard-based approach

tell application "Claude"
  activate
end tell

delay 0.5

tell application "System Events"
  tell application process "Claude"
    set frontmost to true

    -- Press Escape to clear any selection/focus
    key code 53
    delay 0.1

    -- Click in the text area (usually at bottom of window)
    -- First try to find and click the text area
    try
      set w to front window
      set textAreas to every text area of w
      if (count of textAreas) > 0 then
        click (item 1 of textAreas)
        delay 0.1
      end if
    end try

    -- Paste message
    set the clipboard to "check now"
    keystroke "v" using command down
    delay 0.1

    -- Send (Return)
    key code 36
  end tell
end tell
