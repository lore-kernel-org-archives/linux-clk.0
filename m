Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798432721;
	b=Gyoq8o2dC1/t9ovsXxWRliEqTINFwD485RW7uF+SVyIuSAA+Sqt8EHjUbWsJS1FDLG9E
	 sNxVyjQL51/NfJ7x+3nErmwWAncUM4UMUT59SKejPy2QIsN58uiiMFe4mxMqw0yL+EE3B
	 oclG8feiqNc5DOYqb1L58x3nkcsKUiIMnjbREM4dLUvq++JVW6XvEKQLbx5UzgFzw6rFm
	 iUURIORHQMCrkrQ2oSdjuh84uA7AENTSB7vK5eLfa0yshzMQ1wun1Tdj8CVYErmAsfSFJ
	 cIvSpG8znIrKm+EmBesMfdP2wqk2J1G6+ZPS46hHKXG2Mvfk6nLaa3aOyHfkmVyxlWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798432721;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HkZ1b9LmHZVROtb1evEHsjUrVaB87MrEht5Q80yvCGg=;
	b=P+YUEDqvxAjisMs+7xSTXrJaVxecHAg1/eLqWDY8s5NcZnIQX1gCWtByuQvGWpjtksR/
	 DOvrQIvoTPDSJPpRqTHWMSj37vpL/4JHjH/foeUSr4vlVs/boLkcDwroaQRrSMCnCe4wR
	 zWp5fQCrzQY0OSk2P/2Fjai2LY8aE1izmaRla4feFQz8VYgJppOLq6d7SmxpIv7taGszT
	 nJ0vkOIKEKjXb/3dgaB0HuCqAZpJfxPILVaUkPh8EAxWvjL78y7VNai/r/6j1dQGUpxDe
	 +OyNDK+vvrpnaM2y8lHRrfH7+TkffzFD8FTfygqAVBOVbrtdfDICIsRp8/wP3v6T6tA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFAg32lD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 940FE606A693;
	Mon, 28 Dec 2026 04:38:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFAg32lD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798432721;
	b=HE7IlJinvgRz7JRPq9HQgLugilGVQfpBo9rm49ocUllcqKDM7mxPJtP+K8GkJ8rc2iOa
	 A+dhx5Rxuk4oYdaO2XOPvuEG0m/CxbxC8gvsN3fjTJf6zdSVdZIQ+C2FlD8cvcFIc3R4w
	 9E5FrjkEiSEC6o1fQLz9MRZfieQvQNia+EZisUoKG3O37ZdyoYFVEqMfBTyetpu601ZOD
	 YOsDsTVlPWHW3tCdWaZjTgBiF7S33y8ska/yfPgl+caAYC09srzlGcqx6c/Mc5xLHtfOh
	 9W6VkzVebG+AqIuEWOByg6zE+o7noGlXoA/Y/Eq7qfo+yLUz6/8Sfl+i2VfC8a3NDyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798432721;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HkZ1b9LmHZVROtb1evEHsjUrVaB87MrEht5Q80yvCGg=;
	b=Z91iGjHEBSrZomiimyTfg4AthR1ygh0vgMFdqSIcJXWNICc0JXRrdjx2GZgut3RZsdtn
	 WxlC3Hv7PWfeWkT3NmTyTr+g3kD03sZOwRWlotZPWjrxYx/1FW0oaVnSfKDBDhChiWmZg
	 NKi4AIBQdp5qG9J72NZnIYXiZUORUORStDb5L2Ya888/FKJZZGQ0zLvI5/etvL+2zLwn3
	 zhI3rNrloSa3utH3iYXFQBRUWjk7TXqiA6+wnos7zvWmVWyDdatq2QLFT0SKv/4i6eedu
	 h+gA9JrV3LjV+sapxeZFonioRJNzgVTma/XI9MF0iB5GXSCuNZMCuVbcSoOE2Clv1sw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5A3041F000DC;
	Mon, 28 Dec 2026 04:38:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798432721;
	bh=HkZ1b9LmHZVROtb1evEHsjUrVaB87MrEht5Q80yvCGg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OFAg32lDdGKqURza+iR2zLBBfWMuS2s7kpGna96OwgAt0b58suVEWi7UhcP8gz1dB
	 Xg9k05AYpezC4vfesZZP/4UPH+uuUP1P9m3rdDPnEXfJrEgYlkApZQspo8l/RNRSrI
	 WKymAcV3Tam6HEcwVd5rOiB8ZlFuru0dZD9RoT2o7ja4jbRMe54x7lkhLnK0ruMr9m
	 2i6ppqXSmQvzM5ypZ2qfvHxhK9shM+CcePLNcQ9ztSH1pCs74RSj01H7RBjehJnpNF
	 JRpbbn5z5Z7G2ImjETjTRRk2fZdrA95NFzdmwivbcFcFk3nxTMyiydjFiKVEIEKJCk
	 Yx/DhHbUsMEgg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DAA0058291;
	Mon, 28 Dec 2026 04:38:39 +0000 (UTC)
From: Xingjian Du via B4 Relay <devnull+xingjian.du97.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 23:38:40 -0500
Subject: [PATCH 2/6] clk: pxa27x: use the memory clock for the card timing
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
Message-Id: <20261227-b4-series-1-pxa27x-fixes-v1-2-a63c1416be8d@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798432719; l=1661;
 i=xingjian.du97@gmail.com; s=20261228; h=from:subject:message-id;
 bh=sL6pKtPxuJl7nNy0dUKNH3koEIQd5uErj6Qq/LUok1g=;
 b=J56ekRwQruuzJy5JnlKlvnGXbHDy9R7jsHSByx2gS4QCfyVs88JRvq7uljIfqxd+lscAoxbo4
 C1tX3L23QQtBCRYNy2qtCYUq0/HEdkYbNwbshjoRi6zTihR1rjjDmIr
X-Developer-Key: i=xingjian.du97@gmail.com; a=ed25519;
 pk=GpFy4vAWEcPF9KpjB4bG0NmCI97UaWCgbQow8i5E0gc=
X-Endpoint-Received: by B4 Relay for xingjian.du97@gmail.com/20261228 with
 auth_id=2024
X-Original-From: Xingjian Du <xingjian.du97@gmail.com>
Reply-To: xingjian.du97@gmail.com
Content-Transfer-Encoding: 7bit

From: Xingjian Du <xingjian.du97@gmail.com>

On PXA27x, PCMCIA and CompactFlash wait states are timed in memory clock
cycles, so the PCMCIA driver queries CLK_MEMC (pxa27x_membus) to
calculate its strobe durations.

Currently pxa27x_membus is parented to lcd_base instead of memory. Those
two clocks only run at the same rate while CCCR[A] is clear. When
CCCR[A] is set (the normal configuration on PXA270 systems such as the
Sharp Zaurus SL-C3200), the memory clock runs at the system bus rate (up
to twice as fast as lcd_base), so the PCMCIA driver underestimates
the clock and programs wait states that are up to half as long as the
card requires.

Reparent pxa27x_membus to memory. Observed in QEMU's terrier machine:
with CCCR = 0x02000210 (CCCR[A] = 1), MCMEM0 changes from 0x0002861f to
0x00050b3e, while timings remain unchanged when CCCR[A] is clear.

Signed-off-by: Xingjian Du <xingjian.du97@gmail.com>
---
 drivers/clk/pxa/clk-pxa27x.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/pxa/clk-pxa27x.c b/drivers/clk/pxa/clk-pxa27x.c
index 2bea89874..63644cd21 100644
--- a/drivers/clk/pxa/clk-pxa27x.c
+++ b/drivers/clk/pxa/clk-pxa27x.c
@@ -119,7 +119,7 @@ PARENTS(pxa27x_pbus) = { "osc_13mhz", "ppll_312mhz" };
 PARENTS(pxa27x_sbus) = { "system_bus", "system_bus" };
 PARENTS(pxa27x_32Mhz_bus) = { "osc_32_768khz", "osc_32_768khz" };
 PARENTS(pxa27x_lcd_bus) = { "lcd_base", "lcd_base" };
-PARENTS(pxa27x_membus) = { "lcd_base", "lcd_base" };
+PARENTS(pxa27x_membus) = { "memory", "memory" };
 
 #define PXA27X_CKEN_1RATE(dev_id, con_id, bit, parents, delay)		\
 	PXA_CKEN_1RATE(dev_id, con_id, bit, parents,			\

-- 
2.98.0


