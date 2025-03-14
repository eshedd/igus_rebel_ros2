# Igus Rebel Arm moveit2

*Status: This package is tested on ROS2 humble.*

## Create a ROS2 workspace

*You can ignore this step if having already a workspace*

```
mkdir -p ros2_ws/src
```

Clone or unzip this package into src folder

## Update all dependencies beforehand

In workspace directory, run rosdep and build the workspace:

```
rosdep update
rosdep install --from-paths . --ignore-src -r -y
colcon build
```

## Launch gazebo simulation

```
ros2 launch igus_rebel_moveit_config igus_rebel_simulated.launch.py
```

## Launch real robot

Launch ROS2 hardware interface to connect with hardware:
```
ros2 launch igus_rebel rebel.launch.py
```

Launch moveit2:
```
ros2 launch igus_rebel_moveit_config igus_rebel_motion_planner.launch.py
```

By default, rviz would not automatically run, if you want to use rviz gui, add use_gui option:
```
ros2 launch igus_rebel_moveit_config igus_rebel_motion_planner.launch.py use_gui:=true
```

## Set digital outputs

The ReBeL's digital outputs can be set with a call to the service `/set_digital_output`. 

The service input is a `DigitalOutput` message, which is defined as
```
int8 output
bool is_on
```
- `output` is the index of the output whose state should be set.
- `is_on` is the state to which the output should be set. `True` means on, `False` means off.

The service output is defined as
```
bool success
string message
```
`success` is always True, `message` is always empty.
