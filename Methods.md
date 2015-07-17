####2D Data
The initial inputs in the historical delta elevational model were derived from a number of sources. The primary source for most of the channels and levees came from SFEI's historical habitats project (Whipple et al. 2012).

Historical bathymetry sounding came from primary source historical navigational maps and navigational charts.

Maps
 - Gibbes
 - Debris Commission
 - Suisun charts?

The upland and marsh plain features were from the natural levee footprints, natural levee crests and the tidal ponds/lakes layers (all from SFEI's historical delta work). In addition a 25m buffer around all channels was included in order to force the marsh plan to have an elevation above the water surface (since the feature was set to the MHW elevation) even when there was not any mapped levees in the area. The actual marsh plain surface did not have any input features since we just let the TIN interpolation to take precedence. Tidal shed lines (similiar idea to a watershed) were added in certain areas to inforce drainage. The tidal shed lines were roughly digitized and given a negligible elevation (+0.05m) in order to control the drainage direction.




#### Thalweg
The historical river surveys generally only indicated the depth of the deepest part of the channel (the channel “thalweg”). Soundings were generally taken or adjusted by the surveyors to low water conditions.  Georeferenced points were snapped to a historical thalweg polyline. For smaller channels, the thalweg lines was approximated by creating a centerline halfway between the two banks.

##### Interpolation along the Thalweg
The historical soundings were snapped to the thalweg line (assumed deepest part of the channel or middle of the channel if there was not any information). Each reach was dealt with seperately for the interpolation. The thalweg lines were dissolved into major reaches (ie San Joaquin below Sherman Island). Island that had data on both sides of the reaches were dealt with independently. The dissolved thalweg lines were all checked to ensure that the start of the line was at the downstream direction. If the line was not in the downstream direction, the entire line segment direction was flipped. The distance along the line was calculated for each snapped historical soundings using the start of the line as the origin. This result, the distance along the line plus depth was then exported to R to use as the inputs for a cubic spline to interpolate the values beteen the points. The cubic spline interpolation was needed since the historical soundings had an irregular distribution and there was large gaps without any sounding data. The cubic spline interpolation method was picked because it would smooth out some of the irregularity in the historical data. The function in R calculated the cubic spline best fit for the data for each reach. This equation was then used to predict the depth values every 10m along the reach. This result was then exported back to ArcGIS as table of reach distance and depths. In ArcGIS, the reach was converted to a series of regulararly spaced points along the thalweg line spaced every 10m. The results for the cubic spline interpolation where then joined to the points using the distance field as the common join field. The end result of the cubic spline interpolation was a set of evenly spaced points with elevations that represent the interpolated thalweg values.

#### Small channels (depth from width)
The vast majority of the channels in the Delta did not have historical soundings. In order to represent the small channels in the elevation model we needed to come up with a method to assign channel depths. The smallest channels in the model were assigned max channel depths using a power function that related max channel depth with the channel width at a cross section. The regression was developed by using looking at the relationship using the actual historical soundings. Because of the distribution of data in the historical Delta, there are few soundings in the small channels. Note: the smallest channels in the Delta were assigned a width of 15m since that was the minimum threshold for the digitizing. 

####Parabolas
The interpolated thaleg values while providing a good approximation of the channel depths at a location were poor representation of the channel structure. We designed a set of methods to create a "U" shaped channel using the only bits of data that we had (the interpolated location and depth of the thalweg and the location of the channel edges) to create a more realistic cross-section. This method is an generalization since it ignores the natural variability and complexity of river channels but it was determined to be the best method due to the scarcity of data for the historical delta channels.

We assumed a parabolic channel shape to generate a channel structure on either side of the thalweg. Parabola points were generated along transects perpendicular to the channel banks at an interval which was a function of channel size (larger channels need fewer points since the cross-section is so large). Depths at each of the points was set using the following equation: depth = (bank_z - thalweg_z) / (distance_3d) ^2 * increment ^2 + thalweg_z,  where z is elevation, distance_3d is the distance between the thalweg point and the bank point, and increment is an interval along the 3D distance between points. Generating parabola points to create an approximation of the channel structure is important to minimize the artifacts created using a TIN with sparse data. Using a parabola function to create additional data points, converts the cross cross-section shape from a “V” to a slightly more realistic “U” shape. TODO: add info about the amount of error with using the parabola function which does not have the same natural form and variability.

####Topo To Raster

The ArcGIS Topo to Raster tool interpolates a hydrologically correct raster surface from points and line data. The resulting raster was then turned into points to be then merged into the final TIN output in order to create a continuous elevation surface for the entire study extent.

The Topo to Raster (Spatial Analyst) uses the digitized fathoms lines as contours and soundings as elevation data point.  

Tool info: http://resources.arcgis.com/en/help/main/10.1/index.html#//009z0000007m000000

####TIN

The interim data product turned the feature inputs (lines and points) into a TIN. A TIN is a triangulated irregular network dataset. TINs are a single resolution surface built on feature based measurements. Features should all have an elevation field to include in the bathymetric-topographic surface. For the HDEM surface, TINs are useful since the surface is editable and can be generated quickly. The historical DEM interim data product is a TIN. The TIN is built in ArcGIS primarily using the "Create TIN" tool. The TIN is built using the Delaunay triangulation method.

####TIN conversion to ASCII

TINs have limited use outside of GIS software. In order to use the elevation model in other programs, the TIN was converted to a 2 meter raster. The resolution of 2m was selected since that is the highest current resolution for parts of the present day elevation surface. In addition,  the raster cells needed to be small enough to capture the smallest channels (mininum channel width is 15m). A custom tool called TIN2ASCII was created to generate the raster and ASCII output.

The modeling software (need the name) was only able to accept ASCII files with a max size of xxx? mb. The geotiff raster was split into chunks to order to be imported into the modeling software. The full geotiff was split into 25 retangular blocks with 10m of overlap. Note: not all blocks have data since the full raster is split using the full raster bounding box.

The tool TIN2ASCII converts the TIN to a 2m GeoTiff which is then split into 25 blocks  GeoTiffs. These blocks are then converted to ASCIIs using ArcGIS's Raster to ASCII tool. By default, the name of the output files is the same as the input TIN. Each of the blocks are given a sequential numeric ID (block # 0 is the SW corner???). The tool can also zip up all of the ASCII blocks in a compressed zip file as the final step. Optional: the TIN2ASCII tool has the option to delete all intermediate products after the tool runs successfully. This option will delete the full geotiff, the geotiff blocks and the ascii blocks leaving only the final .zip and the original TIN. This was implemented since the intermediate products are quite large and unnecessary.
