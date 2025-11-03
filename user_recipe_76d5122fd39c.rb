# Chef recipe to create a user with random name

user 'random_user' do
  comment 'Randomly Created User'
  uid 2000
  gid 'users'
  home '/home/random_user'
  shell '/bin/bash'
  manage_home true
  action :create
end

# Set up the user's home directory permissions
directory '/home/random_user' do
  owner 'random_user'
  group 'users'
  mode '0700'
  action :create
end