#!/bin/ksh
# send_mail.sh
# Sends an email using the localized sendmail.cf on AIX

# Determine the directory where this script is located
LOCAL_DIR=$(dirname "$0")
# Convert to absolute path if necessary or just use as is
LOCAL_CF="$LOCAL_DIR/local_sendmail.cf"

if [ ! -f "$LOCAL_CF" ]; then
    echo "Error: $LOCAL_CF not found."
    echo "Please run ./setup_local_sendmail.sh first to generate the local configuration."
    exit 1
fi

# Example variables for the email
RECIPIENT="recipient@example.com"
SENDER="sender@example.com"
SUBJECT="Test localized sendmail on AIX"
BODY="This email was sent using a localized sendmail configuration.\nThe server-wide settings were not affected."

echo "Sending email to $RECIPIENT using config $LOCAL_CF..."

# Use the -C flag to specify the local configuration file
(
echo "From: $SENDER"
echo "To: $RECIPIENT"
echo "Subject: $SUBJECT"
echo ""
echo -e "$BODY"
) | /usr/sbin/sendmail -C "$LOCAL_CF" "$RECIPIENT"

if [ $? -eq 0 ]; then
    echo "Email sent successfully."
else
    echo "Failed to send email."
fi
