local geo = require 'resty.maxminddb'
-- local ip = ngx.var.remote_addr
local ip = ngx.var.arg_ip
if not geo.initted() then
  geo.init('/GeoLite2-City.mmdb')
end
local res, err = geo.lookup(ip)
if not res then
  ngx.log(ngx.ERR, 'Failed to lookup ip:', err)
end
local country = res['country']['names']['en']
if country ~= 'China' then
  ngx.log(ngx.ERR, 'Reject ip: ', ip, ', country: ', country)
  ngx.status = 403
  ngx.say('Forbidden')
end
