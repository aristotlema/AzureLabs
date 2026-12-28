# Network Watcher Lab

The goal of this lab is to experiment with bicep and create an environment to test out various features of Azure Network Watcher. This is my first attempt at building something from scratch (with no guide) in azure, so I don't expect perfection.

![Arichetctural Diagram](ArchitectureDiagram.png)

### Requirements:

Create Two VNets each containing
- A Linux Virtual Machine
- NSG that only allows SSH and ICMP traffic
- Network watcher extension installed


Create a Network Peering between the two VNets

### Design considerations

Created in a single resource group to simplify cleanup of resources, this lab is not about governance.

Settings on VMs are focused on cost savings, security is not particularly import because the lab is meant be be setup and torn down quickly.

## Additional Features

must haves:
- [x] Architecture Diagram
- https://app.diagrams.net/#LNetworkWatcherLab.drawio#%7B%22pageId%22%3A%22rnUFceuB586-7eEcWpD5%22%7D
- [ ] Network Watch Agent
- [ ] Linux Monitoring Agent
- [ ] Create various Test scenarios for network watcher (and document)

nice to have:
- [ ] Figure out best way to secure the local admin account
- [ ] Secure login with to server RBAC
- [ ] Deploy a Bastion in one of the subnets
- [ ] Deploy bicep in a CI/CD pipeline

# IaC Build Steps

run `build.ps1` to deploy and `destory.ps1` to delete all resource

# Manual Build Steps

As a refresher, created the following scenario using ClicksOps 

1. Create Resource group `NetworkWatcherLab`
2. Create **VNet1**
    - Create **Sub1**
    
1. Create **Linux1**
    - No additional availability options
    - sku: Standard_B2ats_v2
    - disk type: Standard SSD
    - Set subnet and VNet
    - Add Public IP (for now)
    - Boot Diagnostics disabled
    - Delete Public IP and NIC when VM is deleted (might not need for lab)
    - 
1. Remove the NSG from the NIC and associate it with the subnet
    - Create rule inbound rule` AllowICMPFromHome`
        - Source: My IP
        - Source Port Ranges: *
        - Destination: any
        - Destination Port ranges: *
        - Protocol: ICMPv4
        - Priority 100
    Create rule inbound rule `AllowSSHFromHome`
        - Source: My IP
        - Source Port Ranges: *
        - Destination: any
        - Service: SSH
        - Destination Port ranges: *
        - Priority 110
