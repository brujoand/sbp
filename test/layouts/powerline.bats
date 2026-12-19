#!/usr/bin/env bats

setup() {
  SBP_PROMPT_COMPACT=true
  LAYOUTS_POWERLINE_SEPARATOR_LEFT='>'
  SBP_SEGMENTS_LEFT=()
  # shellcheck source=src/decorate.bash
  source "${SBP_PATH}/src/decorate.bash"
  # shellcheck source=src/layouts/powerline.bash
  source "${SBP_PATH}/src/layouts/powerline.bash"
}

@test "renders a powerline prompt with no segments" {
  run print_themed_prompt '' '' '' 80

  [[ $status -eq 0 ]]
  [[ $output == '\[\e[39m\]\[\e[49m\]' ]]
}

@test "closes a nonempty powerline prompt without prompt_ready" {
  SBP_SEGMENTS_LEFT=(aws)

  run print_themed_prompt '>fixture-profile' '' '' 65

  [[ $status -eq 0 ]]
  [[ $output == *fixture-profile* ]]
  [[ ${output//[^>]/} == '>' ]]
}

@test "does not add a closing separator after prompt_ready" {
  SBP_SEGMENTS_LEFT=(aws prompt_ready)

  run print_themed_prompt '>fixture-profile>ready' '' '' 59

  [[ $status -eq 0 ]]
  [[ $output == *fixture-profile*ready* ]]
  [[ ${output//[^>]/} == '>' ]]
}

@test "renders a right segment when there are no left segments" {
  run print_themed_prompt '' '<fixture-profile' '' 65

  [[ $status -eq 0 ]]
  [[ $output == *'<'*fixture-profile* ]]
  [[ $output != *'bad array subscript'* ]]
}
