output "test_public_ip" {
  value = yandex_compute_instance.test.network_interface[0].nat_ip_address
}

output "test_private_ip" {
  value = yandex_compute_instance.test.network_interface[0].ip_address
}