# Deskdot

See and control your Windows PC from your phone, on your own Wi-Fi. Free, and an early version. No account, no cloud, and no app to install on the phone.

![Deskdot on a phone](pictures/phone.png)

## Get it

Open **PowerShell**, paste this line and press Enter:

```powershell
irm https://github.com/akuraiz2/deskdot/raw/main/install.ps1 | iex
```

Or in **Command Prompt**:

```bat
powershell -c "irm https://github.com/akuraiz2/deskdot/raw/main/install.ps1 | iex"
```

It downloads Deskdot, puts it in `%LOCALAPPDATA%\Programs\Deskdot` and opens it. You can [read the script](install.ps1) first.

**No commands?** [Download Deskdot](https://github.com/akuraiz2/deskdot/raw/main/Deskdot.zip), open the zip, make a new folder for `Deskdot.exe` (not Downloads and not the Desktop), then open it. Windows may show a warning, because the app is new and not signed.

Needs Windows 10 (version 1809 or newer) or Windows 11, and an iPhone or Android phone on the same Wi-Fi.

## Update it

When a new version is ready, a white **Update** button appears in the Deskdot window. Press it once. Deskdot closes, opens again, and your phones stay added. If something goes wrong, the old version comes back. From 4.0.3 on, each update is signed, and Deskdot refuses one without the right signature.

You have version 3.0? It has no Update button yet. Run the install line one more time.

## Windows blocked it?

If you see "An Application Control policy has blocked this file", that is most likely **Smart App Control**, a part of Windows 11 that blocks new apps that are not signed. Deskdot is not signed yet, so it can't open on that PC while Smart App Control is on. Please don't lower your protection only for this app unless you understand what that means.

## Add your phone

1. If Windows asks about the firewall, tick **Private** and press **Allow**.
2. Press **Add phone** and scan the code with your phone camera.
3. Follow the 3 steps on the phone. You do this once.
4. Your phone shows a number. Press the same number on your PC.
5. Add Deskdot to your Home Screen. It opens like an app and stays signed in. If the icon ever asks, press **Add phone** on your PC, then **Scan code** in the icon.

![Scan one code](pictures/add.png)

## What it does

- **Touch:** see your PC screen and tap it. Zoom in on small things
- **Trackpad:** move, tap, scroll and drag, with a trail of dots behind your finger
- **Media:** play, pause, skip and volume
- **Apps:** switch windows with small pictures, open sites and apps
- **Type:** send text and keys, or use the full keyboard
- **Files:** see your Desktop, Downloads, Pictures, Videos, Documents and Music. Save a file on your phone, or send one to your PC
- **Quick exit:** one button that pauses the video, turns your mic off and closes the tab. You choose what it does
- **Slides and Numbers:** next and back for a talk, and a number pad
- **Game:** your phone becomes a keyboard and mouse for relaxed PC games. Left thumb walks, right thumb looks around. Add your own buttons, saved for each game
- **Night:** a timer that pauses, turns the screen off or puts the PC to sleep

![Deskdot sideways](pictures/sideways.png)

![Game mode](pictures/game.png)

Game mode cannot work in games that run as administrator, and some online games may not allow it. Check the rules of your game first.

## Is it safe?

- It only answers phones on your own home network, and everything is encrypted.
- A phone can do nothing until you pick its number on the PC. You can remove a phone at any time.
- Your phone installs a small certificate so it can trust your PC. It can vouch only for your PC's name and home addresses, never for a website. The key that could make more is thrown away after use.
- Add phones only on your own home Wi-Fi, never on public Wi-Fi.
- The phone can't delete, rename or move files. A locked PC gives no files.
- A paired phone has a mouse and a keyboard, like a person in your chair. Pair only phones you trust.
- It cannot control apps that run as administrator.
- It checks this page for a new version once a day. You can turn that off in Settings.

[Privacy](PRIVACY.md)

## Remove it

Turn off **Start with Windows** in Deskdot, quit it from the icon next to the clock, then delete `%LOCALAPPDATA%\Programs\Deskdot` and `%LOCALAPPDATA%\Deskdot`. On your phone, remove the Deskdot certificate:

- **iPhone:** Settings, General, VPN & Device Management
- **Android:** Settings, search "user certificates"

The dotted numbers use Doto, an open font (SIL Open Font License, included in the zip). Codes are read with [jsQR](https://github.com/cozmo/jsQR) (Apache License 2.0).
