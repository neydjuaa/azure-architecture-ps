$ResourceGroupName = "rg-az104-dev-belgium"
$Location = "belgiumcentral"
$NicName = "nic-web-dev-belgium-01"
$SubnetName = "snet-dev-belgium-web-01"
$VnetName = "vnet-dev-belgium-01"


$Vnet = Get-AzVirtualNetwork -ResourceGroupName $ResourceGroupName -Name $VnetName
$Subnet = Get-AzVirtualNetworkSubnetConfig -Name $SubnetName -VirtualNetwork $Vnet



New-AzNetworkInterface -Name $NicName `
    -ResourceGroupName $ResourceGroupName `
    -Location $Location `
    -SubnetId $Subnet.Id `
    -IpConfigurationName   "ipconfig-web-01"
