Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016935;
	b=nOc/ZRlgpy3jcIC8Kcb55+VZEfMG3cr+fD0+GD+OTGDeT0JggprALzU8huge5O9D0KqF
	 Bo6mp4CbDZIjFkbkGKfn7HZGdfz1fPNUYToJ0zj57zWgL0VSyv0OcSpWIjFUmXFX8OjN8
	 Rr/A9fcefh75YzcAN3xkHWMgLJv/0cV384bc2bLC5dKeHDXcpsswUV5JlvqPfVrjMzQsw
	 yhW4EFwlQKBrifWY0mrheaatujf4NtubfM65suUvTF1HFlJBTasKUtW2n7PypTIJdRxaK
	 fPwIkCa3DZCpzLI7vEwAJ1O1y1cWUV/lrpocOzF5NrCtSa5ol03csK0qlhKr+0ID6qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016935;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZQnPEju6KfsvOVnoWN6Y7e8NURws113vktNgMx0Bbf8=;
	b=2PWGMDdB5KzNVMDJCXb+0gcOSuzgl7RFLgheraRoMqXYG3b1FY+Bo42OTVlD/eYa/22n
	 uqS1cqIsTMrsti8Q+q3s+LONWsB5L2o9FU8+8QV82jmReSihSvBLOc/ivkBqwSE0CmFnm
	 gTuTDg2fcS2aIEOiMFvJQnI1ycgpDOkmkt73DO485UD72BzRkR5BMHEZvScFcWB4N3tLG
	 JisoS8u4WhpmULdbsRM3x1RKb2jfGs7ogDuUoeiOFnqNlphJCLmkM2pdOjMI+NMQ8blMb
	 tNB1XfLS22IiwogX7gITcb5milbNJli2ouue7FfaG4a815Kr+VW2nV/nQGzEF8Dtzzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=fcUy9ci4;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD80606A327;
	Mon, 30 Nov 2026 05:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAD80606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=fcUy9ci4
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 5F08745857;
	Mon, 30 Nov 2026 16:35:27 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016927;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZQnPEju6KfsvOVnoWN6Y7e8NURws113vktNgMx0Bbf8=;
	b=fcUy9ci46gEi4sodIQOyXnYe/SPP7odYFBJiwp7IVoIEJJE531nLpfc8JTUqgGi3OBNFzT
	5Y9E4TemqOyjR7vE1Be0Yr5FHIl+u+rZbC4o9W7iCR6bKj2H2VgX73oh5IZVnJyOxOVhil
	oTr6cRJiBe7lEuUvFCUEUdiH3Lzr2NCYZyI4DrKdXdI5cl3oooz9ToIfTh+wwX3KoeaYXU
	8Nk+SufU7iJUtk8KjSKTnAY3Ana+Xx/Jg7rSMeRiK68zFGMzJ4rFy5MkkibTQDaYpReeoc
	gdJeMYkREaGdwJIoRRWOmhPFKQlxeIIMlRJNhNCEfgkK1PxSeofL3N4uxvifPA==
X-GPT-Reason: The classification is legitimate. The email is a
	technical patch submission for a Linux kernel driver (usb: dwc3),
	which aligns perfectly with the sender's identity (Alastair D'Silva
	<alastair@d-silva.org>) and the intended mailbox (alastair@d-silva.org).
	There are no signs of phishing, no urgency or scare tactics, no
	external URLs, and the content is a standard developer communication
	involving technical hardware support (Allwinner A733 DWC3).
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
Subject: [PATCH v2 08/14] usb: dwc3: Add Allwinner A733 DWC3 support
Date: Mon, 30 Nov 2026 16:34:03 +1100
Message-ID: <20261130053428.253765-9-alastair@d-silva.org>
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

Add inverted sync header support, A733 match data, and post-reset PHY
calibration on host start.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/usb/dwc3/core.c              | 18 +++++++++++++++---
 drivers/usb/dwc3/core.h              |  8 ++++++++
 drivers/usb/dwc3/dwc3-generic-plat.c | 15 +++++++++++++--
 drivers/usb/dwc3/glue.h              |  6 ++++++
 drivers/usb/dwc3/host.c              | 10 ++++++++++
 5 files changed, 52 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index f4aa6a01e500..3fe68d085a85 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -1503,13 +1503,16 @@ int dwc3_core_init(struct dwc3 *dwc)
 	dwc3_config_threshold(dwc);
 
 	if (hw_mode != DWC3_GHWPARAMS0_MODE_GADGET &&
-	    (DWC3_IP_IS(DWC31)) &&
-	    dwc->maximum_speed == USB_SPEED_SUPER) {
+	    DWC3_IP_IS(DWC31) &&
+	    (dwc->maximum_speed == USB_SPEED_SUPER || dwc->inv_sync_hdr)) {
 		int i;
 
 		for (i = 0; i < dwc->num_usb3_ports; i++) {
 			reg = dwc3_readl(dwc, DWC3_LLUCTL(i));
-			reg |= DWC3_LLUCTL_FORCE_GEN1;
+			if (dwc->maximum_speed == USB_SPEED_SUPER)
+				reg |= DWC3_LLUCTL_FORCE_GEN1;
+			if (dwc->inv_sync_hdr)
+				reg |= DWC3_LLUCTL_INV_SYNC_HDR;
 			dwc3_writel(dwc, DWC3_LLUCTL(i), reg);
 		}
 	}
@@ -1694,6 +1697,15 @@ static void dwc3_get_software_properties(struct dwc3 *dwc,
 	if (properties->needs_full_reinit)
 		dwc->needs_full_reinit = true;
 
+	if (properties->inv_sync_hdr)
+		dwc->inv_sync_hdr = true;
+
+	if (properties->calibrate_on_start)
+		dwc->calibrate_on_start = true;
+
+	if (properties->xhci_w1c_port_change)
+		dwc->xhci_w1c_port_change = true;
+
 	dwc->gsbuscfg0_reqinfo = DWC3_GSBUSCFG0_REQINFO_UNSPECIFIED;
 
 	if (properties->gsbuscfg0_reqinfo !=
diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index f635a9fbc151..e65629f9d437 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -677,6 +677,8 @@
 
 /* Force Gen1 speed on Gen2 link */
 #define DWC3_LLUCTL_FORCE_GEN1		BIT(10)
+/* Invert sync header on Cadence SerDes */
+#define DWC3_LLUCTL_INV_SYNC_HDR	BIT(30)
 
 /* Structures */
 
@@ -1151,6 +1153,9 @@ struct dwc3_glue_ops {
  * @dis_u1_entry_quirk: set if link entering into U1 state needs to be disabled.
  * @dis_u2_entry_quirk: set if link entering into U2 state needs to be disabled.
  * @dis_rxdet_inp3_quirk: set if we disable Rx.Detect in P3
+ * @inv_sync_hdr: set if Cadence SerDes requires inverted sync header
+ * @calibrate_on_start: calibrate USB3 PHYs after xHCI reset
+ * @xhci_w1c_port_change: enable xHCI W1C port change quirk
  * @async_callbacks: if set, indicate that async callbacks will be used.
  *
  * @dis_u2_freeclk_exists_quirk : set if we clear u2_freeclk_exists
@@ -1419,6 +1424,9 @@ struct dwc3 {
 	unsigned		dis_u1_entry_quirk:1;
 	unsigned		dis_u2_entry_quirk:1;
 	unsigned		dis_rxdet_inp3_quirk:1;
+	unsigned		inv_sync_hdr:1;
+	unsigned		calibrate_on_start:1;
+	unsigned		xhci_w1c_port_change:1;
 	unsigned		dis_u2_freeclk_exists_quirk:1;
 	unsigned		dis_del_phy_power_chg_quirk:1;
 	unsigned		dis_tx_ipgap_linecheck_quirk:1;
diff --git a/drivers/usb/dwc3/dwc3-generic-plat.c b/drivers/usb/dwc3/dwc3-generic-plat.c
index 3e90ddf25809..568fa1a26379 100644
--- a/drivers/usb/dwc3/dwc3-generic-plat.c
+++ b/drivers/usb/dwc3/dwc3-generic-plat.c
@@ -72,7 +72,7 @@ static int dwc3_eic7700_init(struct dwc3_generic *dwc3g)
 	return 0;
 }
 
-static int dwc3_spacemit_k1_init(struct dwc3_generic *dwc3g)
+static int dwc3_host_vbus_init(struct dwc3_generic *dwc3g)
 {
 	struct device *dev = dwc3g->dev;
 
@@ -219,10 +219,20 @@ static const struct dev_pm_ops dwc3_generic_dev_pm_ops = {
 };
 
 static const struct dwc3_generic_config spacemit_k1_dwc3 = {
-	.init = dwc3_spacemit_k1_init,
+	.init = dwc3_host_vbus_init,
 	.properties = DWC3_DEFAULT_PROPERTIES,
 };
 
+static const struct dwc3_generic_config sun60i_a733_dwc3 = {
+	.init = dwc3_host_vbus_init,
+	.properties = {
+		.gsbuscfg0_reqinfo = DWC3_GSBUSCFG0_REQINFO_UNSPECIFIED,
+		.inv_sync_hdr = true,
+		.calibrate_on_start = true,
+		.xhci_w1c_port_change = true,
+	},
+};
+
 static const struct dwc3_generic_config fsl_ls1028_dwc3 = {
 	.properties.gsbuscfg0_reqinfo = 0x2222,
 };
@@ -233,6 +243,7 @@ static const struct dwc3_generic_config eic7700_dwc3 =  {
 };
 
 static const struct of_device_id dwc3_generic_of_match[] = {
+	{ .compatible = "allwinner,sun60i-a733-dwc3", &sun60i_a733_dwc3 },
 	{ .compatible = "spacemit,k1-dwc3", &spacemit_k1_dwc3},
 	{ .compatible = "spacemit,k3-dwc3", },
 	{ .compatible = "fsl,ls1028a-dwc3", &fsl_ls1028_dwc3},
diff --git a/drivers/usb/dwc3/glue.h b/drivers/usb/dwc3/glue.h
index a1284c481390..12a24e9016eb 100644
--- a/drivers/usb/dwc3/glue.h
+++ b/drivers/usb/dwc3/glue.h
@@ -14,10 +14,16 @@
  * @gsbuscfg0_reqinfo: Value to be programmed in the GSBUSCFG0.REQINFO field
  * @needs_full_reinit: indicate the controller may not remain power during system
  *			pm and need full initialization
+ * @inv_sync_hdr: set DWC3_LLUCTL_INV_SYNC_HDR for Cadence SerDes
+ * @calibrate_on_start: calibrate USB3 PHYs after xHCI reset
+ * @xhci_w1c_port_change: enable xHCI W1C port change quirk
  */
 struct dwc3_properties {
 	u32 gsbuscfg0_reqinfo;
 	unsigned needs_full_reinit:1;
+	unsigned inv_sync_hdr:1;
+	unsigned calibrate_on_start:1;
+	unsigned xhci_w1c_port_change:1;
 };
 
 #define DWC3_DEFAULT_PROPERTIES ((struct dwc3_properties){		\
diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
index cd1e5204ac3a..e45d8b14b60c 100644
--- a/drivers/usb/dwc3/host.c
+++ b/drivers/usb/dwc3/host.c
@@ -68,6 +68,7 @@ static void dwc3_xhci_plat_start(struct usb_hcd *hcd)
 {
 	struct platform_device *pdev;
 	struct dwc3 *dwc;
+	int i;
 
 	if (!usb_hcd_is_primary_hcd(hcd))
 		return;
@@ -75,6 +76,12 @@ static void dwc3_xhci_plat_start(struct usb_hcd *hcd)
 	pdev = to_platform_device(hcd->self.controller);
 	dwc = dev_get_drvdata(pdev->dev.parent);
 
+	/* Calibrate PHYs after xHCI reset to complete clock handover. */
+	if (dwc->calibrate_on_start) {
+		for (i = 0; i < dwc->num_usb3_ports; i++)
+			phy_calibrate(dwc->usb3_generic_phy[i]);
+	}
+
 	dwc3_enable_susphy(dwc, true);
 }
 
@@ -174,6 +181,9 @@ int dwc3_host_init(struct dwc3 *dwc)
 	if (dwc->usb2_lpm_disable)
 		props[prop_idx++] = PROPERTY_ENTRY_BOOL("usb2-lpm-disable");
 
+	if (dwc->xhci_w1c_port_change)
+		props[prop_idx++] = PROPERTY_ENTRY_BOOL("xhci-w1c-port-change-quirk");
+
 	/**
 	 * WORKAROUND: dwc3 revisions <=3.00a have a limitation
 	 * where Port Disable command doesn't work.
-- 
2.53.0

