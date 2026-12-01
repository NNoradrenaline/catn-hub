# Catn Control

One window that shows and controls every Catn script on your accounts.

## Install it
A Windows app (Electron). `npm install`, then `npm run dist` builds it into `release/win-unpacked`
(and an installer). The current install lives in `%LOCALAPPDATA%\Programs\Catn Control` with desktop and
Start menu shortcuts. `npm start` runs it straight from the source.

Sign in once with your Firebase email and password.

## Accounts
Every account running a Catn script shows up on its own. The script's Settings tab tells the player
that the hub owner can control it remotely.

## How it works
- Every Catn window sends its menu and current values to `menus/<account>/<window>`.
- The app writes orders to `orders/<account>/<id>`. Firebase only accepts them from the owner's login.
- The script applies an order through the control's own setter (exactly like a click) and replies in `acks/`.
  The app shows pending, then ✓ or ✗ with the reason, and cleans both up.
- Orders older than the script's start or older than 60 s are ignored, so a hop or rejoin never replays.

## Firebase rules
```json
{
  "rules": {
    ".read": true,
    ".write": false,
    "accounts": { ".write": true },
    "boards":   { ".write": true },
    "menus":    { ".write": true },
    "acks":     { ".write": true },
    "stats": { "runs": { "$run": {
      ".write": "newData.exists()",
      ".validate": "newData.hasChildren(['p', 'st', 't'])",
      "$f": { ".validate": "newData.isNumber() || newData.isBoolean() || (newData.isString() && newData.val().length <= 64)" }
    } } },
    "orders":   { ".write": "auth != null && auth.uid === '<your uid>'" }
  }
}
```

## Tests
`node app/core.test.js` and `python tests/bridge_test.py` (needs `pip install lupa`).
Open `catn-control.html?demo` to try the app with made-up data.
