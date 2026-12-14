#!/bin/bash
#set -x
#trap read debug

ACTION="elastic_agent_enroll"

# Send all stdout/stderr from this script to journald/syslog
exec > >(logger -t "$ACTION") 2>&1

echo "Start"

#From the path: `/services/elastic_agent/var/lib/elastic-agent/data/elastic-agent-9.5.3-0e70ce/elastic-agent`

AGENT_PATH=$(compgen -G /services/elastic_agent/var/lib/elastic-agent/data/elastic-agent-*/elastic-agent)
PARENT_DIR=$(basename "$(dirname "$AGENT_PATH")")
INFO="${PARENT_DIR#elastic-agent-}"
version_dir="${INFO%-*}"
commit_hash="${INFO##*-}"

#commit_hash="0e70ce"
#version_dir="9.5.3"

symlink_dir="/usr/share/elastic-agent/bin"
new_agent_dir="/var/lib/elastic-agent/data/elastic-agent-$version_dir-$commit_hash"
new_endpoint_component_bin="$new_agent_dir/components/endpoint-security"
agent_ro_dir="/services/elastic_agent"
agent_rw_dir="/services_rw/elastic_agent"

default_symlink="/usr/share/elastic-agent/bin/elastic-agent"

SERVICE_NAME="ElasticEndpoint"
should_restart_endpoint=false

src_dir="${agent_ro_dir}${new_agent_dir}"
dst_dir="${agent_rw_dir}${new_agent_dir}"

#if [ ! -d "$dst_dir" ]; then
#  echo "Started - Copying Elastic Agent to $dst_dir..."
#  mkdir -pv "$(dirname "$dst_dir")" || exit 1
#  cp -a "$src_dir" "$dst_dir" || exit 1
#  cp -v /etc/elastic-agent/elastic-agent.yml /services_rw/elastic_agent/var/lib/elastic-agent
#  echo "Finished - Copying Elastic Agent to $dst_dir..."
#fi
#
#echo "Moving $agent_ro_dir/var/lib/elastic-agent $agent_ro_dir/var/lib/elastic-agent.bak"
#mv -v $agent_ro_dir/var/lib/elastic-agent $agent_ro_dir/var/lib/elastic-agent.bak
#
#echo "Linking $agent_rw_dir/var/lib/elastic-agent to /var/lib/elastic-agent"
#mv -v /var/lib/elastic-agent /var/lib/elastic-agent.bak
#ln -svf $agent_rw_dir/var/lib/elastic-agent /var/lib/elastic-agent
#
#echo "Linking $agent_rw_dir/var/lib/elastic-agent to $agent_ro_dir/var/lib/elastic-agent"
#ln -svf $agent_rw_dir/var/lib/elastic-agent $agent_ro_dir/var/lib/elastic-agent
#
#mkdir -pv "$symlink_dir"
#ln -svf "$new_agent_dir/elastic-agent" "$default_symlink"

$new_agent_dir/elastic-agent apply-flavor

FLEET_URL=$(getsysvalue app.elastic_agent.config.url)
ENROLLMENT_TOKEN=$(getsysvalue app.elastic_agent.config.enrollment-token)

if [ -n "$FLEET_URL" ] && [ -n "$ENROLLMENT_TOKEN" ]; then
  #
  # If enrolling into Fleet, then need to figure out how to handle the changed files / folders after enrollment.
  #
  if [ ! -f /services_rw/elastic_agent/enrolled ]; then
    echo "Elastic Agent is not enrolled, enrolling now..."
    ls -al /etc/elastic-agent
    cp -v /etc/elastic-agent/* /services/elastic_agent/var/lib/elastic-agent
    $new_agent_dir/elastic-agent enroll \
      --url=$FLEET_URL \
      --enrollment-token=$ENROLLMENT_TOKEN
    echo $(date) > /services_rw/elastic_agent/enrolled
    ls -al /etc/elastic-agent
    echo "Copying fleet.enc to /etc/elastic-agent/fleet.enc"
    cp -v /etc/elastic-agent/fleet.enc /services_rw/elastic_agent/var/lib/elastic-agent/fleet.enc
    echo "Copying elastic-agent.yml to /etc/elastic-agent/elastic-agent.yml"
    cp -v /services_rw/elastic_agent/var/lib/elastic-agent/elastic-agent.yml /etc/elastic-agent/elastic-agent.yml
  fi
fi

echo "Copying fleet.enc to /etc/elastic-agent/fleet.enc"
cp -v /services_rw/elastic_agent/var/lib/elastic-agent/fleet.enc /etc/elastic-agent/fleet.enc

echo "Copying elastic-agent.yml to /etc/elastic-agent/elastic-agent.yml"
cp -v /services_rw/elastic_agent/var/lib/elastic-agent/elastic-agent.yml /etc/elastic-agent/elastic-agent.yml

echo "Finished"