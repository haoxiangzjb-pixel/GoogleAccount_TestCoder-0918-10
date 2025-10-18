# Recipe to install git package

package 'git' do
  action :install
end

# Optional: Print a message after installation
log 'Git package has been installed successfully'