module Redis
  module Helper
    # State of a dnf module (enabled, disabled, or '' when it was reset), from the file dnf
    # keeps for it, what 'dnf module list --enabled/--disabled' reads
    def dnf_module_state(name)
      file = "/etc/dnf/modules.d/#{name}.module"
      return '' unless ::File.exist?(file)

      ::File.read(file)[/^state=(\S*)/, 1].to_s
    end

    # True when the versionlock list of dnf has a lock for the package
    def dnf_versionlocked?(name)
      conf = '/etc/dnf/plugins/versionlock.conf'
      list = ::File.exist?(conf) && ::File.read(conf)[/^locklist\s*=\s*(\S+)/, 1]
      list ||= '/etc/dnf/plugins/versionlock.list'
      ::File.exist?(list) && ::File.readlines(list).any? { |l| l.strip.start_with?("#{name}-") }
    end

    def find_ip_of_master_node
      redis_ips = node['redborder']['cluster_info'].select { |m, _| node['redborder']['managers_per_services']['redis'].include?(m) }.map { |_, v| v['ipaddress_sync'] }
      redis_ips.first
    end

    def get_cluster_info(redis_hosts)
      is_cluster = redis_hosts.length > 1
      master_host = is_cluster ? redis_hosts.first : nil
      master_ip = master_host ? find_ip_of_master_node : nil
      is_master_here = (master_host == node['hostname'])

      {
        is_cluster: is_cluster,
        master_host: master_host,
        master_ip: master_ip,
        is_master_here: is_master_here,
      }
    end
  end
end
