Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375651;
	b=2+fNOxvqlnonyDuIoXLsoqXB1f9owpqqkNP/Ce5CrMy08u2bQm2DX2Fhj0H51DNnDUfM
	 mkLok+EWthesIijKqUh+0jva6+EpkGGG8Kw3UKz9BHvYnHN9efA8RXrz55bA+0IP99pvT
	 qAsa/K6G4wS/5jx5mYnPQBN0TOYUXa7tv8Cqu7SyVgANkQp9QI68OcEr2LcaFFm5jOgL3
	 0LBz5JfyZL1e/9cIt+rJqgKiMI0nPOspKlxEPFwGInkszE07yGkFoklx1EhY2Gd34UgTt
	 lJm2TESAi5TXuo9goo0spfY73cTwB/gXpZUOMyAyWJElYkEwHf/WfzYaYRR5ObMv98A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375651;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7CaMIe1+32O9X27r3lfjHcAbHiKSVCfzCa7mHfQvd2U=;
	b=b2yIPN83sLG98m5TsNuQrnn2iTz6QrmYSJqP/kksEQTCzTjxes+p+yxvrlXqXk5QZCJK
	 /+mmcLu6dFgYEW0/N/eZo/e7zFjoD43dU1d/WD/18okOzacslokoc7XWo7NfFaUmjwE4a
	 3ZbtlHuoB2gRRI3QfmJOKgobChzd0amb8D6IHSxSDzv4X47rMaBdQAib+QsbX4Aac4St/
	 YWEe9oSScLDnxNBNPBCXCmNtYEbyRgKHhyx3Cn317bvVAF7x/ZEyDC+FRNLtMULmyzq8n
	 kV+zfpM7szIivLUhQpbyORn3ZNrHJjkE6Eob8zs5tqvX+d0UQb8PJEi1GuctrTl8AtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0AF3606A681
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 23:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0AF3606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so10666815e9.2
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:00:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375649; x=1797980449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7CaMIe1+32O9X27r3lfjHcAbHiKSVCfzCa7mHfQvd2U=;
        b=DlS4JVK84ulcgE6OqDwIFzJi6V+uqfbX63Lu7p1qtjWO8ToQDIfu5ewdac+E536s+U
         CC9cy+kOhX0CW2tjy4Fw0Y8m932JDCVnNQP/1axtp5cQe9/ADZ6wQhOpzBBozM6VO+DF
         zIaaFmCxPCuRq4oZlhd4eXUAqiy74U7iXhzpR0uDv8sUf/4oXvCF23vub/ilmxUP2clZ
         kJ4ysHRWq6Q3u7/Ch4aUXuKwTu6W6R0tO8I3WpsKfXCkeuU0Ozx46GIZcuM+MNlNc1P4
         L4QoAzQEN8KaQlvxCQh6oLCSlyrONox64bH/VeqldPtv49O4Ogy6catPVDhBOgHMSS5Y
         V3VA==
X-Forwarded-Encrypted: i=1; AL+hErEOkzMwPUb1avaLRhl1y1rG6RKETOJ+16iUaWZX1TJTPLHyVTX5U1pY0COvVrC0h4Og8GfICiXrFpg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJditNWxZ3/3PjU7EYJ5c/7wVeH2kNxqfV9Mg+5A9X1VitmPjF
	n3f2olTdlyxDfy6aKRKuJpClCF3dxNmcNeMTnRzANE+6w+aUxx7r36Zf
X-Gm-Gg: AZFdTZeyDQQbz2yB3sg5302XCsuOYsRJcSVbguqn4LnngSVm9Cowrw0gEqmYwhjVy7k
	X+bpvo8akbcka5m4HrznnT0fUqZ0DFAZJx5VmC8DGHF77flfYYOfQPQjtndkwyIgAj5FSJVVxV/
	0tk9I4PGhwdqRyujzI03Tm7Y3KxRFj/K7s5YKE+Z0SEImqxNMWyW09U4lecpUgaFgigG16mQDyc
	Xb6y0Y9U2e4IbUWp9MSzncKDVSfxTdtTlbVyoZYBqFavATI4urdTaioA+lNFKDgE5/yuGx1tWq7
	A31AIEzlUDiflAFSEl/l57zrQj3ljZ9a48y/1Mjrao2qpfyEocPZxTguPrqzbl1kE7OXNsxFVa5
	t3ep5ccdgHbYm8KVULgfNw/l9/2G9gBXa6MdFVWfswhY7a9OspTAc7o1ON4IMGm2sA/j3079coS
	4RQZgM5B788jxMeiaHEgK66mKHqAfyn3lJ6uLchtNugt7a4dbXt8DqgdzV8WnuvZCqIzCz6g/86
	VNxFEpCSjMCdVvWNLPr1g3BE2evoWjZ4cI3Sdr+NprIgoopMmPRoc6Jc8tR5RPKdGWM21bQPpaR
	QTovIQtGCGY1PkqCqV9rqSTk8JnSMu1ViWVHmOzOh1Y+Bt/0fMlG5M1Su1yHEyw73/MPAhR/ywv
	i1m/8ok62loR/bIv+WHUBUFOJ
X-Received: by 2002:a05:600c:698d:b0:4bc:9068:fc57 with SMTP id 5b1f17b1804b1-4bd92d1f41amr11884855e9.14.1797375649005;
        Tue, 15 Dec 2026 15:00:49 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:47 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 6/7] arm64: dts: amlogic: t7: add the PCIe A controller
Date: Tue, 15 Dec 2026 23:00:36 +0000
Message-ID: <20261215230037.460215-7-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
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

Describe the PCIe 2.0 x1 controller of T7 and its PHY. Both stay
disabled; a board that enables them must also give a DMA pool.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 39 +++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..bfae79fd4bf7 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -247,6 +247,37 @@ soc {
 		#size-cells = <2>;
 		ranges;
 
+		pcie_a: pcie@f5000000 {
+			compatible = "amlogic,t7-pcie", "snps,dw-pcie";
+			reg = <0x0 0xf5000000 0x0 0x400000>,
+			      <0x0 0xfe02c000 0x0 0x2000>,
+			      <0x0 0xf5400000 0x0 0x200000>;
+			reg-names = "dbi", "cfg", "config";
+			interrupts = <GIC_SPI 141 IRQ_TYPE_LEVEL_HIGH>;
+			#interrupt-cells = <1>;
+			interrupt-map-mask = <0 0 0 0>;
+			interrupt-map = <0 0 0 0 &gic GIC_SPI 143 IRQ_TYPE_EDGE_RISING>;
+			bus-range = <0x0 0xff>;
+			#address-cells = <3>;
+			#size-cells = <2>;
+			device_type = "pci";
+			ranges = <0x81000000 0x0 0x0 0x0 0xf5600000 0x0 0x100000>,
+				 <0x82000000 0x0 0xf5700000 0x0 0xf5700000 0x0 0x1900000>;
+			clocks = <&clkc_periphs CLKID_SYS_PCIE_PHY>,
+				 <&clkc_periphs CLKID_SYS_PCIE>,
+				 <&pcie CLKID_PCIE_PLL>;
+			clock-names = "general", "pclk", "port";
+			resets = <&reset RESET_PCIE_A>,
+				 <&reset RESET_PCIE_APB>;
+			reset-names = "port", "apb";
+			power-domains = <&pwrc PWRC_T7_PCIE_ID>;
+			num-lanes = <1>;
+			max-link-speed = <2>;
+			phys = <&pcie_a_phy>;
+			phy-names = "pcie";
+			status = "disabled";
+		};
+
 		gic: interrupt-controller@fff01000 {
 			compatible = "arm,gic-400";
 			#interrupt-cells = <3>;
@@ -624,6 +655,14 @@ gpio_intc: interrupt-controller@4080 {
 					<10 11 12 13 14 15 16 17 18 19 20 21>;
 			};
 
+			pcie_a_phy: phy@2a000 {
+				compatible = "amlogic,t7-pcie-phy";
+				reg = <0x0 0x2a000 0x0 0x2000>;
+				resets = <&reset RESET_PCIE_PHY>;
+				#phy-cells = <0>;
+				status = "disabled";
+			};
+
 			uart_a: serial@78000 {
 				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
 				reg = <0x0 0x78000 0x0 0x18>;
-- 
2.56.1

