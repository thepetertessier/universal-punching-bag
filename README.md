# Universal Punching Bag

A small multiplayer website where everyone can punch the same virtual punching bag.

## Design goals

- Visitors can open the link and punch immediately as anonymous guests. Tapping or clicking the stationary bag flashes a mark at the spot they hit.
- Each visitor gets an assigned color, like a collaborator in Google Docs. Everyone sees that visitor's punches in the same color at the same spot on the bag, even on different screen sizes.
- A counter at the top of the page shows the current number of punches per second across all visitors.
- Keep the interaction simple and whimsical. Two people opening the site together should be able to discover how it works by taking turns punching the bag.

## Learning goals

Build the project in Elixir with Phoenix, keep it in one repository, and host it on Fly.io. The project should serve as a hands-on introduction to Elixir and Fly.io and a personal demo that is easy to share.

## Implementation plan

Build one phase at a time and follow each with a walkthrough of how it works.

1. **[Single-player interaction](https://github.com/thepetertessier/universal-punching-bag/issues/3).** Build the Phoenix page for phones and computers. Check that a tap or click near the edge of the bag gives immediate feedback under the finger or cursor and that the bag stays still.
2. **[Shared punches and global rate](https://github.com/thepetertessier/universal-punching-bag/issues/4).** Assign visitor colors and broadcast hits. Count all punches on the server in one-second intervals and display the most recently completed interval at the top of the page. Keep punches, colors, and the count in memory. Check with a phone and a computer side by side. A hit near the top-left should flash there in the same color on both devices, both visitors' hits should contribute to the count, and an idle second should display zero.
3. **[Public demo on Fly.io](https://github.com/thepetertessier/universal-punching-bag/issues/5).** Deploy one app instance and repeat the two-device check using the public link. Cover deploying an update and reading the logs in the walkthrough.

Punch customization, damage, abilities, weapons, and upgrades are ideas to revisit after the first demo.

## Run the single-player page

With Elixir 1.15 or later and a compatible Erlang/OTP installed, run these commands from the repository root.

```sh
mix local.hex --force
mix local.rebar --force
mix deps.get
mix phx.server
```

Open [localhost:4000](http://localhost:4000). To try it on a phone, start the server with `BAG_LAN=1 mix phx.server` and open port `4000` at your computer’s local IP address on the same Wi-Fi network.

## Walkthrough

1. The Elixir application starts a Phoenix endpoint backed by Bandit. The router sends `GET /` to the page controller, which returns the HTML. The endpoint serves the CSS and JavaScript directly from `priv/static`.
2. The page uses the same responsive button to draw the bag and receive hits. On pointer-down, the browser measures its current bounds and turns the contact into percentages of the bag’s width and height. The browser places the mark at those percentages and removes it when the flash ends.
3. Click near an edge on a computer and tap near an edge on a phone. The mark should appear under the cursor or finger, and the bag should stay still. Resize the window or rotate the phone and try again. With a keyboard, Tab to the bag and press Enter or Space to flash the center.
