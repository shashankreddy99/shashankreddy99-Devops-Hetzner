

resource "hcloud_object_storage_bucket" "terraform_backend" {
  name          = "terraform-tfstate"  
  storage_class = "standard"          
  location      = "nbg1"               
  acl           = "private"            
}





