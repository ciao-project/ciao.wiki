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
1. Attach pre-created volume at launch

### Controller
* verify perm
* Get URI
* Create yaml

### Launcher
* Pass to qemu if vm
* Local mount if container

2. Attach pre-created volume after launch

### Controller
* request will be made by UI using the /v2.1/​{tenant_id}​/servers/​{server_id}​/os-volume_attachments endpoint
