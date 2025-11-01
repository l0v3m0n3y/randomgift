# randomgift
telegram mini app api for random gift bot nim-lang library
# Example
```nim
import asyncdispatch,randomgift,json
waitFor auth("init_data")
let data = waitFor get_me()
let me_info=data["data"]
echo me_info["firstName"].getStr()
echo me_info["lang"].getStr()
echo me_info["username"].getStr()
```

# Launch (your script)
```
nim c -d:ssl -r  your_app.nim
```
