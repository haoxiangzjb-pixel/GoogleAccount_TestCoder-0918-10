#
# Cookbook:: my_cookbook
# Recipe:: install_package
#
# Copyright:: 2025, Your Name
#

# Install a package (using 'git' as an example)
package 'git' do
  action :install
end

# Example of installing different packages based on platform
case node['platform_family']
when 'debian'
  package 'curl' do
    action :install
  end
when 'rhel', 'fedora'
  package 'curl' do
    action :install
  end
end