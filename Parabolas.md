# Steps to Generate Parabolas in Channel

## Inputs

1. Thalweg - points should be evenly spaced along the deepest part of the channel. Each point should have an attribute of depth below the water surface.
2. Banks - the banks need to be represented as points. This can be done by turning the vertices of the bank lines into points or by sampling points along a regular interval along the line

## Check R paths

**IMPORTANT** - change the paths in ```config.py``` to match where R is installed on your system.

## Install R packages
Run the ```install_packages.R``` script to load plyr, dplyr, foreign & lazyeval R packages for the user's personal library. 

## Generate Parabolas
Open the Parabolas tool in the Historical DEM python toolbox. Parabolas will be generated at a regular interval between the inputs. 

![make parabolas](img/generate_parabolas.png "Parabola Example")
