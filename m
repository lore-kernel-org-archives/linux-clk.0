Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161117;
	b=EUbHVi0DaYuLR4jvikWc1u73kl0wqacJrqzy5i0s0nHHdBYWvtSzkosuXL9n0/MDxZZM
	 UsDWvVb9pGzSPtcXwNSKzLjTH74SOWNsvRxflnffm8JjY9H3MMuX6u9k6080Afe9iXpG6
	 Qi+dhn6Bp2f6MAHvU/70MyaBZjePhY+eLeI3OuW14evHQTa3thFTDpf+ECZNwxzsadlD3
	 JmuCNFGUHOeJUqrgrjRAA98tgj+mzOCH6Al5IbDxUlCsI0bVhbulddDhZtk8mdIRHAEn2
	 hbOP4k1Z86MzG5s3wOcHwFD32QXWI1NHFkDk9uBqDhx4qzd/xCb3H6IhIR9xUkzID5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161117;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aeiWt67KCHaUurb6f+ON85q/VdcBMSjUOfZKu4u0K6Y=;
	b=B3Y0gB/y5zqxS5WGfu1UsN1WIKqDp6kvZCgq8R57VEMtID4xVnTG4pCJtB/kGpm0phIQ
	 8J2byZHh45zYVF+NKa3RH67dJ60uoNRF7kImPZu3z0B3T27tXrE4e1TfoqBAMHwW1Jafa
	 HFS7ejzlecJgJo5anj6zc9/9OsEfvgTJumrluQpg99oPaipPVBGkUHKKXoZz4TaAbzdWy
	 UQrM3REu1WV92k00qVgY1EbQ1MjS5UEUnxXQtdb8SNPRmB9y9DhfHUxP1r20Ag333qAb1
	 dZd/sGrYCfQ97s+SU5IEcw0FGYt2b+YdGdcaCgKYSwLgl0CjTfBDbctPe4ZXCHwcR4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE9660A2608
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 11:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AE9660A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so18283285e9.3
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 03:25:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161115; x=1797765915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aeiWt67KCHaUurb6f+ON85q/VdcBMSjUOfZKu4u0K6Y=;
        b=G6N6X5moarBeBZZ8HjsAm+GGE2HJz9DvfGtpAu47ndgIQlxiIFLFLtlerQKYJuH+9G
         h0HpVSa278P3r2g6iToZ4qRzMN5WaS8i2cLA9VAdavzoisBj1Bqy4w9N5HDIhILV/29g
         TZK+fnpPlUfngxqns8Q0hJstoCXCwThVYwEg521rZIc2ZjzxGww7EFo1/aGBAm8ntzX5
         TYZl0zasuTQhD0yG0ke/jLTjiJlJd07AlEMTxKNkNCjbSNu3zXvSvfnOkJmFAXHI4rgD
         vBI0/zefBC2IQkri3hgUE3jz2d76Kc+GcIIBLYYoXpn/4YT7j/RyQKLVdh+U+wfXVFQm
         t6pg==
X-Forwarded-Encrypted: i=1; AL+hErEXoKHAW40wL0ngMWfoa0C2x7jmDMtyyvkb/0gYLRGAvsEMbA10Z4ltlhC1W+evQiG6uSte4ttFIlI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoOi/3lNxrCLbwBSTz+h+OWLdMlILpilcA1Wh2l7qPQ3TVMmBX
	+LSYvX5lxjnLPoES48QxSgZyapBYKbiYKTwplVYGONE4j83gGu8TdCwq
X-Gm-Gg: AZFdTZdj4IVcbGQ4OD/W4O6xDFy7H1bKYTWFrlXZvWUxdIBx+aSgwLb2Gu31K1tc1Gz
	PXOAajqppq8EuJcb6lcvIS1olvoGjBVtpwGUjdoGCTMlGvCgkwPG5pyB0nAgjroXoX5rfxkMRte
	GIc+ib3W2plfz3vpf3aoeeYMbKDNJ9qOS+GaDg7ORnYajanFytvmpnNFEIYjEkxjZX0EgY7RHZc
	Y+i0iCgUchZRmHQ1MI5S83Qyfe6G/bE3rWc4YaIp0yJ5RJtiJ1XmQrvUiLbYsQtfBd7TpjeD9gS
	I1RFYjOGteyJwbVWvuJIrrjzjZ/cAJ2vhD11UMHuEngTiRJu2Kes8+ULIkieqqNjAqKSpvUnsLN
	E4hvUT9G0HoyA8EGMkMkPjf/JKQkuhxr05mVvY6yOPG05ebk78hjefhTVOO0Lovz2hlktY53nQH
	r1EpExvUwBcqz6hCf1NfEuOeJT+eJa/zJ32VZUIAuYHWFXB344KdZ/IZIQfx3JgqtJZ2l7ANKjC
	JI11STOeY+v1Ukgf9qay8PhyLrOeuOJuTw94ctrswBexTM0FZAXWznh7erUjSEoziBzFc8XoywQ
	DQAmrLUIOT1AsnRMpx742GkbdOEdhL2F6mQ1Mqi4LRDPkFrog2mxWbUkYVjnOKQw3mm5LNwut6e
	eNh7YIQUV+YotvKh5Yf0AtZMd
X-Received: by 2002:a05:6000:288c:b0:48e:2bdc:5e5e with SMTP id ffacd0b85a97d-4e5587fe349mr5543175f8f.29.1797161115413;
        Sun, 13 Dec 2026 03:25:15 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:15 -0800 (PST)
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
Subject: [PATCH v3 05/10] arm64: dts: amlogic: t7: add the USB controllers
Date: Sun, 13 Dec 2026 11:25:04 +0000
Message-ID: <20261213112510.961141-6-tanure@linux.com>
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

The two USB controllers of the Amlogic T7 and the USB 2 PHYs of their
ports are not described, so no T7 board can use USB.

The USB 3 PHY of usb0 is not described yet, so it runs at USB 2.0
speed; usb1 has no USB 3 port. USB 2 link power management stays off,
as in the vendor kernel. The nodes stay disabled because the board
decides which ports are wired and how they are powered.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 48 +++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..5e82e736db5c 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -247,6 +247,32 @@ soc {
 		#size-cells = <2>;
 		ranges;
 
+		usb1: usb@fdd00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfdd00000 0x0 0x8000>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			interrupts = <GIC_SPI 131 IRQ_TYPE_LEVEL_HIGH>;
+			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+			resets = <&reset RESET_USB>, <&reset RESET_U2DRD>;
+			phys = <&usb2_phy1>;
+			phy-names = "usb2-phy";
+			usb2-lpm-disable;
+			status = "disabled";
+		};
+
+		usb0: usb@fde00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfde00000 0x0 0x8000>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			interrupts = <GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>;
+			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
+			phys = <&usb2_phy0>;
+			phy-names = "usb2-phy";
+			usb2-lpm-disable;
+			status = "disabled";
+		};
+
 		gic: interrupt-controller@fff01000 {
 			compatible = "arm,gic-400";
 			#interrupt-cells = <3>;
@@ -624,6 +650,28 @@ gpio_intc: interrupt-controller@4080 {
 					<10 11 12 13 14 15 16 17 18 19 20 21>;
 			};
 
+			usb2_phy0: phy@3c000 {
+				compatible = "amlogic,t7-usb2-phy";
+				reg = <0x0 0x3c000 0x0 0x2000>,
+				      <0x0 0x3a000 0x0 0x20>;
+				clocks = <&xtal>;
+				clock-names = "xtal";
+				resets = <&reset RESET_U2PHY20>;
+				reset-names = "phy";
+				#phy-cells = <0>;
+			};
+
+			usb2_phy1: phy@3e000 {
+				compatible = "amlogic,t7-usb2-phy";
+				reg = <0x0 0x3e000 0x0 0x2000>,
+				      <0x0 0x3a020 0x0 0x20>;
+				clocks = <&xtal>;
+				clock-names = "xtal";
+				resets = <&reset RESET_U2PHY21>;
+				reset-names = "phy";
+				#phy-cells = <0>;
+			};
+
 			uart_a: serial@78000 {
 				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
 				reg = <0x0 0x78000 0x0 0x18>;
-- 
2.56.1

