@{
    # The app menu. Nothing is installed unless picked.
    #   Id         winget ID (winget search "<name>"). Check them all: tools\Test-AppIds.ps1
    #   Source     'msstore' for Store apps. Use it too when you already have the Store
    #              version: winget sees the two versions as different apps.
    #   Scope      winget's --scope: 'machine' installs for all users
    #   Custom     extra arguments for the installer, on top of winget's own.
    #              Scope and Custom are for the install, "Update apps" passes neither
    #   Ask        $true: needs a licence, one more question and installed last
    #   NotOnWork  $true: never installed on a work PC, IT does that
    #   Note       shown when it is picked
    #   NoUpdate   $true: "Update apps" leaves it alone, it updates another way
    #   SameMajor  $true: "Update apps" keeps it on its major version, with a winget pin
    #   Detect     its name in Settings > Apps, wildcards ok (for Url and SameMajor)
    #   Url, Signer, Args: a direct download, for apps winget cannot install reliably
    #   OnlyInstaller  $true: the installer may start the app; do not wait until that closes
    #   Run, Exe   the maker's own install command, and the program it puts in
    #              %USERPROFILE%\.local\bin. Needs: a winget ID to install first
    Apps = @(
        @{ Group = 'Core'; Name = '7-Zip';          Id = '7zip.7zip' }
        @{ Group = 'Core'; Name = 'Everything';     Id = 'voidtools.Everything' }
        @{ Group = 'Core'; Name = 'VLC';            Id = 'VideoLAN.VLC' }
        @{ Group = 'Core'; Name = 'HWiNFO';         Id = 'REALiX.HWiNFO' }
        @{ Group = 'Core'; Name = 'CPU-Z';          Id = 'CPUID.CPU-Z' }
        # winget's Microsoft.Office checks setup.exe against a stored hash and
        # fails whenever Microsoft updates it, so this downloads it directly.
        # Any Office already there, older ones too, is left alone.
        @{ Group = 'Core'; Name = 'Microsoft 365';  Ask = $true; NotOnWork = $true
           Url    = 'https://officecdn.microsoft.com/pr/wsus/setup.exe'   # Office Deployment Tool
           Signer = 'Microsoft Corporation'
           Args   = '/configure "{data}\apps-office.xml"'   # {data} = this folder; Setup asks which licence
           Detect = 'Microsoft 365*', 'Microsoft Office*'
           Note   = 'Word, Excel and PowerPoint only, not activated. Open Word and sign in with an account that has a licence.' }

        @{ Group = 'Social'; Name = 'WhatsApp';     Id = '9NKSQGP7F2NH'; Source = 'msstore' }
        @{ Group = 'Social'; Name = 'Discord';      Id = 'Discord.Discord' }
        @{ Group = 'Social'; Name = 'Signal';       Id = 'OpenWhisperSystems.Signal' }

        @{ Group = 'Tools'; Name = 'AnyDesk';       Id = 'AnyDesk.AnyDesk' }
        @{ Group = 'Tools'; Name = 'Twinkle Tray';  Id = '9PLJWWSV01LK'; Source = 'msstore' }
        @{ Group = 'Tools'; Name = 'PowerToys';     Id = 'Microsoft.PowerToys' }

        @{ Group = 'Media'; Name = 'Plex';          Id = 'Plex.Plex' }
        @{ Group = 'Media'; Name = 'Spotify';       Id = '9NCBCSZSJRSB'; Source = 'msstore' }

        @{ Group = 'Personal'; Name = 'Quick Share';               Id = 'Google.QuickShare' }
        @{ Group = 'Personal'; Name = 'Firefox Developer Edition'; Id = 'Mozilla.Firefox.DeveloperEdition' }
        # winget has STACK 2.8.2 from 2021, and its download link is dead.
        @{ Group = 'Personal'; Name = 'TransIP STACK'
           Url    = 'https://filehosting-client.transip.nl/packages/stack-windows-latest.exe'
           Signer = 'TransIP B.V.'; Args = '/S'; Detect = 'STACK'; OnlyInstaller = $true }
        @{ Group = 'Personal'; Name = 'Notion';                    Id = 'Notion.Notion' }

        @{ Group = 'Dev'; Name = 'Git';             Id = 'Git.Git' }
        @{ Group = 'Dev'; Name = 'GitHub Desktop';  Id = 'GitHub.GitHubDesktop' }
        @{ Group = 'Dev'; Name = 'VS Code';         Id = 'Microsoft.VisualStudioCode' }
        @{ Group = 'Dev'; Name = 'Node.js LTS';     Id = 'OpenJS.NodeJS.LTS'; SameMajor = $true; Detect = 'Node.js' }
        @{ Group = 'Dev'; Name = 'Postman';         Id = 'Postman.Postman' }
        # python.org's classic installer, for all users so python is on the system
        # PATH, without the py command. Python 3.16 will not have this installer.
        @{ Group = 'Dev'; Name = 'Python 3.15';     Id = 'Python.Python.3.15'; Scope = 'machine'; Custom = 'Include_launcher=0' }
        # winget's Claude Code does not update itself, this one does.
        @{ Group = 'Dev'; Name = 'Claude Code';     Run = 'irm https://claude.ai/install.ps1 | iex'; Exe = 'claude.exe' }
        # winget's Mistral Vibe is far behind. uv is the Python tool its makers
        # install it with on Windows, on Python 3.14.
        @{ Group = 'Dev'; Name = 'Mistral Vibe';    Run = 'uv tool install --python 3.14 mistral-vibe'; Exe = 'vibe.exe'; Needs = 'astral-sh.uv' }
        # The Visual Studio Installer offers its updates; through winget they fail.
        @{ Group = 'Dev'; Name = 'Visual Studio Community 2026'; Id = 'Microsoft.VisualStudio.Community'; NoUpdate = $true
           Note = 'Large download. Installs without workloads: add them in the Visual Studio Installer. Sign in with a Microsoft account within 30 days, or it locks until you do.' }

        @{ Group = 'Gaming'; Name = 'Steam';           Id = 'Valve.Steam' }
        @{ Group = 'Gaming'; Name = 'GOG Galaxy';      Id = 'GOG.Galaxy' }
        @{ Group = 'Gaming'; Name = 'EA app';          Id = 'ElectronicArts.EADesktop' }
        @{ Group = 'Gaming'; Name = 'Ubisoft Connect'; Id = 'Ubisoft.Connect' }

        @{ Group = 'MediaTools'; Name = 'Remove Empty Directories'; Id = 'JonasJohn.RED.Beta' }
        @{ Group = 'MediaTools'; Name = 'HandBrake';        Id = 'HandBrake.HandBrake' }
        @{ Group = 'MediaTools'; Name = 'Audacity';         Id = 'Audacity.Audacity' }
        @{ Group = 'MediaTools'; Name = 'MKVToolNix';       Id = 'MoritzBunkus.MKVToolNix' }
        @{ Group = 'MediaTools'; Name = 'MakeMKV';          Id = 'GuinpinSoft.MakeMKV' }
        @{ Group = 'MediaTools'; Name = 'Exact Audio Copy'; Id = 'AndreWiethoff.ExactAudioCopy' }
        @{ Group = 'MediaTools'; Name = 'XnConvert';        Id = 'XnSoft.XnConvert' }
    )
}
