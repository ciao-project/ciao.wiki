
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
| /v2.1/cncis | [GET](#legacyListCNCIs) | Lists all CNCI agents. |
| /v2.1/cncis/\{cnci\}/detail | [GET](#legacyListCNCIDetails) | List details of a CNCI agent. |




#### API: /v2.1/cncis (GET)


Lists all CNCI agents.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | array | [CiaoCNCIs](#github.com.01org.ciao.ciao-controller.types.CiaoCNCIs) | Returns all CNCI agents data as InstanceId, TenantID, IPv4 and subnets. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



#### API: /v2.1/cncis/\{cnci\}/detail (GET)


List details of a CNCI agent.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | array | [CiaoCNCIs](#github.com.01org.ciao.ciao-controller.types.CiaoCNCIs) | Returns details of a CNCI agent as InstanceId, TenantID, IPv4 and subnets. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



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
| /v2.1/events | [GET](#legacyListEvents) | List all Events. |
| /v2.1/events | [DELETE](#legacyClearEvents) | Clear Events Log. |
| /v2.1/\{tenant\}/events | [GET](#legacyListTenantEvents) | List Events. |




#### API: /v2.1/events (GET)


List all Events.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | array | [CiaoEvent](#github.com.01org.ciao.ciao-controller.types.CiaoEvent) | Returns all events from the log system. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



#### API: /v2.1/events (DELETE)


Clear Events Log.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 202 | object | string | This operation does not return a response body, returns the 202 StatusAccepted code. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



#### API: /v2.1/\{tenant\}/events (GET)


List Events.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | array | [CiaoEvent](#github.com.01org.ciao.ciao-controller.types.CiaoEvent) | Returns the events of a tenant from the log system. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



## v2.1/flavors/{flavor}/servers

| Specification | Value |
|-----|-----|
| Resource Path | /v2.1/flavors/{flavor}/servers |
| API Version | v2.1 |
| BasePath for the API | http://<ciao-controller-server>:8774/v2.1/ |
| Consumes | application/json |
| Produces |  |



### Operations


| Resource Path | Operation | Description |
|-----|-----|-----|
| /v2.1/flavors/\{flavor\}/servers/detail | [GET](#listServerDetailsFlavors) | Lists all servers with details for a particular flavor. |




#### API: /v2.1/flavors/\{flavor\}/servers/detail (GET)


Lists all servers with details for a particular flavor.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | array | [ServerDetails](#github.com.01org.ciao.openstack.compute.ServerDetails) | Returns a list of all servers. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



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
| /v2.1/nodes | [GET](#legacyListNodes) | Returns a list of all nodes. |
| /v2.1/nodes/summary | [GET](#legacyNodesSummary) | A summary of all node stats. |
| /v2.1/nodes/\{node\}/servers/detail | [GET](#legacyListNodeServers) | A list of servers by node id. |




#### API: /v2.1/nodes (GET)


Returns a list of all nodes.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | array | interface | Returns ciao-controller.nodePager with TotalInstances, TotalRunningInstances, TotalPendingInstances, TotalPausedInstances. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



#### API: /v2.1/nodes/summary (GET)


A summary of all node stats.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | object | interface | Returns types.CiaoClusterStatus with TotalNodesReady, TotalNodesFull, TotalNodesOffline and TotalNodesMaintenance. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



#### API: /v2.1/nodes/\{node\}/servers/detail (GET)


A list of servers by node id.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | object | interface | Returns types.CiaoServersStats |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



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
| /v2.1/tenants | [GET](#legacyListTenants) | List all tenants. |




#### API: /v2.1/tenants (GET)


List all tenants.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | array | interface | Marshalled format of types.CiaoComputeTenants representing the list of all tentants. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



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
| /v2.1/traces | [GET](#legacyListTraces) | List all Traces. |
| /v2.1/traces/\{label\} | [GET](#legacyTraceData) | Trace data of a indicated trace. |




#### API: /v2.1/traces (GET)


List all Traces.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | array | [CiaoTracesSummary](#github.com.01org.ciao.ciao-controller.types.CiaoTracesSummary) | Returns a summary of each trace in the system. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



#### API: /v2.1/traces/\{label\} (GET)


Trace data of a indicated trace.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 200 | array | [CiaoBatchFrameStat](#github.com.01org.ciao.ciao-controller.types.CiaoBatchFrameStat) | Returns a summary of a trace in the system. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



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
| 200 | object | [CiaoTenantResources](#github.com.01org.ciao.ciao-controller.types.CiaoTenantResources) | Returns the limits and usage of resources of a tenant. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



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
| 200 | object | [CiaoUsageHistory](#github.com.01org.ciao.ciao-controller.types.CiaoUsageHistory) | Returns the usage of resouces. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |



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
| /v2.1/\{tenant\}/servers/action | [POST](#tenantServersAction) | Runs the indicated action (os-start, os-stop, os-delete) in the servers. |




#### API: /v2.1/\{tenant\}/servers/action (POST)


Runs the indicated action (os-start, os-stop, os-delete) in the servers.



| Code | Type | Model | Message |
|-----|-----|-----|-----|
| 202 | object | string | This operation does not return a response body, returns the 202 StatusAccepted code. |
| 400 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 40x corresponding code. |
| 500 | object | [HTTPReturnErrorCode](#github.com.01org.ciao.ciao-controller.HTTPReturnErrorCode) | The response contains the corresponding message and 50x corresponding code. |


