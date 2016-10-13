**[DRAFT]**

This page will guide you to create a ciao environment to develop and test your changes in a multinode setup.

## Getting Started
This guide covers a 4 nodes setup:
- compute node
- controller node
- network node

## Prerequisites
This guide uses [Ansible](http://docs.ansible.com/).It is required to configure a user for passwordless SSH connections from the deployment container to the cluster nodes. This user must also have passwordless sudo privileges on the cluster nodes.

This guide uses a docker container to provide all the needed deployment tools, in order to use it you will need docker in the machine you're orchestrating your deployment.
Setup your deployment machine

We provide a ready-to-use docker container, you just need to download it and setup your cluster configurations.
```
$ docker pull clearlinux/ciao-deploy
```
You can later launch the container by doing
```
$ docker run --privileged -v /path/to/your/.ssh/key:/root/.ssh/id_rsa \
             -it clearlinux/ciao-deploy
```
**Note**: container is called in privileged mode in order to install your certificates in the CNCI image.

Once you're inside the container, you will need to setup the configuration files for your cluster:

- The `hosts` file is the hosts inventory file and contains the IP addresses/FQDN of your nodes, grouped under the roles they will serve
- The `groups_vars/all` file contains variables that will be applied to your ciao setup. The mandatory variables are already there; be sure to change the values accordingly to fit your environment
- The `ciao_guest_key` value in :file:`groups_var/all` is the key to be used to connect to the VMs created by ciao; you can use the ssh-keygen command to create one.

A full list of available variables can be found in the :file:`defaults/main.yml` file of each role at https://github.com/clearlinux/clear-config-management/tree/master/roles

## Run the playbook

Once you have your variables and hosts file configured, the deployment can be started with the following command:
```
# ansible-playbook -i hosts ciao.yml \
    --private-key=~/.ssh/id_rsa \
    --user=<REMOTE_USER> \
    --extra-vars "ciao_dev=true"
```
Note: The playbook will create the following files in the current folder of the machine runninng the playbooks.
```
        ./certificates: This directory contains the certificates that where created and copied to the cluster nodes.
        ./images: This directory contains the images used by the ciao cluster. (fedora, clearlinux, cnci, ovmf.fd)
        ./ciaorc: This file contains environment variables needed by ciao cli to authenticate to the ciao cluster.
        ./openrc: This file contains environment variables needed by openstack cli to authenticate with the ciao cluster.
```

The `--extra-vars "ciao_dev=true"` parameter will compile and deploy ciao from the latest development branch

## Verify

After ansible is done with the setup, you can verify the cluster is ready by running the following command on the controller node. Change the username, password, controller, and identity values to match your setup, as was specified in the groups_var/all file:
```
# ciao-cli -identity=https://ciao-controller.example.com:35357 -username ciao -password ciaoUserPassword -controller=ciao-controller.example.com node status
Total Nodes 3
 Ready 0
 Full 3
 Offline 0
 Maintenance 0
```
You could also take a look at the :file:`./ciaorc` file created on your deployment node, which contains the following environment variables:
```
# cat ciaorc
export CIAO_CONTROLLER=ciao-controller.example.com
export CIAO_IDENTITY=https://ciao-controller.example.com:35357
export CIAO_USERNAME=ciao
export CIAO_PASSWORD=ciaoUserPassword
```
then you could verify with the following command:
```
# source ciaorc
# ciao-cli node status
Total Nodes 3
 Ready 0
 Full 3
 Offline 0
 Maintenance 0
```