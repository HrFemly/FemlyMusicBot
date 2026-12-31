# 🎵 FemlyMusicBot

**FemlyMusicBot** एक तेज़ और भरोसेमंद Telegram Voice Chat Music Bot है, जो **Pyrogram**, **PyTgCalls**, **yt-dlp** और **MongoDB** पर आधारित है। यह आपके Telegram ग्रुप के वॉइस चैट में हाई-क्वालिटी ऑडियो स्ट्रीम करता है।

---

## ✨ खासियतें (Features)
- Telegram Group Voice Chat (VC) में स्मूथ और हाई-क्वालिटी ऑडियो स्ट्रीमिंग
- **YouTube** (`yt-dlp` + `COOKIES_URL` सपोर्ट) के ज़रिए गाने प्ले करना
- **MongoDB** डेटाबेस सपोर्ट
- कस्टम इनलाइन कीबोर्ड और आसान यूज़र इंटरफेस
- तेज़ और स्थिर परफॉर्मेंस (`FFmpeg`, `Deno`, और `uv` सपोर्ट)

---

## 🔑 ज़रूरी वेरिएबल्स (Environment Variables / Secrets)

| वेरिएबल | विवरण / कहाँ से निकालें |
| :--- | :--- |
| `OWNER_ID` | आपकी खुद की Telegram User ID (`@userinfobot` या `@MissRose_bot` से `/id` भेजकर) |
| `BOT_TOKEN` | `@BotFather` → `/mybots` → अपना बॉट → **API Token** |
| `API_ID` | [my.telegram.org](https://my.telegram.org) → API development tools से (केवल नंबर) |
| `API_HASH` | [my.telegram.org](https://my.telegram.org) से (अक्षरों व नंबरों की स्ट्रिंग) |
| `SESSION` | असिस्टेंट अकाउंट का **Pyrogram v2 String Session** |
| `MONGO_URL` | [MongoDB Atlas](https://www.mongodb.com) से कनेक्शन URL (`0.0.0.0/0` Network Access चालू रखें) |
| `LOGGER_ID` | प्राइवेट लॉग ग्रुप की ID (`-100xxxxxxxxxx`), जहाँ बॉट और असिस्टेंट दोनों **Admin** हों |
| `COOKIES_URL` | YouTube `cookies.txt` को **batbin.me** पर सेव करके उसका Raw लिंक (`https://batbin.me/raw/...`) |

---

## 🚀 तरीका 1: GitHub Codespaces पर तुरंत टेस्ट करें

1. इस रिपॉज़िटरी में **Code → Codespaces → Create codespace** पर क्लिक करें।
2. टर्मिनल में **FFmpeg**, **Deno** और **uv** इंस्टॉल करें:
   ```bash
   sudo apt update && sudo apt install -y ffmpeg unzip curl
   curl -fsSL https://deno.land/install.sh | sh
   export DENO_INSTALL="$HOME/.deno" && export PATH="$DENO_INSTALL/bin:$PATH"
   curl -LsSf https://astral.sh/uv/install.sh | sh && source $HOME/.local/bin/env
   ```
3. `.env` फाइल बनाएँ और अपनी डिटेल्स भरें:
   ```bash
   cp sample.env .env
   nano .env
   ```
   *(सेव करने के लिए `Ctrl + O` → `Enter` → `Ctrl + X` दबाएँ। `=` के दोनों तरफ स्पेस न रखें।)*
4. बॉट स्टार्ट करें:
   ```bash
   bash start
   ```

*(दोबारा Codespace खोलने पर सिर्फ़ ये कमांड चलाएँ:)*
```bash
export DENO_INSTALL="$HOME/.deno" && export PATH="$DENO_INSTALL/bin:$PATH" && source $HOME/.local/bin/env && bash start
```

---

## ⚙️ तरीका 2: GitHub Actions से टेस्ट करें (अधिकतम ~6 घंटे)

1. रेपो की **Settings → Secrets and variables → Actions** में ऊपर टेबल में दिए सभी 8 Secrets सेव करें।
2. `.github/workflows/test.yml` फाइल पहले से तैयार है—बस **Actions → Test Music Bot → Run workflow** पर क्लिक करें।

---

## 💻 तरीका 3: Ubuntu VPS पर 24/7 होस्ट करें (सबसे भरोसेमंद)

```bash
sudo apt update && sudo apt upgrade -y
sudo apt install -y git python3-pip ffmpeg unzip curl screen
curl -fsSL https://deno.land/install.sh | sh
export DENO_INSTALL="$HOME/.deno" && export PATH="$DENO_INSTALL/bin:$PATH"
curl -LsSf https://astral.sh/uv/install.sh | sh && source $HOME/.local/bin/env

git clone https://github.com/HrFemly/FemlyMusic.git
cd FemlyMusic
cp sample.env .env
nano .env

screen -S musicbot
bash start
```

*(बैकग्राउंड में चलते रहने देने के लिए `Ctrl + A` फिर `D` दबाएँ।)*

---

## 🛠️ आम एरर्स और समाधान (Troubleshooting)
- **`uv: command not found`:** `curl -LsSf https://astral.sh/uv/install.sh | sh && source $HOME/.local/bin/env` चलाएँ, या बिना `uv` के `pip3 install -U -r requirements.txt && python3 -m FemlyMusic` से चलाएँ।
- **`bash: start: No such file or directory`:** अगर रेपो में फाइल का नाम बड़ा `Start` है, तो `bash Start` चलाएँ।
- **`KeyError` / `ValueError`:** `.env` या GitHub Secrets में वेरिएबल के नाम की स्पेलिंग और वैल्यू चेक करें।

---

## ⚠️ सुरक्षा नोट (Important)
- अपना `BOT_TOKEN`, `SESSION`, `MONGO_URL` या `.env` फाइल कभी भी किसी के साथ शेयर न करें और न ही पब्लिक GitHub रेपो में अपलोड करें।
- 24/7 लगातार होस्टिंग के लिए **Oracle Cloud Free Tier** या किसी Ubuntu VPS का उपयोग करें।

---

## 📞 सपोर्ट और क्रेडिट
- डेवलपर / कम्युनिटी: [@worldfemly](https://t.me/worldfemly)
