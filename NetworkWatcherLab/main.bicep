targetScope = 'subscription'

// Resource group
param resourceGroupName string = 'NetworkWatcherLabTest'
param location string = 'centralus'

// Server Info
param ServerName string = 'linux1'
param osDiskType string = 'StandardSSD_LRS'

param adminUsername string = 'azureuser'
@secure()
param adminPassword string = '3dZm23YkL49qCTpD5A6IBdkC9'

// VNet Info
param VNetName string = 'VNet1'
param SubnetName string = 'Sub1'


resource resourceGroup 'Microsoft.Resources/resourceGroups@2025-04-01' = {
  name: resourceGroupName
  location: location
}

module VNet1 'Infra/VNet.bicep' = {
  name: VNetName
  scope: resourceGroup
  params: {
    name: VNetName
    SubnetName: SubnetName
  }
}

module NIC1 'Infra/NIC.Bicep' = {
  scope: resourceGroup
  params: {
    ServerName: ServerName
    subnetId: VNet1.outputs.subnetId
  }
}

module Linux1 'Infra/Server.bicep' = {
  scope: resourceGroup
  params: {
    ServerName: ServerName
    adminUsername: adminUsername
    adminPassword: adminPassword
    osDiskType: osDiskType
    nicId: NIC1.outputs.nicId
  }
}
