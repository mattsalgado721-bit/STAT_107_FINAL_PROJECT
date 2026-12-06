Project Visualizations
================

An additional R Markdown file with visualizations, with appropriate
interpretation of findings.

## Tumor size vs. positive lymph nodes, colored by recurrence

``` r
cleaned_df <- read_csv("cleaned_clinical_data.csv") %>%
  mutate(Reccurance = factor(RFS_BOOL, levels = c(0,1),
                             labels = c("No Reccurance", "Recurrance")))
```

    ## Rows: 449 Columns: 8
    ## ── Column specification ────────────────────────────────────────────────────────
    ## Delimiter: ","
    ## chr (1): ER_STATUS
    ## dbl (7): GRADE, TMB_NONSYNONYMOUS, TUMOR_SIZE, AGE_AT_DIAGNOSIS, LYMPH_NODES...
    ## 
    ## ℹ Use `spec()` to retrieve the full column specification for this data.
    ## ℹ Specify the column types or set `show_col_types = FALSE` to quiet this message.

``` r
ggplot(cleaned_df, aes(TUMOR_SIZE, LYMPH_NODES_EXAMINED_POSITIVE, color = Reccurance)) +
  geom_point(size = 2, alpha = 0.7) + scale_color_manual(values = c("hotpink2", "lightskyblue")) +
  labs(title = "Tumor size (mm) vs. positive lymph nodes",
       x = "Tumor size",
       y = "Positive lymph nodes")
```

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-1-1.png)<!-- -->

``` r
# histograms

hist(cleaned_df$AGE_AT_DIAGNOSIS, main = "Distribution of Age at Breast Cancer Diagnosis", xlab = "Age at Diagnosis (Years)", ylab = "# of Patients", breaks = seq(20,100, by = 5), col = "cadetblue")
```

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-2-1.png)<!-- -->

``` r
hist(cleaned_df$TUMOR_SIZE, main = "Distribution of Breast Tumor Sizes", xlab = "Tumor Size (mm)", ylab = "# of Patients", col = "cadetblue1")
```

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-2-2.png)<!-- -->
The first histogram represents the distribution of age at breast cancer
diagnosis, with a range from 20-100 years and a spacing of 20 years. The
shape seems to be fairly symmetrical and balanced and centered in the
middle. Most patients were diagnosed between 45 and 85 years old. There
don’t seem to be any apparent outliers, the mode of the histogram for
the relationship is uni-modal around 55-60 years with the number of
patients reaching 60 within the sample. The second histogram represents
the Distribution of breast tumor sizes diagnosis with a range from 0-150
mm with spacing of 50 mm, though most tumors seem to be below 50 mm. The
highest number of patients have tumor sizes of 20-40 mm. The shape is
strongly right-skewed and there don’t seem to be many outliers; there is
a possibility of larger tumor sizes around 150+ mm at the end of the
histogram. The mode of the histogram for the relationship is 20-30 mm
(unimodal) with the number of patients exceeding a count of 200 within
the sample. Based on the histograms it is reasonable to assume that the
chances of breast cancer reoccurring are higher if the individual is
between ages 45-80, and tumor sizes between 20-30 mm are more apparent.

``` r
boxplot(TUMOR_SIZE ~ OS_BOOL, 
        data = cleaned_df,
        main = "Overall Survival vs. Tumor Size",
        xlab = "Overall Survival",
        ylab = "Tumor Size (mm)")
legend("topleft", c("0 = Living", "1 = Deceased"), cex = 0.8)
```

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-3-1.png)<!-- -->
From the boxplot, the median tumor size for deceased patients is larger
than the median tumor size for living patients. THE IQR for the deceased
group, starts at a higher tumor size and is much larger than the IQR for
the living group. We also obsevre that the biggest outliers for tumor
size lay in the deceased group.

``` r
boxplot(AGE_AT_DIAGNOSIS ~ OS_BOOL, 
        data = cleaned_df,
        main = "Overall Survival vs. Age at Diagnosis",
        xlab = "Overall Survival",
        ylab = "Age at Diagnosis")
legend("topleft", c("0 = Living", "1 = Deceased"), cex = 0.7)
```

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-4-1.png)<!-- -->
From the boxplot, the median age for the deceased group is around 70
years while the median age for the living group is a little below 60
years. The IQR for the deceased group is at a higher position in the
graph compared to the IQR for the living group.

``` r
ggplot(cleaned_df, aes(x = factor(RFS_BOOL, labels = c("No recurrence", "Recurrence")),
                       y = LYMPH_NODES_EXAMINED_POSITIVE)) +
  geom_boxplot() +
  labs(title = "Positive lymph nodes by recurrence",
       x = "", y = "Positive lymph nodes")
```

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-5-1.png)<!-- -->

Our scatter plot of ‘Tumor size vs. positive lymph nodes’ with the data
points colored by recurrence suggest that recurrence tends to occur in
patients with larger tumor sizes and more positive lymph nodes.
Moreover, the box plot ‘Positive lymph nodes by recurrence’ shows that
patients with no recurrence had a few to no positive lymph nodes while
patients who did have recurrence had much higher counts and a larger
spread across the boxplot. This suggests that the more positive lymph
nodes that a patient has, the more likely that cancer is to reoccur. A
possible explanation is that positive lymph nodes indicate that the
cancer had already spread beyond the original tumor. Once spread, it’s a
lot harder to contain which helps explain the high likeliness of cancer.

``` r
ggplot(cleaned_clinical_data, aes(x = factor(GRADE), 
                                  fill = factor(RFS_BOOL, labels = c("No Recurrence", "Recurrence")))) +
  geom_bar(position = "fill") +
  geom_text(
    aes(label = scales::percent(after_stat(count / tapply(count, x, sum)[x]), accuracy = 0.1)),
    stat = "count",
    position = position_fill(vjust = 0.5),
    color = "white",
    size = 3
  ) +
  scale_fill_manual(values = c("hotpink2", "lightskyblue")) +
  labs(title = "Proportion of Cancer Recurrence by Tumor Grade",
       x = "Tumor Grade",
       y = "Proportion of Patients",
       fill = "Outcome")
```

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-6-1.png)<!-- -->
This plot shows a positive relationship between tumor grade and the
proportion of patients experiencing breast cancer recurrence.
Specifically, the recurrence rate increases steadily from roughly 13% in
Grade 1 tumors to 28% in Grade 2 tumors, and reaches approximately 44%
in Grade 3 tumors, demonstrating that a higher tumor grade is associated
with a greater recurrence risk.

``` r
numeric_cols <- cleaned_clinical_data[, c("TUMOR_SIZE", "LYMPH_NODES_EXAMINED_POSITIVE", 
                                        "AGE_AT_DIAGNOSIS", "TMB_NONSYNONYMOUS", 
                                        "RFS_MONTHS", "ER_STATUS", "GRADE")]
pairs(numeric_cols,
      col = ifelse(cleaned_clinical_data$RFS_BOOL == 1, "lightskyblue", "hotpink2"),
      pch = 19,
      oma = c(5, 4, 5, 4),
      main = "Pairwise Relationships Colored by Recurrence Status (Pink = No Recurrence, Light Blue = Recurred)",
      cex.main = 0.9)
```

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-7-1.png)<!-- -->
This plot shows that most variable groups have heavy overlap, indicating
that variables such as age and tumor mutational burden are poor
predictors of recurrence. However, panels involving positive lymph nodes
and tumor size display a higher concentration of recurrence cases at
higher values, suggesting that it’s a much stronger predictor than other
variables.

``` r
numeric_cols <- cleaned_clinical_data[, c("TUMOR_SIZE", "LYMPH_NODES_EXAMINED_POSITIVE", 
                                        "AGE_AT_DIAGNOSIS", "TMB_NONSYNONYMOUS", 
                                        "OS_MONTHS", "ER_STATUS", "GRADE")]
pairs(numeric_cols,
      col = ifelse(cleaned_clinical_data$OS_BOOL == 1, "hotpink2", "lightskyblue"),
      pch = 19,
      oma = c(5, 4, 5, 4),
      main = "Pairwise Relationships Colored by Overall Survival Status (Pink = Deceased, Light Blue = Alive)",
      cex.main = 0.9)
```

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-8-1.png)<!-- -->
This plot shows heavy overlap between survival groups for tumor
mutational burden, indicating that variables such as age and tumor
mutational burden are poor predictors of recurrence. However, panels
involving age at diagnosis, positive lymph nodes, and tumor size display
a higher concentration of deceased cases at higher values, suggesting
that it’s a much stronger predictor than other variables.

``` r
pca_input <- cleaned_clinical_data %>%
  mutate(
    ER_NUM = ifelse(ER_STATUS == "Positive" | ER_STATUS == 1, 1, 0),
    GRADE_NUM = as.numeric(as.character(GRADE))
  ) %>%
  select(
    TUMOR_SIZE,
    LYMPH_NODES_EXAMINED_POSITIVE,
    AGE_AT_DIAGNOSIS,
    TMB_NONSYNONYMOUS,
    GRADE_NUM,
    ER_NUM
  ) %>%
  na.omit()

pca_res <- prcomp(pca_input, scale. = TRUE)

pca_df <- as.data.frame(pca_res$x) %>%
  mutate(
    Recurrence = factor(cleaned_clinical_data$RFS_BOOL, levels = c(0, 1),
                        labels = c("No Recurrence", "Recurrence")),
    Survival = factor(cleaned_clinical_data$OS_BOOL, levels = c(0, 1),
                      labels = c("Living", "Deceased"))
  )

ggplot(pca_df, aes(x = PC1, y = PC2, color = Recurrence)) +
  geom_point(alpha = 0.7, size = 2) +
  scale_color_manual(values = c("hotpink2", "lightskyblue")) +
  labs(title = "PCA of All Clinical & Genetic Predictors (by Recurrence)",
       x = "Principal Component 1 (PC1)",
       y = "Principal Component 2 (PC2)")
```

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-9-1.png)<!-- -->

``` r
ggplot(pca_df, aes(x = PC1, y = PC2, color = Survival)) +
  geom_point(alpha = 0.7, size = 2) +
  scale_color_manual(values = c("seagreen3", "coral2")) +
  labs(title = "PCA of All Clinical & Genetic Predictors (by Survival)",
       x = "Principal Component 1 (PC1)",
       y = "Principal Component 2 (PC2)")
```

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-9-2.png)<!-- -->
The PCA of All Clinical & Genetic Predictors (by Recurrence) shows us,
that patients who experienced recurrence (light blue) and those who did
not (pink) heavily overlap near the center (PC1 between -2 and 2),
though recurrence cases become slightly more frequent as PC1 increases.

The PCA of Clinical Predictors Colored by Survival Status shows us, a
similar pattern of overlap between living (green) and deceased (red)
patients, with deceased patients spreading slightly further along higher
PC1 and PC2 values.

Both look virtually the same when placed on top of each other because
they use the same factors as the dataset (TUMOR_SIZE,
LYMPH_NODES_EXAMINED_POSITIVE, AGE_AT_DIAGNOSIS, TMB_NONSYNONYMOUS,
GRADE, and ER_STATUS), changing color for each PCA Recurrence Status and
Survival Status

``` r
barplot(table(cleaned_df$ER_STATUS, cleaned_df$RFS_BOOL),beside = TRUE,main = "ER Status by Recurrence",xlab = "ER Status",ylab = "# of Patients",col = c("turquoise", "salmon"),legend.text = c("No Recurrence", "Recurrence"))
```

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-10-1.png)<!-- -->
The bar plot compares the Estrogen Receptor (EG) status (0, 1) with
overall cancer recurrence within the patients. The bar plot shows that a
negative ER status has a higher number of recurring patient counts
compared to an positive, though both status’ do have patients in
general. This bar plot rather shows the pattern when it comes to ER
status, with a negative ER status having more patients showing a
correlation between the result of the ER status and breast cancer
recurrence.

``` r
barplot(table(factor(cleaned_df$RFS_BOOL, levels = c (0,1))), main = "Distribution of Recurrence", xlab = "Recurrence Status", ylab = "# of Patients", names.arg = c("No Recurrence", "Recurrence"), col = "cadetblue1")
```

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-11-1.png)<!-- -->
The bar plot shows the distribution of non-recurrence vs. recurrence.
While non-recurrence patients do have a higher count than recurrence
patients, both counts are relatively high. This supports the idea that
even though recurrence is not common compared to non-recurrence, it’s
still a factor that should be considered more in depth.

``` r
hist(cleaned_df$TUMOR_SIZE[cleaned_df$RFS_BOOL == 1], main = "Tumor Sizes of Patients with Reoccuring Cancer", xlab = "Tumor Size (mm)", ylab = "# of Patients", col = "cornflowerblue", breaks = 15)
```

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-12-1.png)<!-- -->
The histogram shows the distribution of tumor sizes among patients who
have experienced recurring breast cancer. The distribution is heavily
right-skewed, (with few outliers) indicating that there is a correlation
between smaller tumor size and \# of patients with recurring cancer.

``` r
boxplot(TUMOR_SIZE ~ OS_BOOL, 
        data = cleaned_df,
        main = "Overall Survival vs. Tumor Size",
        xlab = "Overall Survival",
        ylab = "Tumor Size (mm)")
legend("topleft", c("0 = Living", "1 = Deceased"), cex = 0.8)
```

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-13-1.png)<!-- -->
From the boxplot, the median tumor size for deceased patients is larger
than the median tumor size for living patients. THE IQR for the deceased
group, starts at a higher tumor size and is much larger than the IQR for
the living group. We also obsevre that the biggest outliers for tumor
size lay in the deceased group.

``` r
boxplot(AGE_AT_DIAGNOSIS ~ OS_BOOL, 
        data = cleaned_df,
        main = "Overall Survival vs. Age at Diagnosis",
        xlab = "Overall Survival",
        ylab = "Age at Diagnosis")
legend("topleft", c("0 = Living", "1 = Deceased"), cex = 0.7)
```

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-14-1.png)<!-- -->
From the boxplot, the median age for the deceased group is around 70
years while the median age for the living group is a little below 60
years. The IQR for the deceased group is at a higher position in the
graph compared to the IQR for the living group.
