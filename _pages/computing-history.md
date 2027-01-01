---
layout: program
section: Research
title: Computing History and Preservation
permalink: /research/computing-history/
subtitle: Restoring computers makes it possible to run historical software on the hardware for which it was written and to study how those machines communicated.
image: /assets/images/collection-compact-macs.jpg
projects:
  - /collection/
  - /research/infrastructure/
records:
  - title: Physical reference systems
    book: infrastructure
    path: Infrastructure/Test%20Systems.md
  - title: Borg hardware design
    book: infrastructure
    path: Infrastructure/Borg.md
  - title: RetroQEMU branch comparison
    book: infrastructure
    path: Test%20Results/QEMU%20Branches.md
---
## Performance on original hardware

The lab is particularly interested in the performance an application could attain on the fastest hardware available when it was released. Establishing that baseline requires identifying the processor, expansion cards, firmware, operating system and drivers used in the test.

A modern replacement component can keep a machine in service while changing its performance. The lab can measure the effect of the replacement by running the same application before and after the modification.

## Historical network protocols

A protocol specification describes how two machines should communicate. Connecting restored systems makes it possible to examine how particular versions of their operating systems implemented the protocol. Retaining the software and its configuration with the hardware allows the comparison to be repeated.

## Emulation and Virtualization

An application may display the same image on two computers even though one uses a graphics accelerator and the other renders the image in software. A performance comparison therefore requires identifying the renderer and the driver in use.

**Borg** is a proposed platform for assigning physical graphics and sound cards to virtual machines running older versions of Windows and Mac OS X. One planned test will compare graphics acceleration under Tiger and Leopard using the same NVIDIA card.

**RetroQEMU** examines the feasibility of maintaining support for several historical computers in one QEMU source tree. In a comparison of eight development branches, the Power Macintosh G3 and G4 branches shared 54 commit titles and no commit identifiers. Determining whether the changes are equivalent requires comparing the patches themselves.
