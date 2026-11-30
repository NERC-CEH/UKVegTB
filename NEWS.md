# UKVegTB 0.2.0 (2026-11-30)

* Adding two objects: `UKVegTB::full_taxa_crosswalk` and `UKVegTB::recommended_taxa_crosswalk` containing
  the names and codes of taxa associated with UKSI taxon concepts from other systems.

# UKVegTB 0.1.9 (2026-04-15)

* Adding an object which contains EIVE 1.0 values for taxa present in the UKSI `UKVegTB::eive`.

# UKVegTB 0.1.8 (2026-02-28)

* Adding a prototypical object containing plant functional traits `UKVegTB::traits`.

# UKVegTB 0.1.7 (2026-01-25)

* Ensuring higher taxon ranks are present in `UKVegTB::taxonomic_backbone`.

# UKVegTB 0.1.6 (2025-12-31)

* Condensing `UKVegTb::taxa_lookup` and `UKVegTB::taxonomic_backbone`.
* Filling missing higher taxa in `UKVegTB::taxonomic_backbone`.

# UKVegTB 0.1.5 (2025-12-10)

* Ensuring no quotation marks are in the `UKVegTB::phylo_tree` tip labels.

# UKVegTB 0.1.4 (2025-12-10)

* Adding branch lengths to `UKVegTB::phylo_tree`.
* Ensuring that the matched OTL name and OTL OTT codes are included in `UKVegTB::phylo_taxa_lookup`.

# UKVegTB 0.1.3 (2025-12-08)
*   UKSI Version: 20250703a
*   Modifications: NA
*   Fixes: NA
*   New Features:
      - New objects: `UKVegTB::phylo_tree` and `UKVegTB::phylo_taxa_lookup`.

# UKVegTB 0.1.2 (2025-07-27)

*   UKSI Version: 20250703a
*   Modifications: NA
*   Fixes:
      - Removing unwanted taxa: (Do not use) Golenkinia (NBNSYS0100016570) and ? Laminariales (NHMSYS0000567731)
*   New Features: NA

# UKVegTB 0.1.1 (2025-07-11)

*   UKSI Version: 20250703a
*   Modifications: NA
*   Fixes:
      - Fixing 11 instances where there were duplicate recommended full names.
*   New Features: NA

# UKVegTB 0.1.0 (2025-07-10)

First version.

*   UKSI Version: 20250703a
*   Modifications: NA
*   Fixes: NA
*   New Features:
      -   Adding object `UKVegTB::taxonomic_backbone`.
      -   Adding object `UKVegTB::taxa_lookup`