# How to ...
## Add the toolbox
 1. Download HDEM Toolbox

 Clone the HDEM github repo [ucd-cws/hdem.git](https://github.com/ucd-cws/hdem.git) using git or just download the latest version [zipped toolbox](https://github.com/ucd-cws/hdem/archive/master.zip).

 2. Add HDEM toolbox to ArcMap session
     1. Open the toolbox pane in the ArcMap session.
     2. Right click in the pane to bring up menu.
     3. Select add toolbox.
     4. Navigate to location where HDEM toolbox was saved/installed.

     ![Add Toolbox gif](img/add_toolbox.gif "Add HDEM toolbox")

## Fix License Extension Issues
1. Make sure that you have checked out the appropriate licenses for the required extension (likely '3D Analyst').

2. Customize -> Extensions -> 3D Analyst


![Check extensions gif](img/extension3d.gif "Checkout Extensions")


## Create Layer Group and Add in TIN Inputs

1. Create new layer group in the Table of Contents
2. Rename layer group. Important not to include any spaces!
3. Add points and line features that represent the various inputs into the TIN.

![layer group](img/tin_inputs_group.gif "Create Layer Group for TIN inputs")

## Create a "Conversion Surface" from CSV File
1. Add csv file to ArcMap table of contents. Note: it is important not to have any spaces or illegal characters in the header of the csv file.
2. Right click on the csv file in the table of contents.
3. Select Display XY data
 * X field = Easting
 * Y field = Northing
 * Z field = <None>
 * CRS = NAD_1983_UTM_Zone_10N
4. Event layer is added to map.
5. Use the Natural Neighbor tool (spatial analyst) to convert the event layer into a raster surface by interpolating the values field.
 * Z value field = MHW or MLLW
 * Output raster = a spot to save the output
 * Output cell size = 100 meters

![conversion surface](img/conversion_surface.gif "Create a conversion surface from csv file")

## Add Values From A Conversion Field To Features

1. Make sure that you have a conversion surface created (needs both MHW and MLLW).
2. Open the HDEM toolbox.
3. Select Tidal Datum conversion
4. Add features that you want to add values from the conversion surface. The tool will figure out what surface to use by looking for an attribute named either MLLW_m or MHW_m. This can be ran in batch for multiple features at the same time.
5. Add the path to the MLLW surface raster and the MHW surface raster.
6. Check output. The tool should get the value of the appropriate surface at the location (WS), add it to the attribute table and calculate NAVD88 off the reference height of the feature. The source of the tidal datum is also added to the attribute table.

![add tidal datum](img/addTidalDatum.gif "Add tidal datum from surface")

## Remove Tidal Datum From Features
1. Open HDEM toolbox
2. Select the Delete Conversion fields tool
3. Add the features that you want to remove the fields that get automatically added by the Tidal Datum conversion tool.
3. Select the fields to delete (likely want to Select All).

![remove tidal datum](img/rmTidalDatum.gif "Remove tidal datum attributes from feature")

## Create TIN from Layer Group
1. Zoom in to the area where you want to create a TIN. To create a TIN for the full extent make sure to zoom out to the full extent of the inputs.
2. Open HDEM toolbox
3. Select the TIN Display tool
4. Select the layer group that contains all the tin inputs. Note: there can't be a space in the layer group name. All point features will be mass points and all lines will be hard lines when creating the TIN surface.
5. Select the elevation field (z) to use for the TIN. For production runs, this should be NAVD88_m. All features in the layer group must have this field name in the attribute table.
6. Set the output name and location for the TIN.
7. Optional: use a boundary polygon as a hard clip for the edges.

![tin display](img/tindisplay.gif "Create TIN")

## Export TIN to ASCII
1. Select TIN to export (should be full extent TIN)
2. Select a folder for the output location (should be empty)
3. Tool will take some time to run since it converts the TIN to a raster, splits the raster into 25 chucks and then converts the raster chunks into ASCII format.

## Create Parabolas from Thalweg and Banks
1. Need thalweg points with depths (MLLW_m) at evenly spaced intervals and channel bank lines represented as vertices or evenly spaced sampled points.
2. Change config.py to point to the paths for the rscript.exe and R library.
3. Make sure the following R packages are install in the R library: plyr, dplyr, and foreign.
4. Open the Parabolas tool
5. Fill in the tool input boxes with the thalweg info and the bank points.
6. Script will open up a command prompt to run the R scripts.
7. If the parabolas are not connecting across the very large channels, you should change the search number in the script gen_parabolas.py - def NearTable().

![make parabolas](img/makeParabolas.gif "Make Parabolas")
