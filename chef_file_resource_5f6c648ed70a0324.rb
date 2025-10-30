# Recurso Chef para gestionar archivos
file '/etc/myconfig.conf' do
  owner 'root'
  group 'root'
  mode '0644'
  content <<-EOH
# Configuración generada por Chef
server_name=example.com
port=8080
debug=false
EOH
  action :create
end