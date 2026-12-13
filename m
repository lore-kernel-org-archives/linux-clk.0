Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156290;
	b=sP9kxE9SWH9tZOly0K3eysxHVarYMWXOV7h+NSIUmCuoEfSE+H1jUCNUmVgnXiqBC2/H
	 9ELCGmemyGp6czjeZKXX1k4lZuQt4tl1uCV1t+lIC9ooh3qFybAulnhv7hJUI5RE8uGCf
	 aalYrfsLavOFt1F4L80g4/Mdhq0N47GT3bmGTUHU0BPMhcvSkXo1d38KCNIATNQFEGlnY
	 j5aW00e7fQftpeGZ4oW/I2XJhYH/um7c6zJa34FNZZgFx5FmSdysfH3HS1UKUj38iXUql
	 dhf7azoBPq/06NUmG20M0JVxoehyj1M/ofZDvR1RHQEKj2o69XbYpaPwn5AV0yYc9oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156290;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=beXxR+TeVVpqhj0mFjzs1hzEovZ+wbnD4xpD7KIAeoE=;
	b=CdqF38KAr47MlpZKQPkuN4CubFZQo0PUqI3W8mIuKUAua7sFDbK4w9DmIw1RDMbt7sna
	 i65Yw6C12WTw3kDMOaGuDeu4pBfA9kBv+Xj2yD3eQuZzr6X/726T6RXyHs9J3/i0YhS5R
	 WTjWA/oFHwWlRkdL6jGt0VeMmLeQ/+EwhqEnO2J4VH87DaQ7v4T6X2DA9/Dvf01FWBpdd
	 3g3ex/cf1GRzT5u8gUsx474/4zIvGnc8j8rD4ac/cwfnywjV6w9pPM5Ja5L7d69zX41pm
	 L7TZVIDWlPGDT5oLX9gg3qlrSPyJEQVqa/4mrBH/A9VbZieZYnPq+QWA/Ut0gIwx0tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88233606AD39
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 10:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88233606AD39
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so23298675e9.2
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 02:04:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156288; x=1797761088;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=beXxR+TeVVpqhj0mFjzs1hzEovZ+wbnD4xpD7KIAeoE=;
        b=KOseexTo+uBRMILosJWkLxTSQPiwsrc+jTYx9IoDd+TpwQo0pJu5A0iQQnRjmDJDnd
         RXM43ZH9eeWYnGE521UC7vOgVP4B3rM3H1cnof15E4btL0JA0tV3asl4XpFrgumtEyjZ
         Oa7NyZP3lqRZ62Xxqjw3aZIys0DwDGOiWlh5e0iZaozwpgG42hpzOhK7n/jZoqPMYwjs
         3247YJqH/jRJBFwAlnfuwoDiZTeCgzP0bqjLWy6WhDyLD4WQALvpHzN8/S1aApG3nAOM
         bynYl+8WRJC/EG1c3LfJGSWlR/JweIyNz5SjKd86jHxELApq8PBf9RxhuDgWDzIrC9oU
         qIEQ==
X-Forwarded-Encrypted: i=1; AL+hErEgBEgYrWQogtmTcrm0ZYGOi/sLztCcJ1IFmwn1S2y4Mt01V1YE4HDefZ6TTDqomC2dORP5nNnsUzY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+eyeuUu3NJF2XXB3FWumX+CLkSzGInO46FvbptrRMla8aEw31D
	SpBTnNj4VIzkcVJnvlPGi9TuMDy50NMKnoxspoOLpPDtfh2MFN442Wa2
X-Gm-Gg: AZFdTZdKKG5giA9G6GE/hb+r4QlvwHemSFNK8YVtsfwQ9AmCA7nazYXrSwU9BWSWqI4
	YyVCQB9QJ4r7UUVcFJCYm0y1zjyHB+itBSMXCWs13E26dcwVWueX3WQAh3wNHg+B8h5lo8x6Y9N
	3SLr4wcoAerz9p/TjeplaLcNLa3qRORBzIuoK1LuRlJzuGPml+X8EuMG2ve8Oxp31D8yYTvhtWI
	CyARD/lEjyzJfC0TeanNnHy7ycbqiuPXOwSn1DRDc5whVkiLSr/OTID+Oi+1gNz/qhSado3+DLs
	FdPJTQu+8Pu5rjSuGmfGm9w+od16vgIEGMEKzeaQP8jAA1SDqRjc7+wWpcn7feHEiWc1cElBCud
	MTtb1Io+xEuQpzqeAf/cBJm4oLdk1nSGVU3/Y9t7nfdctUQi7t2US6tMtsPTVB9J0GFKmPlBT9G
	CresJyRnFXP9De+mIIeCxopMd8viI/uGIoq7MJGfSiByAG6SEd43NF/RJyQE9e2DCHZoKvI7rVD
	1bNfN43BkCpqYqsrE5kYBnsenwL1IP4Whet4FLVyg21dmXBcJQXaLYfqAzE0P5J7vFwxdPjVgjA
	atajH8H3lLfiluAXYPEl9DK9FYxuWR1QMY2ZD/yiNlogu6KWUt4pij+CIt4PPLVF654jfvQFbOW
	JvNTK1dhWrOIGUm/UpeT5uiu9SGpIAhRfUhv2dWb3JqwP0g==
X-Received: by 2002:a05:600c:a07:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bc368bb958mr58561895e9.28.1797156287958;
        Sun, 13 Dec 2026 02:04:47 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:47 -0800 (PST)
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
Subject: [RFC PATCH 21/22] arm64: dts: amlogic: t7: add the Mali GPU
Date: Sun, 13 Dec 2026 10:04:20 +0000
Message-ID: <20261213100421.907799-22-tanure@linux.com>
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

Add the Mali-G52 GPU, its OPP table and a GPU cooling map.

As on the G12B, the GPU is cache coherent. Without dma-coherent, it
reads stale data and its jobs fault.

All OPPs keep the 860 mV set by the bootloader, as the vendor kernel
never changes this supply. 285 MHz is left out, because switching to
its fclk_div7 parent caused an SError.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 64 +++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index 43c4a2f5ab94..89561a07616f 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -242,6 +242,35 @@ scmi_clk: protocol@14 {
 		};
 	};
 
+	gpu_opp_table: opp-table-gpu {
+		compatible = "operating-points-v2";
+
+		opp-249999996 {
+			opp-hz = /bits/ 64 <249999996>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-399999994 {
+			opp-hz = /bits/ 64 <399999994>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-499999992 {
+			opp-hz = /bits/ 64 <499999992>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-666666656 {
+			opp-hz = /bits/ 64 <666666656>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-799999987 {
+			opp-hz = /bits/ 64 <799999987>;
+			opp-microvolt = <860000>;
+		};
+	};
+
 	soc {
 		compatible = "simple-bus";
 		#address-cells = <2>;
@@ -921,6 +950,33 @@ hevc_tsensor: temperature-sensor@9a000 {
 				#thermal-sensor-cells = <0>;
 				amlogic,secure-monitor = <&sm 5>;
 			};
+
+			mali: gpu@400000 {
+				compatible = "amlogic,t7-mali",
+					     "amlogic,meson-g12a-mali",
+					     "arm,mali-bifrost";
+				reg = <0x0 0x400000 0x0 0x40000>;
+				interrupts = <GIC_SPI 146 IRQ_TYPE_LEVEL_HIGH>,
+					     <GIC_SPI 145 IRQ_TYPE_LEVEL_HIGH>,
+					     <GIC_SPI 144 IRQ_TYPE_LEVEL_HIGH>;
+				interrupt-names = "job", "mmu", "gpu";
+				clocks = <&clkc_periphs CLKID_MALI>,
+					 <&clkc_periphs CLKID_SYS_MALI>;
+				clock-names = "gpu", "bus";
+				assigned-clocks = <&clkc_periphs CLKID_MALI_0_SEL>,
+						  <&clkc_periphs CLKID_MALI_0>,
+						  <&clkc_periphs CLKID_MALI>;
+				assigned-clock-parents = <&scmi_clk CLKID_FCLK_DIV2P5>,
+							 <0>,
+							 <&clkc_periphs CLKID_MALI_0>;
+				assigned-clock-rates = <0>, <800000000>, <0>;
+				resets = <&reset RESET_MALI_CAPB3>, <&reset RESET_MALI>;
+				power-domains = <&pwrc PWRC_T7_MALI_TOP_ID>;
+				operating-points-v2 = <&gpu_opp_table>;
+				#cooling-cells = <2>;
+				dma-coherent;
+				status = "disabled";
+			};
 		};
 
 		vpu_hdmi: display@ff000000 {
@@ -1135,6 +1191,14 @@ gpu_critical: gpu-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map-gpu {
+					trip = <&gpu_passive>;
+					cooling-device =
+						<&mali THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		hevc_thermal: hevc-thermal {
-- 
2.56.1

