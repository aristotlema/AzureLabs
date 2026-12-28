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
    location: location
  }
}


// resource VNet2 'Microsoft.Network/virtualNetworks@2026-05-01' = {
//   name: VNetName
//   scope: resourceGroup(resourceGroupName)
//   location: location
//   properties: {
//     addressSpace: {
//       addressPrefixes: [
//         '10.1.0.0/16'
//       ]
//     }
//     subnets: [
//       {
//         name: SubnetName
//         properties: {
//           addressPrefix: '10.1.0.0/24'
//         }
//       }
//     ]
//   }
// }



// resource NIC1 'Microsoft.Network/networkInterfaces@2026-05-01' = {
//   name: '${ServerName}_NIC'
//   location: location
//   properties: {
//     ipConfigurations: [
//       {
//         name: 'ipconfig1'
//         properties: {
//           privateIPAllocationMethod: 'Dynamic'
//           subnet: {
//             id: VNet1.properties.subnets[0].id
//           }
//         }
//       }
//     ]
//   }
// }

// resource Linux1 'Microsoft.Compute/virtualMachines@2026-04-01' = {
//   name: ServerName
//   location: location
//   properties: {
//     hardwareProfile: {
//       vmSize: 'Standard_B2ats_v2'
//     }
//     osProfile: {
//       computerName: ServerName
//       linuxConfiguration: {
//         disablePasswordAuthentication: false
//         provisionVMAgent: true
//       }
//       allowExtensionOperations: true
//       adminUsername: adminUsername
//       adminPassword: adminPassword
//     }
//     storageProfile: {
//       imageReference: {
//         publisher: 'canonical'
//         offer: 'ubuntu-26_04-lts'
//         sku: 'server'
//         version: 'latest'
//       }
//       osDisk: {
//         name: '${ServerName}_OsDisk'
//         caching: 'ReadWrite'
//         createOption: 'FromImage'
//         managedDisk: {
//           storageAccountType: osDiskType
//         }
//         deleteOption: 'Delete'
//         diskSizeGB: 30
//       }
//     }
//     networkProfile: {
//       networkInterfaces: [
//         {
//           id: NIC1.id
//         }
//       ]
//     }
//     diagnosticsProfile: {
//       bootDiagnostics: {
//         enabled: false
//       }
//     }
//   }
// }
