# *--------------------------------------------------------------------------* #
# * Functions to get input files and parameters                              * #
# *--------------------------------------------------------------------------* #
def get_targets():
    targets = []

    targets += [
        f"{MAPPER}/{sample}/{sample}.sorted.md.recal.bam" for sample in SAMPLES
    ]

    if TO_CLEAN_FQ:
        targets += [f"fastp/{sample}/{sample}.json" for sample in SAMPLES]
        if TO_RUN_FASTQC:
            targets += [f"fastqc/fastp/{sample}" for sample in SAMPLES]
        if TO_RUN_MULTIQC:
            targets += ["multiqc/fastp/multiqc_report.html"]
    else:
        if TO_RUN_FASTQC:
            targets += [f"fastqc/{sample}" for sample in SAMPLES]
        if TO_RUN_MULTIQC:
            targets += ["multiqc/multiqc_report.html"]

    return targets


def get_fastq_files(wildcards):
    sample = wildcards.sample
    dir_base = "fastp/{sample}" if TO_CLEAN_FQ else DIR_DATA

    return {
        "fq_1": f"{dir_base}/{{sample}}{SUFFIX_READ_1}",
        "fq_2": f"{dir_base}/{{sample}}{SUFFIX_READ_2}",
    }


def get_mpileup_bed():
    if SLOP > 0:
        return bed_exon_slopped
    else:
        return bed_exon
