param(
    [Parameter(Mandatory = $true)]
    [string]$Message
)

$token = $env:TELEGRAM_BOT_TOKEN
$chatId = $env:TELEGRAM_CHAT_ID

if ([string]::IsNullOrWhiteSpace($token) -or [string]::IsNullOrWhiteSpace($chatId)) {
    Write-Error "TELEGRAM_BOT_TOKEN and TELEGRAM_CHAT_ID environment variables must be set."
    exit 1
}

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$uri = "https://api.telegram.org/bot$token/sendMessage"
$body = @{
    chat_id = $chatId
    text = $Message
    disable_web_page_preview = $true
} | ConvertTo-Json -Compress

$response = Invoke-RestMethod -Uri $uri -Method Post -ContentType "application/json; charset=utf-8" -Body ([System.Text.Encoding]::UTF8.GetBytes($body))
if ($response.ok) {
    Write-Output "Telegram notification sent (message_id: $($response.result.message_id))."
} else {
    Write-Error "Failed to send Telegram notification."
    exit 1
}
