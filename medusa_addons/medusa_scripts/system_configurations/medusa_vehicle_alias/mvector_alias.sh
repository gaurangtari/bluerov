#mvector personal alias

##############################################################
# @.@ startup script - service
##############################################################
alias medusa_start='sudo systemctl start medusaStartup.service'
alias medusa_stop='sudo systemctl stop medusaStartup.service'
alias medusa_restart='sudo systemctl stop medusaStartup.service && sudo systemctl start medusaStartup.service'

##############################################################
# @.@ bullet configuration
##############################################################
alias medusa_bullet_internal='/usr/bin/parallel_port internal ssdoff'
alias medusa_bullet_external='/usr/bin/parallel_port external ssdoff'


##############################################################
# @.@ DVL enable/disable
##############################################################
alias medusa_dvl_enable='rostopic pub /mvector0/drivers/dvl/enable std_msgs/Bool "data: true" -1'
alias medusa_dvl_disable='rostopic pub /mvector0/drivers/dvl/enable std_msgs/Bool "data: false" -1'

###############################################################
# @.@ View raw battery info
###############################################################
alias medusa_bat_raw='rostopic echo /mvector0/drivers/bat_monit/raw/sentence'

######################
# @.@ ntpdate sync   #
######################

# medusa ntpdate with console pc
alias medusa_ntpdate='sudo ntpdate -bu ntpServer'

# ntpdate with the world
alias world_ntpdate='sudo service ntp stop && sudo ntpdate -s time.nist.gov && sudo service ntp start'

# Used before
bind 'set match-hidden-files off'
export LC_ALL=C
