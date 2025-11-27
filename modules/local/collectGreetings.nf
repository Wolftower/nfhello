#!/usr/bin/env nextflow

process collectGreetings {
    publishDir 'results', mode: 'copy'

    input:
    path input_files
    val run_name

    output:
    path "COLLECTED-$run_name-output.txt", emit: outfile
    val num_greetings, emit: count

    script:
    num_greetings = input_files.size()
    """
    cat $input_files > COLLECTED-$run_name-output.txt
    """
}

