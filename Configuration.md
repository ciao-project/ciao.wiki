#Cluster Configuration
In order to run properly, typical clusters need to be provisioned with configuration data. Services URLs, credentials, backends and component properties, TLS certificates paths or services availability are only a few examples of configuration data that a cluster may need to access in order to operate at all.

In clusters where the software architecture is distributed and fragmented, the overall configuration data set is spread around many components over many different machines. Provisioning such clusters proves to be challenging and adds one more hurdle towards deployment and installation ease.

Ciao aims for being as simple to deploy and setup as possible and leverages its integrated architecture for building a minimal and centralized configuration framework.

#Design Goals
The ciao configuration architecture design goals is two-fold:
  1. Minimization: The complete configuration data set should be as small as possible.
  2. Centralization: The configuration data should be provisioned in one single entity, on one single physical machine.

#Overview

#Configuration Data

#Storage Backends
