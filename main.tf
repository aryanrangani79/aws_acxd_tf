resource "acxd_workspace" "first_ws" {
  name = "ar-workspace-tf"
}

resource "acxd_application" "first_app" {
  workspace_id = acxd_workspace.first_ws.id
  name = "ar_app_tf"
  settings = {
        language_code = "en-US"
        language_codes = ["en-US"]
        default_flows = {
            welcome = { flow_id = data.acxd_flow.flow.flow_id }
            fallback = { flow_id = data.acxd_flow.flow.flow_id }
            unknown = { flow_id = data.acxd_flow.flow.flow_id }
            incomprehension = { flow_id = data.acxd_flow.flow.flow_id }
        }
    }    
  flow_ids = [data.acxd_flow.flow.flow_id]
}



# resource "acxd_application_build" "env" {
#     version = "v0.1.0"
#     application_id = var.application
#     content_hash = sha256(jsonencode({
#         flow = data.acxd_flow.flow.id
#         app = acxd_application.first_app.id 
#     }))
# }

data "acxd_flow" "flow" {
    flow_id = "arfirstflow"
}
