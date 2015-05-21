##Version History

####Information about the numbering scheme

The version number scheme was a method to use release numbers to track the changes between different stages of the project. Systematic versioning of the data, tools, and products started in early spring of 2013 in order to keep track of the iterative steps of the DEM. The format of the versions is as follows: HDEM_v#r#_mmddyr where v is the version number and r is the revision number. In certain cases a letter was appended to the end of the version in order to differentiatebetween exports (ie: same geometry but using different tidal conversion surfaces). Versions numbers were changed when there was a significant alternation in methods or data. The delivery date was appended to the version folder name once the work on the version was finished. 

####File location

All versions of the historical delta project can be found at X:\delta_dem on the CWS servers. Note: the tools and scripts are under GIT version control but the data and projects are not since the files are too large :(. 


####Versions
- <b>v0</b> - Intial data files from Mui Lay. Includes work up to meeting at RMA on 11/11/13. No elevation surface produced.  
- <b>v1</b> - First DEM sent to RMA. Used IDL script to generate parabolas that were built using the 100m cross sections. Tidal range surface produced by SFEI. 
- <b>v2</b> - Assigned depths for major reaches using a spline interpolation along the thalweg line to get depths between known historical sounds. MSL surface produced by CWS using modeled values. Used SFEI tbx method to go from MLLW to fixed using tidal range and MSL. 
- <b>v3</b> - Updated conversion surfaces for Tidal Range from SFEI. Included levees crests. Topo to Raster tool used for delta mouth. 
- <b>v3r1</b> - Extended delta mouth, cleaned up junctions, manual fixed convence at islands in channel, modern elevations for edge, updated tidal range, tidal shed lines added for marsh plain. - <b>v3r1</b> - Extended delta mouth, cleaned up junctions, manual fixed convence at islands in channel, modern elevations for edge, updated tidal range, tidal shed lines added for marsh plain. 
- <b>v3r2</b> - updates to the conversion surfaces and the natural levees geometry, "foot" of the levee was assigned an elevation at MHW, massive clean up for the levee crests and polygons in order to get them to fit into the existing TIN. Small unattached channels that conflicted with the levee polygons were excluded and levees lines had to be simplified or modified in several areas.
- <b>v3r3</b> - (a) set marsh height (b) variable marsh height for calibration. 
- <b>v4r1</b> -  edited levee and marsh plain artifacts
- <b>v4r2</b> - adjusted channel edges along major channel to help with draining, data transitions in lower sac and cache slough, height of tidal sheds, pinch points, added lakes and ponds. 
- <b>v4r3</b> - data transition interpolation using spline on lower sacramento
- <b>v4r4</b> - added mid-sized channels spline depths and genereated parabolas. Parabola script converted to python. 
- <b>v5r1</b> - Included Suisun Bay as topo to raster and a test reach where conveyance (cross section area is keep constant). 
- <b>v5r2</b> - Added artifical hard lines to topo to raster to make interpolation better for Suisun
- <b>v5r3</b> - Additional edits for Suisun and reverted changes on the San Joaquin. 
- <b>v5r4</b> - More changes for Suisun.
- <b>v5r5</b> - changes for the main flow paths in Suisun. A deep line was added to force constant deep values at the thalweg to make the bathymetry smoother
- <b>v5r6</b> - Suisun raster interpolation edits removed some of the soundings that were near the thalweg that were causing abnormalities in the surface. 
- <b>v6r1</b> - Fixed Suisun allows tidal range up to the delta
- <b>v6r2</b> - (a) mostly modifications of small issues identified in v6r1. (b) same geometry as A but with a +0.2m MHW bump. Note: no tidal ponds or lakes
- <b>v6r3</b> - More tidal surfaces tested. Also, teduced constriction near Emmaton (Issue #39) and added tidal ponds and lakes back to TIN inputs
- <b>v6r4</b> - <b>Production Run!!</b>
- <b>v6r5</b> - Adjusted height of the marsh surface 