---
layout: program
section: Research
title: Computer Systems and Architecture
permalink: /research/computer-systems/
subtitle: The lab measures how processor architecture, memory configuration and operating system scheduling affect the performance of workstations and servers.
image: /assets/images/lab-bench-window.jpg
projects:
  - /benchtop/
  - /research/infrastructure/
records:
  - title: Workstation benchmark plan
    book: benchtop
    path: System%20Design/Performance/README.md
  - title: Memory bandwidth on Galactus
    book: infrastructure
    path: Test%20Results/Memory%20Bandwidth.md
  - title: Test procedures
    book: infrastructure
    path: Test%20Results/Method.md
  - title: Installation tests under QEMU
    book: infrastructure
    path: Test%20Results/Installation.md
---
## Workstation performance

Compiling a large program can occupy every processor core on a workstation. Giving an editor priority over the compiler may reduce the delay a developer experiences when typing. It may also increase the time required to complete the build.

Benchtop Linux uses a GNOME extension to tell the scheduler which application has keyboard focus. On a test workstation, switching between applications changed their scheduling priorities. The next experiment will repeat the same build with this feature enabled and disabled, measuring input latency, frame times and total build time.

## Memory bandwidth

On Galactus, the lab compared the bandwidth available to an application running directly on the host with the bandwidth available inside a Linux container. Both runs used 16 threads spread across processor cores. The table gives the best rate STREAM reported for each kernel in July 2026.

| STREAM kernel | Host (GB/s) | Container (GB/s) |
|---|---:|---:|
| Copy | 151.8 | 153.2 |
| Scale | 103.4 | 104.7 |
| Add | 111.9 | 114.0 |
| Triad | 112.5 | 114.3 |

For each kernel the two rates differed by less than 2%. In a separate test inside the container, placing the threads close together reduced the Copy rate from 153.5 to 90.2 GB/s. A comparison that varied both thread placement and the execution environment could easily have attributed the larger difference to the container.

## Emulation and Virtualization

Virtual machines let the lab repeat an installation with the same virtual hardware. For two builds of Benchtop Linux, QEMU emulated an x86-64 PC on a Mac with Apple silicon. After the first installation, enabling discard on the encrypted volume required a manual change. After the second, the revised installation profile enabled it automatically.

The two installations took approximately 65 and 62 minutes. Those times include processor emulation and package downloads. Testing the effect of the installer changes on a physical workstation requires a separate comparison.
