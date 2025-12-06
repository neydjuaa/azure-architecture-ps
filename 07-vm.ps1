$ResourceGroupName = "rg-az104-dev-belgium"
$Location = "belgiumcentral"
$VmName = "vm-dev-belgium-web-01"
$VmSize = "Standard_B1s"
$NicName = "nic-web-dev-belgium-01"

$VmConfig = New-AzVmConfig -Name $VmName -VMSize $VmSize

$Credential = Get-Credential

$VmConfig = Set-AzVMOperatingSystem -VM $VmConfig `
    -Linux -ComputerName $VmName -Credential $Credential


$VmConfig = Set-AzVMSourceImage -VM $VmConfig `
    -PublisherName "Canonical" -Offer "ubuntu-24_04-lts" `
    -Skus "server" -Version "latest"

$Nic = Get-AzNetworkInterface -Name $NicName -ResourceGroupName $ResourceGroupName

$VmConfig = Add-AzVMNetworkInterface -VM $VmConfig -Id $Nic.id

New-AzVM -ResourceGroupName $ResourceGroupName -Location $Location -VM $VmConfig

