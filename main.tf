module "resourcegroup" {
    source = "./.terraform/resourcegroup"
    resourcegroup_name = "hello"
    location = "Central India"
  
}

# module "storageaccount" {
#     source = "./storageaccount"
#     resourcegroup_name = module.resourcegroup.rs_nm_out
#     location = module.resourcegroup.location_out
#     storageaccount_name = "stace"
  
# }

module "vitualnetwork" {
    source = "./network"
    resourcegroup_name = module.resourcegroup.rs_nm_out
    location = module.resourcegroup.location_out
    vnet_name = "typ-vh"
    app-subnet = "app-subnet3"
    data-subnet = "db-subnet3"

}

module "networkcard" {

    source = "./.terraform/interfacecard"
    resourcegroup_name = module.resourcegroup.rs_nm_out
    location = module.resourcegroup.location_out
    nic_name = "demo34344"
    app-subnetid = module.vitualnetwork.app_subnetid_output
    pip_id = module.pipaddress.pip_id_output
  
}

module "pipaddress" {
    source = "./.terraform/publicip"
    resourcegroup_name = module.resourcegroup.rs_nm_out
    location = module.resourcegroup.location_out
    pip_name = "fir2312"


  
}
  





