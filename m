Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797556940;
	b=JO5yXhTLIcb0x4rYuXIgWIqSxi8LHvMUw+TKo9ldwntX1lVo6v/aFvIn5JJ/dl395v7R
	 IbHBSVYc9bWDhUvTTYgJ/Gf67DXpwlvJv7Qrt0Ew2IoeonSf09vMlTgdhYedpUUlBXDgK
	 TzgMVey+ByxBM7KtwhN2LySp40aIsAqqliewioTxT/kVZn95fTlWQDBmp0rXz1mQ+Vwcb
	 mDFA/dcK8QAAivJnLHAjAY1KCu8q+mFmrmiln2MXZCVDy1offqVluK78VBvwb5tURFqXB
	 dddv6/iDZFcGnmjrUv2KENAE6fHdY8nX4K0O+VNCRqkgeMiz89QarBVpmVfmhEecUIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556940;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=S77pZyn8LZ982Wl7Ka8I7+uAwcQ8dvKoCuXMtF3PiSE=;
	b=UeTYl8fDL5KznIYkkcLpawfOIzizMbR7NGEdy4iyICb1A9xWFey3tXkpD5tUoIwUa6Sj
	 Uhmix3jUPURTbVq7w8sR2vpZB9KayWNfdw574hmXqczqiyKK5l79Rtk3AkyfuM2JEyB+9
	 HFK0/uKI6W2VxfGDxP/Ug0Ep2j2fhmmmRkIuXie2X2d8ys4QC6ZRQDOxoLTTiXBYD7Ukb
	 WRF5uVExHY4eU8gRO8vWEWNm6bk3BEWFxBkh6z1RNaeBZ1UJpirKzY1y9UbB21ZEiW+0i
	 oIYwsudip+I1sdtZDY/nbEoQef/ehIJARDdnapipMcR1yEjBtXa12w87DhutUXL4HcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WiWLlG78;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D8F7606A31D;
	Fri, 18 Dec 2026 01:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WiWLlG78
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797556940;
	b=W7jSsRoDZ5VKmKkIEHiiMf99tOSdE/DqM4UutnxDblOZ08p9xn1WVTR4nH2WLymhJ+AA
	 2d+IsvWas4FumxvSeUMfl+5+hoYkPI9Mhsh+MEflUAsuLX03EMX3CkpEHjY1q6yqWcwbY
	 eBmDc6qUzbMiRgOuW/DAAmM8Qf+wb2Knn5xspzzndc3B2JtejyZO8G8kHGQ7aD3p3U6by
	 u4IkgT4E50oVpfenQ7Tg+DLm3ctR46FPDtyjT1ytoTknbhKHcBV820Qb8WSnOPsag1rLf
	 Uju4ScEuHCwbtgJyo8eHVyVT25491FDp9V543auWnu9C3Jk/uWwA8hP2wE+gzLmskRQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797556940;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=S77pZyn8LZ982Wl7Ka8I7+uAwcQ8dvKoCuXMtF3PiSE=;
	b=iiH7tLoxxbOD+4FtAOe6ogbzQuzEMHt4v+/CdvfkKOEGlEf+4T54z8CsL3tqPkbiZ705
	 fpwSq7E8wzN1aSDRkGbbfzmn7Orrze1J/aQFc7q9oskFydQF3SijOdlyKhA9AT2Vjhl83
	 kY15wuVkIJQy2PAwQ9ubgNoQXfrjJsa4VQcpPuTCRv3sKa7FBlrbOEV/WDHMqmpafIOdH
	 cJCL6jJA11cNsxbInaruzywZGZTFC6RD+nBwPqW7BFLiJWq2TXGKYKwq4jh5M+NcUKYiX
	 73A/98b7KaewE9UPDhjq3RBNKSKsYF8NuZj0pjSV7jFlYgnqMCsoQqutgV0f2lABqkQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8F5781F000DA;
	Fri, 18 Dec 2026 01:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797556940;
	bh=S77pZyn8LZ982Wl7Ka8I7+uAwcQ8dvKoCuXMtF3PiSE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WiWLlG78NplGr73w4k2mVYitcBW8mbkLwHGbA9g2220lIH3wZnUke7FAWtE7MsKPc
	 KPepOlySVMMwFhBAcJpjDgLqetvjRrF+YsPOdB3c7g6LRUdMpDa8msWusc3hfBLkM2
	 PHzKM4TohpWSVI/8TfWBg5gizwpSvqz/M7f6lwxLTN65lJUwrPEIk9MyXoCk7FOEep
	 c9ca4BezJKhW8Q8H7VihbuU3rUJnVZOPG8aKokglElNWpxoKxJaLa4c3bAhu5zFSwA
	 44hoAR382IPel7jU4bzfDprwgJCNN08SzIylGJdlhbIZBbva0E7oH7nhkF42nPcteZ
	 a1+W2DoCTR5hw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1E89C42258;
	Fri, 18 Dec 2026 01:22:19 +0000 (UTC)
From: Rudraksha Gupta via B4 Relay <devnull+guptarud.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 17:22:18 -0800
Subject: [PATCH RESEND v2 1/2] arm64: dts: rockchip: Enable the EG25-G
 modem on the Pinephone Pro
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-ppp_connectivity-v2-1-4bcfd79647b2@gmail.com>
References: <20261217-ppp_connectivity-v2-0-4bcfd79647b2@gmail.com>
In-Reply-To: <20261217-ppp_connectivity-v2-0-4bcfd79647b2@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Lee Jones <lee@kernel.org>, Michael Turquette <mturquette@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Rudraksha Gupta <guptarud@gmail.com>, linux-clk@vger.kernel.org, 
 mfd@lists.linux.dev, Martijn Braam <martijn@brixit.nl>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797556938; l=3686;
 i=guptarud@gmail.com; s=20240916; h=from:subject:message-id;
 bh=Ocrtyf1wo3+NKV0p1GRWX4kkD5TalL6QNeZIyLQEiAo=;
 b=s/uWcgzMGh84DbsD0jNbuu0gKlvO4jG1mIS3HQ+Tr73OThhzzfNucBsQGWbnCB4rHFaie40CK
 Gp2zBfX1F7ODp1BufHR9aRoSIbnIfWqK8I5miXdKQtx5n+grw2iog6K
X-Developer-Key: i=guptarud@gmail.com; a=ed25519;
 pk=ETrudRugWAtOpr0OhRiheQ1lXM4Kk4KGFnBySlKDi2I=
X-Endpoint-Received: by B4 Relay for guptarud@gmail.com/20240916 with
 auth_id=211
X-Original-From: Rudraksha Gupta <guptarud@gmail.com>
Reply-To: guptarud@gmail.com

From: Martijn Braam <martijn@brixit.nl>

The Quectel EG25-G modem is soldered to the board. It sits on the USB 2.0
host controller behind u2phy1, with uart3 as its AT command port, and
draws from two switched rails: vcc_4g_5v off the RK818 boost, and vcc_4g
off vcc_sys.

Neither rail supplies anything but the modem, which has to stay powered
for the board to work as a phone, so both are always-on.

The modem itself has no binding and no in-kernel driver, so it is not
described here; its control lines are driven from userspace.

Based on work by Martijn Braam, Kamil Trzciński, Ondrej Jirman and Dang
Huynh.

Signed-off-by: Martijn Braam <martijn@brixit.nl>
Signed-off-by: Rudraksha Gupta <guptarud@gmail.com>
---
 .../boot/dts/rockchip/rk3399-pinephone-pro.dts     | 69 ++++++++++++++++++++++
 1 file changed, 69 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3399-pinephone-pro.dts b/arch/arm64/boot/dts/rockchip/rk3399-pinephone-pro.dts
index 8d26bd9b7500..8d2b6a46b39d 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-pinephone-pro.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3399-pinephone-pro.dts
@@ -134,6 +134,32 @@ vcca1v8_s3: regulator-vcc1v8-s3 {
 		regulator-boot-on;
 	};
 
+	vcc_4g: regulator-vcc-4g {
+		compatible = "regulator-fixed";
+		enable-active-high;
+		gpio = <&gpio4 RK_PC7 GPIO_ACTIVE_HIGH>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&vcc_4g_en>;
+		regulator-name = "vcc_4g";
+		regulator-min-microvolt = <3800000>;
+		regulator-max-microvolt = <3800000>;
+		vin-supply = <&vcc_sys>;
+		regulator-always-on;
+	};
+
+	vcc_4g_5v: regulator-vcc-4g-5v {
+		compatible = "regulator-fixed";
+		enable-active-high;
+		gpio = <&gpio1 RK_PC7 GPIO_ACTIVE_HIGH>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&vcc_4g_5v_en>;
+		regulator-name = "vcc_4g_5v";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		vin-supply = <&vcc5v0_sys>;
+		regulator-always-on;
+	};
+
 	vcc1v8_codec: regulator-vcc1v8-codec {
 		compatible = "regulator-fixed";
 		enable-active-high;
@@ -264,6 +290,7 @@ rk818: pmic@1c {
 		system-power-controller;
 		wakeup-source;
 
+		boost-supply = <&vcc_sys>;
 		vcc1-supply = <&vcc_sys>;
 		vcc2-supply = <&vcc_sys>;
 		vcc3-supply = <&vcc_sys>;
@@ -318,6 +345,17 @@ regulator-state-mem {
 				};
 			};
 
+			vcc5v0_sys: DCDC_BOOST {
+				regulator-name = "vcc5v0_sys";
+				regulator-always-on;
+				regulator-boot-on;
+				regulator-min-microvolt = <5000000>;
+				regulator-max-microvolt = <5000000>;
+				regulator-state-mem {
+					regulator-on-in-suspend;
+				};
+			};
+
 			vcca3v0_codec: LDO_REG1 {
 				regulator-name = "vcca3v0_codec";
 				regulator-min-microvolt = <3000000>;
@@ -702,6 +740,16 @@ blue_led_pin: blue-led-pin {
 		};
 	};
 
+	modem {
+		vcc_4g_5v_en: vcc-4g-5v-en-pin {
+			rockchip,pins = <1 RK_PC7 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+
+		vcc_4g_en: vcc-4g-en-pin {
+			rockchip,pins = <4 RK_PC7 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+	};
+
 	pmic {
 		pmic_int_l: pmic-int-l {
 			rockchip,pins = <1 RK_PC5 RK_FUNC_GPIO &pcfg_pull_up>;
@@ -827,6 +875,15 @@ &tsadc {
 	status = "okay";
 };
 
+&u2phy1 {
+	status = "okay";
+};
+
+&u2phy1_host {
+	phy-supply = <&vcc5v0_sys>;
+	status = "okay";
+};
+
 &uart0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&uart0_xfer &uart0_cts &uart0_rts>;
@@ -852,6 +909,18 @@ &uart2 {
 	status = "okay";
 };
 
+&uart3 {
+	status = "okay";
+};
+
+&usb_host1_ehci {
+	status = "okay";
+};
+
+&usb_host1_ohci {
+	status = "okay";
+};
+
 &vopb {
 	status = "okay";
 	assigned-clocks = <&cru DCLK_VOP0_DIV>, <&cru DCLK_VOP0>,

-- 
2.56.1


