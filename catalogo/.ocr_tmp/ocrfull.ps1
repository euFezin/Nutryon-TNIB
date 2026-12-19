param([string]$ImagePath)
$ErrorActionPreference='Stop'; Add-Type -AssemblyName System.Runtime.WindowsRuntime
$null=[Windows.Storage.Streams.InMemoryRandomAccessStream,Windows.Storage.Streams,ContentType=WindowsRuntime]; $null=[Windows.Storage.Streams.DataWriter,Windows.Storage.Streams,ContentType=WindowsRuntime]; $null=[Windows.Graphics.Imaging.BitmapDecoder,Windows.Graphics.Imaging,ContentType=WindowsRuntime]; $null=[Windows.Media.Ocr.OcrEngine,Windows.Media.Ocr,ContentType=WindowsRuntime]
$asTask=[System.WindowsRuntimeSystemExtensions].GetMethods()|Where-Object {$_.Name -eq 'AsTask' -and $_.IsGenericMethod -and $_.GetParameters().Count -eq 1}|Select-Object -First 1
function AwaitWinRT($op,[Type]$t){$m=$script:asTask.MakeGenericMethod($t);$task=$m.Invoke($null,@($op));$task.Wait();$task.Result}
$engine=[Windows.Media.Ocr.OcrEngine,Windows.Media.Ocr,ContentType=WindowsRuntime]::TryCreateFromUserProfileLanguages()
[byte[]]$bytes=[IO.File]::ReadAllBytes($ImagePath);$stream=New-Object Windows.Storage.Streams.InMemoryRandomAccessStream;$writer=New-Object Windows.Storage.Streams.DataWriter($stream);$writer.WriteBytes($bytes);$null=AwaitWinRT $writer.StoreAsync() ([UInt32]);$stream.Seek(0)
$decoder=AwaitWinRT ([Windows.Graphics.Imaging.BitmapDecoder,Windows.Graphics.Imaging,ContentType=WindowsRuntime]::CreateAsync($stream)) ([Windows.Graphics.Imaging.BitmapDecoder,Windows.Graphics.Imaging,ContentType=WindowsRuntime]);$bitmap=AwaitWinRT $decoder.GetSoftwareBitmapAsync() ([Windows.Graphics.Imaging.SoftwareBitmap,Windows.Graphics.Imaging,ContentType=WindowsRuntime]);$result=AwaitWinRT $engine.RecognizeAsync($bitmap) ([Windows.Media.Ocr.OcrResult,Windows.Media.Ocr,ContentType=WindowsRuntime])
"SIZE $($bitmap.PixelWidth)x$($bitmap.PixelHeight)"
$result.Lines|ForEach-Object {$line=$_; $line.Words|ForEach-Object {"$([math]::Round($_.BoundingRect.Y,0)) $([math]::Round($_.BoundingRect.X,0)) $($_.Text)"}}
