# Chef recipe to create a user

# Create a user with specified attributes
user 'chefdemo' do
  comment 'Chef Demo User'
  uid 1234
  gid 'users'
  home '/home/chefdemo'
  shell '/bin/bash'
  password '$1$somepassword$hash'  # This is a placeholder hash
  action [:create, :manage]
end

# Create the user's home directory
directory '/home/chefdemo' do
  owner 'chefdemo'
  group 'users'
  mode '0755'
  action :create
  not_if { ::File.exist?('/home/chefdemo') }
end

# Add user to sudoers if needed
group 'sudo' do
  members 'chefdemo'
  append true
  action :modify
end