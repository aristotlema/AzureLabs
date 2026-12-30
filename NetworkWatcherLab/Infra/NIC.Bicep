param ServerName string
param subnetId string

resource NIC 'Microsoft.Network/networkInterfaces@2026-05-01' = {
  name: '${ServerName}_NIC'
  location: resourceGroup().location
  properties: {
    ipConfigurations: [
      {
        name: 'ipconfig1'
        properties: {
          privateIPAllocationMethod: 'Dynamic'
          subnet: {
            id: subnetId
          }
        }
      }
    ]
  }
}

output nicId string = NIC.id
