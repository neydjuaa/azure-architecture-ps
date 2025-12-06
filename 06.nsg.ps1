$ResourceGroupName = "rg-az104-dev-belgium"
$Location = "belgiumcentral"
$VnetName = "vnet-dev-belgium-01"
$NsgName = "nsg-az104-shared-belgium-01"
$SubnetName = "snet-dev-belgium-web-01"


$AllowHttp = New-AzNetworkSecurityRuleConfig -Name "in-allow-http-from-internet-to-10-0-0-0-4" `
    -Access Allow -Protocol Tcp -Direction Inbound -Priority 410 `
    -SourceAddressPrefix Internet -SourcePortRange * `
    -DestinationAddressPrefix '10.0.0.4' -DestinationPortRange 80

$AllowSsh = New-AzNetworkSecurityRuleConfig -Name "in-allow-ssh-admin" `
    -Access Allow -Protocol Tcp -Direction Inbound -Priority 400 `
    -SourceAddressPrefix Internet -SourcePortRange * `
    -DestinationAddressPrefix '10.0.0.4' -DestinationPortRange 22

$Nsg = New-AzNetworkSecurityGroup -Name $NsgName `
    -ResourceGroupName $ResourceGroupName `
    -Location $Location `
    -SecurityRules @($AllowHttp, $AllowSsh)

$Vnet = Get-AzVirtualNetwork -ResourceGroupName $ResourceGroupName -Name $VnetName

Set-AzVirtualNetworkSubnetConfig -VirtualNetwork $Vnet -Name $SubnetName `
    -AddressPrefix "10.0.0.0/24" -NetworkSecurityGroup $Nsg

Set-AzVirtualNetwork -VirtualNetwork $Vnet
