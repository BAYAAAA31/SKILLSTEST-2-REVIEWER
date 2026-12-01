% module 7: plotting in matlab

%{
===========================================================================
ECE 2112: PLOTTING IN MATLAB - COMMANDS & SYNTAX REFERENCE
===========================================================================

1. BASIC 2D PLOT SYNTAX
---------------------------------------------------------------------------
plot(x, y, '<line specifiers>', '<property name>', <property value>)

2. LINE SPECIFIERS (Combine style, color, and marker inside single quotes)
---------------------------------------------------------------------------
Line Style        | Specifier || Line Color     | Specifier || Marker Type       | Specifier
------------------|-----------||----------------|-----------|-------------------|----------
Solid (default)   | -         || Red            | r         || Plus sign         | +
Dashed            | --        || Green          | g         || Circle            | o
Dotted            | :         || Blue (default) | b         || Asterisk          | *
Dash-dot          | -.        || Cyan           | c         || Point             | .
                  |           || Magenta        | m         || Square            | s
                  |           || Yellow         | y         || Diamond           | d
                  |           || Black          | k         || Five-pointed star | p
                  |           || White          | w         || Six-pointed star  | h
                  |           ||                |           || Triangle          | >

3. PLOT PROPERTY NAME & VALUE PAIRS
---------------------------------------------------------------------------
Property Name     | Description                                       | Property Value
------------------|---------------------------------------------------|--------------------------------------------------------
linewidth         | Specifies the width of the line                   | A number in units of points (0.5 by default)
markersize        | Specifies the size of the marker                  | A number in units of points
markeredgecolor   | Specifies the color of the marker or edge line    | Color specifiers from the table above, typed as a string
markerfacecolor   | Specifies the color of the filling for markers    | Color specifiers from the table above, typed as a string

4. FIGURE ANNOTATION, FORMATTING & LAYOUT COMMANDS
---------------------------------------------------------------------------
figure                     | Opens a new figure window
xlabel('text')             | Adds text label on the horizontal (x) axis
ylabel('text')             | Adds text label on the vertical (y) axis
title('text')              | Adds text title on top of the current graph
legend('text1', 'text2')   | Puts a legend box on the current graph
grid                       | Toggles grid lines on/off for the current plot
subplot(m, n, p)           | Creates an m-by-n grid of plots and selects position p (also subplot 'mnp')

5. SPECIALIZED 2D & EASY-TO-USE PLOTTING COMMANDS
---------------------------------------------------------------------------
stem(x, y)                 | Plots a discrete sequence
semilogx(x, y)             | Plots y vs. x with a logarithmic scale for the x-axis (Note: slide swaps x/y text, MATLAB uses x-axis)
semilogy(x, y)             | Plots y vs. x with a logarithmic scale for the y-axis
loglog(x, y)               | Plots y vs. x with logarithmic scales for both axes
ezplot(f, [a, b])          | Easy-to-use function plotter for f(x) over a <= x <= b
ezcontour(f)               | Easy-to-use contour plotting function
polar(theta, r)            | Plots r = f(theta) in polar coordinates
ezpolar(f, [a, b])         | Easy-to-use polar coordinate plotter over a <= theta <= b
bar(x, y)                  | Vertical bar graph
barh(x, y)                 | Horizontal bar graph
pie(x)                     | 2-dimensional pie chart
pie3(x)                    | 3-dimensional pie chart
hist(y)                    | Histogram of a sequence y

6. THREE-DIMENSIONAL (3D) PLOTTING WORKFLOW & COMMANDS
---------------------------------------------------------------------------
% Step 1: Create a 2D grid in the xy-plane
[X, Y] = meshgrid(x, y)

% Step 2: Evaluate z = f(x, y) at each point of the grid
Z = f(X, Y)

% Step 3: Display the 3D surface, mesh, or parametric curve
mesh(X, Y, Z)              | Wireframe 3D mesh surface plot
surf(X, Y, Z)              | Shaded 3D surface plot
plot3(x, y, z)             | 3D line/parametric curve plot (used in Recitation 3)
ezmesh(f)                  | Easy-to-use 3D mesh plotter
ezsurf(f)                  | Easy-to-use 3D surface plotter

% Other Mesh and Surface Variants:
meshz                      | Mesh plot with a curtain/reference plane underneath
meshc                      | Combination mesh and contour plot
surfc                      | Combination surface and contour plot
surfl                      | Surface plot with lighting
waterfall                  | Waterfall plot (mesh lines in one direction only)
contour3                   | 3-dimensional contour plot

7. ANIMATION
---------------------------------------------------------------------------
pause(n)                   | Pauses execution for n seconds between frames to animate plots
%}

