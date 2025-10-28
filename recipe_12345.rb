# Chef recipe to install a package

# Install the 'curl' package
package 'curl' do
  action :install
end

# Example of installing another common package
package 'wget' do
  action :install
end