resource "oci_core_vcn" "red_estudio" {
  dns_label      = "redestudio"
  cidr_block     = "10.0.0.0/16"
  compartment_id = var.tenancy_ocid
  display_name   = "VCN_Desde_Mi_iMac"
}

# 1. El Internet Gateway (La puerta de entrada/salida a internet)
resource "oci_core_internet_gateway" "igw_estudio" {
  compartment_id = var.tenancy_ocid
  display_name   = "IGW_Principal"
  vcn_id         = oci_core_vcn.red_estudio.id
  enabled        = true
}

# 2. La Tabla de Ruta (El mapa que dice: "Para ir a internet, usa el IGW")
resource "oci_core_default_route_table" "ruta_defecto" {
  manage_default_resource_id = oci_core_vcn.red_estudio.default_route_table_id
  display_name               = "Tabla_Ruta_Publica"

  route_rules {
    destination       = "0.0.0.0/0"
    destination_type  = "CIDR_BLOCK"
    network_entity_id = oci_core_internet_gateway.igw_estudio.id
  }
}

# 3. La Subred Pública (Donde vivirá tu servidor)
resource "oci_core_subnet" "subred_publica" {
  cidr_block        = "10.0.1.0/24"
  display_name      = "Subred_Publica_DevOps"
  compartment_id    = var.tenancy_ocid
  vcn_id            = oci_core_vcn.red_estudio.id
  dns_label         = "publica"
  route_table_id    = oci_core_vcn.red_estudio.default_route_table_id
}