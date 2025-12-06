$ResourceGroupName = "rg-az104-dev-belgium"
$StorageAccountName = "stappdeveu1480"
$Location = "belgiumcentral"
$Kind = "StorageV2"
$Sku = "Standard_LRS"


New-AzStorageAccount -ResourceGroupName $ResourceGroupName `
    -Name $StorageAccountName `
    -Location $Location `
    -Kind $Kind `
    -SkuName $Sku

