from pathlib import Path


rule gtf_to_exon_bed:
    conda:
        "../../envs/bedops.yaml"
    input:
        gtf=config["gtf"],
    output:
        bed=temp(f"{bed_exon}.tmp"),
    resources:
        mem_mb=1,
        tmpdir=Path(config["gtf"]).parent.as_posix(),
    log:
        "logs/gtf_to_exon_bed.log",
    shell:
        """
        {{ awk '{{if ($3 == "exon") {{print $0}}}}' {input.gtf} \
            | gtf2bed \\
                --attribute-key gene_name \\
                --sort-tmpdir {resources.tmpdir} \\
                --max-mem {resources.mem_mb}M \\
                - \\
                | awk -v OFS='\t' '{{print $1, $2, $3, $4, $5, $6, $7}}' -
                    > {output.bed}; }} \\
        1> {log} 2>&1
        """
