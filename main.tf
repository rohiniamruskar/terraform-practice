# simple fole automation with code

# block parameters {

# arguments

# }


# local is a provider

resource "local_file" "my_file" {

  filename        = "demo.txt"
  content         = "Hello Dosto"
  file_permission = "0664"

}
