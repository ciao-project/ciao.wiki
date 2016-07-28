# Storage Use Cases

1. User creates volume ahead and attach at launch
2. User creates volume ahead and attaches later
3. Boot from volume
4. Create automatcially at launch time using cloud init
5. Detach volume
6. Destroy volume
7. Destroy when VM exits

Initial implementation will utilize ceph.  ISCSI will be supported later.

# flows
## Attach pre-created volume at launch (should be easy)

### Controller
* verify perm
* Get URI
* Create yaml

### Launcher
* Pass to qemu if vm
* Local mount if container

## Attach pre-created volume after launch (is harder, we'll focus on it first)

### Controller
* request will be made by UI using the /v2.1/​{tenant_id}​/servers/​{server_id}​/os-volume_attachments endpoint

# setup of your dev environment for ceph

The easiest way to get going with ceph is to run a ceph cluster in a container on your dev box.

## Start the docker ceph/demo image

```
docker run -d --net=host -v /etc/ceph:/etc/ceph -e MON_IP=10.0.1.4 -e CEPH_PUBLIC_NETWORK=10.0.1.0/24 ceph/demo
```

If your IP address changes, you need to delete /etc/ceph before restarting the container.

## Add a ciao user
```
ceph auth get-or-create client.ciao -o /etc/ceph/ceph.client.ciao.keyring mon 'allow *' osd 'allow *' mds 'allow'
```

Configure the block driver to use the location of the ceph keyring and ID.

Controller and launcher will need to pass this information to the block driver at init time.
