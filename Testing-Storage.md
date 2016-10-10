The ciao project now has just added support for cluster wide storage.  This page will outline the supported use cases and explain how they can be tested via ciao-cli.  All testing can be performed via the [Single Machine VM](https://github.com/01org/ciao/wiki/Single-Machine-Development-Environment).

# Listing, Creating and Deleting volumes

These tasks can all be accomplished using the ciao-cli storage command.

## Creating an empty volume

To create a new empty volume called my volume with a maximum size of 1GB type

```
# ciao-cli volume add --name "empty-volume"
Created new volume: 6d8ed469-f22c-4deb-826b-747a6de76639
```

## Creating a volume from an existing or volume

The first command creates a volume from an existing qcow2 image.  You should be able to specify any image format that is understood by qemu-img, i.e., _bochs vvfat rbd vpc parallels tftp ftp ftps raw https qcow http dmg qcow2 quorum null-aio cloop vdi iscsi null-co vhdx blkverify file vmdk host_cdrom blkdebug host_device sheepdog qed nbd_, although so far we've only tested qcow2.

```
# ciao-cli volume add -name from-image -source /var/lib/ciao/images/Fedora-Cloud-Base-24-1.2.x86_64.qcow2
Created new volume: bf57ee5b-a05a-4c2a-b301-0615c1fc818a

# ciao-cli volume add -name from-volume -source /var/lib/ciao/images/Fedora-Cloud-Base-24-1.2.x86_64.qcow2
Created new volume: 00182d9b-d517-43a3-b928-0a7a0c85de73
```

## Listing volumes

Listing volumes is nice and easy.  Simply use the volume list command as follows

```
# ciao-cli volume list
Volume #1
	Name             [from-image]
	Size             [1 GB]
	UUID             [bf57ee5b-a05a-4c2a-b301-0615c1fc818a]
	Status           [available]
	Description      []

Volume #2
	Name             [from-volume]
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

# Attaching and Detaching Volumes

Volumes can be attached to instances at creation time or after the instance has been created.  Currently, a given volume can only be attached to a single instance at any one time.  We plan to add support for attaching readonly volumes to multiple instances soon.  Note that it is not possible to attach a volume to a container after that container has been created.  Volumes can only be attached to containers at creation time.

## Attaching a Volume to an Existing Instance (VM)

First, let's create an instance and connect to the instance.  The easiest way to do this is via spice.  If you're testing with the Single Machine VM, edit the [run_launcher.sh](https://github.com/01org/ciao/blob/master/testutil/singlevm/run_launcher.sh) script and add the --with-ui spice option to the end of the command than runs ciao-launcher.  Now launch the VM, grep the launcher logs for the spice connection information and run spice.  Note that we sleep for a few seconds before grepping the launcher logs to make sure the logs have been flushed.  You should see at least two results from your grep command.  The result will correspond to the CNCI instance.  The last should be for your newly launched instance.

```
# ciao-cli instance add --workload 69e84267-ed01-4738-b15f-b47de06b62e7 -instances 1
Created new instance: dc002711-a07c-4d74-92cd-f7e3cbe60ddb
# sleep 5
# grep 'Connect to vm with' /var/lib/ciao/logs/launcher/ciao-launcher.INFO
I1010 14:41:40.442154    3923 qemu.go:404] Connect to vm with spicec -h 198.51.100.1 -p 6626
# spicy -h 198.51.100.1 -p 6626
```

You should see the VM.  Log into the VM with the user provisioned in the user data (test.yaml) associated with the workload.  If you're testing in Single Machine VM the user/password is demouser/ciao.  Log into the instance and run

```
# sudo fdisk -l
```

You should see two drives, /dev/vda and /dev/vdb.

Now attach one of the volumes you have already created to the new instance.  In the example below we are going to attach the empty-volume, and then display information about that volume.

```
# ciao-cli  volume attach -instance dc002711-a07c-4d74-92cd-f7e3cbe60ddb -volume 6d8ed469-f22c-4deb-826b-747a6de76639
Attached volume: 6d8ed469-f22c-4deb-826b-747a6de76639
#
# ciao-cli volume show --volume 6d8ed469-f22c-4deb-826b-747a6de76639
	Name             [empty-volume]
	Size             [1 GB]
	UUID             [6d8ed469-f22c-4deb-826b-747a6de76639]
	Status           [in-use]
	Description      []
```

Note that the volume command now reports that it is in use.

Finally, we need to return to our spice session and re-run sudo fdisk -l.  We should see that a new disk has appeared, /dev/vdc.  We can't yet mount this disk inside the instance as it does not yet contain a file system.  We attached the empty volume, remember.  This is easily remedied.  Inside the instance type:

```
# sudo mkfs.ext4 /dev/vdc
# sudo mount /dev/vdc /mnt
```

You should now be able to access the volume via the /mnt folder on your instance.  Create a file, hello-ciao.txt, in this instance for future use.

## Detaching a Volume

Detaching a volume is easy with the volume detach command.  To detach the empty volume from our instance type

```
# ciao-cli volume detach --volume 6d8ed469-f22c-4deb-826b-747a6de76639
Detached volume: 6d8ed469-f22c-4deb-826b-747a6de76639
```

Run sudo fdisk -l inside the instance once more.  You should see that the /dev/vdc has disappeared.  You can confirm this by running ciao-cli volume show again.  The status of the volume should be _available_, e.g.,

```
# ciao-cli volume show --volume 6d8ed469-f22c-4deb-826b-747a6de76639
	Name             [empty-volume]
	Size             [1 GB]
	UUID             [6d8ed469-f22c-4deb-826b-747a6de76639]
	Status           [available]
	Description      []
```

## Attaching a volume at Startup

The only way to attach a volume at startup is to edit a controller configuration file called [workload_storage.csv](https://github.com/01org/ciao/blob/master/ciao-controller/tables/workload_storage.csv).  Each row in this file associates and existing volume with a workload or contains instructions for creating a new volume, based on a specified image, to an instance.  Here's an example file

```
workload_id                         |volume_id|bootable|persistent|size|source_type|source_id
79034317-3beb-447e-987d-4e310a8cf410|         |1       |1         |0   |image      |73a86d7e-93c0-480e-9c41-ab42f69b7799
```

It instructs controller to attach a new volume to each instance created from the 79034317-3beb-447e-987d-4e310a8cf410 workload.  Instances creates from this workload will boot from these newly created volumes.  Let's modify this file to attach the empty-volume instance we created above to a docker container workload.  The Single Machine VM ships with a docker workload with a UUID of ca957444-fa46-11e5-94f9-38607786d9ec.  To attach this instance at creation time to a volume we need to add the following line to workload_storage.csv.

```
ca957444-fa46-11e5-94f9-38607786d9ec,6d8ed469-f22c-4deb-826b-747a6de76639,0,1,0,"",""
```

The kill and restart controller.  This is needed to force controller to re-parse the csv file we've just edited.  Assuming you're working on Single VM, type

```
# sudo killall ciao-controller
# pushd ~/local
# sudo /home/singlevm/hostgo/bin/ciao-controller --cacert=./CAcert-singlevm.pem --cert=./cert-Controller-singlevm.pem --single --v 3 &
# popd
```

Now start an instance of the ca957444-fa46-11e5-94f9-38607786d9ec workload, connect to the container and check to see whether any volumes have been attached.

```
# ciao-cli instance add --workload ca957444-fa46-11e5-94f9-38607786d9ec --instances 1
Created new instance: 73236334-2881-471f-9ae5-f09b7a454373
# sudo docker exec -it 73236334-2881-471f-9ae5-f09b7a454373 /bin/bash
root@1dc890b8-c833-41de-bb51-5b6244cd32ca:/# cat /volumes/6d8ed469-f22c-4deb-826b-747a6de76639/hello-ciao.txt
Hello ciao.
```

You should see the hello-ciao.txt file you created in the VM earlier.

# Boot from Volume

Boot from volume is fairly easy to test as a workload that boots from volume has been pre-created in ciao-controller example tables.

```
Workload 5
	Name: Boot Fedora23 from created volume based on image
	UUID:79034317-3beb-447e-987d-4e310a8cf410
	Image UUID: 
	CPUs: 2
	Memory: 128 MB
```

All we need to do is

```
# ciao-cli instance add --workload 79034317-3beb-447e-987d-4e310a8cf410 --instances 1
# sleep 5
# grep 'Connect to vm with' /var/lib/ciao/logs/launcher/ciao-launcher.INFO 
I1010 16:38:12.081061   24323 qemu.go:404] Connect to vm with spicec -h 198.51.100.1 -p 6797
I1010 16:38:40.327703   24323 qemu.go:404] Connect to vm with spicec -h 198.51.100.1 -p 6063
# spicy -h 198.51.100.1 -p 6063
```

You should be able to log into the instance.

Let's take a look at the default workload_storage.csv again.

```
workload_id                         |volume_id|bootable|persistent|size|source_type|source_id
79034317-3beb-447e-987d-4e310a8cf410|         |1       |1         |0   |image      |73a86d7e-93c0-480e-9c41-ab42f69b7799
```

You'll see that there is an entry for our workload, 79034317-3beb-447e-987d-4e310a8cf410.  However, no volume UUID is specified.  Rather there's a source_id which references a pre-existing image in the image service, or under /var/lib/ciao/images.  Each time an instance is created from this workload a new volume is created to boot the instance.  The volume is initialised with the contents of the 73a86d7e-93c0-480e-9c41-ab42f69b7799 image.  You can verify this by running a ciao-cli volume list.  You should see a new in-use volume, e.g.,

```
# ciao-cli volume list
Volume #1
	Name             []
	Size             [0 GB]
	UUID             [6aa4eb44-14a9-496f-86f2-114f8ca61a26]
	Status           [in-use]
	Description      []
```

Note that this volume is not deleted when the instance is deleted.  It needs to be manually deleted using ciao-cli volume delete when you're finished with it.

# Deleting Volumes

__NOTE THIS DOESN'T CURRENTLY WORK__

Volumes can be deleted using the ciao-cli storage delete command.  We can see an example of its use by deleting the volume created to host the _Boot Fedora23 from created volume based on image_ instance created in the previous section.  Let's first delete the instance and check the status of our volume.  It should have transitioned from _in use_ to _available_.

```
# ciao-cli instance delete --instance faa2d355-0843-466e-9794-b83f98caf581
# ciao-cli volume list
Volume #1
	Name             []
	Size             [0 GB]
	UUID             [6aa4eb44-14a9-496f-86f2-114f8ca61a26]
	Status           [available]
	Description      []
```

To delete the volume we simply need to type

```
# ciao-cli volume delete --volume 6aa4eb44-14a9-496f-86f2-114f8ca61a26
```

