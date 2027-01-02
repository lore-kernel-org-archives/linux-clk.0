Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798855596;
	b=z2LnZxVzc+bTUeUatb3VQUB5V7AQeVr7AWI/c68vI94qJQqzxlkvudjm8jns16m3WLD+
	 ZE7mTXL+GNY+uFmOjtEQk7lyfdgEDPSA+vqFgQqrZFaaWJyw0YqzTLewmUxYYF/vwKamp
	 aeIg4e1r+bxksvMFJyGgAlDv7qIW/mzllh6OOux/ULN9AwNfHZlR4BBMGY17hAVW8hBIL
	 XJafPNn85DlH1nMPT7sNixW2RhdIosAXXtj26iv3E8fqZwPYrsIidoc2kLgw9gPVkOQme
	 St6RbI7a0pPgLw+DxKS1oec1wErObGuxjMaomaMuoOwj14t5vQkzmaO1XwRRB2UFZ3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798855596;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vOG6j75ACHWcxewqzSbQIYQ1/lR1GCLptgMGlOmfQzg=;
	b=ZkugaJFW+gmrcje4vxA4Uup8hY3JgDvYYHLNLk/W7hNnzPtDkBwEI35DCPmKbKShtCGr
	 lxITHqbMj5H2mctHeh5y02m7voZ17pMIotOkM5FiUrep/NP66YSms17DxVgWj/nPw4mQL
	 krPaTmBtMPad2sLTVzkUTyFqYruF7SLfORWEJpL51a4wykt+6KOF01xmzk0LJjk45FXLB
	 uGmPof1FeWvHLgBP3bwleTelhOIoKsMBj8BMLt3W0SIb7zlOk8c7+DTFNoZG08ZdmhS3z
	 rWlW+V/2rR2awCm5dW2cI3oVSL4XMGEJ6pUR/0wBi4i0PaLHmvK+eN0EQXTg5RySamQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hBV/2/wt";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640C7606A69C;
	Sat,  2 Jan 2027 02:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hBV/2/wt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798855596;
	b=MCjUVdgsMSKSYVtqnxVuwwkK+/91NxYNtwOwuKYWgjSXqZcte/Pei5iivKOcjfj6G0iQ
	 3ip9ztOgxEpnKWO8i1LiUzvWvb5n/c3MyMyH5JMOlfVeY98fmsf9I/lgKBOPutrYxs1to
	 +Dmnfl8z+aOtAyj9z232U66UfFuxytWV6ClB7jEkJQtGZrtD012lFAwAtYiKal2xyX3lE
	 dXDTBTCWr3GuT70ci2BX/s+ieOdkN7k4W5EdC0BvPF4ZxklI8L0V8PcOvGpX/VQtmP1Av
	 b/hHyg8aDa68pM7U4LSBGSOfKbeEgAH7AJysRNHqinEnY70pghG8rtYdcOG2xpc2CQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798855596;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vOG6j75ACHWcxewqzSbQIYQ1/lR1GCLptgMGlOmfQzg=;
	b=jiBesMzISQjHrbadyytUDEioAurhUDI0S3XpKuFowGQJtcevUfd5PRGo/cNq4DV30RgG
	 tPSECOBFMU2KDBpiAvr5hywouuIaAuO05/s0XPV+ycFKebKHoTrlBAYl+fQ8fs43p++k+
	 EweEa789Pjr/bAXd+LPBt2Le3sFBx0QmhoXzD/FGBAjmkgPQceSWE8hNBR7yQF8sg/tCh
	 gNPy4ag5LkyBdVXdsZHemS6AB2krEjyKcNG+xrx9C7adgu5D008Tqj228zkNHIqBJp7+L
	 3/gBs1oADs5iYFmaArneU1f7Ax3zY49w6QIhX1dx6BWFEkptXjbMT6t4PPd6DfoBcLQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A3DA01F000EB;
	Sat,  2 Jan 2027 02:06:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798855596;
	bh=vOG6j75ACHWcxewqzSbQIYQ1/lR1GCLptgMGlOmfQzg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hBV/2/wtpmzTYFOpfPd8bNu7YNt/0K6mXHEv29OAjW6dJal2MLF1ZIsu53hoRjE5z
	 6K0K51y0ovjnFuzzgZD+G7FYht7Jj69Le3zJowT4zuzJCeX2LwwlxT74kmnY/5AlSO
	 0cY6s6eArVmdfUn6xPQqFY6G25vko3y2OXnhfTzRvJhnqPt1RiATjqcVmgLbciIVCi
	 eEPUFPd936xRn2ggZSSguSwqwK+WiCWDAsGZWk9EqKBlRV698NahX15wrgxJbliJLM
	 TJ/Hel3prBn6KUnVReHoCvegQolYh70wxtY9E32KqdnKFYm5idTnYHk/Dt+QpFsIDD
	 DBCGGoh/nljgQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2BAD3593E9;
	Sat,  2 Jan 2027 02:06:35 +0000 (UTC)
From: Liu Yufei via B4 Relay <devnull+lyf98405.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 10:06:35 +0800
Subject: [PATCH 4/4] ARM: dts: hisilicon: Add Hi3516CV610 SoC and DEMB
 board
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
Message-Id: <20270102-b4-hi3516cv610-soc-v1-4-266fddf12163@gmail.com>
References: <20270102-b4-hi3516cv610-soc-v1-0-266fddf12163@gmail.com>
In-Reply-To: <20270102-b4-hi3516cv610-soc-v1-0-266fddf12163@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Wei Xu <xuwei5@hisilicon.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Liu Yufei <lyf98405@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798855591; l=4646;
 i=lyf98405@gmail.com; s=20261028; h=from:subject:message-id;
 bh=rniM9PZHbMleNmpUw2+QgVt2AcH3eiMdB6KIuhddytw=;
 b=YK8/bxXeygb4zS0t+DBMHZ+9vjZG5NKKZaMFDZGDHtIVCl5i3h6QaQqwkWivVSWKkbSCqPqby
 ZI4fRRIHZn3CXELHyIDiP05wLd1yyjjpjn0tEBLud57wGbV3k7/K0U0
X-Developer-Key: i=lyf98405@gmail.com; a=ed25519;
 pk=lc+pS6pGKgsSIrWd9Plh5gs4dnZRQT6qkyv+hvAy7hs=
X-Endpoint-Received: by B4 Relay for lyf98405@gmail.com/20261028 with
 auth_id=1873
X-Original-From: Liu Yufei <lyf98405@gmail.com>
Reply-To: lyf98405@gmail.com
Content-Transfer-Encoding: 7bit

From: Liu Yufei <lyf98405@gmail.com>

Add initial minimal Device Tree support for the HiSilicon Hi3516CV610
SoC and DEMB evaluation board, including CPU0, GIC, ARM architected
timer, CRG clock/reset controller, pinmux, and PL011 UART0 console.

Only CPU0 is enabled initially; SMP bring-up for CPU1 requires dedicated
smp_ops and will be added in a follow-up series.

The vendor U-Boot does not program CNTFRQ (booting without an explicit
frequency fails with "arch_timer: frequency not available"), so
clock-frequency = <24000000> is required in the architected timer node.

Signed-off-by: Liu Yufei <lyf98405@gmail.com>
---
 arch/arm/boot/dts/hisilicon/Makefile             |  1 +
 arch/arm/boot/dts/hisilicon/hi3516cv610-demb.dts | 30 ++++++++
 arch/arm/boot/dts/hisilicon/hi3516cv610.dtsi     | 90 ++++++++++++++++++++++++
 3 files changed, 121 insertions(+)

diff --git a/arch/arm/boot/dts/hisilicon/Makefile b/arch/arm/boot/dts/hisilicon/Makefile
index 5ce0512c0..a65290e32 100644
--- a/arch/arm/boot/dts/hisilicon/Makefile
+++ b/arch/arm/boot/dts/hisilicon/Makefile
@@ -6,6 +6,7 @@ dtb-$(CONFIG_ARCH_HIP01) += \
 dtb-$(CONFIG_ARCH_HIP04) += \
 	hip04-d01.dtb
 dtb-$(CONFIG_ARCH_HISI) += \
+	hi3516cv610-demb.dtb \
 	hi3519-demb.dtb
 dtb-$(CONFIG_ARCH_HIX5HD2) += \
 	hisi-x5hd2-dkb.dtb
diff --git a/arch/arm/boot/dts/hisilicon/hi3516cv610-demb.dts b/arch/arm/boot/dts/hisilicon/hi3516cv610-demb.dts
new file mode 100644
index 000000000..f1ce4ddf1
--- /dev/null
+++ b/arch/arm/boot/dts/hisilicon/hi3516cv610-demb.dts
@@ -0,0 +1,30 @@
+// SPDX-License-Identifier: (GPL-2.0-or-later OR MIT)
+/*
+ * Device Tree for HiSilicon Hi3516CV610 DEMB Board
+ */
+
+/dts-v1/;
+
+#include "hi3516cv610.dtsi"
+
+/ {
+	model = "HiSilicon Hi3516CV610 DEMB Board";
+	compatible = "hisilicon,hi3516cv610-demb", "hisilicon,hi3516cv610";
+
+	aliases {
+		serial0 = &uart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	memory@40000000 {
+		device_type = "memory";
+		reg = <0x40000000 0x08000000>;
+	};
+};
+
+&uart0 {
+	status = "okay";
+};
diff --git a/arch/arm/boot/dts/hisilicon/hi3516cv610.dtsi b/arch/arm/boot/dts/hisilicon/hi3516cv610.dtsi
new file mode 100644
index 000000000..54611d8cf
--- /dev/null
+++ b/arch/arm/boot/dts/hisilicon/hi3516cv610.dtsi
@@ -0,0 +1,90 @@
+// SPDX-License-Identifier: (GPL-2.0-or-later OR MIT)
+/*
+ * Device Tree Include for HiSilicon Hi3516CV610 SoC
+ */
+
+#include <dt-bindings/clock/hi3516cv610-clock.h>
+#include <dt-bindings/interrupt-controller/arm-gic.h>
+
+/ {
+	#address-cells = <1>;
+	#size-cells = <1>;
+	interrupt-parent = <&gic>;
+
+	osc24m: clock-24m {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <24000000>;
+	};
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		cpu@0 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a7";
+			reg = <0>;
+			clocks = <&crg HI3516CV610_CPU_MUX>;
+		};
+	};
+
+	soc {
+		compatible = "simple-bus";
+		#address-cells = <1>;
+		#size-cells = <1>;
+		ranges;
+
+		crg: clock-controller@11010000 {
+			compatible = "hisilicon,hi3516cv610-clock";
+			reg = <0x11010000 0x5000>;
+			#clock-cells = <1>;
+			clocks = <&osc24m>;
+			#reset-cells = <1>;
+		};
+
+		uart0: serial@11040000 {
+			compatible = "arm,pl011", "arm,primecell";
+			reg = <0x11040000 0x1000>;
+			clocks = <&crg HI3516CV610_UART0_CLK>,
+				 <&crg HI3516CV610_UART0_CLK>;
+			clock-names = "uartclk", "apb_pclk";
+			interrupts = <GIC_SPI 10 IRQ_TYPE_LEVEL_HIGH>;
+			pinctrl-0 = <&uart0_pins>;
+			pinctrl-names = "default";
+			status = "disabled";
+		};
+
+		pmx1: pinmux@11130000 {
+			compatible = "pinconf-single";
+			reg = <0x11130000 0x6c>;
+			#pinctrl-cells = <1>;
+			pinctrl-single,function-mask = <0x0000000f>;
+			pinctrl-single,register-width = <32>;
+
+			uart0_pins: uart0-pins {
+				pinctrl-single,pins =
+					<0x58 0x1>, /* UART0_RXD */
+					<0x5c 0x1>; /* UART0_TXD */
+			};
+		};
+
+		gic: interrupt-controller@12401000 {
+			compatible = "arm,cortex-a7-gic";
+			reg = <0x12401000 0x1000>,
+			      <0x12402000 0x2000>;
+			#interrupt-cells = <3>;
+			interrupt-controller;
+		};
+	};
+
+	timer {
+		compatible = "arm,armv7-timer";
+		always-on;
+		clock-frequency = <24000000>;
+		interrupts = <GIC_PPI 13 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_LOW)>,
+			     <GIC_PPI 14 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_LOW)>,
+			     <GIC_PPI 11 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_LOW)>,
+			     <GIC_PPI 10 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_LOW)>;
+	};
+};

-- 
2.53.0


