-- ChatGPT macOS UI automation
-- If ChatGPT crashed/not running: opens it, selects "Slack Chat with Tam", adds Windsurf context
-- Then sends "check now" message

-- Check if ChatGPT is running
tell application "System Events"
  set chatGPTRunning to (name of processes) contains "ChatGPT"
end tell

if not chatGPTRunning then
  -- ChatGPT not running - do full setup

  -- Step 1: Launch ChatGPT
  tell application "ChatGPT"
    activate
  end tell
  delay 2

  -- Step 2: Click "Slack Chat with Tam" button in sidebar
  tell application "System Events"
    tell application process "ChatGPT"
      set frontmost to true
      delay 0.5

      -- Wait for window
      set maxWait to 10
      set waited to 0
      repeat while waited < maxWait
        try
          set w to front window
          exit repeat
        on error
          delay 1
          set waited to waited + 1
        end try
      end repeat

      -- Find and click "Slack Chat with Tam" in sidebar
      set w to front window
      set els to entire contents of w
      repeat with el in els
        try
          if (class of el as string) is "button" then
            set elPos to position of el
            set elX to item 1 of elPos
            set elY to item 2 of elPos
            -- Sidebar buttons are x < 150, look for ones in the conversation list area
            if elX < 150 and elY > 350 and elY < 450 then
              click el
              delay 0.5
              exit repeat
            end if
          end if
        end try
      end repeat
    end tell
  end tell

  delay 0.5

  -- Step 3: Make Windsurf active and press Option+Space
  tell application "Windsurf"
    activate
  end tell
  delay 0.5

  tell application "System Events"
    key code 49 using option down -- Option+Space
  end tell
  delay 1

  -- Step 4: Make ChatGPT active
  tell application "ChatGPT"
    activate
  end tell
  delay 0.5

else
  -- ChatGPT already running - just activate it
  tell application "ChatGPT"
    activate
  end tell
  delay 0.5
end if

-- Step 5: Send "check now" message
tell application "System Events"
  tell application process "ChatGPT"
    set frontmost to true
    delay 0.3

    -- Find the text area (message input)
    set w to front window
    set els to entire contents of w
    set inputEl to missing value
    repeat with el in els
      try
        if role of el is "AXTextArea" then
          set inputEl to el
          exit repeat
        end if
      end try
    end repeat

    if inputEl is not missing value then
      try
        set focused of inputEl to true
      end try
      try
        perform action "AXPress" of inputEl
      end try
    end if

    delay 0.1

    -- Paste and send message
    set the clipboard to "check now"
    keystroke "v" using command down
    delay 0.1
    key code 36 -- Return/Enter
  end tell
end tell
