#!/data/data/com.termux/files/usr/bin/bash
# Runnable examples for api-hub (0 sign-up / 0 API keys required)

echo "1. List all API categories:"
api-hub categories

echo ""
echo "2. Ask free AI a quick question:"
api-hub ai "Give 3 useful Termux commands in plain text."

echo ""
echo "3. Check live Bitcoin price (CoinGecko no-key endpoint):"
api-hub run crypto-coingecko-btc
