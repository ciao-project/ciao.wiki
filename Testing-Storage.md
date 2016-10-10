The ciao project now has just added support for cluster wide storage.  This page will outline the supported use cases and explain how they can be tested via ciao-cli.  All testing can be performed via the [Single Machine VM](https://github.com/01org/ciao/wiki/Single-Machine-Development-Environment).

# Listing, Creating and Deleting volumes.

These tasks can all be accomplished using the ciao-cli storage command.

## Creating an empty volume

To create a new empty volume called my volume with a maximum size of 1GB type

```
ciao-cli volume add --name "empty-volume"
Created new volume: 6d8ed469-f22c-4deb-826b-747a6de76639
```

## Creating a volume from an existing or volume

The first command creates a volume from an existing qcow2 image.  You should be able to specify any image format that is understood by qemu-img, i.e., _bochs vvfat rbd vpc parallels tftp ftp ftps raw https qcow http dmg qcow2 quorum null-aio cloop vdi iscsi null-co vhdx blkverify file vmdk host_cdrom blkdebug host_device sheepdog qed nbd_, although so far we've only tested qcow2.

```
ciao-cli volume add -name from-image -source /var/lib/ciao/images/Fedora-Cloud-Base-24-1.2.x86_64.qcow2
Created new volume: bf57ee5b-a05a-4c2a-b301-0615c1fc818a

ciao-cli volume add -name from-image -source /var/lib/ciao/images/Fedora-Cloud-Base-24-1.2.x86_64.qcow2
Created new volume: 00182d9b-d517-43a3-b928-0a7a0c85de73
```

## Listing volumes

Listing volumes is nice and easy.  Simply use the volume list command as follows

```
ciao-cli volume list
Volume #1
	Name             [empty-volume]
	Size             [1 GB]
	UUID             [bf57ee5b-a05a-4c2a-b301-0615c1fc818a]
	Status           [available]
	Description      []

Volume #2
	Name             [empty-volume]
	Size             [1 GB]
	UUID             [00182d9b-d517-43a3-b928-0a7a0c85de73]
	Status           [available]
	Description      []

Volume #3
	Name             [empty-volume]
	Size             [1 GB]
	UUID             [6d8ed469-f22c-4deb-826b-747a6de76639]
	Status           [available]
	Description      []
```
