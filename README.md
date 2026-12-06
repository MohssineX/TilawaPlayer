<div align="center">

# TilawaPlayer

![TilawaPlayer Logo](logo/TilawaPlayer-logo-180.png)

![Python](https://img.shields.io/badge/python-3-3776AB?logo=python&logoColor=white)
![License](https://img.shields.io/badge/license-GPLv3-green)
![Reciters](https://img.shields.io/badge/Reciters-30-1E8A4C)
![Stars](https://img.shields.io/github/stars/MohssineX/TilawaPlayer?style=social)

</div>

A lightweight Quran player built with Python that runs in the terminal and supports streaming and downloading Quran recitations from MP3Quran servers.

![TilawaPlayer](TilawaPlayer.png)
![reciters](reciters.png)

> [!NOTE]
> 
> Currently, the **TilawaPlayer** project is still in **Beta**, so you may encounter errors, unexpected behavior, or unstable features.
>
> **Feel free to report any bugs or issues.**


## Features 

- Listen to Quran recitations directly from the terminal
- Internet streaming and downloading
- Supports multiple famous Quran reciters
- Lightweight and works well on devices with limited resources

## Supported Reciters

* Abdul Basit Abdus Samad
* Mahmoud Khalil Al-Husary
* Mohamed Siddiq Al-Minshawi
* Mishary Rashid Alafasy
* Maher Al-Muaiqly
* Yasser Al-Dosari
* Saad Al-Ghamdi
* Saud Al-Shuraim
* Ahmed Al-Ajmi
* Abdul Rahman Al-Sudais
* Abu Bakr Al-Shatri
* Muhammad Ayyoub
* Nasser Al-Qatami
* Ali Al-Hudhaifi
* Khalifa Al-Tunaiji
* Ali Jaber
* Bandar Baleela
* Khalid Al-Jalil
* Abdullah Basfar
* Salah Bukhatir
* Abdul Mohsen Al-Qasim
* Abdullah Al-Juhany
* Salah Al-Budair
* Hani Al-Rifai
* Mohamed Gibril
* Mahmoud Ali Al-Banna
* Mustafa Ismail
* Abdul Bari Al-Thubaity
* Wadee Al-Yamani
* Khalid Al-Qahtani

## Supported Platforms

- Windows
- Linux
- macOS
- BSD (FreeBSD, OpenBSD, NetBSD)

Tested on : Linux, Windows 

## Requirements

* Python 3.11 or later
* miniaudio
* Internet connection
* Terminal with ANSI escape sequence support

## Installation

> No virtual environment or manual `pip` commands are needed. The installer handles everything.

### One-line install (Linux & macOS) :

```bash
curl -fsSL https://raw.githubusercontent.com/AhmedAl-Bahrawy/TilawaPlayer/main/install.sh | bash
```

### Or clone the repository and run the installer :

```bash
git clone https://github.com/AhmedAl-Bahrawy/TilawaPlayer.git
cd TilawaPlayer
./install.sh
```

The installer copies the player to `~/.local/share/tilawaplayer`, installs the Python dependencies automatically, and adds a `tilawa` command to `~/.local/bin`.

When the installation is done, open a new terminal (or run `source ~/.bashrc`) and start the player from anywhere with :

```bash
tilawa
```

Downloaded audio files are saved in the directory you are in when you run the command.

> Run `sudo ./install.sh` for a system-wide installation (`/usr/local/bin`),
> and `./install.sh --uninstall` to remove the player.

## Usage

Run the program :

```bash
tilawa
```

---

## If you are a Linux user :

The old manual way still works. Simply clone the repository and then

```bash
chmod +x setup.sh
```

```bash
./setup.sh
```

It will automatically download the required dependencies and run the application.

## License

This project is licensed under the **[GNU General Public License v3.0](https://www.gnu.org/licenses/gpl-3.0.html)**

---

## Acknowledgments

Recitations are streamed and downloaded from the MP3Quran network (mp3quran.net).

---

## Special Thanks 🐱

Special thanks to **Mimi**, the legendary, great, and gentle cat.

---

### If you like it, give it a star :)
