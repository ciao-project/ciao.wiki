# Ciao VM/Machine Based Development and Test Environment

Developing cluster software is complicated if you have to actually run a whole cluster on a set of physical machines.  This begs for an development environment that is self contained and can be run without any setup.  This page documents a way to set up an entire Ciao cluster inside a single machine.  This cluster-in-an-machine mode is ideal for developers that desire the ability to build Ciao from sources, make changes and perform quick end to functional testing without requiring multiple machines/VM's or the need to create a custom networking environment or maintaining a bevy of physical machines and a physical network.

In this case Ciao is configured in a special all in one development mode where a node has dual role (i.e launcher can be a Network Node and a Compute Node at the same time)

# Components running on the Machine
      1. Controller 	
      2. Scheduler 	
      3. Compute+Network Node Agent (i.e. CN + NN Launcher)
      4. Workloads (Containers and VMs)
      5. WebUI
      6. Mock Openstack Services
      7. Machine Local DHCP Server

So the Appliance is also the CN, NN, Controller, WebUI and Scheduler (and hosts other openstack and dhcp services)

## Overview
When the system is functioning the overall setup manifests as follows

As you can see below the CNCI VM's will end up on the same network as the appliance. The Tenant VM's are invisible to the network. 

```

                _____________________________________________________________________________________
                |                                                                                     |
                |                                                                                     |
                |                                                                                     |
                |                                                        [Tenant VMs]    [CNCI VMs]   |
                |                                                           |  |  |         ||        |
                |                                           Tenant Bridges ----------       ||        |
                |                                                                 |         ||        |
                |                                                                 |         ||        |
                |    [scheduler]  [controller] [keystone] [CN+NN Launcher]        |         ||        |
                |          ||        ||          ||           ||                  |         ||        |
                |          ||        ||          ||           ||                  |         ||        |
                |          ||        ||          ||           ||                  |         ||        |
                |          ||        ||          ||           ||                  |         ||        |
                |          ||        ||          ||           ||                  |         ||        |
                |          ||        ||          ||           ||      [DHCP/DNS   |         ||        |
                |          ||        ||          ||           ||        Server]   |         ||        |
                |          ||        ||          ||           ||           ||     |         ||        |
                |      --------------------------------------------------------------------------     |                            
                |                      Host Local Network Bridge (macvlan - eth10)                    |
                |                                                                                     |
                |                                                                                     |
                  ____________________________________________________________________________________|


```

### Install Go
Install the latest release of go for your distribution
[Installing Go](https://golang.org/doc/install)

### Install Docker
Install latest docker for your distribution based on the instructions from Docker
[Installing Docker](https://docs.docker.com/engine/installation/)


### Install ciao dependencies

Install the following packages which are required
      1. qemu-system-x86_64 and qemu-img, to launch the VMs and create qcow images
      2. xorriso, to create ISO images for cloudinit
      3. fuser, part of most distro's psmisc package
      4. gcc, required to build some of the ciao dependencies
      5. dnsmasq, required to setup a test DHCP server

On clearlinux all of these dependencies can be satisfied by installing the following bundles
```
swupd bundle-add cloud-control go-basic os-core-dev kvm-host
```
### Setup password less sudo

Setup passwordless sudo for the user

### Download and build the sources

Download ciao sources 
```
cd $GOPATH/src
go get -v -u github.com/01org/ciao/...
cd $GOPATH/src/github.com/01org/ciao
go install -v --tags 'debug' ./...
```

You should see no errors.

### Verify the ciao is fully functional 

- You can now quickly verify that all aspects of Ciao including
   - VM Launch
   - Container Launch
   - Networking 

   This verification can be done using the script described below or by following the step by step instructions.

# Automated Verification

```
cd $GOPATH/src/github.com/01org/ciao/testutil/singlevm
./setup.sh
```

The output of the scripts will show
- Instances created
- Network traffic between containers
- ssh reach ability into VMs
- network connectivity between containers

# Manual Verification

Alternately the steps can be performed manually

- Generate single machine certs
```
cd ~
mkdir local
cd ~/local
ciao-cert -server -role scheduler -email=ciao-devel@lists.clearlinux.org -organization=Intel -host=ciao-allinone -verify 
ciao-cert -role cnciagent -server-cert ./cert-Scheduler-ciao-allinone.pem -email=ciao-devel@lists.clearlinux.org -organization=Intel -host=ciao-allinone -verify 
ciao-cert -role controller -server-cert ./cert-Scheduler-ciao-allinone.pem -email=ciao-devel@lists.clearlinux.org -organization=Intel -host=ciao-allinone -verify 
ciao-cert -role agent,netagent -server-cert ./cert-Scheduler-ciao-allinone.pem -email=ciao-devel@lists.clearlinux.org -organization=Intel -host=ciao-allinone -verify
openssl req -x509 -nodes -days 365 -newkey rsa:2048 -keyout controller_key.pem -out controller_cert.pem

```

- Generate a CNCI VM based on these certs as follows
```
cd ~/local
$GOPATH/src/github.com/01org/ciao/networking/ciao-cnci-agent/scripts/generate_cnci_cloud_image.sh -c . -i -d clear-8260-ciao-networking.img
qemu-img convert -f raw -O qcow2 clear-8260-ciao-networking.img clear-8260-ciao-networking.qcow
mkdir -p /var/lib/ciao/images
sudo cp clear-8260-ciao-networking.qcow /var/lib/ciao/images
cd /var/lib/ciao/images
sudo ln -sf clear-8260-ciao-networking.qcow 4e16e743-265a-4bf2-9fd1-57ada0b28904
```

- Obtain the clear cloud image for the workload
```
LATEST=$(curl https://download.clearlinux.org/latest)
curl -O https://download.clearlinux.org/image/clear-${LATEST}-cloud.img.xz
xz -T0 --decompress clear-${LATEST}-cloud.img.xz
ln -s clear-${LATEST}-cloud.img df3768da-31f5-4ba6-82f0-127a1a705169
```


- Now kick off the scheduler, launcher and controller (here the compute net is the VM's virtual network subnet, 192.168.12.0/24). 

```
cd $GOPATH/bin

sudo -E ./ciao-scheduler --cacert=~/local/CAcert-ciao-allinone.pem --cert=~/local/cert-Scheduler-ciao-allinone.pem --heartbeat --alsologtostderr -v 3

sudo ./ciao-launcher --cacert=~/local/CAcert-ciao-allinone.pem --cert=~/local/cert-CNAgent-NetworkingAgent-ciao-allinone.pem --network=dual --compute-net 192.168.12.0/24 --mgmt-net 192.168.12.0/24 --alsologtostderr -v 3 --disk-limit=false

sudo ./ciao-controller --cacert=~/local/CAcert-ciao-allinone.pem --cert=~/local/cert-Controller-ciao-allinone.pem --single --username=csr --password=hello --httpskey=./controller_key.pem --httpscert=./controller_cert.pem -v 3 -alsologtostderr

```

- Check the ciao-controller output/logs to determine the URI for the mock keystone

```
cat /var/lib/ciao/logs/controller/ciao-controller.ERROR
...
E0526 11:15:58.118249    5543 main.go:123] ========================
E0526 11:15:58.118750    5543 main.go:124] Identity URL: http://127.0.0.1:44822
E0526 11:15:58.118774    5543 main.go:125] Please
E0526 11:15:58.118785    5543 main.go:126] export CIAO_IDENTITY=http://127.0.0.1:44822
E0526 11:15:58.118801    5543 main.go:127] ========================

```
- Setup your environment variables for the ciao-cli with the single machine specific values and the identity information from the log file

```
export CIAO_CONTROLLER=ciao-allinone
export CIAO_USERNAME=admin
export CIAO_PASSWORD=giveciaoatry
export CIAO_IDENTITY=http://127.0.0.1:44822
```

- Instances can now be launched using the ciao-cli
