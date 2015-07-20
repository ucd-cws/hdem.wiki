#Tools

## Python Toolbox
All of the tool in the project are bundled in an ArcGIS python toolbox called HDEM.pyt. The toolbox includes tools that convert the features from tidal to fixed datums, builds TINs from features in a group with a common elevation field and packages up the TIN to an ASCII raster format to be used in the modeling software. 

## DeleteConversionFields 
Removes fields that are in the input features that are in the reserved list. The field that are in the reserved list are added each time by the TidalDatumConversion tool and can't be overwritten.
    
Reserved names:
- Tidal_Range_m
- NAVD88_m
- WS_MLLW_m
- Tidal_Datum_Source
    
##TidalDatumConversion
Converts features with elevations from tidal datums to a fixed reference datum.  The tool operates by adding several fields to the attribute table to calculate elevation in NAVD88 from the feature base height. Each input for the historical delta has elevations that reference one of two tidal datums. Bathymetry features have heights that reference the mean lower low water while marsh topography is referenced to mean higher water. Each feature class to be converted must have either 'MLLW_m' or 'MHW_m' fields for all the features in the feature class. The tool will determine what conversion raster to use based on the field type present in the attribute table. 
    
The tool requires modeled MLLW and MHW values for the water surface to use as the reference points. Negative values represent depth below the tidal surface. All elevation values should be in meters including the TidalSurface rasters. 
    
```
TidalSurface + Feature_Elevation = NAVD88
```
    
The tool will add the appropriate values to the attribute table including the final elevation in NAVD88_m. Tool will generate warnings if fields will be overwritten, if this happens use the DeleteConversionFields tool to remove the reserved field names that are causing the conflict. 

##TIN2ASCII
The TIN2ASCII tool strings together a couple of steps to make exporting the TIN streamlined. The first step is that the tool converts a TIN to a 2 meter resolution GeoTiff raster. Then, the tool splits the raster into 25 equal raster tiles and converts the geotiffs into ASCIIs. Optional: the tool can zip/compress the outputs. 
    
## TIN_Display
Creates a TIN using the extent of the current view as the bounding box for all features in a group. Feature parts that are outside the bounding box will not be included in the output. The tool was developed in order to quickly generate TINs for small sections to view and fix problems since generating the full TIN can take several minutes. The tool is limited in order to make it quick to create TINs. One of the limitations is that all of the inputs must be in the same group and have the a common attribute with elevation. Optional: a boundary polygon that is used as a hard clip.
        
The tool uses the following assumptions when creating the TIN:
 - Delaunay triangulation
 - Point features are treated as mass points and imported as nodes
 - All lines features are hard lines which enforce a height value
 - Inputs are in the NAD_1983_UTM_Zone_10 projection
    
