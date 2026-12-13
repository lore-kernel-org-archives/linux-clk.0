Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156287;
	b=23gW5fJ9MZOKzovrajWi9Ux+2sD+manKayBzUx0JDQ54ZpAM6eoc/lLMzZ25NS1XuiMW
	 6ICTvs4vlWXFayzWhVr77U2/KEy+BEY2yC3y18Q7z1VXtwNmmBE6cHWnz3uRaddO2xbtg
	 0SjCSUr63vAVW0jPx2vFsGC2yJtOo4PO+waWKN0wzE86zB0iM352d9KnM47t41NBl+HwE
	 hmP/qkDT3xFK+Fg18S9dzUQ3d5R8fOiujv8US096TC/VF48Zzc6St7Svt23WsedhzbGKL
	 iyLTNjnJArvtOoo9JnKox2Ebldvu+0EakaqffloOlcN0dTtcbZBw/PWFFVpM8N5rfaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156287;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YsRtQP+gXT+3SXvEQN11gh8z5rDJX+E4ocFeG4wumrQ=;
	b=n1N8LHAMtc0Sf0FgpifqUtCC1fgUK8yG5HxbEkiiJGv+/fpgoSAfHAexQb1R9xSTt+1b
	 iudMkdpEKrLzLibVVp/0ZIdXWuMXHwa9It6MZyk1k8BapGWR5GQMWgQwV8o2IfWDcyWgv
	 qYwm857bvkNaI5RonCBY1j2noIvl0rn2+DgBAX2+rK0iLxK5pJ4s0ptA5bLoboKBLBeDd
	 sW366ajB7RMAqY6iSjyu8/WWdqEj3+9VubOZ9XoQDOKtb3V6c7vYVQ5J2Nw+lVIPW/ptQ
	 /HxLxWl9n8l/1BVQ7zC86GYWNJQvIVAr8hZLmfkMvvCSDjGrtx/1FEvdgnWcMFdtiGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D6146086907
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 10:04:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D6146086907
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso25133755e9.0
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 02:04:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156284; x=1797761084;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YsRtQP+gXT+3SXvEQN11gh8z5rDJX+E4ocFeG4wumrQ=;
        b=C8gPVfvdibI51KF7IU2Lru2p8Hv7hmwlAUxx/RtM+HX+vrf51oKeQBTdARrqgWKBPs
         vxNmCauoIq7uovrnt5KTANLUiR8eaZKCraOyCsEQdJ5etBDMzrxrqSbjSaHMTDdZvCZn
         mIvO6P26kver1zsfRxfkGN3W93REIki7Ewa767AYO3HE5cl8aL+5mJwd2b4McL+xhL41
         KrwbNOzo743NoH1gE24s03AthGW7zroBrytYI4fxouSmwb/BAWKi/wzFoC8qLeHRcDHf
         HSsymDWhInQcDfr9Bw2J63cAFfKbiM0EJXdBD4G+PdhwAegZ+VSbHZgYSyFCxGnZFAE1
         1tMg==
X-Forwarded-Encrypted: i=1; AL+hErE0MFRDbXWSx3MyyYhZtTU5bznig/BakffRl3XvSJsMRyMEhy7hcXOc0F7ZHfXyKWs3F6C2D9xtPxU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/A1m/LVVwQ+fRy3TT1MKiSfQ73/FZ6SDvah4RQaxnCEeHqT+ku
	ZL9jbAHy5uOvlEfC/YRQTPurrtq0Hn6GwLQtAv/vpYP0Z/g97A2qg0rQ
X-Gm-Gg: AZFdTZc/li93E2kXm3Oi1pw5xy7X3yfLiGCa2FambVPv8wIUBesga7z8AAY6xNPlhJu
	OXpQ6jCzAr2/tg/AengGo8A4QfW84/j/zEKrfw4JRaDWVheBJPExaxYCD8bJJHNxSCsHYWsEOJN
	0Hi7bohGJz95wGcmtx6m0Y/w+TzpwIwUpw9kgClDwzZuwHn1NATYYotYrERDl+oXBIQGrjx59kH
	i5QaG1UtiUvnevw8IOYjlxwLbdSmSGaE2aO5xjkwIhw5mXKj4eNbHJur7JOCEH5s2teJ0kI2rzP
	jKfNOhJB5D/wZ45EFGPvFNhqtPcgUNZo0RaQwSiQyGOYewal0ukXbC0WzpjPCabAJlDLmjEYnAT
	7rxfBME2VzTHO+2GyBmdCCpsGrRwnnTZEAi3Qx2kXlEtJvJgIsE+14KBor27RPN5oQOENafznZb
	G/UIGgbar+MKqiQvyg5+uuJrZCUcCNL1Yol4x8IkAkIm4tJJRS0PtQbLTDFrCKZ2yXcWFITqkoK
	unh3q4gT+j7RTicKkK9PTkj/d82bo4XAebmFnZgCQ+yQgdwTELC+ag1xHbjCOhzDg4bYUeaN1aB
	ivWqmv8rfgxvlCN+Ao/Sesg0IrjrwR7+A3cEiNdk52oLJsFEaaY5s4ZuTzpVKaI+fJEUUeegTp9
	5Q3D6TkOPvYn3lvNq+b19tfbvlQ==
X-Received: by 2002:a05:600c:3b83:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bc368bb60amr58684475e9.34.1797156283927;
        Sun, 13 Dec 2026 02:04:43 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:43 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 17/22] arm64: dts: amlogic: t7: add the VPU and HDMI TX
Date: Sun, 13 Dec 2026 10:04:16 +0000
Message-ID: <20261213100421.907799-18-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

Describe the T7 display: the VPU and HDMI TX node with its registers,
clocks, power domains, vsync and hot plug interrupts, and DDC and HPD
pins; the HDMI TX PHY; and the system and power controllers. The
display reaches the VPU secure bit through the system controller, and
the power domain driver switches the HDMI TX memories through the
power controller.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 141 ++++++++++++++++++++
 1 file changed, 141 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index bdc519a49aa2..43c4a2f5ab94 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -210,6 +210,7 @@ sm: secure-monitor {
 		pwrc: power-controller {
 			compatible = "amlogic,t7-pwrc";
 			#power-domain-cells = <1>;
+			amlogic,pwrctrl = <&pwrctrl>;
 		};
 	};
 
@@ -337,6 +338,17 @@ gpio: bank@4000 {
 					gpio-ranges = <&periphs_pinctrl 0 0 157>;
 				};
 
+				hdmitx_ddc_pins: hdmitx-ddc {
+					mux {
+						groups = "hdmitx_sda_w13",
+							 "hdmitx_sck_w14",
+							 "hdmitx_hpd_in";
+						function = "hdmitx";
+						bias-disable;
+						drive-strength-microamp = <4000>;
+					};
+				};
+
 				emmc_ctrl_pins: emmc-ctrl {
 					mux-0 {
 						groups = "emmc_cmd";
@@ -687,6 +699,12 @@ hdmi: clock-controller@81c0 {
 				#clock-cells = <1>;
 			};
 
+			hdmi_tx_phy: phy@8200 {
+				compatible = "amlogic,t7-hdmi-tx-phy";
+				reg = <0x0 0x8200 0x0 0x18>;
+				#phy-cells = <0>;
+			};
+
 			mclk: clock-controller@8300 {
 				compatible = "amlogic,t7-mclk-pll";
 				reg = <0x0 0x8300 0x0 0x18>;
@@ -697,6 +715,16 @@ mclk: clock-controller@8300 {
 				#clock-cells = <1>;
 			};
 
+			pwrctrl: system-controller@c000 {
+				compatible = "amlogic,t7-pwrctrl", "syscon";
+				reg = <0x0 0xc000 0x0 0x100>;
+			};
+
+			sysctrl: system-controller@10000 {
+				compatible = "amlogic,t7-sysctrl", "syscon";
+				reg = <0x0 0x10000 0x0 0x220>;
+			};
+
 			sec_ao: ao-secure@10220 {
 				compatible = "amlogic,t7-ao-secure",
 					     "amlogic,meson-gx-ao-secure",
@@ -894,6 +922,119 @@ hevc_tsensor: temperature-sensor@9a000 {
 				amlogic,secure-monitor = <&sm 5>;
 			};
 		};
+
+		vpu_hdmi: display@ff000000 {
+			compatible = "amlogic,t7-vpu-hdmi";
+			reg = <0x0 0xff000000 0x0 0x40000>,
+			      <0x0 0xfe300000 0x0 0x100>,
+			      <0x0 0xfe380000 0x0 0x1000>;
+			reg-names = "vpu", "hdmitx_top", "hdmitx_cor";
+			interrupts = <GIC_SPI 197 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 204 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "vsync", "hpd";
+			clocks = <&clkc_periphs CLKID_SYS_VPU_INTR>,
+				 <&clkc_periphs CLKID_SYS_HDMITX_APB>,
+				 <&hdmi CLKID_HDMI_PLL>,
+				 <&clkc_periphs CLKID_VPU>,
+				 <&clkc_periphs CLKID_VAPB>,
+				 <&clkc_periphs CLKID_HDMITX_SYS>,
+				 <&clkc_periphs CLKID_HDMITX_PRIF>,
+				 <&clkc_periphs CLKID_HDMITX_200M>,
+				 <&clkc_periphs CLKID_HDMITX_AUD>,
+				 <&clkc_periphs CLKID_VCLK>,
+				 <&clkc_periphs CLKID_CTS_ENCP>,
+				 <&clkc_periphs CLKID_CTS_ENCL>,
+				 <&clkc_periphs CLKID_HDMITX_PIXEL>,
+				 <&clkc_periphs CLKID_HDMITX_FE>,
+				 <&clkc_periphs CLKID_HDMITX_PNX>;
+			clock-names = "vpu_intr", "hdmitx_apb", "hdmi_pll", "vpu",
+				      "vapb", "hdmitx_sys", "hdmitx_prif",
+				      "hdmitx_200m", "hdmitx_aud", "vclk",
+				      "cts_encp", "cts_encl", "hdmi_tx",
+				      "hdmi_tx_fe", "hdmi_tx_pnx";
+			assigned-clocks = <&clkc_periphs CLKID_VPU_0_SEL>,
+					  <&clkc_periphs CLKID_VPU_0>,
+					  <&clkc_periphs CLKID_VPU>,
+					  <&clkc_periphs CLKID_VAPB_0_SEL>,
+					  <&clkc_periphs CLKID_VAPB_0>,
+					  <&clkc_periphs CLKID_VAPB>,
+					  <&clkc_periphs CLKID_HDMITX_SYS_SEL>,
+					  <&clkc_periphs CLKID_HDMITX_SYS>,
+					  <&clkc_periphs CLKID_HDMITX_PRIF_SEL>,
+					  <&clkc_periphs CLKID_HDMITX_PRIF>,
+					  <&clkc_periphs CLKID_HDMITX_200M_SEL>,
+					  <&clkc_periphs CLKID_HDMITX_200M>,
+					  <&clkc_periphs CLKID_HDMITX_AUD_SEL>,
+					  <&clkc_periphs CLKID_HDMI_VID_PLL_SEL>,
+					  <&clkc_periphs CLKID_VID_PLL_SEL>,
+					  <&clkc_periphs CLKID_VCLK_SEL>,
+					  <&clkc_periphs CLKID_CTS_ENCP_SEL>,
+					  <&clkc_periphs CLKID_HDMI_TX_SEL>,
+					  <&clkc_periphs CLKID_HDMI_TX_FE_SEL>,
+					  <&clkc_periphs CLKID_CTS_ENCL_SEL>,
+					  <&clkc_periphs CLKID_HDMI_TX_PNX_SEL>,
+					  <&clkc_periphs CLKID_HDMITX_PIXEL_SEL>,
+					  <&clkc_periphs CLKID_HDMITX_FE_SEL>,
+					  <&clkc_periphs CLKID_HDMITX_PNX_SEL>;
+			assigned-clock-parents = <&scmi_clk CLKID_FCLK_DIV3>,
+						 <0>,
+						 <&clkc_periphs CLKID_VPU_0>,
+						 <&scmi_clk CLKID_FCLK_DIV4>,
+						 <0>,
+						 <&clkc_periphs CLKID_VAPB_0>,
+						 <&scmi_clk CLKID_FCLK_DIV5>,
+						 <0>,
+						 <&scmi_clk CLKID_FCLK_DIV5>,
+						 <0>,
+						 <&scmi_clk CLKID_FCLK_DIV5>,
+						 <0>,
+						 <&scmi_clk CLKID_FCLK_DIV3>,
+						 <&clkc_periphs CLKID_HDMI_VID_PLL_DIV>,
+						 <&clkc_periphs CLKID_HDMI_VID_PLL>,
+						 <&clkc_periphs CLKID_VID_PLL_SEL>,
+						 <&clkc_periphs CLKID_VCLK_DIV2>,
+						 <&clkc_periphs CLKID_VCLK_DIV1>,
+						 <&clkc_periphs CLKID_VCLK_DIV2>,
+						 <&clkc_periphs CLKID_VCLK_DIV1>,
+						 <&clkc_periphs CLKID_VCLK_DIV1>,
+						 <&clkc_periphs CLKID_HDMI_TX>,
+						 <&clkc_periphs CLKID_HDMI_TX_FE>,
+						 <&clkc_periphs CLKID_HDMI_TX_PNX>;
+			assigned-clock-rates = <0>,
+					       <666666667>,
+					       <0>,
+					       <0>,
+					       <250000000>,
+					       <0>,
+					       <0>,
+					       <200000000>,
+					       <0>,
+					       <200000000>,
+					       <0>,
+					       <200000000>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>;
+			power-domains = <&pwrc PWRC_T7_VPU_HDMI_ID>,
+					<&pwrc PWRC_T7_VI_CLK1_ID>,
+					<&pwrc PWRC_T7_VI_CLK2_ID>;
+			power-domain-names = "vpu", "vi_clk1", "vi_clk2";
+			phys = <&hdmi_tx_phy>;
+			amlogic,secure-monitor = <&sm>;
+			amlogic,sysctrl = <&sysctrl>;
+			pinctrl-0 = <&hdmitx_ddc_pins>;
+			pinctrl-names = "default";
+			status = "disabled";
+		};
 	};
 
 	thermal-zones {
-- 
2.56.1

