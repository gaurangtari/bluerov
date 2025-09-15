```

Tinkers: DSOR Group
         malaclemys  -> jquintas@gmail.com

Descripton: Documentation of medusa stack startup services 
            Services that automatically start with vehicle boot. 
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

## Add Services

This is done with the bash script **config_medusa_os.sh** *@medusa_scripts/tinker_tools/installation_scripts*. Only do this in vehicles, you don't want to start ROS with your personal pc.

``` bash
#Create MedusaStartup
sudo rm -f /etc/init.d/MedusaStartUp
sudo ln -s "${MEDUSA_SCRIPTS}/system_configurations/services_init_scripts/MedusaStartUp" /etc/init.d/MedusaStartUp
sudo update-rc.d MedusaStartUp defaults 99
```

## MedusaStartUP Service

### While booting
- Syncronizes hosts file
- Gives leaks permission (leak detector)
- Starts up ROS (*@medusa-scripts/tinker_tools/ros_scripts/startup_medusa_stack/medusa_ros_start*)
    - alias **medusa_start** @medusa_scripts/easy_alias/medusa_personal_alias/mred||mblack||myellow_alias.sh

### More operations
- Stop ROS (*@medusa_scripts/tinker_tools/ros_scripts/kill_medusa_stack/medusa_ros_kill*)
    - alias **medusa_stop** @medusa_scripts/easy_alias/medusa_personal_alias/mred||mblack||myellow_alias.sh

- Restart ROS (*medusa-scripts/tinker_tools/ros_scripts/kill_medusa_stack/medusa_ros_kill*)
    - alias **medusa_restart** @medusa_scripts/easy_alias/medusa_personal_alias/mred||mblack||myellow_alias.sh
