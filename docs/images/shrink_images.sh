mogrify -resize 800x800\> -strip junkbox_arcade/*.jpg
jpegoptim --max=85 walkie_talkie/*.jpg
mogrify -resize 800x800\> -strip junkbox_arcade/*.png
optipng -o7 junkbox_arcade/*.png

