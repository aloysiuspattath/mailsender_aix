#!/bin/ksh
# setup_local_sendmail.sh
# Copies system sendmail.cf and prepares it for local use on AIX

LOCAL_DIR=$(pwd)
SYS_CF="/etc/mail/sendmail.cf"
LOCAL_CF="$LOCAL_DIR/local_sendmail.cf"

echo "Copying system sendmail configuration to local directory..."
if [ -f "$SYS_CF" ]; then
    cp "$SYS_CF" "$LOCAL_CF"
    echo "Successfully created $LOCAL_CF"
    
    # Example: Uncomment the next line to automatically set a relay server (Smart Host)
    # sed -i 's/^DS.*/DSmailrelay.yourcompany.com/' "$LOCAL_CF"
    
    echo "You can now edit $LOCAL_CF to make your specific localized changes."
else
    echo "Error: System sendmail.cf not found at $SYS_CF"
    exit 1
fi
