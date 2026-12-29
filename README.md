# insmod-check

Three checks before loading a kernel module by hand: vermagic against the
running kernel, signature state, and declared dependencies. Saves the
"Exec format error" round-trip.

```sh
./insmod-check.sh path/to/module.ko
```
