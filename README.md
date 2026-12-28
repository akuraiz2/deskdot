# Deskdot

See and control your Windows PC from your phone, on your own Wi-Fi. Free. No account, no cloud, and no app to install on the phone.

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

It downloads Deskdot, puts it in `%LOCALAPPDATA%\Programs\Deskdot` and opens it. To update, run the same line again. You can [read the script](install.ps1) first.

**No commands?** [Download Deskdot 3.0](https://github.com/akuraiz2/deskdot/raw/main/Deskdot.zip), open the zip, move `Deskdot.exe` anywhere you like, then open it. Windows may show a warning, because the app is new and not signed.

Needs Windows 10 (version 1809 or newer) or Windows 11, and an iPhone or Android phone on the same Wi-Fi.

## Add your phone

1. If Windows asks about the firewall, tick **Private** and press **Allow**.
2. Press **Add phone** and scan the code with your phone camera.
3. Follow the 3 steps on the phone. You do this once.
4. Your phone shows a number. Press the same number on your PC.
5. Add Deskdot to your Home Screen. It opens like an app and stays signed in.

![Scan one code](pictures/add.png)

## What it does

- **Touch:** see your PC screen and tap it. Zoom in on small things
- **Trackpad:** move, tap, scroll and drag, with a trail of dots behind your finger
- **Media:** play, pause, skip and volume
- **Apps:** switch windows with small pictures, open sites and apps
- **Type:** send text and keys
- **Night:** a timer that pauses, turns the screen off or puts the PC to sleep

![Deskdot sideways](pictures/sideways.png)

## Is it safe?

- It only answers phones on your own home network, and everything is encrypted.
- A phone can do nothing until you pick its number on the PC. You can remove a phone at any time.
- Your phone installs a small certificate so it can trust your PC. It can only vouch for that one PC. The key that could make more is destroyed as soon as it is made.
- Add phones only on your own home Wi-Fi, never on public Wi-Fi.
- It cannot control apps that run as administrator.

[Privacy](PRIVACY.md)

## Remove it

Turn off **Start with Windows** in Deskdot, quit it from the icon next to the clock, then delete `%LOCALAPPDATA%\Programs\Deskdot` and `%LOCALAPPDATA%\Deskdot`. On your phone, remove the Deskdot certificate:

- **iPhone:** Settings, General, VPN & Device Management
- **Android:** Settings, search "user certificates"

The dotted numbers use Doto, an open font (SIL Open Font License, included in the zip).
