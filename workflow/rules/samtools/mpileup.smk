rule mpileup:
    input:
        bam=f"{MAPPER}/{{sample}}/{{sample}}.sorted.md.recal.bam",
        bed=get_mpileup_bed(),
        fasta=config["fasta"],
    output:
        mpileup=f"mpileup/{{sample}}/{{sample}}.sorted.md.recal.mpileup",
    log:
        "logs/{sample}/mpileup.log",
    shell:
        """
        samtools mpileup \\
            --positions {input.bed} \\
            --fasta-ref {input.fasta} \\
            --output {output.mpileup} \\
            --excl-flags SECONDARY,QCFAIL,DUP \\
            {input.bam}
        """
