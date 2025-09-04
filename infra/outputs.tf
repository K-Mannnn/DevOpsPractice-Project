output "webapp_url" {
  description = "Public URL of the Web App"
  value       = "https://${azurerm_linux_web_app.app.default_hostname}"
}
