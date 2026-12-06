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
ggplot(cleaned_df, aes(x = factor(RFS_BOOL, labels = c("No recurrence", "Recurrence")),
                       y = LYMPH_NODES_EXAMINED_POSITIVE)) +
  geom_boxplot() +
  labs(title = "Positive lymph nodes by recurrence",
       x = "", y = "Positive lymph nodes")
```

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-2-1.png)<!-- -->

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

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-3-1.png)<!-- -->
This plot shows a positive relationship between tumor grade and the
proportion of patients experiencing breast cancer recurrence.
Specifically, the recurrence rate increases steadily from roughly 13% in
Grade 1 tumors to 28% in Grade 2 tumors, and reaches approximately 44%
in Grade 3 tumors, demonstrating that a higher tumor grade is associated
with a greater recurrence risk.

``` r
numeric_cols <- cleaned_clinical_data[, c("TUMOR_SIZE", "LYMPH_NODES_EXAMINED_POSITIVE", 
                                        "AGE_AT_DIAGNOSIS", "TMB_NONSYNONYMOUS")]

pairs(numeric_cols,
      col = ifelse(cleaned_clinical_data$RFS_BOOL == 1, "lightskyblue", "hotpink2"),
      pch = 19,
      main = "Pairwise Relationships Colored by Recurrence Status")
```

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-4-1.png)<!-- -->
This plot shows that ?

``` r
ggplot(cleaned_clinical_data, aes(x = AGE_AT_DIAGNOSIS, fill = factor(OS_BOOL, labels = c("Living", "Deceased")))) +
  geom_density(alpha = 0.5) +
  labs(title = "Age at Diagnosis Distribution by Survival Status",
       x = "Age at Diagnosis (Years)",
       y = "Density",
       fill = "Survival Status")
```

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-5-1.png)<!-- -->
This plot shows ?

``` r
numeric_vars <- cleaned_clinical_data %>%
  select(TUMOR_SIZE, LYMPH_NODES_EXAMINED_POSITIVE, AGE_AT_DIAGNOSIS, TMB_NONSYNONYMOUS)

pca_res <- prcomp(numeric_vars, scale. = TRUE)

summary(pca_res)
```

    ## Importance of components:
    ##                           PC1    PC2    PC3    PC4
    ## Standard deviation     1.1723 1.0570 0.9312 0.8008
    ## Proportion of Variance 0.3436 0.2793 0.2168 0.1603
    ## Cumulative Proportion  0.3436 0.6229 0.8397 1.0000

``` r
pca_res$rotation
```

    ##                                     PC1        PC2         PC3        PC4
    ## TUMOR_SIZE                    0.6840534 -0.1371830 -0.17331378  0.6951360
    ## LYMPH_NODES_EXAMINED_POSITIVE 0.5957052 -0.4531849  0.06165273 -0.6602709
    ## AGE_AT_DIAGNOSIS              0.3261019  0.5619638  0.75988959 -0.0205426
    ## TMB_NONSYNONYMOUS             0.2662027  0.6782337 -0.62348142 -0.2835598

``` r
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
  labs(title = "PCA of Clinical Predictors Colored by Recurrence Status",
       x = "Principal Component 1 (PC1)",
       y = "Principal Component 2 (PC2)")
```

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-6-1.png)<!-- -->

``` r
ggplot(pca_df, aes(x = PC1, y = PC2, color = Survival)) +
  geom_point(alpha = 0.7, size = 2) +
  scale_color_manual(values = c("seagreen3", "coral2")) +
  labs(title = "PCA of Clinical Predictors Colored by Survival Status",
       x = "Principal Component 1 (PC1)",
       y = "Principal Component 2 (PC2)")
```

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-6-2.png)<!-- -->
This PCA shows us,

``` r
barplot(table(cleaned_df$ER_STATUS, cleaned_df$RFS_BOOL),beside = TRUE,main = "ER Status by Recurrence",xlab = "ER Status",ylab = "# of Patients",col = c("turquoise", "salmon"),legend.text = c("No Recurrence", "Recurrence"))
```

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-7-1.png)<!-- -->
The bar plot compares the Estrogen Receptor (EG) status (0, 1) with
overall cancer recurrence within the patients. The bar plot shows that a
negative ER status has a higher number of recurring patient counts
compared to an positive, though both status’ do have patients in
general. This barplot rather shows the pattern when it comes to ER
status, with a negative ER status having more patients showing a
correlation between the result of the ER status and breast cancer
recurrence.

``` r
barplot(table(factor(cleaned_df$RFS_BOOL, levels = c (0,1))), main = "Distribution of Recurrence", xlab = "Recurrence Status", ylab = "# of Patients", names.arg = c("No Recurrence", "Recurrence"), col = "cadetblue1")
```

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-8-1.png)<!-- -->
The bar plot shows the distribution of non-recurrence vs. recurrence.
While non-recurrence patients do have a higher count than recurrence
patients, both counts are relatively high and close to one another.

``` r
hist(cleaned_df$TUMOR_SIZE[cleaned_df$RFS_BOOL == 1], main = "Tumor Sizes of Patients with Reoccuring Cancer", xlab = "Tumor Size (mm)", ylab = "# of Patients", col = "cornflowerblue", breaks = 15)
```

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-9-1.png)<!-- -->

``` r
boxplot(TUMOR_SIZE ~ OS_BOOL, 
        data = cleaned_df,
        main = "Overall Survival vs. Tumor Size",
        xlab = "Overall Survival",
        ylab = "Tumor Size (mm)")
legend("topleft", c("0 = Living", "1 = Deceased"), cex = 0.8)
```

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-10-1.png)<!-- -->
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

![](21_DataVisualization_files/figure-gfm/unnamed-chunk-11-1.png)<!-- -->
From the boxplot, the median age for the deceased group is around 70
years while the median age for the living group is a little below 60
years. The IQR for the deceased group is at a higher position in the
graph compared to the IQR for the living group.
