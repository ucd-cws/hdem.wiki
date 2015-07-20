# Methods

## About
Overview of the methods used to develop the digital elevation model (DEM or HDEM) for the historical Delta. This document is mostly intended to be used as a reference. See the technical reports and papers for a better description of the methods and overall purpose.

## Time Period
The target time period for the historical delta elevation model was pre-development, which is the time before any major modification to the channel morphology or flow regimes in the Delta. Depending on the location in the Delta, the impact of hydraulic mining and other impacts started changing the bathymetry in the mid-to-late 1800s. The target year of the model was roughly 1850, even though some bathymetry data from later time periods was used in select areas.

## Study Extent
The historical delta was defined primarily by the extent used in Whipple et al. (2012). The data from that project extended from the confluence of the Sacramento - San Joaquin Rivers roughly up to the 25 foot elevation contour. In reality, this extends from the Sacramento - American River confluence in the north and the San Joaquin - Stanislaus River in the south. The downstream extent was expanded to include Suisun bay by adding bathymetry to about Carquinez Straight.

## Digitizing
The historical charts and maps were georeferenced using easily identifiable geographic locations (such as a unique shoreline features). The historical sounding were digitized as points and attributed with the depth values. Contour lines (if applicable) were digitized as polylines and attributed with depth field as well. The units on the maps, often in feet or fathoms, were converted to meters. The historical soundings generally were taken or adjusted by the surveyors to low water conditions (See section about tidal datum conversion for more info).  Since these measurements represented depths below the water surface, they were made negative as a convention since we are also including topological data on land.

## 2D Data
The initial inputs in the historical delta elevational model were derived primarily for SFEI's work on documenting the historical habitats of the Delta. The work described the historical habitats of the Delta and created a 2D representation of major features in the Delta by digitizing historical maps and reviewing primary accounts of the early Delta landscape. 

The primary source for most of the channels and levees came from the historical habitats project (Whipple et al. 2012).

Features:
 - Channels (polygon)
 - Tidal Marshes (polygons)
 - Tidal ponds/lakes (polygons)
 - Natural levees
   - levee crest (lines)
   - heights (points)
   - footprint (polygons) 
 - Channel centerline (line)

## Marsh Plain
The upland and marsh plain features were from the natural levee footprints, natural levee crests and the tidal ponds/lakes layers (all from SFEI's historical Delta work). In addition a 25m buffer around all channels was included in order to force the marsh plan to have an elevation above the water surface (since the feature was set to the MHW elevation) even when there was not any mapped levees in the area. The actual marsh plain surface did not have any input features since we just let the TIN interpolation to take precedence. Tidal shed lines (similiar idea to a watershed) were added in certain areas to enforce drainage. The tidalshed lines were roughly digitized and given a negligible elevation (+0.05m) in order to control the drainage direction.

## Using 2D data in the model
The 2D data for the channels and features in the study extent had to be modified slightly in order to be included in the build of the elevation model. The common manipulation for the polygon inputs was to turn them into lines. These lines were then split into small segments (approx 100 - 200m long) and attributed with elevations. Using the original polygon features in the model would have set the entire area to one constant elevation. Splitting the feature into many small lines allows the elevation to change in small increments especially when converting the tidal datum to a fixed datum. 

The other common issue that was dealt with the 2D data was spots where there were overlapping features that had different Z elevations. These spots caused a sharp break in the elevation model. For example, the levee polygons that touched the channel edges but the two features represented different elevations which made a sharp ridge rather than a natural slope between the values. The natural levees were clipped using a 25m buffer from the channels to ensure there were few conflicts. The leveecrests and polygons were then checked and manually fixed in problem areas by adjusting the levees.  

##Tidal ponds/lakes 
The tidal ponds and lakes polygons were converted to lines and split into small segments. This line was assumed to be the water edge (MLLW = 0). The interior of the ponds/lakes was created using a -10m buffer from the original polygons in order to create a basin in the elevational model. Due to a lack of data for bathymetry or average depths for these historical tidal ponds, the interior polygon was split into a segmented line and assigned an elevation of MLLW = -2m.  This means that the tidal ponds and lakes don't have any variation in profile and may poorly represent the storage volume of these features. 

## Bathymetry soundings
Historical bathymetry sounding came from primary source historical navigational maps and navigational charts.

Maps
- Gibbes 1850
- Debris Commission (1908-13)
- Ringgold 1850
- Ringgold 1852
- Cordell 1867 (U.S. Coast Survey)
 
 
| Source | Year | Method | Number Soundings |
| ------ | ---- | ------ | ---------------- |
| Gibbes | 1850 | Spline Thalweg | 148      |
| Debris Commision | 1913 | Spline Thalweg | 1570 |
| Ringgold | 1850 | Spline Thalweg | 95 |
| Ringgold | 1852 | Spline Thalweg | 402 |
| Cordell H00935 | 1867 | Topo to Raster | 7089 |
| Cordell Chart626 | 1867 | Topo to Raster | 4532 |


## Thalweg
The historical river surveys generally only indicated the depth of the deepest part of the channel (the channel “thalweg”). Soundings were generally taken or adjusted by the surveyors to low water conditions.  Georeferenced points were snapped to a historical thalweg polyline. For smaller channels, the thalweg lines was approximated by creating a centerline halfway between the two banks.

##Thalweg Interpolation
The historical soundings were snapped to the thalweg line (assumed to be the deepest part of the channel or middle of the channel if there was not any information). Each reach was dealt with separately for the interpolation. The thalweg lines were dissolved into major reaches (ie "San Joaquin below Sherman Island"). Islands that had data on both sides of the reaches were dealt with independently. The dissolved thalweg lines were all checked to ensure that the start of the line was at the downstream direction. If the line was not in the downstream direction, the entire line segment direction was flipped. The distance along the line was calculated for each snapped historical soundings using the start of the line as the origin. This result, the distance along the line plus depth was then exported to R to use as the inputs for a cubic spline to interpolate the values between the points. The cubic spline interpolation was needed since the historical soundings had an irregular distribution and there was large gaps without any sounding data. The cubic spline interpolation method was picked because it would smooth out some of the irregularity in the historical data. The function in R calculated the cubic spline best fit for the data for each reach. This equation was then used to predict the depth values every 10m along the reach. This result was then exported back to ArcGIS as table of reach distance and depths. In ArcGIS, the reach was converted to a series of regularly spaced points along the thalweg line spaced every 10m. The results for the cubic spline interpolation where then joined to the points using the distance field as the common join field. The end result of the cubic spline interpolation was a set of evenly spaced points with elevations that represent the interpolated thalweg values.

## Small channels
The vast majority of the channels in the Delta did not have historical soundings. In order to represent the small channels in the elevation model we needed to come up with a method to assign channel depths. The smallest channels in the model were assigned max channel depths using a power function that related max channel depth with the channel width at a cross cross-section. The regression was developed by using looking at the relationship using the actual historical soundings. Because of the distribution of data in the historical Delta, there are few soundings in the small channels. Note: the smallest channels in the Delta were assigned a width of 15m since that was the minimum threshold for the digitizing.

Width-Depth equation: 
```
y = channel depth at MLLW
x = channel width
y = 0.8516x^0.4111
r^2 = 0.34

```

##Parabolas
The interpolated thalweg values while providing a good approximation of the channel depths at a location were poor representation of the channel structure. We designed a set of methods to create a "U" shaped channel using the only bits of data that we had (the interpolated location and depth of the thalweg and the location of the channel edges) to create a more realistic cross-section. This method is a generalization since it ignores the natural variability and complexity of river channels but it was determined to be the best method due to the scarcity of data for the historical delta channels.

We assumed a parabolic channel shape to generate a channel structure on either side of the thalweg. Parabola points were generated along transects perpendicular to the channel banks at an interval which was a function of channel size (larger channels need fewer points since the cross-section is so large). Depths at each of the points was set using the following equation: 
```
Depth = (bank_z - thalweg_z) / (distance_3d) ^2 * increment ^2 + thalweg_z 

```
where z is elevation, distance_3d is the distance between the thalweg point and the bank point, and increment is an interval along the 3D distance between points.

Generating parabola points to create an approximation of the channel structure is important to minimize the artifacts created using a TIN with sparse data. Using a parabola function to create additional data points, converts the cross cross-section shape from a “V” to a slightly more realistic “U” shape. TODO: add info about the amount of error with using the parabola function which does not have the same natural form and variability.

## Tidal Datum Conversion
The soundings in the historical river surveys were generally taken or adjusted by the surveyors to low water conditions. The low water tidal elevation was primarily of importance for these early navigational maps since this value represented the minimum depths for boat passage. It was assumed using the metadata available with each historical map that the elevation associated with the soundings represented the local mean lower low water (MLLW) tidal value.

The tidal elevation was converted to a modern fixed datum using modeled estimates of the tidal surface for the entire Delta. The desired modern fixed datum for the project is NAVD_88 which is the current modern vertical datum standard for the continental North America.

Two tidal elevations were modeled: Mean lower low water (MLLW) and mean high water (MHW). These modeled gridded values were converted into a raster using a natural neighbors interpolation, to create a continuous tidal surface for the entire study extent.

The conversion for the features was quite simple:

```
TidalSurface + Feature_Elevation = NAVD88
```

The tidal datums (which reference MLLW or MHW) can be converted to NAVD88 using the TidalDatumConversion tool with appropriate modeled tidal surface values.

All bathymetry inputs referenced MLLW elevations while marshes/upland areas referenced MHW elevations. The only exception was the levee crest elevations for the natural levees. The elevations were already referenced to a fixed dataum (NAVD_27?, see metadata for more information). All inputs to the TIN are required to reference the same datum by selecting the appropriate elevation field.

##Topo To Raster

A few areas in the Delta had dense enough historical data to be used directly in interpolation. These area included the Delta mouth and the main channels in Suisun Bay. The dense data combined with contour lines allowed the use of the ArcGIS Topo to Raster tool for these area. The ArcGIS Topo to Raster tool interpolates a hydrologically correct raster surface from points and line data. The resulting raster was then turned into points to be then merged into the final TIN output in order to create a continuous elevation surface for the entire study extent.

The Topo to Raster (Spatial Analyst) uses the digitized fathoms lines as contours and soundings as elevation data point.  

##TIN

The interim data product turned the feature inputs (lines and points) into a TIN. A TIN is a triangulated irregular network dataset. TINs are a single resolution surface built on feature based measurements. Features should all have an elevation field to include in the bathymetric-topographic surface. For the HDEM surface, TINs are useful since the surface is editable and can be generated quickly. The historical DEM interim data product is a TIN. The TIN is built in ArcGIS primarily using the "Create TIN" tool. The TIN is built using the Delaunay triangulation method.

## TIN editing
The flexibility of the TIN allows the elevation surface to rapidly be edited. Using the results for the hydrodynamic model to identify problem areas, the features that made up the TIN were altered or removed. The common problem areas included junctions or confluences, where the features had to be adjusted manually to fix artifacts from the TIN.

## Conveyance
Attempted to fix conveyance by keeping the relative cross-sectional area constant (interpolation along the thalweg using cross-sectional area instead of absolute depth). This method was used to attempt to counter act the issue caused by setting the depths from the channel widths for medium-sized channels. Width depth regression sets depths without factoring in the neighboring conveyance. For example, in the natural world a river would have to be deeper (and with faster flows) at constrictions. The width-depth regression makes the depths shallower than the areas upstream and downstream of the constriction. The pinch points were preventing tidal flows from propagating naturally in certain areas of the model. Attempts were made to fix these area pragmatically but ultimately most of the areas were fixed by hand. 

##TIN conversion to ASCII

TINs have limited use outside of GIS software. In order to use the elevation model in other programs, the TIN was converted to a 2 meter raster. The resolution of 2m was selected since that is the highest current resolution for parts of the present day elevation surface. In addition,  the raster cells needed to be small enough to capture the smallest channels (mininum channel width is 15m). A custom tool called TIN2ASCII was created to generate the raster and ASCII output.

The modeling software was only able to process ASCII files with a max size limit. To deal with this, the geotiff raster was split into chunks to order to be imported into the modeling software. The full geotiff was split into 25 rectangular blocks with 10m of overlap. Note: not all blocks have data since the full raster is split using the full raster bounding box.

The tool TIN2ASCII converts the TIN to a 2m GeoTiff which is then split into 25 blocks GeoTiffs. These blocks are then converted to ASCIIs using ArcGIS's Raster to ASCII tool. By default, the name of the output files is the same as the input TIN. Each of the blocks are given a sequential numeric ID (block # 0 is the SW corner). The tool can also zip up all of the ASCII blocks in a compressed zip file as the final step. Optional: the TIN2ASCII tool has the option to delete all intermediate products after the tool runs successfully. This option will delete the full geotiff, the geotiff blocks and the ASCII blocks leaving only the final .zip and the original TIN. This was implemented since the intermediate products are quite large and unnecessary.
