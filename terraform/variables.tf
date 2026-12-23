variable "project_name" {
  description = "Prefijo para los recursos del proyecto"
  type        = string
  default     = "solemne2-devops"
}

variable "location" {
  description = "Región de Azure donde se desplegarán los recursos"
  type        = string
  default     = "chilecentral"
}

variable "vm_size" {
  description = "Tamaño de la máquina virtual (serie B recomendada para Azure for Students)"
  type        = string
  default     = "Standard_B2ats_v2"
}

variable "admin_username" {
  description = "Usuario administrador de la VM Linux"
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key_path" {
  description = "Ruta local a la llave pública SSH"
  type        = string
  default     = "~/.ssh/id_rsa_azure.pub"
}
