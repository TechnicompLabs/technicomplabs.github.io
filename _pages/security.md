---
layout: program
section: Research
title: Computer Security and Privacy
permalink: /research/security/
subtitle: The lab studies how devices handle private information, how security fixes reach users and whether the protections specified in a system configuration take effect.
image: /assets/images/lab-overview.jpg
projects:
  - /benchtop/
  - /lab/
records:
  - title: Benchtop security architecture
    book: benchtop
    path: System%20Design/Security/Security%20Architecture.md
  - title: Disk unlock tests
    book: benchtop
    path: System%20Design/Security/Disk%20unlock.md
  - title: Installation diagnostics
    book: benchtop
    path: Test%20Results/Agama%20VM/README.md
---
## Device privacy

In his research on medical devices, Dr. Martin studied the implications of device security for patient privacy. The same concern applies to any device that collects information about the person using it.

Examining a device’s hardware and firmware helps establish which information it can collect and retain. Observing its communications helps determine what it actually transmits, to whom and under what circumstances.

## Linux Release Engineering

The work that led to Technicomp Benchtop Linux began with a study of the delay between publication of a security fix and its availability to users of a Linux distribution.

The version number alone can be misleading. A distribution may apply a fix to an older release without changing the upstream version number. An earlier release may also predate the introduction of the error.

The study therefore examines the source code distributed with each package. For an affected release, the relevant dates are the publication of the original fix and the first availability of a corrected package to users of that distribution.

## Verifying the installed system

In two Benchtop Linux installation tests, the requested disk unlock policy included platform configuration register 4 on the Trusted Platform Module (TPM). The policy on the installed system omitted that register in both tests.

On the second build, the TPM unlocked the volume on the first boot and again after a restart. Observing a successful boot established that automatic unlock worked. Examining the policy separately revealed which measurements it used.
