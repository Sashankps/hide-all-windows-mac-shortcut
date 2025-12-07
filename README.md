# Hide Windows - Hammerspoon Show Desktop Toggle

Press **Alt + D** to minimize all windows. Press again to restore them.

## Installation

### 1. Install Hammerspoon

```bash
brew install --cask hammerspoon
```

Or download from [hammerspoon.org](https://www.hammerspoon.org/).

### 2. Grant Accessibility Permissions

1. Open **System Settings** → **Privacy & Security** → **Accessibility**
2. Click the lock icon and authenticate
3. Enable **Hammerspoon** in the list
4. If Hammerspoon isn't listed, click **+** and add it from `/Applications`

### 3. Setup the Script

Copy `init.lua` to your Hammerspoon config directory:

```bash
cp init.lua ~/.hammerspoon/init.lua
```

Or append to an existing config:

```bash
cat init.lua >> ~/.hammerspoon/init.lua
```

### 4. Reload Hammerspoon

Click the Hammerspoon menu bar icon → **Reload Config**

Or press **Cmd + Shift + R** if you have the default reload hotkey.

## Usage

| Action | Hotkey |
|--------|--------|
| Toggle Show Desktop | **Alt + D** |

First press minimizes all visible windows. Second press restores them.
