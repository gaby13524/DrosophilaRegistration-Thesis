# Quantitative Assessment Plan for Registration Pipeline

## 1. Central Brain (CB)

### Proposed Key Figures
- **Metric progression per sample (barbell plot) ✅**  
    Color = strain
    Line style = Sex (M / F / combined)
    Error bands (shaded) show variability across samples in each group
  - Keep, but consider combining left/right in one plot with different colors or facets, and CMTK vs ANTs as panels. This reduces figure count and improves comparison.  
  - Keep this. Visually shows how registration improves the metric step by step.  
  - **Results narrative:** Emphasize consistency across samples and highlight any outliers.

- **Final Metric per strain (boxplot) ✅**  
  - 3 boxes for each strain M/F/combined
  - Definitely keep, as strain differences are biologically meaningful.  
  - **Results narrative:** Highlight which strains are more challenging to register.

- **displacement magnitude hist for CS_F01(log-frequency plot) ✅**  
  - Keep. Shows typical scale of deformation and is interpretable for readers.
  - Then mention the avg across samples.

- **Table of the **
- **Rotation and anisotropic scaling plots ⚠ Optional**  
  - Consider combining rotation and anisotropic scaling into a single boxplot per strain rather than separate plots per sample to reduce figure count and improve readability.  
  - **Results narrative:** Explain which strains/samples require more deformation; can justify differences in registration difficulty.

### Suggested Simplification for CB
- Barbell plot per sample  
- Boxplots per strain (and optionally per sex) for metric  
- Average displacement magnitude log plot  
- Combined rotation/anisotropic scaling boxplot per strain (optional)  

### Optional Summary Table for CB Rotation / Anisotropic Scaling
| Strain | Avg Rotation ± SD | Avg Anisotropic Scaling ± SD | Notes |
|--------|-----------------|----------------------------|-------|
| CSF01  | …               | …                          | Example strain |
| Strain2| …               | …                          | …     |
| …      | …               | …                          | …     |

> *This table provides a summary of rotation and anisotropic scaling across strains without multiple single-sample plots.*

---

## 2. Optic Lobes (OL)

### Proposed Key Figures
- **Metric progression per sample (barbell plot, 4 variations: L/R, CMTK/ANTs) ✅**  
  - use grouped line plots with error bands? use the fill area
    Panel = Pipeline (CMTK vs ANTs), hemisphere (L vs R)
    Color = strain
    Line style = Sex (M / F / combined)
    Error bands (shaded) show variability across samples in each group
  - Keep, but consider combining left/right in one plot with different colors or facets, and CMTK vs ANTs as panels. This reduces figure count and improves comparison.  
  - **Results narrative:** Compare CMTK vs ANTs performance and highlight left/right differences.

- **Final Metric per strain per L/R (boxplot) ✅**  
  - 3 strains
  - 4 graphs, OLL n OLR, ants vs cmtk (or pick one if they're similar)
  - 3 boxes, male/female/combined
  - Keep. OLs are generally more variable; this shows the range of registration performance.  
  - mention what the NCC/NMI values were for CS_F05 when it failed for param A
  - **Results narrative:** Support your claim that OLs are more variable.

- **Magnitude histograms (OLF01, CMTK vs ANTs) ⚠ Optional**  
  - Only keep if illustrating extreme deformations for a specific sample. Otherwise, the avg displacement magnitude plot can suffice.

- **Average displacement magnitude log-frequency plot (L/R, CMTK/ANTs) ✅**  
  - Keep; helps compare pipelines and hemispheres.

- **Rotation and anisotropic scaling (OLF01, boxplots) ✅**  
  - Prefer combined boxplots for all samples rather than single-sample plots.  
  - **Results narrative:** Show OLs generally require more rotation/aniso scaling, compare L vs R, CMTK vs ANTs, and optionally differences across strains/genders.

### Suggested Simplification for OL
- Barbell plot of metric progression per sample (L/R, CMTK/ANTs)  
- Boxplots of metric per strain and hemisphere  
- Average displacement magnitude (log-frequency) for L/R, CMTK/ANTs  
- Boxplots of rotation and anisotropic scaling per strain and pipeline  
- Remove: time plots (unless efficiency is critical), single-sample magnitude histograms, sex-based plots (unless relevant), single-sample rotation/aniso plots

---

## 3. General Recommendations
- Avoid redundancy: Only show single-sample plots if illustrating an extreme case; otherwise, summarize across samples.  
- Merge comparisons: L vs R, CMTK vs ANTs, can often be shown in a single plot using color, shape, or faceting.  
- Highlight biology: Always link plots to biologically meaningful claims (e.g., “OLs are more variable than CBs” or “strain X requires more deformation”).  
- Optional efficiency/time plots: Only include if registration speed is a point of discussion; otherwise, focus on quality.

---

## 4. Suggested Results Section Narrative
- **Registration performance per sample:** Use barbell plots to show improvement per step. Note consistency, highlight outliers.  
- **Variation across strains and hemispheres:** Use boxplots of metric, displacement, rotation, anisotropic scaling. Discuss trends (e.g., OL more variable than CB, iso1 more deformed).  
- **Average displacement magnitudes:** Use log-frequency plots to summarize typical deformation scale and compare pipelines.  
- **Pipeline comparisons (CMTK vs ANTs):** Highlight differences in deformation, rotation, or metric performance.
