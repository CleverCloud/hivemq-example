#!/bin/bash

DIR_NAME=$PWD

CREDS_TEMPLATE_FILE=$DIR_NAME/scripts/credentials-template.xml
CONF_TEMPLATE_FILE=$DIR_NAME/scripts/config-template.xml

DEST_CREDS=$DIR_NAME/extensions/hivemq-file-rbac-extension/conf/credentials.xml
DEST_CONF=$DIR_NAME/extensions/hivemq-file-rbac-extension/conf/config.xml

cp $CREDS_TEMPLATE_FILE $DEST_CREDS
cp $CONF_TEMPLATE_FILE $DEST_CONF

ESCAPED_USERNAME=$(echo $CC_HIVEMQ_ADMIN_USERNAME | sed -e 's/[&]/\&amp;/g' -e 's/[<]/\&lt;/g' -e 's/[>]/\&gt;/g' -e 's/["]/\&quot;/g' -e "s/[']/\&apos;/g" -e 's/[^a-zA-Z0-9]/\\&/g')
ESCAPED_PASSWORD=$(echo $CC_HIVEMQ_ADMIN_PASSWORD | sed -e 's/[&]/\&amp;/g' -e 's/[<]/\&lt;/g' -e 's/[>]/\&gt;/g' -e 's/["]/\&quot;/g' -e "s/[']/\&apos;/g" -e 's/[^a-zA-Z0-9]/\\&/g')


sed -i "s/{{CC_HIVEMQ_ADMIN_USERNAME}}/$ESCAPED_USERNAME/g" $DEST_CREDS
sed -i "s/{{CC_HIVEMQ_ADMIN_PASSWORD}}/$ESCAPED_PASSWORD/g" $DEST_CREDS
sed -i "s/{{HIVEMQ_PASSWORD_TYPE}}/$HIVEMQ_PASSWORD_TYPE/g" $DEST_CONF
