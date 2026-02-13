import shutil
total, used, free =  shutil.disk_usage("/")
usage_percent = (used/total)*100

if usage_percent >80:

    print (f"Warning! Disk usage high: {usage_percent: .2f}%")
else:
    print(f"Disk usage normal: {usage_percent: .2f}%")

