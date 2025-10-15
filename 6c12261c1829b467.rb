# Chef recipe to install a package

# Example: Install the 'git' package
package 'git' do
  action :install
end

# You can replace 'git' with any package name you want to install
# For example, to install 'curl', change the line to:
# package 'curl' do
#   action :install
# end