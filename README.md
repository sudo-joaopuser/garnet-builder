# garnet-builder

A [Taskmer](https://github.com/sudo-joaopuser/taskmer) task that builds Android 17 ROMs for **garnet**: Redmi Note 13 Pro 5G
and POCO X6 5G, with kernel 6.6.

| ROM | Build |
| --- | --- |
| crDroid | `brunch garnet` |
| RisingOS | `riseup garnet` and `rise b`: GApps, Core, Vanilla, MicroG or all of them |
| EvolutionX | `lunch lineage_garnet-cp2a-user` and `m evolution` |
| infinityX | `lunch infinity_garnet-user` and `m bacon` |
| PixelOS QPR0 | `lunch custom_garnet-cp2a-userdebug` and `m pixelos` |
| PixelOS QPR2 | `lunch custom_garnet-cp4a-userdebug` and `m pixelos` |

## Use

```bash
taskmer import https://github.com/sudo-joaopuser/garnet-builder
taskmer
```

Choose **garnet-builder** in **Start one Task**, set the options and start. You need around 300 GB of disk for each ROM, 32 GB
of memory, and `git`, `git-lfs`, `curl`, `patch`, `python3` and [`repo`](https://source.android.com/docs/setup/download).

| Option | What it does |
| --- | --- |
| ROM | What to build. Each one has its own sources |
| Version | Only for RisingOS. `all` builds the four, and stops after each one for you to save the zip |
| Sources folder | Where the sources go, for example `/raid0` |
| Sync sources | Downloads or updates the ROM |
| Just fix and build | Clones and syncs nothing. Applies the trees patches, gives you the terminal, waits, and then builds |
| KernelSU-Next | Adds root to the kernel |
| SUSFS | `Public` is the one from simonpunk, `MyFork` is private. Needs KernelSU-Next |
| Clean Kernel Uname | `-android15-8`, without `-dirty` |

After the trees are cloned and patched, the task stops and gives you a terminal to make your changes.
**Don't forget your sign keys.**

Right before each build, the task asks if you want to run `m installclean` and build, or just build directly. Only use
`m installclean` after using a pre cloned tree. It also deletes the zip of the last build from `out`, so save it first.

If a step fails, the task waits and gives you a terminal in the sources. Fix it, press `Ctrl+T` and choose to run the step
again. This needs Taskmer 0.9.3 or newer.

Two repositories are private: the susfs of `MyFork` and the vendor tree of PixelOS QPR2. Git asks for a login when it needs
them.

## Change it

- `roms/<ROM>/` has what is particular to each ROM: `sync.sh`, `patches.sh` and `build.sh`.
- `scripts/` has what they share: the trees, KernelSU-Next, susfs and the kernel version.

A tree that is already there is never touched, so your changes stay. To get it again, delete its folder.
