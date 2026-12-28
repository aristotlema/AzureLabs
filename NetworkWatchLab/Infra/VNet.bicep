param name string
param location string
param SubnetName string

resource VirtualNetwork 'Microsoft.Network/virtualNetworks@2026-05-01' = {
  name: name
  location: location
  properties: {
    addressSpace: {
      addressPrefixes: [
        '10.1.0.0/16'
      ]
    }
    subnets: [
      {
        name: SubnetName
        properties: {
          addressPrefix: '10.1.0.0/24'
        }
      }
    ]
  }
}

output subntId string = '${VirtualNetwork}/subnets/${SubnetName}'
