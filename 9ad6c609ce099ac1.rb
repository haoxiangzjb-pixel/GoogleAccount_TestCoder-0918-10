# Chef Template Recipe para gerar arquivos de configuração
# Este recipe usa o recurso 'template' do Chef para criar arquivos de configuração

# Definição de variáveis para o template
node.default['myapp']['config']['port'] = 8080
node.default['myapp']['config']['host'] = 'localhost'
node.default['myapp']['config']['log_level'] = 'info'
node.default['myapp']['config']['max_connections'] = 100

# Template básico para arquivo de configuração
template '/etc/myapp/config.conf' do
  source 'config.conf.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    port: node['myapp']['config']['port'],
    host: node['myapp']['config']['host'],
    log_level: node['myapp']['config']['log_level'],
    max_connections: node['myapp']['config']['max_connections']
  )
  action :create
end

# Template para configuração JSON
template '/etc/myapp/settings.json' do
  source 'settings.json.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    app_name: 'MyApp',
    version: '1.0.0',
    config: {
      port: node['myapp']['config']['port'],
      host: node['myapp']['config']['host'],
      log_level: node['myapp']['config']['log_level'],
      max_connections: node['myapp']['config']['max_connections']
    }
  )
  action :create
end

# Template para configuração YAML
template '/etc/myapp/config.yml' do
  source 'config.yml.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    database: {
      adapter: 'postgresql',
      host: 'db.example.com',
      port: 5432,
      name: 'myapp_production'
    },
    cache: {
      adapter: 'redis',
      host: 'cache.example.com',
      port: 6379
    }
  )
  action :create
end

# Template condicional baseado em ambiente
if node['chef_environment'] == 'production'
  template '/etc/myapp/production.conf' do
    source 'production.conf.erb'
    owner 'root'
    group 'root'
    mode '0640'
    variables(
      debug_mode: false,
      ssl_enabled: true,
      workers: 4
    )
    action :create
  end
else
  template '/etc/myapp/development.conf' do
    source 'development.conf.erb'
    owner 'root'
    group 'root'
    mode '0644'
    variables(
      debug_mode: true,
      ssl_enabled: false,
      workers: 1
    )
    action :create
  end
end

# Template com notificação (reinicia serviço quando configurado)
template '/etc/myapp/service.conf' do
  source 'service.conf.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    service_name: 'myapp',
    restart_policy: 'always',
    timeout: 30
  )
  notifies :restart, 'service[myapp]', :delayed
  action :create
end

# Definição do serviço que será notificado
service 'myapp' do
  action [:enable, :start]
end

# Exemplo de template inline (conteúdo direto no recipe)
template '/etc/myapp/inline.conf' do
  content <<-EOF
# Configuração gerada pelo Chef
# Ambiente: <%= node['chef_environment'] %>
# Data: <%= Time.now %>

server {
  port <%= @port %>;
  host <%= @host %>;
}
  EOF
  variables(
    port: node['myapp']['config']['port'],
    host: node['myapp']['config']['host']
  )
  action :create
end
