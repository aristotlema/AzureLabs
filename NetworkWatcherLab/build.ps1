# See if there is a way to delete the resource group if deployment fails
az deployment sub create --location centralus --template-file main.bicep
