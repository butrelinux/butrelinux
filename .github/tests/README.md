# Image test results

Workflow run: [#104](https://github.com/butrelinux/butrelinux/actions/runs/47226117526)

Overall matrix result: **success**

| Variant | Build | Tests |
|---|---|---|
| lts | success | success |
| lto | success | success |
| lto-nvidia | success | success |
| ml | success | success |
| ml-nvidia | success | success |
| hyperscale | success | success |
| hyperscale-nvidia | success | success |

---

# System details

### lts

```
# Image test report

| Property | Value |
|---|---|
| OS | butrelinux |
| Kernel | `Linux 6.12.0-290.el10.x86_64` |
| systemd | running |
| KDE Plasma | 6.7.5-1.el10_4 |
| Mesa | 26.1.1-2.el10 |
```

### lto

```
# Image test report

| Property | Value |
|---|---|
| OS | butrelinux |
| Kernel | `Linux 7.3.7-2.cachyos1.lto.el10.x86_64` |
| systemd | running |
| KDE Plasma | 6.7.5-1.el10_4 |
| Mesa | 26.1.1-2.el10 |
```

### lto-nvidia

```
# Image test report

| Property | Value |
|---|---|
| OS | butrelinux |
| Kernel | `Linux 7.3.7-2.cachyos1.lto.el10.x86_64` |
| systemd | running |
| KDE Plasma | 6.7.5-1.el10_4 |
| Mesa | 26.1.1-2.el10 |
| NVIDIA driver | 620.85.02 |
```

### ml

```
# Image test report

| Property | Value |
|---|---|
| OS | butrelinux |
| Kernel | `Linux 7.3.7-1.el10.elrepo.x86_64` |
| systemd | running |
| KDE Plasma | 6.7.5-1.el10_4 |
| Mesa | 26.1.1-2.el10 |
```

### ml-nvidia

```
# Image test report

| Property | Value |
|---|---|
| OS | butrelinux |
| Kernel | `Linux 7.3.7-1.el10.elrepo.x86_64` |
| systemd | degraded |
| KDE Plasma | 6.7.5-1.el10_4 |
| Mesa | 26.1.1-2.el10 |
| NVIDIA driver | 620.85.02 |
```

### hyperscale

```
# Image test report

| Property | Value |
|---|---|
| OS | butrelinux |
| Kernel | `Linux 7.1.3-0.hs1.hsk.el10.x86_64` |
| systemd | running |
| KDE Plasma | 6.7.5-1.el10_4 |
| Mesa | 26.1.1-2.el10 |
```

### hyperscale-nvidia

```
# Image test report

| Property | Value |
|---|---|
| OS | butrelinux |
| Kernel | `Linux 7.1.3-0.hs1.hsk.el10.x86_64` |
| systemd | running |
| KDE Plasma | 6.7.5-1.el10_4 |
| Mesa | 26.1.1-2.el10 |
| NVIDIA driver | 620.85.02 |
```

---

Full logs and raw command output are available in the workflow run artifacts.
