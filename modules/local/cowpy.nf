#!/usr/bin/env nextflow

process cowpy {

    publishDir 'results', mode: 'copy'
    container 'oras://community.wave.seqera.io/library/cowpy:1.1.5--975eeea43a73acaa'

    input:
        path input_file
        val character

    output:
        path "cowpy-${input_file}"

    script:
    """
    cat $input_file | cowpy -c "$character" > cowpy-${input_file}
    """
}
