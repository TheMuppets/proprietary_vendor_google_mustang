#!/vendor/bin/sh

# Enable the water intrusion detection fuse as needed

# get the path to the driver (sensor not available on all products)
# detector integrated in if-pmic
ipath=$(echo /sys/class/eldi/?-09/device)
# discrete detector
dpath="/sys/class/eldi/i2c-h2omg/device"
# legacy path
lpath=$(echo /sys/bus/i2c/drivers/h2omg/??-007?)

path=""
for test_path in $ipath $dpath $lpath
do
    tp=$(echo $test_path)
    if [ -e "$tp" ]; then
	path="$tp"
	break
    fi
done

if [ -z "$path" ]; then
    return 0
fi

# enable the fuse if appropriate
bootmode=$(getprop ro.bootmode)
if [ "$bootmode" == "factory" ]; then
    echo 0 > $path/fuse/enable
    return $?
else
    echo 1 > $path/fuse/enable
    return $?
fi
