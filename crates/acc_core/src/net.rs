//! Local network addresses, printed at start so the user knows what to type
//! on the phone. The first one goes into the QR code.

use std::net::{IpAddr, Ipv4Addr, UdpSocket};

/// Non-loopback IPv4 addresses of this machine, the one a phone on the same
/// network most likely reaches first: the address of the default route, then
/// other private addresses. Hyper-V/WSL switches have private addresses too,
/// but no default route; VPN tunnels may have it, but their mask is /32.
#[must_use]
pub fn local_ipv4() -> Vec<IpAddr> {
    let addresses = if_addrs::get_if_addrs()
        .unwrap_or_default()
        .into_iter()
        .filter(|i| !i.is_loopback())
        .filter_map(|i| match i.addr {
            if_addrs::IfAddr::V4(v4) => Some((v4.ip, v4.netmask)),
            if_addrs::IfAddr::V6(_) => None,
        })
        .collect();
    order(addresses, default_route_ipv4())
}

/// Source address of the default route. Connecting a UDP socket only picks
/// the route: nothing is sent (192.0.2.1 is a documentation address).
fn default_route_ipv4() -> Option<Ipv4Addr> {
    let socket = UdpSocket::bind((Ipv4Addr::UNSPECIFIED, 0)).ok()?;
    socket.connect((Ipv4Addr::new(192, 0, 2, 1), 9)).ok()?;
    match socket.local_addr().ok()?.ip() {
        IpAddr::V4(ip) => Some(ip),
        IpAddr::V6(_) => None,
    }
}

fn order(mut addresses: Vec<(Ipv4Addr, Ipv4Addr)>, routed: Option<Ipv4Addr>) -> Vec<IpAddr> {
    addresses
        .sort_by_key(|&(ip, mask)| (mask == Ipv4Addr::BROADCAST, Some(ip) != routed, !ip.is_private(), ip));
    let mut ips: Vec<IpAddr> = addresses.into_iter().map(|(ip, _)| ip.into()).collect();
    ips.dedup();
    ips
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Addresses of a real PC: Wi-Fi, Hyper-V switch, VPN tunnel, link-local.
    #[test]
    fn lan_address_comes_first() {
        let wifi = Ipv4Addr::new(192, 168, 10, 5);
        let hyper_v = Ipv4Addr::new(172, 28, 32, 1);
        let vpn = Ipv4Addr::new(10, 0, 85, 2);
        let link_local = Ipv4Addr::new(169, 254, 69, 113);
        let all = vec![
            (link_local, Ipv4Addr::new(255, 255, 0, 0)),
            (vpn, Ipv4Addr::BROADCAST),
            (hyper_v, Ipv4Addr::new(255, 255, 240, 0)),
            (wifi, Ipv4Addr::new(255, 255, 255, 0)),
        ];
        assert_eq!(order(all.clone(), Some(wifi))[0], IpAddr::V4(wifi));
        assert_ne!(order(all, Some(vpn))[0], IpAddr::V4(vpn), "a VPN tunnel is not the LAN");
    }
}
