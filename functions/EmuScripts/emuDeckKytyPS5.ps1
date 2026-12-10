$KYTYPS5_configPath = "$emusPath\kytyps5"
$KYTYPS5_configFile = "$KYTYPS5_configPath\Kyty.ini"

function KYTYPS5_install(){
    setMSG "Downloading KytyPS5"
    $url_kytyps5 = getLatestReleaseURLGH "KytyPS5/KytyPS5" "zip" "Windows-x64"

    if (-not $url_kytyps5){
        throw "KytyPS5: no se encuentra la descarga de Windows x64"
    }

    download $url_kytyps5 "kytyps5.zip"
    moveFromTo "$temp/kytyps5" "$emusPath/kytyps5"
    createLauncher "kytyps5"
}

function KYTYPS5_init(){
    setMSG "KytyPS5 - Configuration"
    copyFromTo "$env:APPDATA\EmuDeck\backend\roms\ps5" "$romsPath\ps5"
    copyFromTo "$env:APPDATA\EmuDeck\backend\configs\kytyps5" "$KYTYPS5_configPath"

    KYTYPS5_setEmulationFolder
    KYTYPS5_setupSaves
}

function KYTYPS5_IsInstalled(){
    $launcherExists = Test-Path -Path "$emusPath\kytyps5\kyty_launcher.exe" -PathType Leaf
    $emulatorExists = Test-Path -Path "$emusPath\kytyps5\kyty_emulator.exe" -PathType Leaf

    if ($launcherExists -and $emulatorExists){
        Write-Output "true"
    }else{
        Write-Output "false"
    }
}

function KYTYPS5_resetConfig(){
    KYTYPS5_init

    if ($?){
        Write-Output "true"
    }
}

function KYTYPS5_addToSteam(){
    setMSG "Adding KytyPS5 to Steam"

    add_to_steam 'kytyps5' 'KytyPS5' "$toolsPath\launchers\kytyps5.ps1" "$emusPath\kytyps5" "$emudeckFolder\backend\tools\launchers\icons\kytyps5.ico" "Emulation"
}

function KYTYPS5_setEmulationFolder(){
    $emulationFolder = $emulationPath.Replace('\', '/')
    sedFile "$KYTYPS5_configFile" "/run/media/mmcblk0p1/Emulation" "$emulationFolder"
}

function KYTYPS5_setupSaves(){
    setMSG "KytyPS5 - Saves Links"

    mkdir "$emusPath\kytyps5\_SaveData" -ErrorAction SilentlyContinue
    mkdir "$emulationPath\saves\kytyps5\saves" -ErrorAction SilentlyContinue

    $simLinkPath = "$emusPath\kytyps5\_SaveData"
    $emuSavePath = "$emulationPath\saves\kytyps5\saves"

    createSaveLink $simLinkPath $emuSavePath
}

function KYTYPS5_uninstall(){
    Remove-Item -Path "$emusPath\kytyps5" -Recurse -Force

    if ($?){
        Write-Output "true"
    }
}