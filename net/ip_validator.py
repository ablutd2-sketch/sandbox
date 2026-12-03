import ipaddress

def inspect_ipv4(ip_str: str) -> dict:
    try:
        addr = ipaddress.IPv4Address(ip_str)
        return {
            "ip": str(addr),
            "valid": True,
            "is_private": addr.is_private,
            "is_loopback": addr.is_loopback,
            "version": f"IPv{addr.version}"
        }
    except ValueError:
        return {"ip": ip_str, "valid": False}

# Szybki test w sandboxie
test_ips = ["127.0.0.1", "192.168.1.50", "8.8.8.8", "999.10.0.1"]
for ip in test_ips:
    print(inspect_ipv4(ip))
