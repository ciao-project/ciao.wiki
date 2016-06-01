##Problem Statement
Ciao is made of several distributed components, each of them being built from different pieces of software.
As each component generates local traces and system logs, getting a clear and timely ordered view of the overall cluster behavior without specific tools proves to be a tedious and error prone task. On the other hand, it is merely impossible to address performance and scalability issues without such tools.
The Ciao distributed tracing provides an infrastructure for collecting and gathering traces, logs and cluster events into one single database.

##Requirements
The Ciao tracing architecture is designed on top of the following requirements:
* Low overhead: We want the tracing infrastructure to have the lowest possible overhead for mainly 3 reasons:
  1. It must have the smallest possible CPU, memory and networking footprint as it will run alongside all Ciao components.
  2. The bigger the overhead, the less relevant tracing is. In other words, if the tracing overhead is significant, it will influence timings and will actually change the cluster behaviour. 
  3. By focusing on a minimal tracing overhead we can safely enable it permanently.
* Annotation API: The tracing infrastructure provides a tracing API for any Ciao component to generate their own custom traces. In order to prevent over zealous components from generating huge traces stacks, we will rate limit the number of pending traces per component.
* Minimal application level impact: While Ciao components can generate their own traces, we will instrument low level libraries like the SSNTP and networking ones.
* Security: All traces should be encrypted and sent over a TLS link.
* Privacy: SSNTP traces payloads should be discarded as they could contain confidential and personal tenant information.

##Architecture
### Overview
### Tracer
### Trace Collector
### API