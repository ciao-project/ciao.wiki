# CIAO's Compute API

> This documentation is Work In Progress effort


Below you will find the definition for CIAO's Compute API requests  
  

## Servers


| Method | Request        | Action       |
|--------|----------------|--------------|
| POST   | /v2.1/{tenant}/servers | Create Server |
| GET    | /v2.1/{tenant}/servers/detail | List Servers |
| GET    | /v2.1/{tenant}/servers/{server} | Show Server Details |
| DELETE | /v2.1/{tenant}/servers/{server} | Delete Server |
| POST   | /v2.1/{tenant}/servers/action | Tenant Server Action|
| POST   | /v2.1/{tenant}/servers/{server}/action | Server Action |


## Flavors

| Method | Request        | Action       |
|--------|----------------|--------------|
| GET    | /v2.1/{tenant}/flavors | List Flavors |
| GET    | /v2.1/{tenant}/flavors/detail | List Flavors Details |
| GET    | /v2.1/{tenant}/flavors/{flavor} | Show Flavor Details |
| GET    | /v2.1/flavors/{flavor}/servers/detail | List Servers Detail of Flavor |


## Nodes

| Method | Request        | Action       |
|--------|----------------|--------------|
| GET    | /v2.1/nodes    | List Nodes   |
| GET    | /v2.1/nodes/summary | List Nodes Summary |
| GET    | /v2.1/nodes/{node}/servers/detail | List Servers in Node |


## CNCIs

| Method | Request        | Action       |
|--------|----------------|--------------|
| GET    | /v2.1/cncis    | List CNCIs   |
| GET    | /v2.1/cncis/{cnci}/detail | List CNCI detail |


## Events

| Method | Request        | Action       |
|--------|----------------|--------------|
| GET    | /v2.1/events   | List Events  |
| DELETE | /v2.1/events   | Clear Events |
| GET    | /v2.1/{tenant}/events" | List Event of a Tenant|


## Traces

| Method | Request        | Action       |
|--------|----------------|--------------|
| GET    | /v2.1/traces   | List Traces  |
| GET    | /v2.1/traces/{label} | Trace Data|


## Tenants

| Method | Request        | Action       |
|--------|----------------|--------------|
| GET    | /v2.1/tenants  | List Tenants |
| GET    | /v2.1/{tenant}/quotas | List Tenant Quotas |
| GET    | /v2.1/{tenant}/resources | List Tenant Resources |
