1. Connect the phone via USB once and run:
   ```bash
   adb tcpip 5555
   ```

   ```bash
   adb connect 192.168.1.102:5555
   ```

   ```bash
   adb tcpip 5555 && adb connect 192.168.1.103:5555
   ```


flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs