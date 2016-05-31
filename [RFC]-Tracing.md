##Problem Statement
Ciao is made of several distributed components, each of them being built from different pieces of software.
As each component generates local traces and system logs, getting a clear and timely ordered view of the overall cluster behavior without specific tools proves to be a tedious and error prone task. On the other hand, it is merely impossible to address performance and scalability issues without such tools.
The Ciao distributed tracing provides an infrastructure for collecting and gathering traces, logs and cluster events into one single database.

##Requirements
The Ciao tracing architecture is build from the following requirements:
* Low overhead: We want the tracing infrastructure to have the lowest possible overhead for mainly 3 reasons:
  1. It must have the smallest possible CPU, memory and networking footprint as it will run alongside all Ciao components.
  2. The bigger the overhead, the less relevant tracing is. In other words, if the tracing overhead is significant, it will influence timings and will actually change the cluster behaviour. 
  3. By focusing on a minimal tracing overhead we can safely enable it permanently.
* Application transparency:
* Annotation API:
* Security:
* Privacy: