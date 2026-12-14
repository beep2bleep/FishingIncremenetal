$ErrorActionPreference='Stop'
Push-Location $PSScriptRoot
try {
$f=python -c "import imageio_ffmpeg;print(imageio_ffmpeg.get_ffmpeg_exe())"
function Invoke-Render {
    & $f -hide_banner -loglevel error -y @args
    if ($LASTEXITCODE) {throw "FFmpeg failed: $args"}
}
New-Item -ItemType Directory -Force ../render_parts,steam | Out-Null
$font='../../../..' + '/FeedingABlackHoldGame/Theme/Exo2-BoldItalic.ttf'
$logo='../render_parts/mark.png'
Invoke-Render -i '../../logo cleaned up.png' -filter_complex "[0]format=rgba,split[a][b];[a]crop=1140:160:70:234,pad=1140:284:0:0:color=black@0[m];[b]crop=250:116:528:396[inc];[m][inc]overlay=92:162:format=auto,format=rgba,drawtext=fontfile=$($font):text='HACKING INCREMENTAL':fontcolor=0xffefab:fontsize=62:borderw=5:bordercolor=0x030919:x=363:y=194" "-frames:v" 1 $logo
function Export-Capsule($type,$w,$h,$lw,$top,$src='wide.png',$offset=0) {
    $name="steam/$type-$($w)x$h.png"
    Invoke-Render -i $src -i $logo -filter_complex "[0]scale=$($w):$($h):force_original_aspect_ratio=increase:flags=lanczos,crop=$($w):$($h):(iw-ow)/2:$offset,setsar=1[bg];[1]scale=$($lw):-1:flags=lanczos[title];[bg][title]overlay=(W-w)/2:$($top):format=rgb" "-frames:v" 1 $name
}
Export-Capsule main-capsule 1232 706 1140 27
Export-Capsule header-capsule 920 430 840 5 wide.png 54
Copy-Item steam/header-capsule-920x430.png steam/library-header-920x430.png -Force
Export-Capsule small-capsule 462 174 346 0 wide.png 64
Export-Capsule vertical-capsule 748 896 704 44 portrait.png 104
Export-Capsule library-capsule 600 900 576 86 portrait.png
Export-Capsule event-cover 800 450 740 14
Export-Capsule trailer-cover 1920 1080 1690 56
Invoke-Render -i $logo -vf 'format=rgba,scale=1280:-1,pad=1280:720:0:(oh-ih)/2:color=black@0' steam/library-logo-1280x720.png
Invoke-Render -i wide.png -vf 'scale=3840:-1:flags=lanczos,crop=3840:1240:0:842' steam/library-hero-3840x1240.png
Invoke-Render -i steam/library-hero-3840x1240.png -vf scale=1920:622 steam/event-header-1920x622.png
Invoke-Render -i wide.png -vf scale=1438:810 steam/page-background-1438x810.png
foreach($size in 256,184,32,16) {
    $type=@{256='appicon';184='community-icon';32='client-icon';16='client-image'}[$size]
    Invoke-Render -i wide.png -vf "crop=610:610:173:328,scale=$($size):$($size):flags=lanczos" "steam/$type-$($size)x$size.png"
}

$raw='../../2026-06-04 18-39-30.mp4'
$work='../render_parts'
$clips=@(
    @(426,120,'800:450:560:316'),
    @(54,177,'800:450:560:316'),
    @(67.1,126,'1152:648:384:256'),
    @(430,174,'800:450:560:316'),
    @(290,96,'800:450:560:316')
)
$encode=@('-an','-c:v','libx264','-preset','fast','-crf','11','-pix_fmt','yuv420p','-threads','6')
$i=0
foreach($shot in $clips){
    $start,$frames,$crop=$shot
    Invoke-Render -ss $start -i $raw -vf "fps=30,crop=$crop,scale=1920:1080:flags=lanczos,setsar=1" "-frames:v" $frames @encode "$work/cut$i.mp4"
    $i++
}
Invoke-Render -loop 1 -framerate 30 -i wide.png -i $logo -filter_complex "[0]scale=1920:1080,setsar=1[bg];[1]scale=1620:-1,format=rgba[logo];[bg][logo]overlay=(W-w)/2:'38-460*pow(max(0,1-t/0.36),3)',drawtext=fontfile=$($font):text='PLAY THE FREE DEMO':fontcolor=white:bordercolor=0x041123:borderw=7:fontsize=62:x=(w-tw)/2:y=965:enable='gte(t,0.65)',fade=t=out:st=3.7:d=0.3" "-frames:v" 120 @encode "$work/cut5.mp4"
0..5 | ForEach-Object {"file 'cut$_.mp4'"} | Set-Content -Encoding ascii "$work/cuts.txt"
Invoke-Render -f concat -safe 0 -i "$work/cuts.txt" -i ../../trailerveg.mp4 -map 0:v:0 -map 1:a:0 "-c:v" copy -af 'volume=-2dB,afade=t=out:st=25.1:d=2' "-c:a" aac "-b:a" 192k -t 27.1 -movflags +faststart 'Data Breach Inc - Hacking Incremental.mp4'

} finally {Pop-Location}

