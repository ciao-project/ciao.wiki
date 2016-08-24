
# CIAO Controller API
Ciao controller is responsible for policy choices around tenant workloads. It provides compute API endpoints for access from ciao-cli and ciao-webui over HTTPS.


## v2.1/cncis

| Specification | Value |
|-----|-----|
| Resource Path | /v2.1/cncis |
| API Version | v2.1 |
| BasePath for the API | http://<ciao-controller-server>:8774/v2.1/ |
| Consumes | application/json |
| Produces |  |



### Operations


| Resource Path | Operation | Description |
|-----|-----|-----|
| /v2.1/cncis | [GET](#listCNCIs) | Lists all CNCI agents. |
| /v2.1/cncis/\{cnci\}/detail | [GET](#listCNCIDetails) | List details of a CNCI agent. |




#### API: /v2.1/cncis (GET)


Lists all CNCI agents.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | array | [CiaoCNCIs](#github.com.01org.ciao.payloads.CiaoCNCIs) | Returns all CNCI agents data as InstanceId, TenantID, IPv4 and subnets. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



#### API: /v2.1/cncis/\{cnci\}/detail (GET)


List details of a CNCI agent.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | array | [CiaoCNCIs](#github.com.01org.ciao.payloads.CiaoCNCIs) | Returns details of a CNCI agent as InstanceId, TenantID, IPv4 and subnets. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



## v2.1/events

| Specification | Value |
|-----|-----|
| Resource Path | /v2.1/events |
| API Version | v2.1 |
| BasePath for the API | http://<ciao-controller-server>:8774/v2.1/ |
| Consumes | application/json |
| Produces |  |



### Operations


| Resource Path | Operation | Description |
|-----|-----|-----|
| /v2.1/events | [GET](#listEvents) | List all Events. |
| /v2.1/events | [DELETE](#listTenantEvents) | Clear Events Log. |
| /v2.1/\{tenant\}/events | [GET](#listTenantEvents) | List Events. |




#### API: /v2.1/events (GET)


List all Events.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | array | [CiaoEvent](#github.com.01org.ciao.payloads.CiaoEvent) | Returns all events from the log system. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



#### API: /v2.1/events (DELETE)


Clear Events Log.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 202 | object | string | This operation does not return a response body, returns the 202 StatusAccepted code. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



#### API: /v2.1/\{tenant\}/events (GET)


List Events.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | array | [CiaoEvent](#github.com.01org.ciao.payloads.CiaoEvent) | Returns the events of a tenant from the log system. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



## v2.1/nodes

| Specification | Value |
|-----|-----|
| Resource Path | /v2.1/nodes |
| API Version | v2.1 |
| BasePath for the API | http://<ciao-controller-server>:8774/v2.1/ |
| Consumes | application/json |
| Produces |  |



### Operations


| Resource Path | Operation | Description |
|-----|-----|-----|
| /v2.1/nodes | [GET](#listNodes) | Returns a list of all nodes. |
| /v2.1/nodes/summary | [GET](#nodesSummary) | A summary of all node stats. |
| /v2.1/nodes/\{node\}/servers/detail | [GET](#serverAction) | Runs the indicated action (os-start, os-stop, os-delete) in a server. |




#### API: /v2.1/nodes (GET)


Returns a list of all nodes.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | array | interface | Returns ciao-controller.nodePager with TotalInstances, TotalRunningInstances, TotalPendingInstances, TotalPausedInstances. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



#### API: /v2.1/nodes/summary (GET)


A summary of all node stats.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | object | interface | Returns payloads.CiaoClusterStatus with TotalNodesReady, TotalNodesFull, TotalNodesOffline and TotalNodesMaintenance. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



#### API: /v2.1/nodes/\{node\}/servers/detail (GET)


Runs the indicated action (os-start, os-stop, os-delete) in a server.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 202 | object | string | This operation does not return a response body, returns the 202 StatusAccepted code. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



## v2.1/tenants

| Specification | Value |
|-----|-----|
| Resource Path | /v2.1/tenants |
| API Version | v2.1 |
| BasePath for the API | http://<ciao-controller-server>:8774/v2.1/ |
| Consumes | application/json |
| Produces |  |



### Operations


| Resource Path | Operation | Description |
|-----|-----|-----|
| /v2.1/tenants | [GET](#listTenants) | List all tenants. |




#### API: /v2.1/tenants (GET)


List all tenants.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | array | interface | Marshalled format of payloads.CiaoComputeTenants representing the list of all tentants. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



## v2.1/traces

| Specification | Value |
|-----|-----|
| Resource Path | /v2.1/traces |
| API Version | v2.1 |
| BasePath for the API | http://<ciao-controller-server>:8774/v2.1/ |
| Consumes | application/json |
| Produces |  |



### Operations


| Resource Path | Operation | Description |
|-----|-----|-----|
| /v2.1/traces | [GET](#listTraces) | List all Traces. |
| /v2.1/traces/\{label\} | [GET](#traceData) | Trace data of a indicated trace. |




#### API: /v2.1/traces (GET)


List all Traces.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | array | [CiaoTracesSummary](#github.com.01org.ciao.payloads.CiaoTracesSummary) | Returns a summary of each trace in the system. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



#### API: /v2.1/traces/\{label\} (GET)


Trace data of a indicated trace.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | array | [CiaoBatchFrameStat](#github.com.01org.ciao.payloads.CiaoBatchFrameStat) | Returns a summary of a trace in the system. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



## v2.1/{tenant}/flavors

| Specification | Value |
|-----|-----|
| Resource Path | /v2.1/{tenant}/flavors |
| API Version | v2.1 |
| BasePath for the API | http://<ciao-controller-server>:8774/v2.1/ |
| Consumes | application/json |
| Produces |  |



### Operations


| Resource Path | Operation | Description |
|-----|-----|-----|
| /v2.1/\{tenant\}/flavors | [GET](#listFlavors) | Lists flavors. |
| /v2.1/\{tenant\}/flavors/detail | [GET](#listFlavorsDetails) | Lists flavors with details. |
| /v2.1/\{tenant\}/flavors/\{flavor\} | [GET](#showFlavorDetails) | Shows details for a flavor. |
| /v2.1/flavors/\{flavor\}/servers/detail | [GET](#listFlavorServerDetail) | Lists all servers with details. |




#### API: /v2.1/\{tenant\}/flavors (GET)


Lists flavors.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | array | interface | Returns payloads.NewComputeFlavors() with the corresponding available flavors for the tenant. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



#### API: /v2.1/\{tenant\}/flavors/detail (GET)


Lists flavors with details.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | array | interface | Returns payloads.NewComputeFlavorsDetails() of flavor details. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



#### API: /v2.1/\{tenant\}/flavors/\{flavor\} (GET)


Shows details for a flavor.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | object | [ComputeFlavorDetails](#github.com.01org.ciao.payloads.ComputeFlavorDetails) | Returns details for a flavor. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



#### API: /v2.1/flavors/\{flavor\}/servers/detail (GET)


Lists all servers with details.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | array | [Instance](#github.com.01org.ciao.ciao-controller.types.Instance) | Returns a list of all servers. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



## v2.1/{tenant}/quotas

| Specification | Value |
|-----|-----|
| Resource Path | /v2.1/{tenant}/quotas |
| API Version | v2.1 |
| BasePath for the API | http://<ciao-controller-server>:8774/v2.1/ |
| Consumes | application/json |
| Produces |  |



### Operations


| Resource Path | Operation | Description |
|-----|-----|-----|
| /v2.1/\{tenant\}/quotas | [GET](#listTenantQuotas) | List the use of all resources used of a tenant from a start to end point of time. |




#### API: /v2.1/\{tenant\}/quotas (GET)


List the use of all resources used of a tenant from a start to end point of time.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | object | [CiaoTenantResources](#github.com.01org.ciao.payloads.CiaoTenantResources) | Returns the limits and usage of resources of a tenant. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



## v2.1/{tenant}/resources

| Specification | Value |
|-----|-----|
| Resource Path | /v2.1/{tenant}/resources |
| API Version | v2.1 |
| BasePath for the API | http://<ciao-controller-server>:8774/v2.1/ |
| Consumes | application/json |
| Produces |  |



### Operations


| Resource Path | Operation | Description |
|-----|-----|-----|
| /v2.1/\{tenant\}/resources | [GET](#listTenantResources) | List the use of all resources used of a tenant from a start to end point of time. |




#### API: /v2.1/\{tenant\}/resources (GET)


List the use of all resources used of a tenant from a start to end point of time.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | object | [CiaoUsageHistory](#github.com.01org.ciao.payloads.CiaoUsageHistory) | Returns the usage of resouces. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



## v2.1/{tenant}/servers

| Specification | Value |
|-----|-----|
| Resource Path | /v2.1/{tenant}/servers |
| API Version | v2.1 |
| BasePath for the API | http://<ciao-controller-server>:8774/v2.1/ |
| Consumes | application/json |
| Produces |  |



### Operations


| Resource Path | Operation | Description |
|-----|-----|-----|
| /v2.1/\{tenant\}/servers/\{server\} | [GET](#showServerDetails) | Shows details for a server. |
| /v2.1/\{tenant\}/servers/\{server\} | [DELETE](#deleteServer) | Deletes a server. |
| /v2.1/\{tenant\}/servers/detail | [GET](#listServerDetails) | Lists all servers with details. |
| /v2.1/\{tenant\}/servers | [POST](#createServer) | Creates a server. |
| /v2.1/\{tenant\}/servers/action | [POST](#tenantServersAction) | Runs the indicated action (os-start, os-stop, os-delete) in the servers. |
| /v2.1/\{tenant\}/servers/\{server\}/action | [POST](#serverAction) | Runs the indicated action (os-start, os-stop, os-delete) in the a server. |




#### API: /v2.1/\{tenant\}/servers/\{server\} (GET)


Shows details for a server.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | object | [ComputeServer](#github.com.01org.ciao.payloads.ComputeServer) | Returns details for a server. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



#### API: /v2.1/\{tenant\}/servers/\{server\} (DELETE)


Deletes a server.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 202 | object | string | This operation does not return a response body, returns the 202 StatusAccepted code. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



#### API: /v2.1/\{tenant\}/servers/detail (GET)


Lists all servers with details.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | array | [Instance](#github.com.01org.ciao.ciao-controller.types.Instance) | Returns details of all servers. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



#### API: /v2.1/\{tenant\}/servers (POST)


Creates a server.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 202 | object | [Server](#github.com.01org.ciao.payloads.Server) | Returns payloads.ComputeCreateServer and payloads.ComputeServer with data of the created server. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



#### API: /v2.1/\{tenant\}/servers/action (POST)


Runs the indicated action (os-start, os-stop, os-delete) in the servers.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 202 | object | string | This operation does not return a response body, returns the 202 StatusAccepted code. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



#### API: /v2.1/\{tenant\}/servers/\{server\}/action (POST)


Runs the indicated action (os-start, os-stop, os-delete) in the a server.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 202 | object | string | This operation does not return a response body, returns the 202 StatusAccepted code. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.payloads.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |


