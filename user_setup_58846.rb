# Chef recipe to create a user

# Define a user resource
user 'chef_user' do
  comment 'User created by Chef'
  uid 1001
  gid 'users'
  home '/home/chef_user'
  shell '/bin/bash'
  password '$1$somehashedpassword$somehashvalue'  # This is a placeholder hash
  action [:create]
end

# Create the user's home directory
directory '/home/chef_user' do
  owner 'chef_user'
  group 'users'
  mode '0755'
  action :create
  recursive true
end

# Add the user to additional groups if needed
group 'additional_group' do
  action :create
  members 'chef_user'
  append true
end