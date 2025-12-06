$ResourceGroupName = "rg-az104-dev-belgium"
$Location = "belgiumcentral"
$PublicIpName = "pip-web-dev-belgium-01"
$NicName = "nic-web-dev-belgium-01"
$IpConfigName = "ipconfig-web-01"

$Pip = New-AzPublicIpAddress -Name $PublicIpName `
    -ResourceGroupName $ResourceGroupName `
    -Location $Location `
    -Sku Standard `
    -AllocationMethod Static

$Nic = Get-AzNetworkInterface -Name $NicName -ResourceGroupName $ResourceGroupName

Set-AzNetworkInterfaceIpConfig -Name $IpConfigName `
    -NetworkInterface $Nic `
    -PublicIpAddress $Pip | Out-Null

