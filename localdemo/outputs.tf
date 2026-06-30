output "pet_name" {
  description = "The randomly generated pet name"
  value       = random_pet.name.id
}

output "file_path" {
  description = "Path to the generated file"
  value       = local_file.greeting.filename
}
