# Bluerov2 Drivers

A repository dedicated to all driver related software for the Bluerov2 vehicle.

## **Content**

### *bluerov_interface Package*

ROS node that serves as interface to pixhawk via UDP (mavlink) and connection to thrusters, gimbal and lights through PWM commands. The pixhawk parser provides IMU, GPS, Altimeter and Depth data.

### *a50_dvl Package*

Driver written in Python for the A50 DVL. Contains interface via Ethernet to then publish to the ROS middleware.

### *vn100 Package*

Legacy driver from the [medusa_drivers](https://github.com/dsor-isr/medusa_drivers) repo. It communicates via Serial port to the AHRS sensor.

## **TODO**:

Redo all the interface code of the *bluerov_interface* and *a50_dvl* packages in C++ for more speed and robustness (20/07/2022).
