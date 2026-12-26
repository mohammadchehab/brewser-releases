# Use Brewser from your phone

This guide uses [Tailscale](https://tailscale.com), which makes a private network between your own devices. Nothing is opened to the internet, and the page still asks for your owner key.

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

- Claude on the web can't use this address, because it is private. The agent has to run on a device in your Tailscale network, for example Claude Code on your laptop. For Claude on the web, [use your own domain](#use-your-own-domain-instead).
- The connector address changes too. Connect your agent again at the new address, `https://<your host>/mcp`, and give it a new name.
- Running `install.sh` again to upgrade puts Brewser back on 127.0.0.1. Run step 2 again afterwards.
- Don't use `tailscale funnel` in place of `tailscale serve`. Funnel puts the page on the public internet.
- Turning on HTTPS lists the machine's name in a public certificate log. If you don't want people to see that name, rename the machine first.

## Use your own domain instead

Do this if you want to use Claude on the web, which needs a public address. You need a server with a public IP and a domain name that points to it. The sign-in page will be on the public internet. Everything behind it still needs your owner key, which is a random 256-bit key.

Allow TCP ports 80 and 443 and UDP ports 50100-50109 in your server provider's firewall. Then do step 2 above with these three changes, and skip step 1:

```bash
host=brewser.example.com        # your domain, instead of the tailscale line
ip=203.0.113.10                 # your server's public IP, instead of the tailscale line
#   in docker run:  -p 50100-50109:50100-50109/udp   instead of   -p "$ip:50100-50109:50100-50109/udp"
```

Then put https in front:

```bash
docker run -d --name brewser-https --restart unless-stopped --network host -v brewser-https:/data \
  caddy:2 caddy reverse-proxy --from "$host" --to 127.0.0.1:8080
```

Don't publish port 8080 itself, because it has no https.

If you can't open the UDP ports, use a TURN server instead, set with `BREWSER_ICE_SERVERS`.

## What has been tested

Tested on an iPhone over mobile data. That was on our own Brewser server, which wasn't set up with this guide.

We tested the steps in this guide separately, on test machines. A second machine with a phone-sized screen signed in and got live video,
both over a private Tailscale-style network and over https with a test certificate. Over the private network it also typed
and handed back.

We have not tested an Android phone, or sound and uploading a file from a real phone. We also have not tested Tailscale's
own service (the `tailscale serve` line comes from its documentation), the own-domain steps with a real domain, or Claude
on the web connecting to a Brewser set up this way. If a step fails for you, please
[report it](https://github.com/mohammadchehab/brewser-releases/issues/new/choose).
