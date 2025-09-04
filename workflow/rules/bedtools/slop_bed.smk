rule slop_bed:
    conda:
        "../../envs/bedtools.yaml"
    input:
        bed=bed_exon,
        genome=fai_fasta,
    output:
        bed=bed_exon_slopped,
    params:
        slop_exon=config["slop_exon"],
        arg_pct="-pct" if config["slop_exon"] < 1 else "",
    log:
        "logs/slop_bed.log",
    shell:
        """
        {{ bedtools slop \\
            -i {input.bed} \\
            -g {input.genome} \\
            -b {params.slop_exon} \\
            {params.arg_pct} \\
            | bedtools sort \\
                -i - \\
                > {output.bed}; }} \\
        1> {log} 2>&1
        """
