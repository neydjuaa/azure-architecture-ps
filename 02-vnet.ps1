$ResourceGroupName = "rg-az104-dev-belgium"
$Location = "belgiumcentral"
$VnetName = "vnet-dev-belgium-01"
$AddressSpace = "10.0.0.0/16"

New-AzVirtualNetwork -Name $VnetName -ResourceGroupName $ResourceGroupName -Location $Location -AddressPrefix $AddressSpace