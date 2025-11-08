# i3glock

## Installation
### install the dependencies:
```sh
sudo pacman -S imagemagick xorg-xdpyinfo otf-hermit-nerd
paru -S i3lock-color
```
### make the installer executable and run it as root
```sh
chmod +x ./installer.sh
sudo ./installer.sh
```
* make sure "/usr/local/bin/" is in your PATH

##Configuration
the config file is located at :
`~/.config/i3glock/config`

frankly its pretty self-explanatory   ...
`wallpaper      /usr/local/share/i3glock/wallp.jpg		#path_to_the_wallpaper`
`dim     0.7	#dims the wallpaper (0.00 - 1.00)`
`blur    5		#blurs the wallpaper (sigma)`
`base_color      eceff4		#main color`
`verify_color    a3be8c		#color while the password is being verified.`
`wrong_color     bf616a		# color for during incorrect  password flashes.`

##Integration
if you want to integrate it with your desktop environment :
```sh
xss-lock -l -s ${XDG_SESSION_ID} -- i3glock
```
add this line to somewhere that runs on srart of the session .
### awesomewm 

`rc.lua`
```lua
      awful.spawn('xss-lock -l -s ${XDG_SESSION_ID} -- "i3glock"')
```

####keybind:

```lua
awful.key(
	{modkey},
	'l',
	function()
		awful.spawn("i3glock")
	end,
	{description = 'Lock the screen', group = 'awesome'}
),
```

