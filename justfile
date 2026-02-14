set positional-arguments := true

# Download an exercise from a track on exercism
download track exercise: (_meta track exercise)
    # Download an exercise from a track on exercism
    # Then add & commit it into the repo
    exercism download --track={{ track }} --exercise={{ exercise }}
    git add {{ track / exercise }} {{ justfile_directory() / 'meta_data.yml' }}
    git commit -m "{{ track }}/{{ exercise }}: In Progress"

# Submit an iteration as a solution (one exercise per submit)
[no-cd]
submit *files:
    #!/usr/bin/sh
    # this will return an absolute path of any file invoked from any place
    cur_dir=$(echo {{ invocation_directory() / '$1' }})

    # get both track & exercise from the absolute file path
    track_name=$(echo $cur_dir | awk -F'/' '{print $(NF-2)}')
    exercise_name=$(echo $cur_dir | awk -F'/' '{print $(NF-1)}')

    # the following is a hack for dirs that contains src within them
    # due to having src, you need to go one level-up the path
    if [ $exercise_name == 'src' ]; then
        track_name=$(echo $cur_dir | awk -F'/' '{print $(NF-3)}')
        exercise_name=$(echo $cur_dir | awk -F'/' '{print $(NF-2)}')
    fi

    # echo $track_name
    # echo $exercise_name
    just _meta $track_name $exercise_name
    meta_file={{ justfile_directory() / 'meta_data.yml' }}
    # get the current iteration number
    iteration=$(yq -P ".$track_name.$exercise_name.iteration" $meta_file)

    exercism submit {{ files }}
    git add {{ files }} {{ justfile_directory() / 'meta_data.yml' }}
    git commit -m "$track_name/$exercise_name: Iteration #$iteration"

# Print this message
[default]
help:
    @just --list --unsorted

# aliases for the recipes

alias d := download
alias s := submit
alias h := help

# A recipe for modifying and updating the `meta_file`
_meta track exercise:
    #!/usr/bin/sh
    # meta_file is located within the justfile directory
    meta_file={{ justfile_directory() / 'meta_data.yml' }}
    # if doesn't exist, create it
    [ -f $meta_file ] || touch $meta_file
    # having ((-1)) as a default value for `.iteration` field,
    # allows to have one line for both creating default value, and increment it.
    yq e '(.{{ track }}.{{ exercise }}.iteration // (.{{ track }}.{{ exercise }}.iteration = ((-1)))) += 1' -i $meta_file
