Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161122;
	b=iiwnNj7nkT6IFHF3K5Zj7ZkMeM8AsnadbTslMzVAb/h3mEcFX/CunsXg+QaSLUkJ31O5
	 LW5Jp3EYt42AWoWpbIyfnuyZynS3pCIQ9rM2WmzL0JaoNUSTx+PP/UDZqDNyyBV2jPfzZ
	 c/S4/NuzdsmUZWPye0aWL6tmA61hfvLXGMMPobzjsxItxw6ugXZkr+X3fjlsvFU5DdI5M
	 zr2hs5hamzfdrpW+oDQMc2fy3pX+NsmMPgqG56AGea9Zu9lZh4fHxnN/YUMo+/JRyARch
	 Lga/KCg2ZkbqQk70h4//CWBp1+Omh4fO8ZE4C7+Lde4x5smRv7bjxNsqjSdA0iJM9dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161122;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aHbE1qEEDOEl0UDcDlz095XZ5fVnAN95pJMqZ28fl+U=;
	b=pbtN+SnETHUH0131LJ8lkLxueyIHG6EvUsanMtr3dgaTZOOBHKyxQd+GEk1C7QX5iQkR
	 A3c0oXuLBGXHzUD1s8IUlL/tuAHEcgEgsSJahCbU1uuDgJ3NclXaCCHRVh6vosQ6dRZd/
	 SilyG8OfKEd2Kpvct6aPk0fpm/ZTBivPrxPzNyuLR0Qlq19ZNQ+LqmomjYjt61xx7tg8S
	 b9ziXjRUiLVGNT6JolPoIDER8PQzcAAJra1yjIvlcLwGBhh3xJmBCZQhlw0mmo98JFlBe
	 doYrmkXRsOcHtUj8gzcgFIPsjy6xVaORXy2hntKFK3d2+T4y9d8WulNu3FOsT2+vVEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE1D60A380C
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 11:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CE1D60A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so20517065e9.1
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 03:25:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161120; x=1797765920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aHbE1qEEDOEl0UDcDlz095XZ5fVnAN95pJMqZ28fl+U=;
        b=ZOM9u7FO2oz01xeH4DOUcQ4xX6/LlbGBFAMaq/32jCnk5CMyJziXH6AqiO/7Hm+T0v
         UaSetmqm+tl/5AhFS3jvNUJb7kQpUoK4Pl4KUeDAzl4kKVbk9I7vfQ3vmq+DQRSQmANA
         aIV3GE9i3/O2RXXEKKucWE/fvZ+a/jVyut1kECAioXVemMoUp+nrzBQkwfSlBFaTuUiS
         VpfETVR8NOBbDL817BcURxdCx+i2lUs9uk7Lpj3hqdjFsTqTmJwodqNL0Cv2g6wTiG7U
         jsW2a+63GlQ45d2ELax3HsMfF1a1fo8+6TrZPd5jQ1MpIhSdrJg2Mq9Byqmb4XnBp+AW
         R/dw==
X-Forwarded-Encrypted: i=1; AL+hErHQjfLG6V658mZj+yx4FHTOKIQYusX/VbQG0xnCQyfshV4LhHrp/Gqcz2e3E1UnXYMFn7jO331hs+U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DygqNE78ir04zJl5BFsde70WquaYgxYj008eYPUViF1m9A3gV
	soQorHmc3uaTtK5HrrQ7wu4h4N9Beu8JzTltxrX9FEOzv070cRWDI0Qb
X-Gm-Gg: AZFdTZekQrQfQVv9RDh6smark+rd/dmSeoi4nDomlZ3iokrKcu7fSYja5ykGQoX68ve
	ze/kBdBxNHHLxEZStlkc9JgsLVpmHvf08xUGdamFUK86VsBRr2DvZziJnH8L9s4rkjRhRzsYF97
	O+PtnIbqlHzJG+rhf51M1ak6vCQY5fwaAPJNcPQ39W0g1ZwnG4DRUdUfxR5VCZKDkTN33xu86AC
	jLlR3FZfb3Yo36t2jCWL4rIn1kV2cJ07eP2YeO1EkEhWDVmFQtcNMqR977B5g6LYH+Lpcsv7uQ2
	82lxicsaZz64AkqQt3pbdC9V5a5qaAHXqIor83PQAMjLibDNIBOUX4V7yoJpXhS2Wk3v4BKBi5I
	SdTDGDT7RHwgSd9rwHMayqML7pFEgUfVGFuvsssoESNTskWBTDaQeZFQ698irv534dF1KPR/S3s
	TRky3YXNwRjp/fYpTN9ZBFu+0Y1i02APbA9HyTzPcpnUXMvRM23M0itnH9i7m9bHOsPIgkIub0M
	Y3GV94VpK3G1VtGi/FfO3gkbNPB60Szru0fxRL2qibdU3UyLCRVX0rsTVhatU/FMa2ffgg82LMa
	FRJYrBnPOzMr5Gz22gejogGOKSAkoLYsTbUtsULcXrHlVXdbLBti5K6lj4URJJkn/uOnbKZNK0X
	Nrb3KNULC2613a8Q1na+qplBj
X-Received: by 2002:a05:600c:294c:b0:4bc:283b:f4ab with SMTP id 5b1f17b1804b1-4bc3199afc5mr66405825e9.18.1797161120394;
        Sun, 13 Dec 2026 03:25:20 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:20 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 10/10] arm64: dts: amlogic: t7: add the USB3 PHY
Date: Sun, 13 Dec 2026 11:25:09 +0000
Message-ID: <20261213112510.961141-11-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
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

The first USB controller of the Amlogic T7 has a USB 3 port, but its
PHY is not described. USB 3 devices on that port connect only at high
speed, and the SuperSpeed root hub stays empty.

The PHY is the USB3 + PCIe combo PHY, used here in USB 3 mode. It runs
from the 100MHz PCIe reference clock.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index 5e82e736db5c..32e41c14b3ae 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -4,6 +4,7 @@
  */
 
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/phy/phy.h>
 #include <dt-bindings/power/amlogic,t7-pwrc.h>
 #include "amlogic-t7-reset.h"
 #include <dt-bindings/clock/amlogic,t7-scmi.h>
@@ -267,8 +268,8 @@ usb0: usb@fde00000 {
 			interrupts = <GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>;
 			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
 			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
-			phys = <&usb2_phy0>;
-			phy-names = "usb2-phy";
+			phys = <&usb2_phy0>, <&usb3_pcie_phy PHY_TYPE_USB3>;
+			phy-names = "usb2-phy", "usb3-phy";
 			usb2-lpm-disable;
 			status = "disabled";
 		};
@@ -672,6 +673,20 @@ usb2_phy1: phy@3e000 {
 				#phy-cells = <0>;
 			};
 
+			usb3_pcie_phy: phy@62000 {
+				compatible = "amlogic,t7-usb3-pcie-phy";
+				reg = <0x0 0x62000 0x0 0x2000>,
+				      <0x0 0x3a080 0x0 0x20>;
+				clocks = <&pcie CLKID_PCIE_PLL>;
+				clock-names = "ref_clk";
+				resets = <&reset RESET_PCIE1_PHY>,
+					 <&reset RESET_PCIE1_APB>;
+				reset-names = "phy", "apb";
+				assigned-clocks = <&pcie CLKID_PCIE_PLL>;
+				assigned-clock-rates = <100000000>;
+				#phy-cells = <1>;
+			};
+
 			uart_a: serial@78000 {
 				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
 				reg = <0x0 0x78000 0x0 0x18>;
-- 
2.56.1

