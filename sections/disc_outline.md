# Discussion Outline

## 1. Restate the Goal / Context
- Registration was needed to align brains to a common template for comparative analysis.
- Central Brain (CB) and Optic Lobes (OL) were considered separately due to distinct morphology and parameter requirements.
- Evaluation was both qualitative (anatomical plausibility, label placement) and quantitative (image similarity, deformation field behavior, label volume stability).

## 2. Central Brain (CB) Observations
- **Param A**: Optimized for one sample (CS_F01), produced good global alignment but inconsistent across diverse samples (notably failed on CS_F05).
- **Param B**: Derived to handle aberrant case (CS_F05), generalized better across all samples.
- Key qualitative finding: Param B improved label propagation and reduced misalignment in most cases, though some structures (e.g., lateral horn in iso1_F01) remained problematic.
- Quantitative results support this: higher MI/NCC, more stable label volumes, smoother displacement fields compared to Param A.
- Interpretation: Parameter tuning must balance “fit to one sample” vs. “generalizability across dataset.” Param B is more robust.

## 3. Optic Lobes (OL) Observations
- OL registration was more challenging than expected.
- **CMTK vs ANTs**:
  - CMTK captured biological structures more faithfully but produced sloppy, noisy boundaries.
  - ANTs yielded smoother, cleaner boundaries but misplaced internal structures in some cases.
- Quantitative results align:
  - CMTK showed larger deformation magnitudes (less smooth),
  - ANTs showed better boundary fit but lower structural fidelity.
- Interpretation: Simpler structures may still require careful parameterization to avoid structural warping.

## 4a. Cross-Structure / General

- **CB vs OL contrast:** CB is stable; OL is variable.  
- **Pipeline evaluation:** Differences between CMTK and ANTs become apparent in OL; CB is less affected.  
- **Biological relevance:** OL variability is not just registration noise but reflects real anatomical differences.  
- **Implications for future work:**  
  - Pipelines must accommodate high-variability regions like OL.  
  - Extreme deformations can flag problematic cases needing atlas-guided correction or manual intervention.  

## 4b. Deformation Fields
- Both Param A and Param B produced smooth, biologically plausible transformations; differences were subtle.
- CMTK deformations tended to be less smooth (larger local displacements).
- Quantitative displacement magnitude plots confirmed these impressions.
- Interpretation: Smoothness is essential to ensure biologically meaningful alignment; excessively ragged transformations undermine reliability.

## 5. Methodological Insights
- Param A vs Param B highlights the risk of optimizing for a single representative sample.
- Sample variability (e.g., CS_F05 vs iso1_F01) strongly affects registration outcomes; parameter robustness is critical.
- CMTK vs ANTs trade-off illustrates that no single method dominates — each emphasizes different priorities (accuracy vs smoothness).
- Quantitative + qualitative combination was crucial, as numbers alone could not reveal biologically significant misplacements.
- mention that since there are only 3 regions it should be fairly easy to manually correct them in amira

## 6. Biological Relevance
- Accurate registration directly affects biological interpretation (e.g., missing lateral horn → loss of meaningful comparison).
- Some strains (e.g., iso1) challenge registration due to structural variability, affecting downstream comparative studies.

## 7. Limitations
- Lack of manual ground-truth segmentations prevented Dice/Jaccard calculations.
- Reliance on template-propagated labels introduces bias (errors in template propagate across samples).
- Quantitative metrics (MI, NCC, displacement fields) are indirect and don’t fully capture biological accuracy.

## 8. Future Directions
- Incorporate manual annotations for ground-truth evaluation.
- more extensive parameter sweeps to identify optimal settings across diverse samples.
- nnUNet finetuning with a larger, more diverse training set:
  - Current model trained on limited data; performance should improve with additional data.
- more samples to better capture variability and improve robustness.
  - Investigate adaptive parameter tuning (sample-specific vs dataset-robust strategies), when there are more samples.
- try an approach using groupwise registration to create a batch-specific template first, register it to the reference, and then propagate to individuals.
- Explore hybrid approaches (e.g., CMTK initialization followed by ANTs refinement).
- Use the the pipeline with only major structures in the labels to train another nnUNet model, or other deep learning model, to segment the brains into major structures only, and then use it for landmark-based registration.

## 9. Overall Conclusion
- Param B (ANTs) is more robust for CB registration across diverse samples.
- For OL, CMTK vs ANTs presents a trade-off between boundary smoothness and internal accuracy.
- Quantitative metrics complemented qualitative evaluation, confirming robustness of chosen parameters while highlighting limitations of purely numerical approaches.
- Emphasizes the need for careful parameter optimization, balanced evaluation, and integration of both visual and numerical criteria in brain registration workflows.


