//! Local network addresses, printed at start so the user knows what to type
//! on the phone.

use std::net::IpAddr;

/// Non-loopback IPv4 addresses of this machine, sorted, private LAN first.
#[must_use]
pub fn local_ipv4() -> Vec<IpAddr> {
    let mut ips: Vec<IpAddr> = if_addrs::get_if_addrs()
        .unwrap_or_default()
        .into_iter()
        .filter(|i| !i.is_loopback())
        .map(|i| i.ip())
        .filter(IpAddr::is_ipv4)
        .collect();
    ips.sort_by_key(|ip| (!is_private(ip), *ip));
    ips.dedup();
    ips
}

fn is_private(ip: &IpAddr) -> bool {
    matches!(ip, IpAddr::V4(v4) if v4.is_private())
}
