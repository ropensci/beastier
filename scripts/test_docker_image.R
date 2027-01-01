# Test the Docker image of beastier, is run by scripts/test_docker_image.sh
library(beastier)
library(beastierinstall)

beastier_report()
stopifnot(is_beast2_installed())

beast2_options <- create_beast2_options(
  input_filename = get_beastier_path("2_4.xml")
)
output <- run_beast2_from_options(beast2_options)
stopifnot(length(output) > 0)
stopifnot(file.exists(beast2_options$output_state_filename))
message("The Docker image can do a BEAST2 run")
