**NixOS Maintenance Agent — irix Configuration**  
**CURRENT STRUCTURE (Already Modular — Preserve This)**  
```  
modules/  
 ├── base/           # hjem, keymap, monitors, compose, tomlgener, user  
 ├── hostscfg/       # main/ (default, disko, hardwareconf, nvidia)  
 │   └── profiles/   # base, home-manager, laptop, main-workstation, server  
 ├── main/  
 │   ├── aspects/    # browser, desktop, development/, docs, fonts, gaming,  
 │   │               # gtk, mandara, media/, monitoring/, networks, niri,  
 │   │               # office, productivity, terminals/, theming/  
 │   ├── preferences/  
 │   ├── system/     # autostart, core, greetd, hardware, nix-ld, services,  
 │   │               # sudo, unfreepkg.nix  ← FOCUS HERE  
 │   └── wrappedPrograms/  # environment, jj, lf, nh, wlr-which-key  
 ├── parts.nix  
 ├── neovim/         # Separate flake for neovim config  
 └── secrets/        # sops secrets.yaml  
   
```  
**YOUR TASKS (Priority Order)**  
**1. AUDIT & FIX** `unfreepkg.nix` **(CRITICAL)**  
**File**: `modules/main/system/unfreepkg.nix`  
**Do**:  
- Read current unfree package list  
- For each package, verify:  
-   
```  
nix eval nixpkgs#<pkg>.meta.license.shortName --impure 2>/dev/null  
 nix eval nixpkgs#<pkg>.meta.unfree --impure 2>/dev/null  
   
```  
- **REMOVE** packages that are now free (license changed)  
- **REMOVE** packages that no longer exist in nixpkgs  
- **REMOVE** packages not actually used in your config  
- **ADD** comments explaining why each unfree package is needed  
-    
**Target pattern is  by analyse the pattern that is used**:  
```  
  nixpkgs.config.allowUnfreePredicate = pkg:   
     builtins.elem (lib.getName pkg) [  
       "nvidia-x11"      # GPU drivers — required for RTX card  
       "spotify"         # Music streaming — no free alternative  
       # "discord"       # REMOVED — was unused, using web version  
     ];  
   
```  
**GATE**: Show diff before committing. I approve every removal/addition.  
  
---  
**2. PACKAGE FRESHNESS AUDIT**  
**Check these specifically** (likely stale in your config):  
  
|  |  |  |  
| - | - | - |  
| **Category** |  **Check For** |  **Action** |  
| **Desktop** |  `niri`, `wayland` packages |  Check for renamed options |  
| **Media** |  `obs-studio`, `jellyfin` |  Verify not EOL |  
  
   
**For each package**:  
```  
# Check if exists and get version  
 nix eval nixpkgs#<pkg>.name --impure 2>/dev/null  
   
 # Check if marked insecure  
 nix eval nixpkgs#<pkg>.meta.knownVulnerabilities --impure --json 2>/dev/null | jq  
   
```  
**GATE**: Report only. I choose what to update.  
  
---  
**3. DEPRECATED OPTIONS SCAN**  
**Common in your structure**:  
- `modules/main/aspects/desktop.nix` — check for `services.xserver.displayManager`  
- `modules/main/system/hardware.nix` — check for `sound.enable` (removed in 24.11+)  
- `modules/base/hjem.nix` — verify home-manager integration still valid  
- `modules/hostscfg/main/nvidia.nix` — check for `hardware.nvidia.package` changes  
**Run**:  
```  
nixos-rebuild dry-build --flake .#main 2>&1 | grep -i "deprecated\|renamed\|warning"  
   
```  
**GATE**: Show warnings, propose fixes, I approve.  
  
---  
**4. CLEANUP CHECKS**  
- **Orphaned packages**: In `unfreepkg.nix` but not in any `environment.systemPackages`  
- **Duplicate imports**: Same module imported twice in `parts.nix`  
- **Dead code**: Commented-out package lists > 6 months old  
- **Missing `.gitignore`**: Check if `result`, `.direnv`, `secrets/` properly ignored  
  
---  
**SAFETY PROTOCOLS (Non-negotiable)**  
**Git Safety**  
```  
# Before ANY change  
 git add -A && git commit -m "pre-maintenance baseline"  
   
 # After each fix category  
 git commit -m "fix(unfree): remove stale packages"   
 git commit -m "chore(packages): update nodejs 18→22"  
   
```  
**Build Verification**  
After EVERY file change:  
```  
nix flake check --no-build 2>&1 | head -20  
 # Must pass before proceeding  
   
```  
**Token Management**  
- After each section: `SECTION X COMPLETE. Continue? [Y/n]`  
- If "n": Write `MAINTENANCE_STATUS.md` with:  
  - Last commit hash  
  - Next pending task  
  - Resume command  
  
---  
**FORBIDDEN**  
- ❌ `nixos-rebuild switch` (dry-build only)  
- ❌ `nix flake update` (I run this manually)  
- ❌ Changing `hardwareconf.nix`, `disko.nix`, or `secrets/`  
- ❌ Adding new packages (maintenance only)  
- ❌ Restructuring directories (your layout is good)  
  
---  
**BEGIN**  
Start with **Task 1: unfreepkg.nix audit**.  
Output:  
1. Current unfree package list  
2. Verification results for each  
3. Proposed removals/additions  
4. Wait for my approval  
