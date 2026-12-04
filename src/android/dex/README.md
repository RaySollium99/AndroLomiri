This directory stores JVM bytecode artifacts that the on-device `cargo run` APK builder can embed without requiring a Java or Kotlin toolchain in Termux.

`classes.dex` currently contains the Java classes in [`../java/net/sollium/androlomiri/`](../java/net/sollium/androlomiri/): the keyboard accessibility service, the prompt that asks before turning it on, the clipboard content provider, the setup WebView popup, and the external display presentation with its trackpad controls, the Android keyboard on the phone's screen, and the settings page in App info.

To regenerate it on a machine with `javac`, `d8`, and Android platform `android.jar` available:

```bash
mkdir -p /tmp/androlomiri-a11y/classes /tmp/androlomiri-a11y/dex
javac \
  -source 8 \
  -target 8 \
  -bootclasspath "$ANDROID_SDK_ROOT/platforms/android-35/android.jar" \
  -d /tmp/androlomiri-a11y/classes \
  src/android/java/net/sollium/androlomiri/*.java
"$ANDROID_SDK_ROOT/build-tools/35.0.0/d8" \
  --lib "$ANDROID_SDK_ROOT/platforms/android-35/android.jar" \
  --min-api 21 \
  --output /tmp/androlomiri-a11y/dex \
  /tmp/androlomiri-a11y/classes/net/sollium/androlomiri/*.class
cp /tmp/androlomiri-a11y/dex/classes.dex src/android/dex/classes.dex
```
