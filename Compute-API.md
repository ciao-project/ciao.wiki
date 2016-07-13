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
| POST   | /v2.1/{tenant}/servers/{server}/action | Server Action | Done |


## Flavors

| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| GET    | /v2.1/{tenant}/flavors | List Flavors | Done |
| GET    | /v2.1/{tenant}/flavors/detail | List Flavors Details | Done |
| GET    | /v2.1/{tenant}/flavors/{flavor} | Show Flavor Details | Done |
| GET    | /v2.1/flavors/{flavor}/servers/detail | List Servers Detail of Flavor | Done |


## Nodes

| Method | Request        | Action       | Status |
|--------|----------------|--------------|--------|
| GET    | /v2.1/nodes    | List Nodes   | Done   |
| GET    | /v2.1/nodes/summary | List Nodes Summary | Done |
| GET    | /v2.1/nodes/{node}/servers/detail | List Servers in Node | Done |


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
