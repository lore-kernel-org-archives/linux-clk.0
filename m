Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016943;
	b=5U7hs+2o1yHkbmxlO1bfqoCloVh2vVFbPKoLSHK54BXl5l/zWODtg34m3T6Gb7d6U4mm
	 3pjDTTxO3JGc8OhFoZE1G1tyM0+KZOh2qbKgtbVagHbfcL8ftSnSKfMoUJpbnk4h9ivRI
	 88BLoe8ekbez8Yhh9m7jhnR+QFkcVg1pb897ZSxcn3g02rHTzVKW5SFTzMUtJTxofzzxq
	 WcdC2No4IgPnOYNOyNhJW45PNyauSX28tiwCGzVFM/iGBTOwTiCu8170oXMkeo+dtdLgi
	 8Ey4jqzkt0o9gRTr4ojuF3OCoAZELFztVXPy8HbaI7NxZCmAcFtLHq/9A0j+q2BaOpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016943;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jB/1U0fWdj0DZ0gZKs1wUQuMfdnKTfbWdwKCxQuzKHM=;
	b=Ywptr1jaFt78RzLrfTaCDctz8KBHBEq8528sYUB/nzXYFaBodd5VlwvLBxEOIkUuwEeh
	 2KFU4IvW62FkDC1n7aCN4vrdvsc6BnFvYIGqi4GHTyfRSUW46ZFC5GZeS+aQPTAFE95zq
	 pWHW4aIKtBTlKNSpd2bHeaNlq32Ne1QnmRDoRxKSI06XlBrvrmPvpXE4fE3YjzYyT6ha8
	 sexBSTbmO7Vvg/TKDzHuUNm2JFKfWmjpyv1nhDmu4F4kd3/CRpQbpDsc3DmYENEnfNdO9
	 uk09p9Rd6hxpogrp29raEZcAmXI6P+hAV7g0XyjN1UiyA7vK3xdrW7afmxobyuAs5xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=IpU0r52c;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727C5606A332;
	Mon, 30 Nov 2026 05:35:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 727C5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=IpU0r52c
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 874584B6B7;
	Mon, 30 Nov 2026 16:35:33 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016933;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jB/1U0fWdj0DZ0gZKs1wUQuMfdnKTfbWdwKCxQuzKHM=;
	b=IpU0r52cGE6RMITAXpqF0D28+Dmv96GISnmmPDt5+iMfsjt46VNDBr/Of3lj5UgaCN924g
	5EhIxG/UUg3HWIMQ8QkAZaILR0lvgSLyrb9wQJ1WmXPksAbix9bJ73fbumny4dqUSvQffZ
	blopZWcKFhQ37Zo3CObtTdR8XoPQDorWLsPnXBqHsqxVL0NKkZMN5UvrrDLc4tQV1moKBO
	aOH47mLmdTwtvveyxNxbPSZ/3+tUF+SAh6Edy/Sx/HjRntX4VkGl620nSP5UrHziPzEbbG
	QlKXkyEsyWUmhWNhIUQBj747GnlslCgB/KuxBuz2su5FPsi8xeTsj59DbrEfaA==
X-GPT-Reason: The email is classified as personal/technical correspondence
	and is definitely not spam. The sender domain (alastair@d-silva.org)
	perfectly matches the recipient mailbox (alastair@d-silva.org),
	and the content is a technical kernel patch for the Linux "xhci" driver.
	The subject line and body are highly specific to software engineering
	(mentioning "W1C port change quirk" and "Allwinner A733"), and
	there are no marketing indicators, suspicious links, or urgency
	tactics.
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 09/14] usb: host: xhci: Add W1C port change quirk for Allwinner A733
Date: Mon, 30 Nov 2026 16:34:04 +1100
Message-ID: <20261130053428.253765-10-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130053428.253765-1-alastair@d-silva.org>
References: <20261130053428.253765-1-alastair@d-silva.org>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Allwinner A733 xHCI PORTSC change bits do not clear on write-1-to-clear
when a SuperSpeed device is active. Track cleared bits per port and
sync connection state when reading PORTSC. Use warm port reset on
SuperSpeed port reset.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/usb/host/xhci-hub.c  | 53 +++++++++++++++++++++++++++++++++++-
 drivers/usb/host/xhci-plat.c |  3 ++
 drivers/usb/host/xhci.h      |  2 ++
 3 files changed, 57 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/host/xhci-hub.c b/drivers/usb/host/xhci-hub.c
index 55430b673f1e..566cebbd0998 100644
--- a/drivers/usb/host/xhci-hub.c
+++ b/drivers/usb/host/xhci-hub.c
@@ -623,6 +623,9 @@ static void xhci_clear_port_change_bit(struct xhci_hcd *xhci, u16 wValue, struct
 	xhci_portsc_writel(port, portsc | status);
 	portsc = xhci_portsc_readl(port);
 
+	if (xhci->quirks & XHCI_W1C_PORT_CHANGE_QUIRK)
+		port->cleared_change_bits |= (portsc & status);
+
 	xhci_dbg(xhci, "clear port%d %s change, portsc: 0x%x\n",
 		 port->hcd_portnum + 1, port_change_bit, portsc);
 }
@@ -1122,6 +1125,33 @@ static void xhci_get_usb2_port_status(struct xhci_port *port, u32 *status,
 	}
 }
 
+static u32 xhci_w1c_filter_portsc(struct xhci_hcd *xhci, struct xhci_port *port,
+				  u32 portsc)
+{
+	u32 pls;
+
+	if (!(xhci->quirks & XHCI_W1C_PORT_CHANGE_QUIRK))
+		return portsc;
+
+	/*
+	 * Stuck W1C bits prevent new Port Status Change Events after initial
+	 * attach, so keep port->connected and port->link_inactive synced here.
+	 */
+	pls = portsc & PORT_PLS_MASK;
+	if (!(portsc & PORT_RESET)) {
+		port->link_inactive = (pls == XDEV_INACTIVE);
+		port->connected = !!(portsc & PORT_CONNECT);
+	}
+
+	if (!(portsc & PORT_CONNECT) || pls == XDEV_RXDETECT ||
+	    pls == XDEV_DISABLED || pls == XDEV_INACTIVE) {
+		port->cleared_change_bits = 0;
+		return portsc;
+	}
+
+	return portsc & ~port->cleared_change_bits;
+}
+
 /*
  * Converts a raw xHCI port status into the format that external USB 2.0 or USB
  * 3.0 hubs use.
@@ -1138,12 +1168,15 @@ static u32 xhci_get_port_status(struct usb_hcd *hcd, struct xhci_bus_state *bus_
 	__acquires(&xhci->lock)
 {
 	u32 status = 0;
+	struct xhci_hcd *xhci = hcd_to_xhci(hcd);
 	struct xhci_hub *rhub;
 	struct xhci_port *port;
 
 	rhub = xhci_get_rhub(hcd);
 	port = rhub->ports[portnum];
 
+	portsc = xhci_w1c_filter_portsc(xhci, port, portsc);
+
 	/* common wPortChange bits */
 	if (portsc & PORT_CSC)
 		status |= USB_PORT_STAT_C_CONNECTION << 16;
@@ -1472,7 +1505,21 @@ int xhci_hub_control(struct usb_hcd *hcd, u16 typeReq, u16 wValue,
 			xhci_set_port_power(xhci, port, true, &flags);
 			break;
 		case USB_PORT_FEAT_RESET:
-			portsc |= PORT_RESET;
+			if (xhci->quirks & XHCI_W1C_PORT_CHANGE_QUIRK) {
+				port->cleared_change_bits &= ~PORT_RC;
+				/*
+				 * A733 SuperSpeed ports fail to re-enumerate
+				 * after a hot reset; issue a warm reset.
+				 */
+				if (hcd->speed >= HCD_USB3) {
+					port->cleared_change_bits &= ~PORT_WRC;
+					portsc |= PORT_WR;
+				} else {
+					portsc |= PORT_RESET;
+				}
+			} else {
+				portsc |= PORT_RESET;
+			}
 			xhci_portsc_writel(port, portsc);
 
 			portsc = xhci_portsc_readl(port);
@@ -1487,6 +1534,8 @@ int xhci_hub_control(struct usb_hcd *hcd, u16 typeReq, u16 wValue,
 				 hcd->self.busnum, portnum + 1, portsc);
 			break;
 		case USB_PORT_FEAT_BH_PORT_RESET:
+			if (xhci->quirks & XHCI_W1C_PORT_CHANGE_QUIRK)
+				port->cleared_change_bits &= ~PORT_WRC;
 			portsc |= PORT_WR;
 			xhci_portsc_writel(port, portsc);
 			portsc = xhci_portsc_readl(port);
@@ -1667,6 +1716,8 @@ int xhci_hub_status_data(struct usb_hcd *hcd, char *buf)
 		}
 		trace_xhci_hub_status_data(ports[i], temp);
 
+		temp = xhci_w1c_filter_portsc(xhci, ports[i], temp);
+
 		if ((temp & mask) != 0 ||
 			(bus_state->port_c_suspend & 1 << i) ||
 			(ports[i]->resume_timestamp && time_after_eq(
diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
index 6fd595f81a30..a3307135b3ac 100644
--- a/drivers/usb/host/xhci-plat.c
+++ b/drivers/usb/host/xhci-plat.c
@@ -277,6 +277,9 @@ int xhci_plat_probe(struct platform_device *pdev, struct device *sysdev, const s
 		if (device_property_read_bool(tmpdev, "xhci-skip-phy-init-quirk"))
 			xhci->quirks |= XHCI_SKIP_PHY_INIT;
 
+		if (device_property_read_bool(tmpdev, "xhci-w1c-port-change-quirk"))
+			xhci->quirks |= XHCI_W1C_PORT_CHANGE_QUIRK;
+
 		device_property_read_u32(tmpdev, "imod-interval-ns",
 					 &xhci->imod_interval);
 		device_property_read_u16(tmpdev, "num-hc-interrupters",
diff --git a/drivers/usb/host/xhci.h b/drivers/usb/host/xhci.h
index 86a615c6fd2b..70135907e4c0 100644
--- a/drivers/usb/host/xhci.h
+++ b/drivers/usb/host/xhci.h
@@ -1491,6 +1491,7 @@ struct xhci_port {
 	int			slot_id;
 	struct completion	rexit_done;
 	struct completion	u3exit_done;
+	u32			cleared_change_bits;
 };
 
 struct xhci_hub {
@@ -1652,6 +1653,7 @@ struct xhci_hcd {
 #define XHCI_CDNS_SCTX_QUIRK	BIT_ULL(48)
 #define XHCI_ETRON_HOST	BIT_ULL(49)
 #define XHCI_LIMIT_ENDPOINT_INTERVAL_9 BIT_ULL(50)
+#define XHCI_W1C_PORT_CHANGE_QUIRK	BIT_ULL(51)
 
 	unsigned int		num_active_eps;
 	unsigned int		limit_active_eps;
-- 
2.53.0

