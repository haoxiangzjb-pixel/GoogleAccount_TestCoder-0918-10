# Recipe to install a package using Chef
#
# This recipe installs the 'curl' package using the package resource.

package 'curl' do
  action :install
end