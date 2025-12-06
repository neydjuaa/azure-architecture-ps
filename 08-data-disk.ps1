$ResourceGroupName = "rg-az104-dev-belgium"
$VmName = "vm-dev-belgium-web-01"


$vm = Get-AzVM -ResourceGroupName $ResourceGroupName -Name $VmName

$vm = Add-AzVMDataDisk -VM $vm `
    -Name "disk-web-data-dev-belgium-01" `
    -DiskSize 16 `
    -Lun 0 `
    -CreateOption Empty `
    -StorageAccountType StandardSSD_LRS `
    -Caching ReadWrite

Update-AzVM -ResourceGroupName $ResourceGroupName -VM $vm