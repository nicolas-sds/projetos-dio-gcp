output "ip" {
  description = "IP interno da VM"
  value       = google_compute_instance.vm_instance.network_interface[0].network_ip
}
