if defined?(Rails::Server)
  pid = spawn("bin/jobs start")
  Process.detach(pid)
end
