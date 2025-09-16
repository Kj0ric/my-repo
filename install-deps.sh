#!/bin/bash

# Install required TeX Live packages
sudo tlmgr install beamer beamerposter textpos graphics booktabs pgf pgfplots tcolorbox lipsum biblatex euler amsmath
if [ $? -ne 0 ]; then
  echo "An error occurred"
  exit 1
fi

# Install biber for biblatex backend
sudo tlmgr install biber
if [ $? -ne 0 ]; then
  echo "An error occurred"
  exit 1
fi

echo "Dependencies are installed without any problems"