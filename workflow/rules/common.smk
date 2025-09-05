# *--------------------------------------------------------------------------* #
# * Configuration                                                            * #
# *--------------------------------------------------------------------------* #
include: "utils.smk"


configfile: "config/config.yaml"


pepfile: "config/pep/config.yaml"


if config["dir_run"] and config["dir_run"] is not None:

    workdir: config["dir_run"]


# *--------------------------------------------------------------------------* #
# * Constants                                                                * #
# *--------------------------------------------------------------------------* #
CALLERS = ["mutect2"]

CALLER2FIELD = {
    "mutect2": ["GT"],
}

FIELDS_SNPEFF = {
    "ANN": [
        "ALLELE",
        "EFFECT",
        "IMPACT",
        "GENE",
        "GENEID",
        "FEATURE",
        "FEATUREID",
        "BIOTYPE",
        "RANK",
        "HGVS_C",
        "HGVS_P",
        "CDNA_POS",
        "CDNA_LEN",
        "CDS_POS",
        "CDS_LEN",
        "AA_POS",
        "AA_LEN",
        "DISTANCE",
        "ERRORS",
    ],
    "LOF": ["GENE", "GENEID", "NUMTR", "PERC"],
    "NMD": ["GENE", "GENEID", "NUMTR", "PERC"],
    "STANDARD": ["CHROM", "POS", "ID", "REF", "ALT", "QUAL", "FILTER"],
}

MAPPER = config["mapper"]

ANNOTATORS = config["annotators"]

SUFFIX_READ_1, SUFFIX_READ_2 = config["suffixes_fastq"]

SPECIES = config["species"]

DF_SAMPLE = pep.sample_table
SAMPLES = DF_SAMPLE["sample_name"]

DIR_DATA = config["dir_data"]

SLOP = config["slop_exon"]

TO_CLEAN_FQ = config["clean_fq"]
TO_RUN_FASTQC = config["run_fastqc"]
TO_RUN_MULTIQC = config["run_multiqc"]


# *--------------------------------------------------------------------------* #
# * Wildcard constraints                                                     * #
# *--------------------------------------------------------------------------* #
wildcard_constraints:
    sample=r"|".join(SAMPLES),
    caller=r"|".join(CALLERS),


# *--------------------------------------------------------------------------* #
# * Files and directories required by a few rules                            * #
# *--------------------------------------------------------------------------* #
files_bwamem2_index = multiext(
    config["index_bwamem2"], ".0123", ".amb", ".ann", ".bwt.2bit.64", ".pac"
)

path_cache_snpeff = (
    f"{config['cache_snpeff']}/{config['genome']}.{config['version_snpeff']}"
)
path_cache_vep = (
    f"{config['cache_vep']}/{config['species']}/{config['version_vep']}_{config['genome']}"
)

dict_fasta = Path(config["fasta"]).with_suffix(".dict").as_posix()
fai_fasta = f"{config['fasta']}.fai"

bed_exon = Path(config["gtf"]).with_suffix(".exon.bed").as_posix()
bed_exon_slopped = (
    Path(bed_exon).with_suffix(f".slopped_{config['slop_exon']}.bed").as_posix()
)
