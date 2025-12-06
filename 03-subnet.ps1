$ResourceGroupName = "rg-az104-dev-belgium"
$VnetName = "vnet-dev-belgium-01"
$SubnetName = "snet-dev-belgium-web-01"
$SubnetAddressPrefix = "10.0.0.0/24"

# We need to first get the VNet that we created before creating any subnets inside it.
# PowerShell fetches the VNet from Azure and stores it as a local object in your session (in memory).
$Vnet = Get-AzVirtualNetwork -ResourceGroupName $ResourceGroupName -Name $VnetName

# Adds a subnet configuration to the $Vnet object in memory.
# Here, you modify the local $Vnet object by adding a subnet to it.
# But Azure itself doesn’t know about this change yet. It only exists in your session’s memory.
Add-AzVirtualNetworkSubnetConfig -Name $SubnetName -VirtualNetwork $Vnet -AddressPrefix $SubnetAddressPrefix 

# Pushes the modified VNet object to Azure
# This is a common pattern in Azure PowerShell: you modify the object locally, then call Set- to apply the changes.
# Take this updated object in my session and apply it in the cloud.
$Vnet | Set-AzVirtualNetwork 


