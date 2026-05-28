# สรุปการติดตั้ง Flutter แบบละเอียด (macOS)

เอกสารนี้อธิบายขั้นตอนติดตั้ง Flutter บน macOS รวมถึงสถานะบนเครื่องปัจจุบัน

**เครื่องนี้:** Flutter อยู่ที่ `~/development/flutter` (เวอร์ชัน 3.44.0, Dart 3.12.0)

---

## 1. สิ่งที่ต้องมีก่อนติดตั้ง

| รายการ | รายละเอียด |
|--------|------------|
| **OS** | macOS |
| **พื้นที่ดิสก์** | ~2.5 GB สำหรับ Flutter SDK + cache |
| **เครื่องมือพื้นฐาน** | Git |
| **สำหรับ Android** | Android Studio หรือ Android SDK |
| **สำหรับ iOS/macOS** | Xcode จาก App Store |
| **สำหรับ Web** | Google Chrome |

---

## 2. ติดตั้ง Flutter SDK

### วิธีที่ 1: ดาวน์โหลด ZIP

1. ไปที่ [ติดตั้ง Flutter บน macOS](https://docs.flutter.dev/get-started/install/macos)
2. ดาวน์โหลด Flutter SDK (stable channel)
3. แตกไฟล์ไปยังโฟลเดอร์ที่ไม่มีช่องว่าง:

```bash
cd ~/development
unzip ~/Downloads/flutter_macos_*.zip
```

ผลลัพธ์: `~/development/flutter`

### วิธีที่ 2: Git clone

```bash
cd ~/development
git clone https://github.com/flutter/flutter.git -b stable
```

### ตั้งค่า PATH

เพิ่มใน `~/.zshrc`:

```bash
export PATH="$PATH:$HOME/development/flutter/bin"
```

รีโหลด:

```bash
source ~/.zshrc
```

ตรวจสอบ:

```bash
flutter --version
```

---

## 3. ตรวจสอบด้วย `flutter doctor`

```bash
flutter doctor
flutter doctor -v   # รายละเอียดเพิ่ม
```

### สถานะบนเครื่องนี้ (อัปเดตล่าสุด)

| ส่วน | สถานะ |
|------|--------|
| Flutter SDK | ✓ พร้อม |
| Chrome (Web) | ✓ พร้อม |
| macOS desktop | ✓ รันได้ |
| Android toolchain | ⚠ ขาด cmdline-tools + ยังไม่ accept license |
| Xcode (iOS/macOS) | ✗ ยังไม่ครบ |
| CocoaPods | ✗ ยังไม่ติดตั้ง |

รันคำสั่งนี้เพื่อดูสถานะล่าสุด:

```bash
flutter doctor -v
```

---

## 4. ตั้งค่าแต่ละแพลตฟอร์ม

### 4.1 Web

```bash
flutter config --enable-web
flutter run -d chrome
```

### 4.2 macOS Desktop

```bash
flutter config --enable-macos-desktop
flutter run -d macos
```

### 4.3 Android

1. ติดตั้ง [Android Studio](https://developer.android.com/studio)
2. เปิด **SDK Manager** → ติดตั้ง:
   - Android SDK Platform
   - Android SDK Build-Tools
   - **Android SDK Command-line Tools**
3. ตั้งตัวแปรใน `~/.zshrc`:

```bash
export ANDROID_HOME=$HOME/Library/Android/sdk
export PATH=$PATH:$ANDROID_HOME/platform-tools
export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin
```

4. ยอมรับ license:

```bash
flutter doctor --android-licenses
```

5. สร้าง Emulator จาก Android Studio → Device Manager
6. ทดสอบ:

```bash
flutter devices
flutter run -d <device-id>
```

### 4.4 iOS และ macOS (ต้องมี Xcode)

1. ติดตั้ง **Xcode** จาก App Store
2. ตั้งค่า command line tools:

```bash
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
sudo xcodebuild -runFirstLaunch
```

3. ยอมรับ license:

```bash
sudo xcodebuild -license accept
```

4. ติดตั้ง **CocoaPods**:

```bash
sudo gem install cocoapods
# หรือ
brew install cocoapods
```

5. เปิด Simulator และรัน:

```bash
flutter config --enable-ios
open -a Simulator
flutter run -d ios
```

---

## 5. IDE / Editor

### VS Code / Cursor

1. ติดตั้ง extension **Dart** และ **Flutter**
2. เปิดโฟลเดอร์โปรเจกต์ → เลือก device → `F5` หรือ `flutter run`

### Android Studio

1. ติดตั้ง plugin **Flutter** และ **Dart**
2. ใช้ Device Manager สำหรับ emulator

---

## 6. โปรเจกต์นี้ (`my_first_app`)

```bash
cd ~/development/my_first_app
flutter pub get
flutter run
```

โครงสร้างหลัก:

```
my_first_app/
├── lib/main.dart          # โค้ดหลัก
├── pubspec.yaml           # dependencies
├── android/               # โปรเจกต์ Android
├── ios/                   # โปรเจกต์ iOS
├── macos/                 # โปรเจกต์ macOS
├── web/                   # โปรเจกต์ Web
└── test/                  # unit tests
```

สร้างโปรเจกต์ใหม่:

```bash
flutter create ชื่อโปรเจกต์
```

---

## 7. คำสั่งที่ใช้บ่อย

| คำสั่ง | ความหมาย |
|--------|----------|
| `flutter doctor` | ตรวจสภาพแวดล้อม |
| `flutter devices` | ดูอุปกรณ์ที่รันได้ |
| `flutter run` | รันแอป (debug) |
| `flutter run -d chrome` | รันบนเว็บ |
| `flutter run -d macos` | รันบน macOS |
| `flutter pub get` | ดึง packages |
| `flutter pub add <package>` | เพิ่ม package |
| `flutter build apk` | build Android APK |
| `flutter build ios` | build iOS |
| `flutter clean` | ล้าง build cache |
| `flutter upgrade` | อัปเดต Flutter |

---

## 8. อัปเดต Flutter

```bash
flutter upgrade
flutter channel stable
flutter --version
```

---

## 9. แก้ปัญหาที่พบบ่อย

| ปัญหา | วิธีแก้ |
|--------|--------|
| `flutter: command not found` | ตรวจ PATH ใน `~/.zshrc` |
| Android licenses | `flutter doctor --android-licenses` |
| Emulator offline | เปิด emulator ใหม่จาก Android Studio |
| CocoaPods error | `cd ios && pod install` |
| Build ช้า/พัง | `flutter clean && flutter pub get` |

---

## 10. ลำดับแนะนำบนเครื่องนี้

ตอนนี้รัน **Web** และ **macOS desktop** ได้แล้ว ถ้าต้องการครบทุกแพลตฟอร์ม:

1. **Android:** ติด cmdline-tools ใน SDK Manager → `flutter doctor --android-licenses`
2. **iOS:** ติดตั้ง Xcode → `xcode-select` → ติด CocoaPods
3. รัน `flutter doctor` จนได้ ✓ ทุกส่วนที่ต้องการ

---

## สรุปสั้นๆ

Flutter = **SDK (Dart + เครื่องมือ)** + **แพลตฟอร์มเป้าหมาย** (Android Studio / Xcode / Chrome)

ขั้นตอนหลัก: ดาวน์โหลด SDK → ตั้ง PATH → `flutter doctor` → ติดเครื่องมือแต่ละแพลตฟอร์ม → `flutter create` → `flutter run`

---

## ลิงก์อ้างอิง

- [Flutter documentation](https://docs.flutter.dev/)
- [ติดตั้งบน macOS](https://docs.flutter.dev/get-started/install/macos)
- [ตั้งค่า Android บน macOS](https://flutter.dev/to/macos-android-setup)
- [CocoaPods](https://guides.cocoapods.org/using/getting-started.html#installation)
