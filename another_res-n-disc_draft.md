# 📊 Results and Discussion Structure for Drosophila Brain Registration Pipeline
This chapter presents the results and, where applicable, performance evaluation for each key step of the pipeline. They are shown in sequence, immediately followed by discussion to interpret and contextualize the findings, given that the parameters used are heavily dependent on these results. The chapter thus elaborates on the considerations behind the final pipeline structure and parameter choices, providing insight into the rationale for design decisions.

### 1. Pipeline Overview
The automated pipeline developed in this project is designed to perform registration and anatomical labelling of Drosophila brain images with minimal manual intervention. Each brain undergoes a sequence of preprocessing steps, including orientation correction, resampling, and intensity normalization. This is followed by rigid and non-rigid registration to a common template using ANTsPy. After registration, anatomical labels from a reference atlas are propagated to each individual brain by applying the inverse transformation. The final output consists of registered brain images and corresponding label masks, saved in nnU-Net-compatible format. The pipeline was applied to a dataset of 14 brain samples, and its performance is evaluated in the following sections.

### 2. Results of Key Steps
#### 2.1 Preprocessing, Pre-alignment, and nnUNet Segmentation
- show the init image, after pre-alignment, the nnunet segmentation results, and the three separated images
- show the separated references? or should this be in the material n methods?
- why do hist matching and use the JFRC2010 instead of JRC2018 here
    - show the diff contrasts: maybe also the propagated labels from final step?
    - show effects of CLAHE
- nnUNet still includes Lamina sometimes
- show the seg if rotation into z-plane is allowed

#### 2.2 Registration Performance
- show the resulting image, label, and the deformation field
- show the metric plots and the time plots, see if there's correlation
- show the results with CMTK and ANTs
- show the results with different parameters
    - why CMTK for OL
    - why ANTs for CB
- robustness vs quality vs computation time
    - show the marginally better results after 6 hr registration
    - show the slightly worse results but works with more file
- show images that are actually missing certain structures

#### 2.3 Label Analysis
- L-R asymmetry per component 
    - normalized by volume, not normalized
    - grouped n ungrouped
- box/violin plot of the asymmetry per genetic line
    - per group
    - per component
    - find supporting literature for this mb
    - mention sample size again and iso-line inaccuracy due to missing parts
