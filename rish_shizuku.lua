import("java.io.File")
l=activity.getPackageName()
p=1
vv={}
k=luajava.astable(File("/storage/emulated/0/").listFiles())
for o,v pairs(k)

  if File(tostring(v)).isDirectory()
    if tostring(v)~="/storage/emulated/0/Android"
      h=dump(luajava.astable(File(tostring(v)).listFiles()))
      if h:match("rish_shizuku.dex")~=nil

        vv[p]=tostring(v)
        p=p+1
      end
    end
  end
end
local AlertDialog = luajava.bindClass("android.app.AlertDialog")
AlertDialog.Builder(activity)
.setTitle("选一个导入路径")
.setItems(vv, function(dlg, which)
  for o,v pairs(luajava.astable(File(vv[which+1]).listFiles()))
    l=activity.getPackageName()
    v=tostring(v)
    if v:match("rish")=="rish"
      os.execute("cp "..tostring(vv[which+1].."/rish").." ".."/data/user/0/"..l.."/files/rish")
      os.execute("cp "..tostring(vv[which+1].."/rish_shizuku.dex").." ".."/data/user/0/"..l.."/files/rish_shizuku.dex")
      os.execute("cd ".."/data/user/0/"..l.."/files/ &&chmod 700 rish")
      os.execute("cd ".."/data/user/0/"..l.."/files/ &&chmod 700 rish_shizuku.dex")
    end
  end
  activity.startActivity(activity.getPackageManager().getLaunchIntentForPackage("moe.shizuku.privileged.api"))
  print(os.execute("cd ".."/data/user/0/"..l.."/files/ &&sh rish"))
  -- 用包名启动
  print(os.execute("cd ".."/data/user/0/"..l.."/files/ &&sh rish -c 'ls /storage/emulated/0/Android/data/ >/storage/emulated/0/wdx.log'"))
print(io.open("/storage/emulated/0/wdx.log"):read("*a"))
activity.startActivity(activity.getPackageManager().getLaunchIntentForPackage("com.gamelua.manalua"))
  --调用示例命令输出到文件在读取文件获取命令输出
end)
.setNegativeButton("取消", nil)
.show()
activity.startActivity(activity.getPackageManager().getLaunchIntentForPackage("moe.shizuku.privileged.api"))
  print(os.execute("cd ".."/data/user/0/"..l.."/files/ &&sh rish"))
  -- 用包名启动
  print(os.execute("cd ".."/data/user/0/"..l.."/files/ &&sh rish -c 'ls /storage/emulated/0/Android/data/ >/storage/emulated/0/wdx.log'"))
print(io.open("/storage/emulated/0/wdx.log"):read("*a"))
activity.startActivity(activity.getPackageManager().getLaunchIntentForPackage("com.gamelua.manalua"))
