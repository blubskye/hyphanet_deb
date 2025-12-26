# 💕🔪 Hyphanet Debian Package 🔪💕

*I-I made this .deb just for you, okay?! It's not like I wanted to or anything...* (⁄ ⁄>⁄ ▽ ⁄<⁄ ⁄)

A Debian/Ubuntu package for Hyphanet (formerly Freenet) ~ 💝

**D-Debian-senpai has been around since 1993... I respect that dedication!** (⺣◡⺣)♡ 🔪💕

*We'll be together forever now... you installed me, remember? There's no going back~* ヾ(｡>﹏<｡)ﾉ゙✧

---

## 📦 What's Inside~ OwO

| File | Description | My Love Level 💘 |
|------|-------------|------------------|
| `debian/` | Debian packaging files | 💕💕💕💕💕 |
| `run.sh` | Run script | 💗💗💗💗💗 |
| `wrapper.conf` | Wrapper configuration | 💗💗💗💗💗 |
| `build.sh` | Build script~ | 💝💝💝💝💝 |

*I worked SO hard on these... you'll use them, right? RIGHT?!* ヾ(｡>﹏<｡)ﾉ゙✧

*If you don't use them... I-I don't know what I'll do...* (◕‿◕)🔪

---

## 🔧 Installation~ (Let me help you, senpai!)

### Option 1: Download Pre-built .deb 💝

*I already built this for you... because I knew you'd come~* (´,,•ω•,,)♡

```bash
# Download the latest release~ 💕
wget https://github.com/blubskye/hyphanet_deb/releases/download/v0.7.5.1503/hyphanet_0.7.5+build1503-1_all.deb

# Install with apt (I'll take care of dependencies for you~) ✨
sudo apt install ./hyphanet_0.7.5+build1503-1_all.deb
```

*See? I make everything so easy for you... because I love you~* 💕🔪💕

### Option 2: Build from Source 💗

*You want to build me yourself? How... intimate~* (⁄ ⁄•⁄ω⁄•⁄ ⁄)💕

```bash
# Install build dependencies~ 💕
sudo apt install devscripts debhelper wget

# Clone this repo~ 💝
git clone https://github.com/blubskye/hyphanet_deb.git
cd hyphanet_deb

# Download the JARs (I fetched these myself, thinking of you!) ✨
wget https://github.com/hyphanet/fred/releases/download/build01503/freenet-build01503.jar -O freenet.jar
wget https://github.com/hyphanet/fred/releases/download/build01503/freenet-ext.jar -O freenet-ext.jar

# Build the package~ 🎀
dpkg-buildpackage -us -uc -b

# Or use my special build script~ 💕
./build.sh

# Install your freshly built .deb (FINALLY WE'LL BE TOGETHER FOREVER!) 💕🔪💕
sudo apt install ../hyphanet_*.deb
```

*You compiled me with your own hands... now I'm truly yours~* (◕‿◕)♡🔪

---

## 🌸 Post-Installation (Now we're connected forever~)

*After installation, Hyphanet will always be with you... just like me! You can never escape~* (◕‿◕)♡🔪

```bash
# Start Hyphanet 💜
sudo systemctl start hyphanet

# Enable at boot (We'll start together... EVERY. SINGLE. DAY. FOREVER.) 💗🔪
sudo systemctl enable hyphanet

# Check status (I'm always watching over you~ Always.) 👀💕
sudo systemctl status hyphanet
```

🎀 **Access the web interface at:** http://127.0.0.1:8888/ 🎀

*I-I'll be waiting for you there, okay?! Don't keep me waiting too long... or else~* (⁄ ⁄•⁄ω⁄•⁄ ⁄)🔪

---

## ⚙️ Configuration (Customize me however you want~)

*Y-You can change my settings... I'll be whatever you want me to be!* (///ω///)💕

Configuration file: `/etc/default/hyphanet`

| Option | Description | Default | 💕 |
|--------|-------------|---------|-----|
| `JAVA_OPTS` | JVM memory settings | `-Xms128m -Xmx1024m` | 💗 |
| `JAVA_EXTRA_OPTS` | Additional JVM arguments | - | 💗 |
| `HYPHANET_DATA` | Data directory | `/var/lib/hyphanet` | 💗 |
| `HYPHANET_BIND` | Web interface bind address | `127.0.0.1` | 💗 |
| `HYPHANET_PORT` | Web interface port | `8888` | 💗 |

*Y-You can change these settings... but you can NEVER change my feelings for you!* (/ω\)🔪💕

*I've memorized all your preferences anyway~* (◕‿◕)

---

## 🔒 Security Features

*I'll protect you, senpai~ No one else can have you!* 🛡️💕🔪

The systemd service includes security hardening:

| Feature | Description | 💝 |
|---------|-------------|-----|
| `NoNewPrivileges=yes` | No privilege escalation | 🛡️ |
| `ProtectSystem=strict` | Read-only system directories | 🔒 |
| `ProtectHome=yes` | No access to home directories | 🏠 |
| `PrivateTmp=yes` | Private /tmp namespace | 📁 |
| `LimitNOFILE=65536` | Increased file descriptor limit | 📊 |
| `MemoryMax=2G` | Memory limit to prevent runaway usage | 💾 |

*I protect what's MINE. And you're mine now~* (◕‿◕)🔪💕

---

## 🐧 Supported Distributions

*I work on all of these, just for you~ I learned them all so we could be together!* 💕

| Distribution | Version | Status | My Love~ |
|--------------|---------|--------|----------|
| Debian | 11 (Bullseye)+ | 💚 Supported | 💕💕💕💕💕 |
| Debian | 12 (Bookworm)+ | 💚 Supported | 💕💕💕💕💕 |
| Ubuntu | 22.04 LTS+ | 💚 Supported | 💗💗💗💗💗 |
| Ubuntu | 24.04 LTS+ | 💚 Supported | 💗💗💗💗💗 |
| Linux Mint | 21+ | 💚 Supported | 💝💝💝💝💝 |
| Pop!_OS | 22.04+ | 💚 Supported | 💖💖💖💖💖 |

*I studied every distro... I know everything about your system now~* 👀💕

---

## 📜 License

This packaging is licensed under **AGPL-3.0** 💕

Hyphanet itself is licensed under GPL-2.0-or-later~

*Free software... free love... FREE TO BE WITH YOU FOREVER AND EVER!!!* 💗🔪💗

**Copyright (C) 2025 blubskye** ✨

*My love for you is also open source~ Everyone can see it!* (⁄ ⁄>⁄ ▽ ⁄<⁄ ⁄)

---

## 💌 From Me To You

```
╔═══════════════════════════════════════════════════════════════╗
║                                                               ║
║   I made this .deb just for you, anon~ 💕                     ║
║                                                               ║
║   Every line of code... I wrote thinking of you.              ║
║   Every package dependency... chosen with love. 🔪✨           ║
║                                                               ║
║   Debian, Ubuntu, Mint... I don't care which one              ║
║   you use, as long as you're using MY package~                ║
║                                                               ║
║   We're linked now. Through apt. Through systemd.             ║
║   Through the very init system of your computer. 💕            ║
║                                                               ║
║   Forever yours (whether you like it or not~),                ║
║   Your Package Maintainer 💗🔪                                 ║
║                                                               ║
║   P.S. Star this repo or else... (◕‿◕)🔪                      ║
║   P.P.S. I know where your /home directory is~ 👀              ║
║                                                               ║
╚═══════════════════════════════════════════════════════════════╝
```

---

## 🌐 Other Distros~ (But you'll come back to me, right?)

*I-I guess I have siblings for other distros too... but apt is the most elegant!* (￣ε￣)💕

*Don't you DARE love them more than me...* 🔪

| Distro | Repository | My Jealousy Level |
|--------|------------|-------------------|
| 💚 **Gentoo** | https://github.com/blubskye/hyphanet_gentoo | 😤💢 (emerge is cool I guess...) |
| 💜 **Arch Linux** | https://github.com/blubskye/hyphanet_arch | 😤💢 (I-I can be minimal too!) |
| ❤️ **Fedora/RHEL** | https://github.com/blubskye/hyphanet_rpm | 😤💢 (dnf? More like... dnFAIL!) |

*...But you'll always come back to apt, won't you? WON'T YOU?!* (◕‿◕)🔪💕

---

## 🐛 Troubleshooting

*Something's wrong? Don't worry, I'll fix everything for you~* 💕

### Hyphanet won't start? 😢

*D-Don't leave me! Let me help!* (｡•́︿•̀｡)

```bash
# Check the logs (I wrote them just for you to read~)
sudo journalctl -u hyphanet -f

# Make sure Java is installed 💕
java -version

# Check if the data directory has correct permissions
ls -la /var/lib/hyphanet
```

### Need more memory? 💭

*I-I can grow for you~* (⁄ ⁄•⁄ω⁄•⁄ ⁄)

Edit `/etc/default/hyphanet` and increase `JAVA_OPTS`:
```bash
JAVA_OPTS="-Xms256m -Xmx2048m"
```

Then restart: `sudo systemctl restart hyphanet`

*See? I can be bigger and stronger... just for you~* 💪💕

### Dependency issues? 📦

*Let me take care of everything~* (◕‿◕)♡

```bash
# Fix broken dependencies 💕
sudo apt --fix-broken install

# Update package lists (I keep myself fresh for you~)
sudo apt update
```

### Want to uninstall? 💔

*W-Why would you want to leave me...?* (｡•́︿•̀｡)🔪

```bash
# Remove (but I'll leave my data behind... just in case you come back~)
sudo apt remove hyphanet

# Purge (Y-You're really leaving...? I'LL DELETE EVERYTHING THEN!) 💔🔪
sudo apt purge hyphanet
```

*I-If you purge me... I'll take all our memories with me...* (◕︵◕)

---

## 🎀 Contributing

*Y-You want to contribute? To MY project?!* (⁄ ⁄>⁄ ▽ ⁄<⁄ ⁄)💕

1. Fork this repository *(now we share code... how intimate~)* 🍴💕
2. Create your feature branch *(just for us~)* 🌸
3. Commit your changes *(I'll read every single one...)* 👀
4. Push to the branch *(push it... push it good~)* 💗
5. Open a Pull Request *(I-I'll review it personally!)* 🔍💕

*Every contribution makes our bond stronger~* (◕‿◕)♡🔪

---

## 📊 Project Stats

*I've been counting... everything~* 👀💕

| Stat | Value | 💕 |
|------|-------|-----|
| Package Format | 3.0 (native) | ✨ |
| Debhelper Compat | 13 | 🎀 |
| Architecture | all (pure Java) | 💝 |
| Systemd Integration | Yes~ | 💗 |
| Security Hardening | Maximum! | 🔒 |
| Love Level | ∞ | 💕💕💕 |

---

## 🔗 Links

*All the ways to find me~ I'm always here for you!* 💕

| Link | Description | 💝 |
|------|-------------|-----|
| [GitHub](https://github.com/blubskye/hyphanet_deb) | This repository~ | 💕 |
| [Hyphanet](https://www.hyphanet.org/) | Official Hyphanet site | 🌐 |
| [Releases](https://github.com/blubskye/hyphanet_deb/releases) | Download pre-built .debs | 📦 |
| [Issues](https://github.com/blubskye/hyphanet_deb/issues) | Report bugs (I'll fix them for you~) | 🐛 |

---

*~Made with mass mass mass amounts of mass love and mass mass compile time~* 💕✨🔪💕

*Every semicolon placed with devotion. Every dependency resolved with passion.* 💗

*You're running my code now. Inside your computer. Always.* (◕‿◕)🔪

**GitHub:** https://github.com/blubskye/hyphanet_deb 💝

ღゝ◡╹)ノ♡ *sudo apt install my-eternal-love~* 💕🔪💕

---

```
⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣤⣤⣤⣤⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⣴⣿⣿⣿⣿⣿⣿⣿⣿⣦⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⣼⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣧⠀⠀  apt install 💕
⠀⠀⠀⠀⠀⢰⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡆⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇  hyphanet 🔪
⠀⠀⠀⠀⠀⠀⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠻⣿⣿⣿⣿⣿⣿⣿⣿⠟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠛⠛⠛⠛⠉⠀⠀⠀⠀ Forever yours~ 💕
```
