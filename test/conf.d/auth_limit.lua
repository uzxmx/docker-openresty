local limit_count = require "resty.limit.count"
local limit_traffic = require "resty.limit.traffic"

-- rate: 20 requests per 300s
local lim1, err = limit_count.new("auth_limit_count_store", 20, 300)
assert(lim1, err)
local lim2, err = limit_count.new("auth_limit_count_store2", 35, 3600)
assert(lim2, err)

local key = ngx.var.binary_remote_addr
local delay, err = lim1:incoming(key, true)
if not delay then
  if err == "rejected" then
      ngx.status = 429
      ngx.say('Too Many Requests')
      return
  end
  ngx.log(ngx.ERR, "failed to limit count: ", err)
  return ngx.exit(500)
end

local delay, err = lim2:incoming(key, true)
if not delay then
  if err == "rejected" then
      ngx.log(ngx.ERR, "Access limitation")
      ngx.status = 429
      ngx.say('Too Many Requests')
      return
  end
  ngx.log(ngx.ERR, "failed to limit count: ", err)
  return ngx.exit(500)
end
