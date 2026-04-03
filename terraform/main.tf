resource "vercel_project" "lab_deployment" {
  name      = "lab6-final-vite-project"
  framework = "vite" 
  
  git_repository = {
    type = "github"
    repo = "Roman-Davidyuk/lab6-final" 
  }
}

resource "vercel_project_domain" "custom_domain" {
  project_id = vercel_project.lab_deployment.id
  domain     = "lab6-final-davydiuk.vercel.app"
}