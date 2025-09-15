```

Tinkers: DSOR Group
         malaclemys  -> jquintas@gmail.com

Descripton: Network interfaces of medusa_stack and DSOR vehicles
Date: 20200226

@~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~@
@         ?                                               @
@          __                                             @
@      ____||_                  ___                       @
@     (_______)            ,,  // \\                      @  
@      ____||_            (_,\/ \_/ \                     @
@     (_______)             \ \_/_\_/>                    @
@                            /_/  /_/         ______      @
@                                            |START |     @
@                                            |______|     @
@                                            |            @
@____________________________________________|____________@
```

# Configure Network interfaces in vehicle

This is done by running the following commands at the terminal:

```
name=$HOSTNAME
sudo rm -f /etc/network/interfaces
sudo ln -s "${CATKIN_ROOT}/catkin_ws/src/medusa_vx medusa_scripts/system_configurations/newtork_interfaces/${name}_interfaces" /etc/network/interfaces
```

 The previous commands are present *@${CATKIN_ROOT}/catkin_ws/src/medusa_vx/medusa_scripts/tinker_tools/installation_scripts/config_medusa_os.sh*. You should run this while configuring a new machine for a vehicle.

# Network interfaces for vehicles pcs

| File | Vehicle |  Static IP |
|:----------:|:----------|:----:|
| **delfim_interfacez** |  Delfim Catamaran  | 192.168.1.30 |
| **mblack_interfaces** | Medusa black| 192.168.1.32
| **mds_lower_interfaces**| Medusa Deep Sea lower pc | 192.168.1.10
| **mds_upper_interfaces**| Medusa Deep Sea upper pc | 192.168.1.20
| **mred_interfaces**| Medusa red  | 192.168.1.31 |
| **myellow_interfaces**| Medusa yellow  | 192.168.1.33 |

This configurations are for **PC104** and **epic board**. In the future if we change pcs, probably we won't have two eth ports, so we will have to configure just one port.

# Network interfaces for own pcs and lab pcs

In network connections add the following Ethernet connections:

## Medusa config network remote machine

![Image of c++ package structure](network_figures/medusa_network.png)

## EVO modems config network remote machine

![Image of c++ package structure](network_figures/evo_network.png)

## Medusa bullets config network remote machine

![Image of c++ package structure](network_figures/bullet_network2.png)

## gps base station config network remote machine

![Image of c++ package structure](network_figures/gps_base_network.png)


# Internet Access on Medusa Host Machines

```
roscd medusa_scripts/tinker_tools/internet_scripts && bash medusa_enable_internet.sh
```