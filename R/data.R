#' A phylogenetic tree for the UKVegTB taxa
#'
#' A phylogenetic tree in the Newick format, formed from taxa present in the phylo_taxon_name column in `UKVegTB::phylo_taxa_lookup`, where available.
#' 
#' \code{phylo_tree} 
#'
#' @format A string containing the phylogentic tree in the Newick format.
"phylo_tree"

#' Taxa lookup
#'
#' A lookup between the recommended taxa as present in `UKVegTB::taxonomic_backbone` and the taxon names present in the Newick `UKVegTB::phylo_tree` phylogenetic tree object.
#' At present `r t(as.matrix(table(UKVegTB::phylo_taxa_lookup$phylo)))[[1, "TRUE"]]` taxa out of `r nrow(UKVegTB::taxonomic_backbone)` are present in the tree.
#' The phylo_taxon_name are produced by reducing varieties and subspecies to the species rank, and removing strata and ecological group suffixes.
#' 
#'
#' \code{phylo_taxa_lookup} 
#'
#' @format A data frame with `r nrow(UKVegTB::phylo_taxa_lookup)` rows and `r ncol(UKVegTB::phylo_taxa_lookup)` columns, the definitions of which are:
#' \describe{
#'   \item{TVK}{The UKSI taxon version key associated with the taxon_name.}
#'   \item{taxon_name}{The recommended taxon name as present in the taxon_name column of `UKVegTB::taxonomic_backbone` and the recommended_taxon_name column of `UKVegTB::taxa_lookup`.}
#'   \item{search_name}{The taxon name used to search for OTL data, and as present in the `UKVegTB::phlyo_tree` object.}
#'   \item{matched_name}{The OTL name matched to the search_name.}
#'   \item{phylo}{A boolean representing whether each taxon is present in the `UKVegTB::phlyo_tree` object.}
#'   \item{ottid}{The OTL id associated with the matched name.}
#' }
"phylo_taxa_lookup"

#' Taxa lookup
#'
#' A lookup between the recommended taxa as present in `UKVegTB::taxonomic_backbone` and associated synonymous taxon concepts present in the UKSI.
#'
#' \code{taxa_lookup} 
#'
#' @format A data frame with `r nrow(UKVegTB::taxa_lookup)` rows and `r ncol(UKVegTB::taxa_lookup)` columns, the definitions of which are:
#' \describe{
#'   \item{informal_group}{The informal group of the taxon.}
#'   \item{taxon_name}{The taxon name of the synonymous taxon concept associated with the recommended_taxon_name.}
#'   \item{rank}{The taxonomic rank of the taxon.}
#'   \item{qualifier}{The qualifier of the taxon.}
#'   \item{authority}{The authority responsible for the description of the taxon.}
#'   \item{full_name}{The full name of the taxon, formed from the combination of the taxon_name and qualifier.}
#'   \item{TVK}{The UKSI taxon version key associated with the taxon_name.}
#'   \item{recommended_taxon_name}{The recommended taxon name for the taxon concept in the taxon_name column.}
#'   \item{recommended_rank}{The taxonomic rank of the recommended_taxon_name.}
#'   \item{recommended_qualifier}{The qualifier of the recommended_taxon_name}
#'   \item{recommended_authority}{The authority responsible for the description of the recommended_taxon_name.}
#'   \item{recommended_full_name}{The full name of the recommended_taxon_name, formed from the combination of the recommended_taxon_name and recommended_qualifier.}
#'   \item{recommended_TVK}{The UKSI taxon version key associated with the recommended_taxon_name.}
#' }
"taxa_lookup"

#' Taxonomic Backbone
#' 
#' The taxonomic backbone used in RMAVIS. Formed by selecting the recommended taxa from the following informal groups:
#' "alga", "chromist", "clubmoss", "conifer", "fern", "flowering plant", "ginkgo", "hornwort", "horsetail", "lichen", "liverwort", "moss", "quillwort", and "stonewort"
#' in version 20250703a of the UKSI, then retrieving the parent taxa.
#'
#' \code{taxonomic_backbone} 
#'
#' @format A data frame with `r nrow(UKVegTB::taxonomic_backbone)` rows and `r ncol(UKVegTB::taxonomic_backbone)` columns, the definitions of which are:
#' \describe{
#'   \item{TVK}{The UKSI taxon version key associated with the taxon_name.}
#'   \item{taxon_name}{The taxon name of the synonymous taxon concept associated with the recommended_taxon_name.}
#'   \item{rank}{The taxonomic rank of the taxon.}
#'   \item{qualifier}{The qualifier of the taxon.}
#'   \item{authority}{The authority responsible for the description of the taxon.}
#'   \item{full_name}{The full name of the taxon, formed from the combination of the taxon_name and qualifier.}
#'   \item{informal_group}{The informal group of the taxon.}
#'   \item{Domain}{The domain of the taxon.}
#'   \item{Kingdom}{The kingdom of the taxon.}
#'   \item{Division}{The divsion of the taxon.}
#'   \item{Phylum}{The phylum of the taxon.}
#'   \item{Class}{The class of the taxon.}
#'   \item{Order}{The order of the taxon.}
#'   \item{Family}{The family of the taxon.}
#'   \item{Subfamily}{The subfamily of the taxon.}
#'   \item{Genus}{The genus of the taxon.}
#' }
"taxonomic_backbone"

#' Plant functional traits
#'
#' Selected plant functional traits derived from Weigelt et al (2020) and Henniges et al (2022).
#'
#' \code{traits} 
#'
#' @format A data frame with `r nrow(UKVegTB::traits)` rows and `r ncol(UKVegTB::traits)` columns, the definitions of which are:
#' \describe{
#'   \item{taxon_name}{The taxon name of the synonymous taxon concept associated with the recommended_taxon_name.}
#'   \item{recommended_taxon_name}{The recommended taxon name for the taxon concept in the taxon_name column.}
#'   \item{recommended_TVK}{The UKSI taxon version key associated with the recommended_taxon_name.}
#'   \item{trait_name}{The name of the trait.}
#'   \item{trait_value}{The value of the trait.}
#'   \item{source}{The source of the trait value.}
#' }
#' 
#' @references Henniges, M. C., Powell, R. F., Mian, S., Stace, C. A., Walker, K. J., Gornall, R. J., Christenhusz, M. J. M., Brown, M. R., Twyford, A. D., Hollingsworth, P. M., Jones, L., de Vere, N., Antonelli, A., Leitch, A. R., & Leitch, I. J. (2022). A taxonomic, genetic and ecological data resource for the vascular plants of Britain and Ireland. Scientific Data, 9(1), 1. https://doi.org/10.1038/s41597-021-01104-5
#'             Weigelt, P., König, C., & Kreft, H. (2020). GIFT – A Global Inventory of Floras and Traits for macroecology and biogeography. Journal of Biogeography, 47(1), 16–43. https://doi.org/10.1111/jbi.13623
"traits"

#' Ecological Indicator Values for Europe
#'
#' Ecological Indicator Values for Europe (EIVE) 1.0 (Dengler et al., ) values for taxa present in the UKSI.
#'
#' \code{eive} 
#'
#' @format A data frame with `r nrow(UKVegTB::eive)` rows and `r ncol(UKVegTB::eive)` columns, the definitions of which are:
#' \describe{
#'   \item{taxon_name}{The taxon name of the synonymous taxon concept associated with the recommended_taxon_name.}
#'   \item{recommended_taxon_name}{The recommended taxon name for the taxon concept in the taxon_name column.}
#'   \item{recommended_TVK}{The UKSI taxon version key associated with the recommended_taxon_name.}
#'   \item{metric}{One of "optima" or "width".}
#'   \item{variable}{The indicator value variable, one of: "L", "M", "N", "R", or "T".}
#'   \item{value}{The source of the trait value.}
#' }
#' 
#' @references Dengler, J., Jansen, F., Chusova, O., Hüllbusch, E., Nobis, M. P., Meerbeek, K. V., Axmanová, I., Bruun, H. H., Chytrý, M., Guarino, R., Karrer, G., Moeys, K., Raus, T., Steinbauer, M. J., Tichý, L., Tyler, T., Batsatsashvili, K., Bita-Nicolae, C., Didukh, Y., … Gillet, F. (2023). Ecological Indicator Values for Europe (EIVE) 1.0. Vegetation Classification and Survey, 4, 7–29. https://doi.org/10.3897/VCS.98324
"eive"

#' A crosswalk between UKSI taxon concepts and selected alternative systems
#' 
#' A crosswalk between UKSI taxon concepts as present in `UKVegTB::taxa_lookup` and selected alternative systems such as: 
#' the BSBI DDB (bsbi_);
#' the Biological Records Centre (BRC) taxonomic database,
#' the Countryside Survey species library (cs_), which is based on the BRC system; 
#' the `MultiMOVE` taxonomic backbone (mm_), which is also based on the BRC system;
#' and the `elements` taxonomic backbone (el_).
#'
#' Three sets of columns contain BRC names and codes (namely the 'brc_', 'cs_', and 'mm_' columns) as there are a small number of differences in the codes and names associated with the taxon concepts in the UKSI,
#' which therefore prevent using a single set of BRC-based names and codes.
#'
#' Note that currently the only lichen taxa with values in the non-UKSI columns are the taxa present in the CS species library.
#'
#' \code{full_taxa_crosswalk} 
#'
#' @format A data frame with `r nrow(UKVegTB::full_taxa_crosswalk)` rows and `r ncol(UKVegTB::full_taxa_crosswalk)` columns, the definitions of which are:
#' \describe{
#'   \item{full_name}{The full taxon name of the synonymous taxon concepts associated with the recommended_taxon_name.}
#'   \item{TVK}{The UKSI taxon version key associated with the full_name.}
#'   \item{recommended_full_name}{The recommended full taxon name for the taxon concept in the full_name column.}
#'   \item{recommended_TVK}{The UKSI taxon version key associated with the recommended_full_name.}
#'   \item{bsbi_ddbid}{The BSBI database taxon id.}
#'   \item{brc_informal_group}{The 'Informal' taxon group associated with the taxon concept in the recommended_full_name column.}
#'   \item{brc_idnew}{The BRC name associated with the taxon concept in the recommended_full_name column as present in the BRC taxon register.}
#'   \item{brc_idold}{The 'old' BRC number associated with the taxon concept in the recommended_full_name column as present in the BRC taxon register.}
#'   \item{cs_brc_name}{The BRC name associated with the taxon concept in the recommended_full_name column as present in the Countryside Survey species library.}
#'   \item{cs_brc_number}{The 'old' BRC number associated with the taxon concept in the recommended_full_name column as present in the Countryside Survey species library.}
#'   \item{mm_brc_code}{The `MultiMOVE` 'old' BRC taxon code associated with the taxon concept in the recommended_full_name column as present in the `MultiMOVE::BRCtable` object.}
#'   \item{mm_brc_taxon_name}{The `MultiMOVE` BRC taxon name associated with the taxon concept in the recommended_full_name column as present in the `MultiMOVE::BRCtable` object.}
#'   \item{el_taxon_aggr}{The `elements` taxon name associated with the taxon concept in the recommended_full_name column as present in the `elements::ModellingTaxaLookup` object.}
#'   \item{el_taxon_code}{The `elements` taxon code associated with the taxon concept in the recommended_full_name column as present in the `elements::ModelledTaxaCodes` and `elements::ModellingTaxaLookup` objects.}
#' }
#' 
"full_taxa_crosswalk"

#' A crosswalk between recommended UKSI taxon concepts and selected alternative systems
#' 
#' A crosswalk between recommended UKSI taxon concepts as present in `UKVegTB::taxonomic_backbone` and selected alternative systems such as: 
#' the BSBI DDB (bsbi_);
#' the Biological Records Centre (BRC) taxonomic database,
#' the Countryside Survey species library (cs_), which is based on the BRC system; 
#' the `MultiMOVE` taxonomic backbone (mm_), which is also based on the BRC system;
#' and the `elements` taxonomic backbone (el_).
#'
#' Three sets of columns contain BRC names and codes as there are a small number of differences in the codes and names associated with the taxon concepts in the UKSI,
#' which therefore prevent using a single set of BRC-based names and codes.
#'
#' Note that currently the only lichen taxa with values in the non-UKSI columns are the taxa present in the CS species library.
#'
#' \code{recommended_taxa_crosswalk} 
#'
#' @format A data frame with `r nrow(UKVegTB::recommended_taxa_crosswalk)` rows and `r ncol(UKVegTB::recommended_taxa_crosswalk)` columns, the definitions of which are:
#' \describe{
#'   \item{recommended_full_name}{Taxon names for recommended/accepted vascular plant, bryophyte and lichen taxa in the UKSI.}
#'   \item{recommended_TVK}{The UKSI taxon version key associated with the recommended_full_name.}
#'   \item{bsbi_ddbid}{The BSBI database taxon id.}
#'   \item{brc_informal_group}{The 'Informal' taxon group associated with the taxon concept in the recommended_full_name column.}
#'   \item{brc_idnew}{The BRC name associated with the taxon concept in the recommended_full_name column as present in the BRC taxon register.}
#'   \item{brc_idold}{The 'old' BRC number associated with the taxon concept in the recommended_full_name column as present in the BRC taxon register.}
#'   \item{cs_brc_name}{The BRC name associated with the taxon concept in the recommended_full_name column as present in the Countryside Survey species library.}
#'   \item{cs_brc_number}{The 'old' BRC number associated with the taxon concept in the recommended_full_name column as present in the Countryside Survey species library.}
#'   \item{mm_brc_code}{The `MultiMOVE` 'old' BRC taxon code associated with the taxon concept in the recommended_full_name column as present in the `MultiMOVE::BRCtable` object.}
#'   \item{mm_brc_taxon_name}{The `MultiMOVE` BRC taxon name associated with the taxon concept in the recommended_full_name column as present in the `MultiMOVE::BRCtable` object.}
#'   \item{el_taxon_aggr}{The `elements` taxon name associated with the taxon concept in the recommended_full_name column as present in the `elements::ModellingTaxaLookup` object.}
#'   \item{el_taxon_code}{The `elements` taxon code associated with the taxon concept in the recommended_full_name column as present in the `elements::ModelledTaxaCodes` and `elements::ModellingTaxaLookup` objects.}
#' }
#' 
"recommended_taxa_crosswalk"