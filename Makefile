report_${WHICH_CONFIG}.html: scripts/03_render_report.R report.Rmd output/table1_summary.rds output/figure1.png
	Rscript scripts/03_render_report.R

output/table1_summary.rds: scripts/01_make_table1.R data/raw/CDC_Wastewater_Data_for_SARS-CoV-2_GA.csv
	Rscript scripts/01_make_table1.R

output/figure1.png: scripts/02_make_graph.R data/raw/CDC_Wastewater_Data_for_SARS-CoV-2_GA.csv
	Rscript scripts/02_make_graph.R
	
.PHONY: install
install: 
	Rscript -e "renv::restore(prompt = FALSE)"