# Use Brewser from your phone

Your phone reaches Brewser over [Tailscale](https://tailscale.com), a private network between your own devices. Nothing is opened to the internet, and the page still asks for your owner key.

[Install Brewser](../README.md#run-it-yourself) first. Then, on the same machine:

## 1. Put the machine on your private network (once)

```bash
curl -fsSL https://tailscale.com/install.sh | sh
sudo tailscale up
sudo tailscale serve --bg 8080
echo net.ipv4.ip_nonlocal_bind=1 | sudo tee /etc/sysctl.d/99-brewser.conf
sudo sysctl -p /etc/sysctl.d/99-brewser.conf
```

If `tailscale serve` shows a link, open it to turn on HTTPS, then run that line again. The last two lines let Brewser start after a reboot even when Tailscale is not up yet.

## 2. Start Brewser on that address

```bash
ip=$(tailscale ip -4)
host=$(tailscale status --json | sed -n 's/^ *"DNSName": "\(.*\)\.",*$/\1/p' | head -n 1)
image=$(docker inspect -f '{{.Config.Image}}' brewser)
docker stop -t 30 brewser && docker rm brewser
docker run -d --name brewser --hostname brewser --restart unless-stopped --stop-timeout 30 \
  --memory 6g --memory-swap 6g --pids-limit 4096 --shm-size 1g --user "$(stat -c %u:%g ~/.brewser)" \
  --security-opt seccomp="$HOME/.brewser/seccomp-userns.json" \
  -p 127.0.0.1:8080:8080 -p "$ip:50100-50109:50100-50109/udp" -v ~/.brewser:/data \
  -e BREWSER_OWNER_KEY_SHA256="$(cat ~/.brewser/owner-key.sha256)" \
  -e BREWSER_URL="https://$host" -e BREWSER_PUBLIC_IP="$ip" "$image"
echo "On your phone, open https://$host/take-over"
```

Your profile, sign-ins and owner key are kept.

## 3. On your phone

Install the Tailscale app, sign in with the same account, and open the address step 2 printed. Sign in with your owner key.

## Good to know

- The connector address changes too: use `https://<your host>/mcp`. The agent must run on a device in your Tailscale network, so Claude on the web can't reach it.
- Running `install.sh` again to upgrade puts Brewser back on 127.0.0.1. Run step 2 again afterwards.
- Use `tailscale serve`, never `tailscale funnel`: Funnel puts the page on the public internet.
- Turning on HTTPS lists the machine's name in a public certificate log. Rename the machine first if its name says too much.
- Not tested by us: `tailscale serve` with Tailscale's own service. That line follows Tailscale's documentation.
