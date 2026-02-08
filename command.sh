# 2**(-1/12) ≈ 0.9438743126816935
ffmpeg -ss 10 -i vid.f248.webm -ss 10 -i vid.f140.m4a -filter_complex "[1:a]rubberband=pitch=0.9438743126816935:transients=crisp:window=long[pitched]" -map 0:v:0 -map "[pitched]" -c:v copy -c:a aac -b:a 192k output.mkv
