# Search Head Deployer Config
echo "[shclustering]
pass4SymmKey = <SET_A_SECURE_KEY> 
shcluster_label = SHANE-CLUSTER 
" >> $SPLUNK_HOME/opt/etc/system/local/server.conf

# Search Head Cluster Member Config - SHANELVM1
./splunk init shcluster-config \
-auth splunk:$pass \
-mgmt_uri https://shanelvm1.ad.shaneshomelab.com:8089 \
-replication_port 10000 \
-conf_deploy_fetch_url https://10.0.10.10:8089 \
-secret $secret \
-shcluster_label SHANE-CLUSTER

# Search Head Cluster Member Config SHANELVM2
./splunk init shcluster-config \
-auth splunk:$pass \
-mgmt_uri https://shanelvm2.ad.shaneshomelab.com:8089 \
-replication_port 10000 \
-conf_deploy_fetch_url https://10.0.10.10:8089 \
-secret $secret \
-shcluster_label SHANE-CLUSTER

# Bootstreap Cluster Member 2 as Captain
./splunk bootstrap shcluster-captain \
-servers_list "https://shanelvm1.ad.shaneshomelab.com:8089,https://shanelvm2.ad.shaneshomelab.com:8089" \
-auth splunk:$pass

# Confirm Search Head Cluster configuration
./splunk show shcluster-status
