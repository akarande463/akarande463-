# 🎉 Hostie

Hosting a party means juggling what to buy, what to cook, who's coming, and
what they're bringing — usually across three different group chats. Hostie
is a single page per party that keeps all of it in one place.

## What it does

- **Host a party.** Pick a vibe (potluck, pregame, birthday, or something
  else), name it, set a date/location.
- **Track guests.** Add guests and their RSVP status.
- **Real-time bring-list.** Guests check in (no account needed — just pick
  or add their name) and claim items off the checklist. Every open browser
  tab sees claims update live, no refresh needed.
- **Vibe-based suggestions.** Once a party has a vibe, Hostie surfaces decor
  to buy (with one-click shopping search links), food/drink/supply ideas you
  can add to the checklist in one click, Pinterest inspo and recipe links, a
  Spotify playlist search, and a short list of activity ideas — all scoped
  to the party type.

## Domain model

```
User (host account via Devise)
  └─ has_many Parties
       ├─ has_many Guests        (name, rsvp_status)
       └─ has_many Items          (name, category, optional belongs_to Guest once claimed)
```

## Running it locally

```bash
bundle install
bin/rails db:migrate
bin/rails sample_data   # creates host@example.com / password with a sample party
bin/server
```

## Tech

Rails 8, Postgres, Devise (host auth), Turbo Streams + Action Cable (live
checklist updates — `solid_cable`/async adapter, no extra infra), Propshaft.

## Deploying

The app is pre-configured for Render's free tier with an external Neon Postgres
database; the walkthrough is the [Deploying a Rails App to Render](https://learn.firstdraft.com/lessons/215-rails-on-render)
lesson, and the reasons behind each setting are in
[Configuring Rails for Render's Free Tier](https://learn.firstdraft.com/lessons/875-configuring-rails-for-render-free-tier).

Environment variables in production:

| Key | Who sets it | What it does |
|---|---|---|
| `DATABASE_URL` | you, once, when Render creates the Blueprint | Your Neon **direct** connection string (no `-pooler` in the hostname) |
| `SECRET_KEY_BASE` | Render generates it | Signs cookies and sessions; no `config/master.key` is needed |
| `ROLLBAR_ACCESS_TOKEN` | you, optional | Turns on error reporting to [Rollbar](https://rollbar.com); without it Rollbar stays silent |
| `WEB_CONCURRENCY`, `RAILS_MAX_THREADS`, `DB_POOL`, `SOLID_QUEUE_IN_PUMA` | `render.yaml` | The single-process, 512 MB memory profile (see `config/puma.rb`) |
| `SOLID_QUEUE_POLL_INTERVAL`, `SOLID_QUEUE_DISPATCH_INTERVAL`, `SOLID_CABLE_POLL_INTERVAL` | optional | Seconds between database polls in production (default 5, 5, 1); lower them only if you can afford the bandwidth |
| `SOLID_CACHE_MAX_SIZE_MB` | optional | Cache budget inside the shared database (default 64) |
| `RACK_ATTACK_LIMIT` | optional | Requests allowed per IP per five minutes (default 300) |

Add `healthCheckPath: /up` under the web service in `render.yaml` so Render waits for
Rails to boot before sending visitors; the `/up` route is already in `config/routes.rb`.

All files are covered by the MIT license, see [LICENSE.txt](LICENSE.txt).
