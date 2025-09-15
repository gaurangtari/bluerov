#! /bin/bash

# Script to run all ROS aplications
source /home/medusa/.bashrc
source /home/medusa/catkin_ws_real/devel/setup.bash
export ROS_BAG_FOLDER=/home/medusa
export ROS_IP=$HOSTNAME
name=$HOSTNAME



#echo "Giving Leak Permissions"
#sudo chown 0.0 ${ROS_WORKSPACE}/devel/lib/parallel_port/parallel_port
#sudo chmod ug+s ${ROS_WORKSPACE}/devel/lib/parallel_port/parallel_port

echo "Sync clock with network time protocol "
#sudo ntpdate -bu ntpServer

echo "Run medusa stack"
roslaunch medusa_bringup start_vehicle.launch name:=$name