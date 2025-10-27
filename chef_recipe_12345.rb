# Chef Recipe to Install curl Package

# This recipe installs the curl package using the package resource
package 'curl' do
  action :install
end

# Optional: You can specify the package manager if needed
# package 'curl' do
#   provider Chef::Provider::Package::Yum  # For RHEL/CentOS
#   action :install
# end

# Notify if a service needs to be restarted after package installation
# package 'curl' do
#   action :install
#   notifies :restart, 'service[apache2]', :delayed
# end