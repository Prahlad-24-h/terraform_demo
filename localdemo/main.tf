terraform{
  required_version=">=1.5.0"
  required_providers{
random={
source="hashicorp/random"
version="~>3.6"
}
local={
source="hashicorp/local"
version="~>2.5"
}
}
}
resource "random_pet" "name" {
  length = var.pet_name_length
}

resource "local_file" "greeting" {
  filename = "${path.module}/${random_pet.name.id}.txt"
  content  = <<-EOT
    Hello from Terraform!
    My randomly generated pet name is: ${random_pet.name.id}
    This file was created automatically by 'terraform apply'.
  EOT
}
