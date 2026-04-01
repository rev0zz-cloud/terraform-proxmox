variable "ssh_key" {
  description = "My SSH public key"
  type        = string
  default     = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDjt40wDQhlGEGi6lKqodvaQTJmoRsyB54XZoWE274fS6yx5w4AAHemHvLaqd/7pOkeKmA6VmJJZEd9IW07dtmBM8pwZPjXZuUsu0+TCQUw/YgViNLyIVTBoJJntJp06x0SSRpvPm36ijQcnawlwj8TKrV+6UtJp8OMmia4L4VuOQbIWpaNbPlhPy7V+xdqF/2twjO8EXN5Iyt0sIFc0YXQRiGl28I8uCvlcBxJ5S9caJgABc8LYo5gjnCAQ/MqfQbUYGMKTc2OuKbFghq0JIzfgE4g1Fkwf+mQyTjQ1m1g/1vQPIHVnpXRklLmizC+Erb8pIp935NQscd9pOj6N5ixymSwu0VmhbwGC2/jlWmULHQsVnbq5eVSZ0v3ntPGjqioJtB85XQDE/7eV4kuv7iMPZh/3HlWhguUHiiik1EGF+kT2bNIB1xhHjIQdNPowkOP1E58QWnwH89FEJAq5PtZBI1PpdwsuIebKiQJ2RkzVGlfaNiBq+AnRb3o/dcbTrQObdNL3g/xOgk5TXQIOnCGzi3fYnGLXxgbSZXGagOeS8yeYqfGyNyRTgPWoXkGLh1tN46RTBEu1xIWBUxmafZbotMlaWJzegfIuMqESpfTXBIkIRhhMVxqKiK/z1R4a9qK9mMZ03xH0accnHKR/KdAcEZ5467+sRE84UCN/9wBzQ== Vadim@DESKTOP-G53P13F"
}

variable "password" {
  description = "my PVE password"
  type        = string
  default     = "12345678"
}