# Recipe Chef для установки пакета
# Файл: recipe_chef_install.rb

# Установка пакета 'curl' с помощью Chef
package 'curl' do
  action :install
end

# Дополнительный пример установки пакета 'vim'
# package 'vim' do
#   action :install
# end