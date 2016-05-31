##Problem Statement
Ciao is made of several distributed components, each of them being built from different pieces of software.
As each component generates local traces and system logs, getting a clear and timely ordered view of the overall cluster behavior without specific tools proves to be a tedious and error prone task. On the other hand, it is merely impossible to address performance and scalability issues without such tools and this is what the Ciao distributed tracing infrastructure aims at providing.

##Requirements
* Low overhead
* App transparent
* Annotation API
* Security
* Complete log