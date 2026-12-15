# eds: sample Salt content for VCF security automation

Read-only audit states, custom execution modules and matching pillars.
Only `banner.sls` writes anything, and only under `/tmp/eds`.

| Path | Use as | Git source setting |
|---|---|---|
| `eds/states/` | `gitfs` (states and `_modules`) | root directory `eds/states` |
| `eds/pillar/` | `git_pillar` | root directory `eds/pillar` |

## States (`eds/states`)

| State | What it checks |
|---|---|
| `baseline` | Includes every audit below |
| `sshd_config_audit` | `/etc/ssh/sshd_config` mode |
| `passwd_shadow_audit` | `/etc/passwd`, `group`, `shadow`, `gshadow` modes |
| `sudoers_audit` | `/etc/sudoers` mode |
| `world_writable_scan` | World-writable files in sensitive directories |
| `listening_ports_report` | TCP listeners that are not in the allowed list |
| `sysctl_audit` | Kernel parameters against expected values |
| `service_audit` | Services that must, or must not, be running |
| `user_audit` | Login shells and uid 0 accounts |
| `time_sync_audit` | Clock synchronisation |
| `posture_report` | One-line summary from `eds_report` |
| `banner` | Writes a login banner file under `/tmp/eds` |

## Modules (`eds/states/_modules`)

| Module | Functions |
|---|---|
| `eds_audit` | `file_mode`, `check_mode`, `world_writable`, `listening_ports` |
| `eds_baseline` | `audit`, `drift`, `summary` |
| `eds_report` | `exposure`, `posture` |

Sync them with `salt '<minion>' saltutil.sync_modules`, then try
`salt '<minion>' eds_report.posture`.

## Pillars (`eds/pillar`)

`eds_baseline`, `eds_services`, `eds_users`, `eds_network`, `eds_sysctl` and
`eds_banner`, assigned to every minion by `top.sls`.

## Try it

```
salt '<minion>' state.apply baseline test=True
```
