# d4tJobs

d4tJobs is a civilian jobs resource for d4tCore.

It includes warehouse package delivery, potato picking and bus driver work with a modern UI, per-job earnings and MySQL statistics.

## Jobs

### Warehouse Worker

The player starts the job near the employer NPC, picks up packages and delivers them to the dropoff point.

Default payment:

```text
$5 per package
```

### Potato Picker

The player starts the job near the farmer NPC and collects potatoes from field markers.

### Bus Driver

The player starts the job near the transport NPC, receives a bus and must stop at every bus stop on the route.

## Features

- Employer NPCs
- Start markers
- Job UI
- Per-job earnings display
- MySQL job statistics
- Warehouse package carrying
- Potato field collection
- Bus route with stops
- Server-side distance checks
- Server-side payment validation
- Preview UI

## Installation

1. Import:

```text
sql/d4t_jobs.sql
```

2. Start resources:

```cfg
ensure d4tConnection
ensure d4tData
ensure d4tTarget
ensure d4tCore
ensure d4tJobs
```

## UI Preview

Open:

```text
web/preview.html
```

## Configuration

Main files:

```text
shared/config.lua
shared/jobs.lua
```

## Payments

Payments are configured in:

```text
shared/jobs.lua
```

Warehouse default:

```lua
payment = 5
```

Bus stop default:

```lua
Config.Bus.paymentPerStop = 22
```

## Database Tables

- `d4t_job_stats`
- `d4t_job_history`

## Notes

All important job actions are validated server-side using player distance, cooldowns and active job state.
