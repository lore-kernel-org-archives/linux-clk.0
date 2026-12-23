Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031102;
	b=yQYprflyDrKYVEa1iAjJot/4Pws+8ggX8XoGCviTec2fpWTlHLk/BiTBItQLACywmPqy
	 OhWmN1PyHR2LsQhbQExyhlfh8KmJCPB6BLFqZ5W/9t9AmYd3mr+h1k38RZBdrdPGlsC4l
	 1tOJcZpVDqXKZVcpxkxQYLFH5xIwyuztkPhn/E7k2KyRIIVtEALbgF95GQnkObc4iMBvX
	 uyXXRu0Mi56poXsa0d89gXtHZdV3EROD6GVsSBh8DVaZDOWDGh5fuKHTYUhDAmZXET5wP
	 +sY+RZlaAVRlOSf/wUlQKhHj7kL+QFoQjAyzH3WVIgRCUOwTzgpJx0WEyZEAGWcqvSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=xISLysg5ypuKTCx6RaoMfDcn3X5WtH58VZ1vnNdyc3U=;
	b=jHH/+uLWPpMIEJGOf1UcylXOSmNJNhhCd3MEM4wOsyevbu+QYkoqZzSxct4/51qzA2Pa
	 EtyerWYY88B+Ih3lGFreijMrZA7wvptjJvlHhndQMKN4zezEIoTNJbx4JeASIPBRKPOPF
	 hD2YRXh3rT7VlE75lrXpOLSaruxy1DAAzrEYa5l2ZP4hP6CjJ3VuWyUNum2YWeitBiLSX
	 DFD8zj9lDEcCeSY1BMfXc+0fYofoOiY/Rpgi+JmzTOLQguCwmAL0uMaSTNYlr8w2kK69N
	 ksgc4r1NJNHta0UWytGvvsdLyFtsSPPs+VffvpfIzXShS/+PmbvgyXauZ8ce7gmGuWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rqyW/xWB";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC3E606A68C
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 13:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAC3E606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rqyW/xWB
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso1123414f8f.2
        for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 05:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031100; x=1798635900; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xISLysg5ypuKTCx6RaoMfDcn3X5WtH58VZ1vnNdyc3U=;
        b=rqyW/xWBiKLOnGuNvyLbbhzaPh+8nT3xIZzUIyxCjMuO8ecEpAQyMs4toMRR38xHgm
         Fppul7bfRcvtdDtWOyJjN8AeqpZdlQA0109dtPYurKOIDnhUpSzXKySv1fHYMXpIgBkM
         vDe2OOlMNbbR2gT3BcSxBa/H0fjCghMQLbkCtmBKSomPoe/fwoEU2fxhqn/UexzW+Qbt
         IpVWIRK8RCCYBEhWDdVZfwkSQ291zmh+G2ZngFtPfcru5bl6mATSjA5GyUU8kKXA5pQE
         jqn3M8JqTXIaclutbNTtNzbxDtOCkWSbIhzSeV4TgIDDHP/Fs7+pOKjWQnkDNKjf1qmI
         O0/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031100; x=1798635900;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xISLysg5ypuKTCx6RaoMfDcn3X5WtH58VZ1vnNdyc3U=;
        b=TJue+stTd7f1a/0lTrXC6gv3ov/dXzpubhOJzgcEYCt+NnxXcMrcy9vqLP0coAalYM
         nEfD/KdzpTXWLjipZ/uUg+bSj+Ddb2ARTEyYxQs7IRvqxUjsHJ5NjAl2S33omNMohyN3
         6myIyfu33lR7xljiIFuGnhgiEUqvbNM9qJvVR+vzJZVK1RpvDAeQXstsnxiF3M8CwGUg
         ieW51UPKEHeSe1x+5ZMRKbriq7FvCjG7pktrQb81Pvn6b12k6VSPKjKtYWZt4VTZj5Z5
         H77SuH0DUc+5UevjJvJIoMG7hQhNvv54vzf2p8jn9Mcr0XZOMpZccDZ+8gLazgztDqXX
         pwLg==
X-Forwarded-Encrypted: i=1; AL+hErHJhR9SDWoSTbPQRuRwMvBds9O5VUUQWo6/xKaeCzcQvFMWyGl8sr6g7qrnP8DjGwD37HhKRDEmv9c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzMc2SjdKVeQRT3VI+4ImnyxiuD8IeOHbFhfc4M5QqD6YjOxC8
	qb5qJQsXDNcvHgmpnchuvpa9HhUUrgLnJiEvw1UVbDs4MtOyd6lTJycG
X-Gm-Gg: AZFdTZfChS0AEOwbf2n3F+I32h5X7MwIrFrHk9wQdYO3228SYpRTgWu+cWcD+DOIe/P
	7tfS2C8OVh/sm5mf2BaroApmQxisFz8P6FVTNNfUEkIEvSx8vGEhnRgbH1TxhVDbyfGPHp54oPl
	ZXYZfyq3uLDHyKERXapFf1/1ju3HjXyt8xoEAaj1onuIEnDa0iez2cC3P+uqNI/9j+I1p1alrzm
	WsgRIj7vhftUh0O4O+a4SUGeKJCIMx9wjQYBhumf5WEdtsmimx1JlKqSjOzK2Sv9L90T7V1pOeV
	7KdOXK/vN+hkJ6vCqLYkNOYRWt+f5Wl1r/O8WkCNL+nwPLoOz3zyL3UPGfsgtsS6U2SAR+euySk
	MYFyRoKZ+/LlJMR72BG1PEqY7U3+PUl61Sru6b1rmsanMIt01rIDxOQbmSo1lZ3weXxtxMbZaUw
	+hfM2ajeUVyrRDzCAD2PDSVrCprckgfp3To3CkmSd7Sg4ULcir/Mm746won2XgIovTB8lvOHkSg
	rB+1kLYHe7HQH0iXadiM7gVBsRRlZD7btJkZ/jQkfNCWL+nt0H1huKHfIo6FSCnIobfN/UEv5xx
	YdNRJz+C0WYrg0ktVwXHm+rO/kJlo8gWU4nrRGst9TD9BkYC6vYf9Z2+OQAzn8Gd+caLVycToTA
	UXkaukbEM82A5Y6SlVqJB47ey90llvVw6
X-Received: by 2002:a5d:6608:0:b0:4a6:bc53:246b with SMTP id ffacd0b85a97d-4f00dc052a4mr8538629f8f.30.1798031100137;
        Wed, 23 Dec 2026 05:05:00 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ef87:d8d0:a09f:89b5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm13885302f8f.48.2026.12.23.05.04.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:04:59 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Wed, 23 Dec 2026 13:04:24 +0000
Subject: [PATCH v2 3/4] arm64: dts: renesas: r9a07g076: Add GMAC1 node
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-eth_t2n-v2-3-be26813350cd@bp.renesas.com>
References: <20261223-eth_t2n-v2-0-be26813350cd@bp.renesas.com>
In-Reply-To: <20261223-eth_t2n-v2-0-be26813350cd@bp.renesas.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: netdev@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798031095; l=5172;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=sZSxN/6ZuUjBv2woTUO8Zqznr6CXNMDyEIvv1MrRd5Y=;
 b=CSxMWMYQ0P3u+R8YwOOpiqQN4krMt3yEHh5nVKqYssXeST6IPdm6Bjlegno5lsNwYk024tQQq
 1RHIXKurH9kBH6h9ae0fhkE3Gbv9rm/ffyjNnivymisU6Bgxbq3OyS+
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the Ethernet MAC (GMAC1) device node to the RZ/T2N (R9A07G076) SoC
DTSI. The RZ/T2N integrates three GMAC instances based on the Synopsys
DesignWare MAC (version 5.20).

Only GMAC1 is described for now, as it is the instance wired to the PHY
on the RZ/T2N EVK. The node relies on the pin control settings
configured by the bootloader, so no pinctrl properties are added yet.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2
- No change
---
 arch/arm64/boot/dts/renesas/r9a07g076.dtsi | 161 +++++++++++++++++++++++++++++
 1 file changed, 161 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g076.dtsi b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
index 09044cd5f480..e2270e21dbf2 100644
--- a/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
@@ -103,6 +103,167 @@ gic: interrupt-controller@83000000 {
 			interrupt-controller;
 			interrupts = <GIC_PPI 9 IRQ_TYPE_LEVEL_LOW>;
 		};
+
+		gmac1: ethernet@92000000 {
+			compatible = "renesas,r9a07g076-gbeth", "renesas,r9a09g077-gbeth",
+				     "snps,dwmac-5.20";
+			reg = <0 0x92000000 0 0x10000>;
+			interrupts = <GIC_SPI 387 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 389 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 388 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 398 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 399 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 400 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 401 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 402 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 403 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 404 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 405 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 390 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 391 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 392 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 393 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 394 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 395 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 396 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 397 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "macirq", "eth_wake_irq", "eth_lpi",
+					  "rx-queue-0", "rx-queue-1", "rx-queue-2",
+					  "rx-queue-3", "rx-queue-4", "rx-queue-5",
+					  "rx-queue-6", "rx-queue-7", "tx-queue-0",
+					  "tx-queue-1", "tx-queue-2", "tx-queue-3",
+					  "tx-queue-4", "tx-queue-5", "tx-queue-6",
+					  "tx-queue-7";
+			clocks = <&cpg CPG_MOD 416>,
+				 <&cpg CPG_CORE R9A07G076_CLK_PCLKAH>,
+				 <&cpg CPG_CORE R9A07G076_ETCLKB>;
+			clock-names = "stmmaceth", "pclk", "tx";
+			resets = <&cpg 416>, <&cpg 417>;
+			reset-names = "stmmaceth", "ahb";
+			power-domains = <&cpg>;
+			rx-fifo-depth = <8192>;
+			tx-fifo-depth = <8192>;
+			snps,fixed-burst;
+			snps,no-pbl-x8;
+			snps,force_thresh_dma_mode;
+			snps,axi-config = <&stmmac_axi_setup>;
+			snps,mtl-rx-config = <&mtl_rx_setup1>;
+			snps,mtl-tx-config = <&mtl_tx_setup1>;
+			snps,txpbl = <16>;
+			snps,rxpbl = <16>;
+			status = "disabled";
+
+			mdio1: mdio {
+				compatible = "snps,dwmac-mdio";
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			mtl_rx_setup1: rx-queues-config {
+				snps,rx-queues-to-use = <8>;
+				snps,rx-sched-sp;
+
+				queue0 {
+					snps,dcb-algorithm;
+					snps,priority = <0x1>;
+					snps,map-to-dma-channel = <0>;
+				};
+
+				queue1 {
+					snps,dcb-algorithm;
+					snps,priority = <0x2>;
+					snps,map-to-dma-channel = <1>;
+				};
+
+				queue2 {
+					snps,dcb-algorithm;
+					snps,priority = <0x4>;
+					snps,map-to-dma-channel = <2>;
+				};
+
+				queue3 {
+					snps,dcb-algorithm;
+					snps,priority = <0x8>;
+					snps,map-to-dma-channel = <3>;
+				};
+
+				queue4 {
+					snps,dcb-algorithm;
+					snps,priority = <0x10>;
+					snps,map-to-dma-channel = <4>;
+				};
+
+				queue5 {
+					snps,dcb-algorithm;
+					snps,priority = <0x20>;
+					snps,map-to-dma-channel = <5>;
+				};
+
+				queue6 {
+					snps,dcb-algorithm;
+					snps,priority = <0x40>;
+					snps,map-to-dma-channel = <6>;
+				};
+
+				queue7 {
+					snps,dcb-algorithm;
+					snps,priority = <0x80>;
+					snps,map-to-dma-channel = <7>;
+				};
+			};
+
+			mtl_tx_setup1: tx-queues-config {
+				snps,tx-queues-to-use = <8>;
+				snps,tx-sched-wrr;
+
+				queue0 {
+					snps,weight = <0x10>;
+					snps,dcb-algorithm;
+				};
+
+				queue1 {
+					snps,weight = <0x11>;
+					snps,dcb-algorithm;
+				};
+
+				queue2 {
+					snps,weight = <0x12>;
+					snps,dcb-algorithm;
+				};
+
+				queue3 {
+					snps,weight = <0x13>;
+					snps,dcb-algorithm;
+				};
+
+				queue4 {
+					snps,weight = <0x14>;
+					snps,dcb-algorithm;
+				};
+
+				queue5 {
+					snps,weight = <0x15>;
+					snps,dcb-algorithm;
+				};
+
+				queue6 {
+					snps,weight = <0x16>;
+					snps,dcb-algorithm;
+				};
+
+				queue7 {
+					snps,weight = <0x17>;
+					snps,dcb-algorithm;
+				};
+			};
+		};
+	};
+
+	stmmac_axi_setup: stmmac-axi-config {
+		snps,lpi_en;
+		snps,wr_osr_lmt = <0xf>;
+		snps,rd_osr_lmt = <0xf>;
+		snps,blen = <16 8 4 0 0 0 0>;
 	};
 
 	tck_clk: tck {

-- 
2.43.0

