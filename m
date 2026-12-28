Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798432722;
	b=1el32zcANQaz7v5yrfDcb5pV38DQFuZXrEyEJBHFe03ZfZVQxXYDuEE1mOb/fKkCyaVJ
	 f+7l4YXixdSxGdaJSYxm8uhoIdbnvVKTtIB2QaMBPkixtZ5kDCYxwi2s92CYbYK2gQgQ8
	 VXEHZCJr5Xdn4lquq16WKjNIRQ8AIoeqcvD+Asd25Z0BHsCqdJGx7ch+GGSAN9NVrpHBw
	 /J3NT4nMGlPa8edkVKzbQ3s2BFxivYL38hnzu4zyxdntB/bAXLKBPsMbWt5M1rwjAdGyF
	 sh7XfBT59wrNmJFVYGhVWMqwXaIdFfPLnozz2IaF5j9bqbcMVV6KlhoIuBlMF7dHnlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798432722;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vPgIn4xm8Dx5hRTbZaybXz49/PjX0Qoi+sM4vT0AwF0=;
	b=B6Na+rzSqvioZmabjvOD8KDUom2AodztZkHg1YYcEVCk5UV0d+THYnKZV30+NX2UAIGG
	 dxtu8mwYSOiLLYGhyoBwCx6iufn+90TuDsYxGi7e6alKF3L+XHNUkgXQOM/IzTVj3i97Z
	 dNyMcPYAkknmoZMl/HkSSq0WRR4edwgOqc3Olj9muOskdFEUK/JhluMQx9WyGhRgQgoSZ
	 sWmdVb7cQyJlE3XIEIPI8TFFvZox2gesCSwomxezsrqTSTWWZHDEsZquZE6yhPHudRE6i
	 w+dE+3csZd3oNfEEOFh89uO/JSHe1uNCgRu6Uio3a9Sq1sRurPlftDCS26R+5w6ABCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oHsWoUq3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DAEA606A6B8;
	Mon, 28 Dec 2026 04:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oHsWoUq3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798432722;
	b=FznjVMfutCSc8BOC6E6yHn8iS8hC/w2semQhsLSvL3Wqy3V5JtaP/LRBRZl5/vV45Nrz
	 zraBsAEpAee1F5O7OaevyujwA1lIVuA7PztZhy6B/ZcmYdZuS95JBJAkITldxhPx2Oc9c
	 WBbcK8PG2zecifDAVc3XVOHfRwGeHjdf+UGuTvDuZJnjUbiwHmVO4eaV+vTrnPiCAWr6t
	 j6ec0+qaLTTOMYo11Nv2jrGMNzj4dG6hyBOUOq/CBNLQ262msHeTRpsxHKo3T2XTOZBML
	 Ra0XaVJ3NTdcSlda0oKhgnfh2Uyc67927QkdvqZtflxdSlmRtU5J7dNI0Xhb5YoM8hA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798432722;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vPgIn4xm8Dx5hRTbZaybXz49/PjX0Qoi+sM4vT0AwF0=;
	b=cdqMBVPoyv5QR04nZQPGy7iSU0CyF/bRaMj412cZgssy0Mf74XMVh8fL4qypgUZLJ2id
	 h3UVhvJ9qZ8SG7cgpNhDiJyvOveFYXrt+ri4Ms8XqchDWQ2JZXjnJwcsD1JUFv4D2+e9o
	 vkgC/oj2+2Nu5CWDTwyXiVFqxTk4Jq0poqFLXvR/S+TwY8jg7YXKMk8qJOfdnVt+/x26j
	 TNVK6RtAADzOWtKas493zfHY4v1jytxY64qp20kRlS1wo23q5GTEPZRSvgvp3Dsl3UlPZ
	 55nQ+8B50bxsq5sB19fNhY23XX1yv5Nos2UF7e8twIl+uUHSfalvaID+qHEXcpHKTgw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 67B851F008B5;
	Mon, 28 Dec 2026 04:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798432722;
	bh=vPgIn4xm8Dx5hRTbZaybXz49/PjX0Qoi+sM4vT0AwF0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oHsWoUq3lhXGw2/H1MezE46IWQ7PiWXMLBKXtbzT1zwty9X1iajgE0qb4BAcnmOr+
	 7PiU71nXLIupuTXkyq0LMYeVSsugGGoMerHtq2LaDHT9/WWOwSs1T2FBXubNljcytu
	 zFgbnstwXBFHsn/8gXctvh78L7vmJfT3Ay9MCPglevns6hPIamy7F7vqa50Jcj09pa
	 4yrGhTvL3wVtFkqK93yNHwHbtljCV6QXODLD6sY+noomBWoRoh/E/0KZl3SCmEN3Hh
	 UxoTmOyoWkazq7GCVJ7Jg1NTqMBUoLq1oRUBXc0wecAOvWnUyD4bOY8qkTm6rnmpva
	 tjizxihK4uHaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E7606582A1;
	Mon, 28 Dec 2026 04:38:40 +0000 (UTC)
From: Xingjian Du via B4 Relay <devnull+xingjian.du97.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 23:38:44 -0500
Subject: [PATCH 6/6] ARM: pxa27x: enable PCFR_PI2CEN when power I2C is
 enabled in DT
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
Message-Id: <20261227-b4-series-1-pxa27x-fixes-v1-6-a63c1416be8d@gmail.com>
References: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
In-Reply-To: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
To: Daniel Mack <daniel@zonque.org>, 
 Haojian Zhuang <haojian.zhuang@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Russell King <linux@armlinux.org.uk>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Dominik Brodowski <linux@dominikbrodowski.net>
Cc: Arnd Bergmann <arnd@kernel.org>, soc@kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xingjian Du <xingjian.du97@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798432719; l=1729;
 i=xingjian.du97@gmail.com; s=20261228; h=from:subject:message-id;
 bh=gMFEAoDzg67WmgHSDjGApHA8LVj61OwPAQbG2al8yUg=;
 b=AGrmhCHnJy1D4uHR4H+qi5AcYtY5Pj8DtlbhOxA13i1vksYeOzR39WzxSd2qRUNrtiYSv4Tj0
 xhGs4Yz661hAQAiPJhU699xkhxk2lXyO75ZsDriwR5D7wt3cRA83Wz4
X-Developer-Key: i=xingjian.du97@gmail.com; a=ed25519;
 pk=GpFy4vAWEcPF9KpjB4bG0NmCI97UaWCgbQow8i5E0gc=
X-Endpoint-Received: by B4 Relay for xingjian.du97@gmail.com/20261228 with
 auth_id=2024
X-Original-From: Xingjian Du <xingjian.du97@gmail.com>
Reply-To: xingjian.du97@gmail.com
Content-Transfer-Encoding: 7bit

From: Xingjian Du <xingjian.du97@gmail.com>

On PXA27x SoCs, the Power Manager I2C (PI2C) controller at 0x40f00180
(used to talk to the core voltage PMIC) only drives its pins when
PCFR[PI2CEN] is set. Previously, legacy board files called
pxa27x_set_i2c_power_info(), which set PCFR_PI2CEN before registering
the controller.

With legacy board files removed and boards booting from Device Tree,
nothing sets PCFR_PI2CEN if the bootloader left it clear, so transfers
on the power I2C bus fail.

In pxa27x_init() (which runs at postcore_initcall, before i2c-pxa
probes), check whether /pxabus/i2c@40f00180 is enabled in the Device
Tree and set PCFR_PI2CEN if so.

Signed-off-by: Xingjian Du <xingjian.du97@gmail.com>
---
 arch/arm/mach-pxa/pxa27x.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm/mach-pxa/pxa27x.c b/arch/arm/mach-pxa/pxa27x.c
index 617af2256..06bc4ef39 100644
--- a/arch/arm/mach-pxa/pxa27x.c
+++ b/arch/arm/mach-pxa/pxa27x.c
@@ -16,6 +16,7 @@
 #include <linux/kernel.h>
 #include <linux/init.h>
 #include <linux/irqchip.h>
+#include <linux/of.h>
 #include <linux/suspend.h>
 #include <linux/platform_device.h>
 #include <linux/syscore_ops.h>
@@ -273,12 +274,24 @@ static int __init pxa27x_init(void)
 	int ret = 0;
 
 	if (cpu_is_pxa27x()) {
+		struct device_node *np;
+
 		pxa_register_wdt(RCSR);
 
 		pxa27x_init_pm();
 
 		register_syscore(&pxa_irq_syscore);
 		register_syscore(&pxa2xx_mfp_syscore);
+
+		np = of_find_node_by_path("/pxabus/i2c@40f00180");
+		if (np && of_device_is_available(np)) {
+			unsigned long flags;
+
+			local_irq_save(flags);
+			PCFR |= PCFR_PI2CEN;
+			local_irq_restore(flags);
+		}
+		of_node_put(np);
 	}
 
 	return ret;

-- 
2.98.0


