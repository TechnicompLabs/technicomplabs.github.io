---
title: Separating model storage from the inference container
topics: [open-source-infrastructure, systems]
excerpt: I moved 271 files to a separate ZFS dataset on Galactus and retained the path used by the running software.
---
The models on Galactus occupied approximately 3.7 TiB in the root filesystem of the Proxmox container that ran Maya and Open WebUI. Kimi K3 alone accounted for 2.3 TiB. I wanted to administer the files independently of the container without changing the model paths in each configuration.

I created a dataset on the same ZFS pool and copied the files while Open WebUI was running. The transfer took 2 hours, 36 minutes and 27 seconds. I then compared checksums for the two copies. The transfer time excludes that comparison.

## Checking the mount

The container was unprivileged. A file belonging to user 0 in the container appeared to belong to user 100000 on the host. I therefore compared numeric ownership from the host before switching the mount, then checked ownership again from inside the container.

After the restart, I verified that `/models` referred to the new dataset. This distinction was important since the original directory was still on the root filesystem, hidden by the mount. Removing the files through `/models` at that point would have removed the copy I wanted to keep.

| Mount inside the container | Space used after cleanup |
| --- | ---: |
| `/` | 25 GiB |
| `/models` | 3.7 TiB |

I reduced the quota on the root dataset from 8 TiB to 64 GiB. Both datasets use the same pool, so the change limited future growth of the root filesystem. The model files continued to occupy the same pool.

I verified the transfer, ownership, mount and quota. I did not compare the time required to load a model before and after the move.

[Transfer record and filesystem output]({{ site.data.notebooks.inference.url }}/blob/main/Lab%20Log/2026-12-22-galactus-model-storage.md) · [Virtualization and storage]({{ '/research/infrastructure/' | relative_url }})
