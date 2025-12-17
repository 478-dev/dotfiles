sudo dnf install tor torsocks obfs4proxy

echo -e "UseBridges 1\nClientTransportPlugin obfs4 exec /usr/bin/obfs4proxy" | sudo tee -a /etc/tor/torrc > /dev/null
curl -s https://torscan-ru.ntc.party/relays.txt | sed "s/^/Bridge /" | sudo tee -a /etc/tor/torrc > /dev/null

sudo systemctl daemon-reload
sudo systemctl restart tor