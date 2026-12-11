Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021768;
	b=ezztmpe3anWTzEHbvvf7BfNNF3fSYV8yWztnGrujJ/IVWBVau3zlLrUh4YjSsh9K2qZz
	 e4HHNm1lJTKrVo3e9XV2en05DmP9unLtWv7iucf4JIv2lk4Bb8LTqkZ2nKr0wZ3LHc5HR
	 iGbM93jtb/WkClhX2SrTXz3QVlbaUJzpsOc+kimjGvpv3Gab+Nnp2y2yTNxgZsU991fjC
	 AfGaoWFGzsRFhJVudsaxTbNqWpVZWlWnKWd87vj28vUMyV92+KRXSTVSb+2ykEWaY9BA4
	 O24YTxV+xpc6T9edr3gswQDsWrpnbkpBncRTYsR836EJMPTigSPVhpexXQAQKD65Ckg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021768;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SJz256a9/145Rcy9bUW8dZo/bdWC3ShMEP9H40PBLBQ=;
	b=oKz0BUoKEB3Chraw6wHJlL2I2OMMVyEpTYYxIzsWEk5B12ciTKmJLXDCg/lndzFnRsMe
	 6Y3InBPRPa9d2niSwUfRHb6fMTdh6E5Lkf5FByPO8CofAuP6qZACbAFk5U/zYfVbrnucH
	 o7iDmxYT51cdDPKqU2WKAjbIdcLfWR99coKbXXeP5sA0adNBD/CMMohxfia0ebsk6JRKO
	 85mP2O14wSLh7dw1bEpTGIVDeFM8CoKB7DoVBtugGS07z7p9Ngb5S+RIIGFPO4lWJBwFV
	 QYBoNEr3JXQxvRHT5bH56LlwBvGfW7r2kATmkQsonPwMD//MfG7L93arnf15JC4GgUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcJy8Cdn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88ABE606A31D
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 20:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcJy8Cdn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021768;
	b=WhmpSoG4uFtWIWNTaASnLSGVKsZy8P8h9S3HKmtgKhAedwjQ99E0I5w0zQUxPD4CusFD
	 TIRnmZHSxw8W6cRKd6yzC4h07S/6ZyH38yyNb+iqn7A+dVmPT+je34Lx7qDpAqqcFivwG
	 dmLcJHO6oeQmkdPtu2oC/V3vmTX9SVwybna9HxDf0DJ14lHYkB2e7Lj4DRvTNzUhGq8AB
	 AYoXI6IFae89yBF66bPygM8U+p5hLp65kt6RLximbSA3ExpKMUgpAyebkD10p2iQ3jxQ/
	 RlSv2o3hZAEmRRQ5Ebooemykfnz0j082CCIB+d7yV8jcwgdK6IrZ745BSNbAoJW5oUQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021768;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SJz256a9/145Rcy9bUW8dZo/bdWC3ShMEP9H40PBLBQ=;
	b=B8M/kBwdy2pWko52SEbUpFy61hlQZQs2oGJxaobPxZf4ydKCAAkM5i+eNB30/IXFzQ8X
	 I9+DtA7NH8D4ewjUKLnmFYEHmJj26y4JqhluLJM5PSXN0R41CZi5u/PAMRPCqJU7hLCqm
	 7jI0aFtPo7/0myzrGEP6sy8OyQiENakLCInXoG/ug6bpAgu+BEbPyfEhKuG+wlDyxQaAW
	 r3d0yATKn1mTkvJJTtqgT1YKhuWHNpgyUazDqzNay5W3HseZurseYcmNkLdbT1L6sdRpM
	 L+zVfHiWlzVU9krNHY9IxwyyYW2+U+WNfucQtdPXjHh9fuJBOxNrWyiatFHLSWZ+h1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A50341F01563;
	Fri, 11 Dec 2026 20:42:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021768;
	bh=SJz256a9/145Rcy9bUW8dZo/bdWC3ShMEP9H40PBLBQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PcJy8Cdn079th4ChqWds5yao8lvP+ms5/VDc5zH3N1Gw8N4AwFd6ag0ggv4Tmtjr9
	 +6ZQoRCcS8//Ha872IVIWXtRWOuyjfnvNZuqYLwbNs75Nl98KFaLC1jJ5cIcsc2HpZ
	 8Sm5wvp7C7b/4OIPFunKPNw3FEWWFppRAFvGoMgJjGBCNhRwr5i6T1IE3jwWdtStAB
	 NBnEaJfEI6/TSueME+kOzKW5YZyWpWlxtEmsyohz+RxDP4RhcyGzUuPT3QQa5uBqO7
	 fPpbQUXtjSiaMG6ZzyZ6czTIjZtm7NHm/t2ZJiKhHIcyn1FxsMOy3o70MO001D7CLV
	 sHq6XI3oNDWgg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 271E852A7C;
	Fri, 11 Dec 2026 20:42:47 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Fri, 11 Dec 2026 21:41:44 +0100
Subject: [PATCH RFC/RFT 01/11] clk: meson: g12a: fix hdmi_pll_dco
 fractional width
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
Message-Id: <20261211-aml_pll_clock-v1-1-2c8087f6b0f1@aliel.fr>
References: <20261211-aml_pll_clock-v1-0-2c8087f6b0f1@aliel.fr>
In-Reply-To: <20261211-aml_pll_clock-v1-0-2c8087f6b0f1@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1200;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=/298bio2MkNIAcqIjaB76uUw6lNn5vvuaNPWlc4p/3o=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7ZMguWFnF3LuqsOHj/2Wq8gsCJxvwqbooCX9gq/DTXtx
 24d3cjXUcrCIMbFICumyNI/1/LEu8tHz3zdo54CM4eVCWQIAxenAEwkIJThr9z2J89ONfW9DP97
 xvTQ2o/2R9aFzHmVKPvcqlHjys3fTukM/0w+53DKnt+6MLGy903nsuJPm+45/b9zQahKXbus0Eo
 uiREA
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

On the G12A SoC family, PLL fractional parameters use 17 useful bits
(with a 2^17 = 131072 denominator, matching HDMI_FRAC_MAX_G12A in
meson_vclk). While fixed_pll_dco, gp0_pll_dco, and hifi_pll_dco all
properly define a fractional width of 17 bits, hdmi_pll_dco was
mistakenly configured with a width of 16 bits.

This causes clk-pll to compute the fractional multiplier with a 2^16
denominator instead of 2^17, and masks out bit 16 when reading or
writing HHI_HDMI_PLL_CNTL1.

Fix the fractional parameter width of g12a_hdmi_pll_dco to 17 bits.

Fixes: 085a4ea93d54 ("clk: meson: g12a: add peripheral clock controller")
Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/g12a.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
index 10e45e639b20..667ae27dcadc 100644
--- a/drivers/clk/meson/g12a.c
+++ b/drivers/clk/meson/g12a.c
@@ -866,7 +866,7 @@ static struct clk_regmap g12a_hdmi_pll_dco = {
 		.frac = {
 			.reg_off = HHI_HDMI_PLL_CNTL1,
 			.shift   = 0,
-			.width   = 16,
+			.width   = 17,
 		},
 		.l = {
 			.reg_off = HHI_HDMI_PLL_CNTL0,

-- 
2.56.1


