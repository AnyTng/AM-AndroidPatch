hi so, wip, i'll write this better later tyty 
> [!CAUTION]
> EXPERIMENTAL AND STUFF COULD BREAK OR LOOK UGLY!!!!!!!!



Patch an apple music .apkm, .apks, .xapk or .apk with 

on mac:
```bash
python3 patch.py path/to/AppleMusic.apk
```

on windows:
```bash
py patch.py path\to\AppleMusic.apk
```


to patch without certain features of the mod

on mac:
```bash
python3 patch.py --without [arg1] --without [arg2...]
```
on windows:
```bash
py patch.py --without [arg1] --without [arg2...]
```
current features are `atmos`, `glass`, `menus`, `buttons` and `lyrics`

tested on Pixel 8, with Android 17. 
