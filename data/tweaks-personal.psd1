@{
    # My own taste, not for other people's PCs: taskbar, Explorer, dark mode
    # and typing, where Terminal opens, and which PowerToys tools are on.
    # Format: see tweaks-general.psd1.
    Personal = @(

        # --- taskbar, Start and Alt+Tab ---
        @{ Name = 'Hide the taskbar automatically'
           Why  = 'Taskbar behaviors: "Automatically hide the taskbar", set the way Settings does it.'
           TaskbarAutoHide = $true }
        @{ Name = 'Taskbar icons on the left'
           Key  = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'
           Value = 'TaskbarAl'; Data = 0; Explorer = $true; MinBuild = 22000 }
        @{ Name = 'Hide the task view button'
           Key  = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'
           Value = 'ShowTaskViewButton'; Data = 0; Explorer = $true }
        @{ Name = 'Hide search on the taskbar'
           Why  = 'Typing in Start still searches.'
           Key  = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Search'
           Value = 'SearchboxTaskbarMode'; Data = 0; Explorer = $true }
        @{ Name = 'Clock in the notification center'
           Key  = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'
           Value = 'ShowClockInNotificationCenter'; Data = 1; Explorer = $true; MinBuild = 22000 }
        @{ Name = 'Start: no recently added apps'
           Key  = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Start'
           Value = 'ShowRecentList'; Data = 0; Explorer = $true }
        @{ Name = 'No recent files in Start, jump lists and Explorer'
           Why  = '(unchecked) Start settings: the switch for recommended and recent files in Start, File Explorer and Jump Lists, off.'
           Key  = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'
           Value = 'Start_TrackDocs'; Data = 0; Explorer = $true }
        @{ Name = 'Alt+Tab shows windows only'
           Why  = 'No browser tabs in Alt+Tab.'
           Key  = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'
           Value = 'MultiTaskingAltTabFilter'; Data = 3 }

        # --- Explorer ---
        @{ Name = 'Explorer opens on This PC'
           Key  = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'
           Value = 'LaunchTo'; Data = 1; Explorer = $true }
        @{ Name = 'Show hidden files'
           Key  = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'
           Value = 'Hidden'; Data = 1; Explorer = $true }
        @{ Name = 'Explorer: no recently used files'
           Key  = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer'
           Value = 'ShowRecent'; Data = 0; Explorer = $true }
        @{ Name = 'Explorer: no frequently used folders'
           Key  = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer'
           Value = 'ShowFrequent'; Data = 0; Explorer = $true }
        @{ Name = 'Copy dialog shows details'
           Key  = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\OperationStatusManager'
           Value = 'EnthusiastMode'; Data = 1 }

        # --- right-click menu (Settings > Personalization > Context Menu, since October 2026) ---
        @{ Name = 'Right-click menu: no app extensions submenu'
           Why  = 'Only the apps turned on below then show, straight in the menu.'
           Key  = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\ContextMenu\Preferences\ShowExtensions'
           Value = 'Enabled'; Data = 0; Explorer = $true; MinBuild = 22000 }
        @{ Name = 'Right-click menu: no Customize'
           Key  = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\ContextMenu\Preferences\ShowCustomizeMenu'
           Value = 'Enabled'; Data = 0; Explorer = $true; MinBuild = 22000 }
        @{ Name = 'Right-click menu: no "Show more options"'
           Why  = 'Shift + right-click still opens the old menu.'
           Key  = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\ContextMenu\Preferences\ShowMore'
           Value = 'Enabled'; Data = 0; Explorer = $true; MinBuild = 22000 }
        @{ Name = 'Right-click menu: Terminal'
           Key  = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\ContextMenu\Preferences\extensions\Microsoft.WindowsTerminal_8wekyb3d8bbwe'
           Value = 'Enabled'; Data = 1; Explorer = $true; MinBuild = 22000 }
        @{ Name = 'Right-click menu: PowerRename'
           Why  = '(unchecked) Same kind of value as Terminal.'
           Key  = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\ContextMenu\Preferences\extensions\Microsoft.PowerToys.PowerRenameContextMenu_8wekyb3d8bbwe'
           Value = 'Enabled'; Data = 1; Explorer = $true; MinBuild = 22000 }
        @{ Name = 'Right-click menu: File Locksmith'
           Why  = '(unchecked) Same kind of value as Terminal.'
           Key  = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\ContextMenu\Preferences\extensions\Microsoft.PowerToys.FileLocksmithContextMenu_8wekyb3d8bbwe'
           Value = 'Enabled'; Data = 1; Explorer = $true; MinBuild = 22000 }
        @{ Name = 'Right-click menu: no Notepad'
           Key  = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\ContextMenu\Preferences\extensions\Microsoft.WindowsNotepad_8wekyb3d8bbwe'
           Value = 'Enabled'; Data = 0; Explorer = $true; MinBuild = 22000 }

        # --- Terminal ---
        @{ Name = 'Terminal opens near the middle'
           Why  = 'Terminal settings > Startup: a new window starts a fifth of the screen in from the top left, or centred on a screen under 1920 x 1080 after scaling. A choice already there stays.'
           TerminalPosition = $true }

        # --- look ---
        @{ Name = 'Dark mode for apps'
           Key  = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize'
           Value = 'AppsUseLightTheme'; Data = 0; Explorer = $true }
        @{ Name = 'Dark mode for Windows'
           Key  = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize'
           Value = 'SystemUsesLightTheme'; Data = 0; Explorer = $true }

        @{ Name = 'Animations inside windows and on websites'
           Why  = 'Performance Options: "Animate controls and elements inside windows". With it off, browsers ask websites for less motion.'
           Animations = $true }

        # --- typing ---
        @{ Name = 'No autocorrect'
           Key  = 'HKCU:\Control Panel\International\User Profile'
           Value = 'ShowAutoCorrection'; Data = 0 }
        @{ Name = 'No text suggestions'
           Key  = 'HKCU:\Control Panel\International\User Profile'
           Value = 'ShowTextPrediction'; Data = 0 }
        @{ Name = 'No autocorrect on the touch keyboard'
           Key  = 'HKCU:\Software\Microsoft\TabletTip\1.7'
           Value = 'EnableAutocorrection'; Data = 0 }

        # --- Edge, also on a work PC ---
        # The same four as in privacy-general.psd1, which leaves them alone on a work PC.
        @{ Name = 'Edge: no sidebar'
           Why  = '(policy) The sidebar is where Copilot sits.'
           Key  = 'HKLM:\SOFTWARE\Policies\Microsoft\Edge'
           Value = 'HubsSidebarEnabled'; Data = 0 }
        @{ Name = 'Edge: no Copilot Chat button'
           Why  = '(policy)'
           Key  = 'HKLM:\SOFTWARE\Policies\Microsoft\Edge'
           Value = 'Microsoft365CopilotChatIconEnabled'; Data = 0 }
        @{ Name = 'Edge: Copilot cannot read the page (work profiles)'
           Why  = '(policy)'
           Key  = 'HKLM:\SOFTWARE\Policies\Microsoft\Edge'
           Value = 'CopilotPageContext'; Data = 0 }
        @{ Name = 'Edge: work Copilot cannot read pages or history'
           Why  = '(policy)'
           Key  = 'HKLM:\SOFTWARE\Policies\Microsoft\Edge'
           Value = 'EdgeEntraCopilotPageContext'; Data = 0 }

        # --- system ---
        @{ Name = 'Clipboard history on'
           Why  = 'Win+V. Stays on this PC; syncing is a separate switch.'
           Key  = 'HKCU:\Software\Microsoft\Clipboard'
           Value = 'EnableClipboardHistory'; Data = 1 }
        @{ Name = 'Battery: no Wi-Fi while asleep'
           Why  = '(policy) ADMX_Power DCConnectivityInStandby_2 off: a sleeping laptop on battery drops Wi-Fi. Mail and messages wait until it wakes; plugged in, nothing changes. Laptops with Modern Standby only.'
           Key  = 'HKLM:\SOFTWARE\Policies\Microsoft\Power\PowerSettings\f15576e8-98b7-4186-b944-eafa664402d9'
           Value = 'DCSettingIndex'; Data = 0 }
    )

    # The PowerToys tools that stay on; Setup turns every other one off, new ones
    # too. Names as in %LOCALAPPDATA%\Microsoft\PowerToys\settings.json. Only Color
    # Picker needs PowerToys running; the others are in Explorer's menus and previews.
    PowerToysOn = 'PowerRename', 'ColorPicker', 'File Explorer Preview', 'File Locksmith'
}
