# CIAO's Compute API

> This documentation is Work In Progress effort


Below you will find the definition for CIAO's Compute API requests  
  
## Versions

| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| GET    | /              | List API Versions | Pending |
| GET    | /v2.1          | Show API v2.1 | Pending |
| POST   | /v2            | Show API v2  | Pending |


## Servers


| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| GET    | /v2.1/​{tenant}​/servers | List Servers | Pending |
| POST   | /v2.1/{tenant}/servers | Create Server | Done |
| GET    | /v2.1/{tenant}/servers/detail | List Servers | Done |
| GET    | /v2.1/{tenant}/servers/{server} | Show Server Details | Done | 
| DELETE | /v2.1/{tenant}/servers/{server} | Delete Server | Done |
| PUT    | /v2.1/​{tenant}​/servers/​{server} | Update Server | Pending​
| POST   | /v2.1/{tenant}/servers/action | Tenant Server Action| Done |

### Servers Action

| Method | Request        | Server Action       | Status |
|--------|----------------|--------------|--------|
| POST   | /v2.1/{tenant}/servers/{server}/action | Start server (os-start action) | Done |
| POST   | /v2.1/{tenant}/servers/{server}/action | Stop server (os-stop action)| Done |
| POST   | /v2.1/{tenant}/servers/{server}/action | Delete server (os-delete action)| Done |
| POST   | /v2.1/{tenant}/servers/{server}/action | Reboot server (reboot action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Add (associate) fixed IP (addFixedIp action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Add (associate) floating IP (addFloatingIp action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Change administrative password  | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Confirm resized server (confirmResize action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Create image (createImage action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Evacuate server (evacuate action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Force-delete server (forceDelete action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Lock server (lock action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Pause server (pause action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Show console output (os-getConsoleOutput action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Get RDP console (os-getRDPConsole action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Get serial console (os-getSerialConsole action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Get SPICE console (os-getSPICEConsole action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Get VNC console (os-getVNCConsole action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Rebuild server (rebuild action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Remove (disassociate) fixed IP (removeFixedIp action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Remove (disassociate) floating IP (removeFloatingIp action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Rescue server (rescue action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Resize server (resize action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Restore soft-deleted instance (restore action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Resume suspended server (resume action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Revert resized server (revertResize action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Shelve server (shelve action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Shelf-offload (remove) server (shelveOffload action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Unlock server (unlock action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Unpause server (unpause action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Unrescue server (unrescue action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Unshelve (restore) shelved server (unshelve action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Add security group to a server (addSecurityGroup action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Remove security group from a server (removeSecurityGroup action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Trigger crash dump in server (trigger_crash_dump action) | Pending |


### Servers - Administrative actions
| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| POST   | /v2.1/{tenant}/servers/{server}/action | Create server back up (createBackup action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Inject network information (injectNetworkInfo action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Migrate server (migrate action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Live-migrate server (os-migrateLive action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Reset networking on a server (resetNetwork action) | Pending |
| POST   | /v2.1/{tenant}/servers/{server}/action | Reset server state (os-resetState action) | Pending |


### Servers Diagnostics
| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| POST   | /v2.1/​{tenant}​/servers/​{server}​/diagnostics | Show server diagnostics | Pending |


### Servers IPs
| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| GET    | /v2.1/​{tenant}​/servers/​{server}​/ips | List IPs | Pending
| GET    | /v2.1/​{tenant}​/servers/​{server}​/ips/​{network_label}​ | Show IP details | Pending


### Server metadata

| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| GET    | /v2.1/​{tenant}​/servers/​{server}​/metadata | List all metadata | Pending |
| PUT    | /v2.1/​{tenant}​/servers/​{server}​/metadata | Create or replace metadata items | Pending |
| POST   | /v2.1/​{tenant}​/servers/​{server}​/metadata | Update metadata items | Pending |
| GET    | /v2.1/​{tenant}​/servers/​{server}​/metadata/​{key}​ | Show metadata item details | Pending |
| PUT    | /v2.1/​{tenant}​/servers/​{server}​/metadata/​{key}​ | Create or update metadata item | Pending |
| DELETE | /v2.1/​{tenant}​/servers/​{server}​/metadata/​{key}​ | Delete metadata item | Pending |


### Server os-instance-actions

| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| GET    | /v2.1/​{tenant}​/servers/​{server}​/os-instance-actions | List actions for server | Pending |
| GET    | /v2.1/​{tenant}​/servers/​{server}​/os-instance-actions/​{request}​ | Show server action details | Pending |


### Server Port Interfaces

| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| POST   | /v2.1/​{tenant}​/servers/​{server}​/os-interface | Create interface | Pending |
| GET    | /v2.1/​{tenant}​/servers/​{server}​/os-interface | List port interfaces | Pending |
| GET    | /v2.1/​{tenant}​/servers/​{server}​/os-interface/​{port_id}​ | Show port interface details | Pending |
| DELETE | /v2.1/​{tenant}​/servers/​{server}​/os-interface/​{port_id}​ | Detach interface | Pending |


### Servers Password

| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| GET    | /v2.1/​{tenant}​/servers/​{server}​/os-server-password | Show server password | Pending |
| DELETE | /v2.1/​{tenant}​/servers/​{server}​/os-server-password | Clear admin password | Pending |


### Servers virtual interfaces
| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| GET    | /v2.1/​{tenant}​/servers/​{server}​/os-virtual-interfaces | List virtual interfaces | Pending |

### Servers with Volume Attachments
| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| POST   | /v2.1/​{tenant}​/servers/​{server}​/os-volume_attachments | Attach volume to server | Pending |
| GET    | /v2.1/​{tenant}​/servers/​{server}​/os-volume_attachments | List volume attachments | Pending |
| GET    | /v2.1/​{tenant}​/servers/​{server}​/os-volume_attachments | Show volume attachment details | Pending |
| DELETE | /v2.1/​{tenant}​/servers/​{server}​/os-volume_attachments | Detach volume | Pending |


## Flavors

| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| GET    | /v2.1/{tenant}/flavors | List Flavors | Done |
| POST   | /v2.1/​{tenant}​/flavors | Create flavor | Pending |
| GET    | /v2.1/{tenant}/flavors/detail | List Flavors Details | Done |
| GET    | /v2.1/{tenant}/flavors/{flavor} | Show Flavor Details | Done |
| GET    | /v2.1/flavors/{flavor}/servers/detail | List Servers Detail of Flavor | Done |
| DELETE | /v2.1/​{tenant}​/flavors/​{flavor}​ | Delete flavor | Pending |

### Flavors access

| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| GET    | /v2.1/​{tenant}​/flavors/os-flavor-access | List flavor access information for given flavor | Pending |
| POST   | /v2.1/​{tenant}​/flavors/os-flavor-access/​{flavor}​/action | Add flavor access to tenant | Pending |
| POST   | /v2.1/​{tenant}​/flavors/os-flavor-access/​{flavor}​/action | Remove flavor access from tenant | Pending |

### Flavors extra-specs

| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| POST   | /v2.1/​{tenant}​/flavors/​{flavor}​/os-extra_specs | Create extra specs for a flavor | Pending |
| GET    | /v2.1/​{tenant}​/flavors/​{flavor}​/os-extra_specs | List extra specs for a flavor | Pending |
| GET    | /v2.1/​{tenant}​/flavors/​{flavor}​/os-extra_specs/​{flavor_extra_spec_key}​ | Show an extra spec for a flavor | Pending |
| PUT    | /v2.1/​{tenant}​/flavors/​{flavor}​/os-extra_specs/​{flavor_extra_spec_key}​ | Update an extra spec for a flavor | Pending |
| DELETE | /v2.1/​{tenant}​/flavors/​{flavor}​/os-extra_specs/​{flavor_extra_spec_key}​ | Delete an extra spec for a flavor | Pending |

## Keypairs

| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| GET    | /v2.1/​{tenant}​/os-keypairs | List keypairs | Pending |
| POST   | /v2.1/​{tenant}​/os-keypairs | Create or import keypair | Pending |
| DELETE | /v2.1/​{tenant}​/os-keypairs/​{keypair_name}​ | Delete keypair | Pending |
| GET    | /v2.1/​{tenant}​/os-keypairs/​{keypair_name}​ | Show keypair details | Pending

## Limits

| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| GET    | /v2.1/​{tenant}​/limits | Show rate and absolute limits | Pending |

## Extensions 

| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| GET    | /v2.1/​{tenant}​/extensions | List extensions | Pending |
| GET    | /v2.1/​{tenant}​/extensions/​{alias}​ | Show extension details | Pending |

## Images

| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| GET    | /v2.1/​{tenant}​/images | List images | Pending |
| GET    | /v2.1/​{tenant}​/images/detail | List images details | Pending |
| GET    | /v2.1/​{tenant}​/images/​{image}​ | Show image details | Pending |
| DELETE | /v2.1/​{tenant}​/images/​{image}​ | Delete image | Pending |

### Image Metadata

| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| GET    | /v2.1/​{tenant}​/images/​{image}​/metadata | Show image metadata | Pending |
| PUT    | /v2.1/​{tenant}​/images/​{image}​/metadata | Create or replace image metadata | Pending |
| POST   | /v2.1/​{tenant}​/images/​{image}​/metadata | Update image metadata items | Pending |
| GET    | /v2.1/​{tenant}​/images/​{image}​/metadata/​{key}​ | Show image metadata item details | Pending |
| PUT    | /v2.1/​{tenant}​/images/​{image}​/metadata/​{key}​ | Create or update image metadata item | Pending |
| DELETE | /v2.1/​{tenant}​/images/​{image}​/metadata/​{key}​ | Delete image metadata item | Pending |


## Guest Agents
| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| POST   | /v2.1/​{tenant}​/os-agents | Create agent build | Pending |
| GET    | /v2.1/​{tenant}​/os-agents | List agent builds | Pending |
| DELETE | /v2.1/​{tenant}​/os-agents | Delete agent build | Pending |
| PUT    | /v2.1/​{tenant}​/os-agents/​{agent_build}​ | Update agent build | Pending |


## Host Aggregates
| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| POST   | /v2.1/​{tenant}​/os-aggregates | Create aggregate | Pending |
| GET    | /v2.1/​{tenant}​/os-aggregates | List aggregates | Pending |
| GET    | /v2.1/​{tenant}​/os-aggregates/​{aggregate}​ | Show aggregate details | Pending |
| DELETE | /v2.1/​{tenant}​/os-aggregates/​{aggregate}​ | Delete aggregate|  Pending |
| PUT    | /v2.1/​{tenant}​/os-aggregates/​{aggregate}​ | Update aggregate | Pending |
| POST   | /v2.1/​{tenant}​/os-aggregates/​{aggregate}​/action | Add host | Pending |
| POST   | /v2.1/​{tenant}​/os-aggregates/​{aggregate}​/action | Create or update aggregate metadata | Pending |
| POST   | /v2.1/​{tenant}​/os-aggregates/​{aggregate}​/action | Remove host | Pending |


## Assisted Volume Snapshots

| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| POST   | /v2.1/​{tenant}​/os-assisted-volume-snapshots | Create assisted volume snapshots | Pending |
| DELETE | /v2.1/​{tenant}​/os-assisted-volume-snapshots/​{snapshot}​ | Delete assisted volume snapshot | Pending |

## Availability Zones

| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| GET    | /v2.1/​{tenant}​/os-availability-zone | Get availability zone information | Pending |
| GET    | /v2.1/​{tenant}​/os-availability-zone/detail | Get detailed availability zone information | Pending |

## Nodes

| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| GET    | /v2.1/nodes    | List Nodes   | Done   |
| GET    | /v2.1/nodes/summary | List Nodes Summary | Done |
| GET    | /v2.1/nodes/{node}/servers/detail | List Servers in Node | Done |


## Bare Metal Nodes
| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| POST   | /v2.1/​{tenant}​/servers/​{server}​/os-baremetal-nodes | Add bare metal node | Pending |
| GET    | /v2.1/​{tenant}​/servers/​{server}​/os-baremetal-nodes | List bare metal nodes | Pending |
| POST   | /v2.1/​{tenant}​/servers/​{server}​/os-baremetal-nodes/action | Add interface to bare metal node | Pending |
| POST   | /v2.1/​{tenant}​/servers/​{server}​/os-baremetal-nodes/action | Delete interface from bare metal node | Pending |
| GET    | /v2.1/​{tenant}​/servers/​{server}​/os-baremetal-nodes/​{node}​ | Show bare metal node details | Pending |
| DELETE | /v2.1/​{tenant}​/servers/​{server}​/os-baremetal-nodes/​{node}​ | Delete bare metal node | Pending |

## Cells

| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| GET    | /v2.1/​{tenant}​/os-cells | List cells | Pending |
| GET    | /v2.1/​{tenant}​/os-cells | List cells with details | Pending |
| GET    | /v2.1/​{tenant}​/os-cells/​{cell}​ | Show cell data | Pending |
| GET    |/v2.1/​{tenant}​/os-cells/​{cell}​/capacities | Show cell capacities | Pending |

## Root Certificates

| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| POST   | /v2.1/​{tenant_id}​/os-certificates | Create certificate | Pending |
| GET    | /v2.1/​{tenant_id}​/os-certificates/​{certificate_id}​ | Show certificate details | Pending |

## Cloudpipe

| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| GET    | /v2.1/​{tenant_id}​/os-cloudpipe | List cloudpipes | Pending |
| POST   | /v2.1/​{tenant_id}​/os-cloudpipe | Create cloudpipe | Pending |
| POST   | /v2.1/​{tenant_id}​/os-cloudpipe/configure-project | Update cloudpipe | Pending |


## CNCIs

| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| GET    | /v2.1/cncis    | List CNCIs   | Done   |
| GET    | /v2.1/cncis/{cnci}/detail | List CNCI detail | Done |


## Events

| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| GET    | /v2.1/events   | List Events  | Done   |
| DELETE | /v2.1/events   | Clear Events | Done   |
| GET    | /v2.1/{tenant}/events" | List Event of a Tenant| Done |


## Traces

| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| GET    | /v2.1/traces   | List Traces  | Done   |
| GET    | /v2.1/traces/{label} | Trace Data| Done |


## Tenants

| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| GET    | /v2.1/tenants  | List Tenants | Done   |
| GET    | /v2.1/{tenant}/quotas | List Tenant Quotas | Done |
| GET    | /v2.1/{tenant}/resources | List Tenant Resources | Done |
