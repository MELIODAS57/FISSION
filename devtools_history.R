# Automatically generated file by usethis
# These commands were executed during the development of FISSION.

# 1. Initial Setup
usethis::create_package(".")
usethis::use_description()
usethis::use_roxygen_md()

# 2. Dependencies and Licensing
usethis::use_package("ggplot2")  # Dependency for visualization
usethis::use_package("utils")    # Dependency for head/tail in simulation
usethis::use_mit_license("DJIMENE MAFO JOY DIVIN")

# 3. Data and R Files Creation
usethis::use_data_raw()
usethis::use_data(masses_atomiques, overwrite = TRUE, internal = TRUE) # If you created internal data
usethis::use_r("defaut_masse_calc")
usethis::use_r("simulation")
usethis::use_package_doc() # For help(FISSION)

# 4. Testing Infrastructure
usethis::use_testthat()
usethis::use_test("defaut_masse_calc")
usethis::use_test("simulation")

# 5. Extended Documentation
usethis::use_vignette("demo-fission-nucleaire")
