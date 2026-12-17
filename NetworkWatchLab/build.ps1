$ResourceGroup = "NetworkWatcherLabTest"
$Location = 'centralus'

az group create --name $ResourceGroup --location $Location

# See if there is a way to delete the resource group if deployment fails
az deployment group create --resource-group $ResourceGroup --template-file main.bicep
