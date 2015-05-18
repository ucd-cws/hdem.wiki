####2D Data
The inital inputs in the historical delta elevational model were derived from a number of sources. The primary source for most of the channels and leeves came from SFEI's historical habitats project (Whipple et al. 2012). 

Historical bathymetry sounding came from primary source historical navigational maps and navigational charts. 

Maps
 - Gibbes 
 - Debris Commission
 - 
 - Suisun charts?


####Parabolas



####TIN


####TIN conversion to ASCII

TINs have limited use outside of GIS software. In order to use the elevation model in other programs, the TIN was converted to a 2 meter raster. The resolution of 2m was selected since that is the highest current resolution for parts of the present day elevation surface. In addition,  the raster cells needed to be small enough to capture the smallest channels (mininum channel width is 15m). A custom tool called TIN2ASCII was created to generate the raster and ASCII output. 

The modeling software (need the name) was only able to accept ASCII files with a max size of xxx? mb. The geotiff raster was split into chunks to order to be imported into the software using ```arcpy.SplitRaster_management()```. The full geotiff was split into 25 retangular blocks with 10m of overlap. Note: not all blocks have data since the full raster is split using the full raster bounding box. 

The tool TIN2ASCII converts the TIN to a 2m GeoTiff which is then split into 25 blocks  GeoTiffs. These blocks are then converted to ASCIIs using ```arcpy.RasterToASCII_conversion()```. By default, the name of the output files is the same as the input TIN. Each of the blocks are given a sequential numberic ID (block # 0 is the SW corner???). The tool can also zip up all of the ASCII blocks in a commpressed zip file as the final step. Optional: the TIN2ASCII tool has the option to delete all intermediate products after the tool runs sucessfully. This option will delete the full geotiff, the geotiff blocks and the ascii blocks leaving only the final .zip and the original TIN. This was implemented since the intermediate products are quite large and unnessary. 
