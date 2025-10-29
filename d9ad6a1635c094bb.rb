# Chef recipe to create a user

user 'myuser' do
  comment 'My User Account'
  uid 1001
  gid 'users'
  home '/home/myuser'
  shell '/bin/bash'
  password '$1$somehash$hashvalue'  # This should be a proper hash in real usage
  action [:create, :manage]
end