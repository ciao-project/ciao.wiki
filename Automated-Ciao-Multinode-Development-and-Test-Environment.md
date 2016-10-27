An automated multinode setup can be done as explained in this [guide](https://github.com/clearlinux/clear-config-management/tree/master/examples/ciao), with the difference that you will need to specify to [build ciao from sources](https://github.com/clearlinux/clear-config-management/blob/master/examples/ciao/doc/development.md), this means that your `group_vars/all` file would contain the following line:
```
---
ciao_dev=true

# more vars defined below
...
```