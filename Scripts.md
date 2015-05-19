###HDEM scripts

#### Python Toolbox (hdem.pyt)

See the [Tools section](Tools) for more information. 

#### parabola.py

Python script that contains the formulas and functions necessary to create parabolas. 

Calculates depth along a cross section at a specific point
```python
def half_parabola_depth(thalweg_pt, bank_pt, distance_between_pts):
	"""	Generates depths at location between two points using a parabola function to set Z's
	:param thalweg_pt: XYZ of a point on the thalweg
	:param bank_pt: XYZ of point on the bank
	:param distance_between_pts: the distance between the two input points were a new point will be created
	:return: Depth (meters) of the parabola function at the location between the two points + XY
	"""

	x1, y1, z1, x2, y2, z2 = thalweg_pt[0], thalweg_pt[1], thalweg_pt[2], bank_pt[0], bank_pt[1], bank_pt[2]

	depth_at_location = (z2 - z1) / (ThreeD_distance(thalweg_pt, bank_pt)) ** 2 * distance_between_pts ** 2 + z1

	angle_between_points = CartesianToPolar((x1, y1), (x2, y2))

	# change in x is equal to cos(a) * hypo where a is the angle between pts (rad) and hypo is distance
	plus_x = distance_between_pts * math.cos(angle_between_points)

	# change in y is equal to sin(a) * hypo where a is the angle between pts (rad) and hypo is distance
	plus_y = distance_between_pts * math.sin(angle_between_points)

	x_new = x1 + plus_x
	y_new = y1 + plus_y
	z_new = depth_at_location

	new_point = (x_new, y_new, z_new)

	return new_point

```
Calculate area under a parabola curve

```python
def parabola_area(point1, point2):
	"""
	Calculates area under a parabola curve between two points.
	:param point1:
	:param point2:
	:return: area in square meters
	"""
	z1 = point1[2]
	z2 = point2[2]

	if z1 > z2:
		bank_z = z1
		thalweg_z = z2
	else:
		bank_z = z2
		thalweg_z = z1

	print "bank: %s" %bank_z
	print "thalweg: %s" %thalweg_z

	#parabola x section area equal to 2/3 * change in height * distance
	area = float(2) / 3 * (int(bank_z) - int(thalweg_z)) * TwoD_distance(point1, point2)

	return area
=    
```

Interval for generating points between a parabola vertex and endpoint. 

```python
def point_interval(point1, point2):
	"""Interval  to create points based on the distance between the two input points"""
	distance = TwoD_distance(point1, point2)
	if distance < 50:
		increment = 5
	elif distance < 100:
		increment = 10
	elif distance < 500:
		increment = 25
	elif distance < 1000:
		increment = 50
	else:
		increment = 75
	return increment, distance
    
```

#### make_zip.py
Script used by the TIN2ASCII tool to zip up the contents of the export folder containing the ASCII tiles. 

#### gen_parabolas.py

Chains together the functions in the parabola.py and near180.R scripts to find the closest points on each bank, creates parabola for both banks and generates points along the thalweg. 

The ```def make_points() ``` function requires as inputs points that representthe thalweg as well as evenly spaced points on both banks. The first step of the tool is to generate a near table for each thalweg point for all of the features nearby on the banks. The R scrip near180.R is then takes the closest point (assumed to be close to perpendicular to the near bank) and then searches for the closest feature on the opposite bank. It's a bit clumsy and not perfect but it was used since hard perpendicular cross-sections caused issues since the thalweg location is an approximation. The near180.R script returns the necessary info for creating the parabolas - the XYZ of the thalweg, the XY of the close bank and the XY of the far bank. The banks represent the water edge and are given an elevation of zero in mean low lower water (MLLW_m) which is the tidal datum used for the bathymetry. The parabola points should be generated before they are converted to a fixed datum. The parabola points are initially saved as a txt file and then exported to the output geodatabase supplied as the out put parameter. 

The gen_parabolas.py script should only be run using the cmd line since there is no tool interface in ArcGIS. The paths to the input and output must be hard-coded in the file. 

Usage: 

```cmd
python gen_parabolas.py 
```

TODO: add to .pyt?


#### spline.py

Python script used to interpolate values along the thalweg line. Limited functionality - probably should rm from Master Branch. 


####Near180.R

R script that  finds two closest points separated by 180 degrees using a near table generated using ArcGIS create near table tool. This script should be set up to run using a python subproccess module.
