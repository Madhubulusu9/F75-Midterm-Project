
# F75 Midterm Project Makefile

# Default target
all: report

# Restore project packages
install:
	Rscript -e "renv::restore(prompt = FALSE)"

# Render the final HTML report
report:
	Rscript -e "rmarkdown::render('report/final_report.Rmd')"

# Remove generated report files
clean:
	rm -f report/final_report.html

.PHONY: all install report clean
