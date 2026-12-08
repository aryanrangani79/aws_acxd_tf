resource "acxd_workspace" "first_ws" {
  name = "ar-workspace-tf"
}

resource "acxd_application" "first_app" {
  workspace_id = acxd_workspace.first_ws.id
  name = "ar_app_tf"
  settings = { language_codes = ["en-US"] } 
}

# data "acxd_flow" "flow" {
#     flow_id = "arfirstflow"
# }

# resource "acxd_application_build" "env" {
#     version = "v0.1.1"
#     application_id = var.application
#     content_hash = sha256(jsonencode({
#         flow = data.acxd_flow.flow.id
#         app = acxd_application.first_app.id 
#     }))
# }

# for creating flow from terraform
# resource "acxd_flow" "first_flow" {
#     flow_id = "arfirstflow"
#     untrained = true
#     main_language_code = "en-US"
#     nodes_json = jsonencode(#flow design)
# }