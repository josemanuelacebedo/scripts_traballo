#!/bin/bash
input="ds_origen.xml"
output="ds_convertido.xml"

> "$output"

grep "<Resource" "$input" | while read -r line; do
  name=$(echo "$line" | grep -oP 'name="\K[^"]+')
  user=$(echo "$line" | grep -oP 'username="\K[^"]+')
  pass=$(echo "$line" | grep -oP 'password="\K[^"]*')
  url=$(echo "$line" | grep -oP 'url="\K[^"]+')
  minIdle=$(echo "$line" | grep -oP 'minIdle="\K[^"]+' || echo 2)
  maxIdle=$(echo "$line" | grep -oP 'maxIdle="\K[^"]+' || echo 4)
  maxActive=$(echo "$line" | grep -oP 'maxActive="\K[^"]+' || echo 8)
  maxWait=$(echo "$line" | grep -oP 'maxWaitMillis="\K[^"]+' || echo 45000)

  cat >> "$output" <<EOF
<Resource
    name="$name"
    auth="Container"
    type="javax.sql.DataSource"
    driverClassName="oracle.jdbc.OracleDriver"
    factory="org.apache.tomcat.jdbc.pool.DataSourceFactory"
    username="$user"
    password="$pass"
    url="$url"
    validationQuery="SELECT 1 FROM DUAL"
    testOnBorrow="true"
    minIdle="$minIdle"
    maxIdle="$maxIdle"
    maxActive="$maxActive"
    initialSize="4"
    maxWaitMillis="$maxWait"
    removeAbandoned="true"
    removeAbandonedTimeout="1200"/>

EOF
done

echo "✅ Conversión completada: $output"

