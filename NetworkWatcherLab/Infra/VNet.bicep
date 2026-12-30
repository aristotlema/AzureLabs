param name string
param SubnetName string

resource VirtualNetwork 'Microsoft.Network/virtualNetworks@2026-05-01' = {
  name: name
  location: resourceGroup().location
  properties: {
    addressSpace: {
      addressPrefixes: [
        '10.1.0.0/16'
      ]
    }
  }
  resource subnet 'subnets' = {
    name: SubnetName
    properties: {
      addressPrefix: '10.1.0.0/24'
    }
  }
}

output subnetId string = VirtualNetwork::subnet.id
