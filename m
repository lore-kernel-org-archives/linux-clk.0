Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021769;
	b=i4XovzTp5iYlnyA/6xzgOj3cnQWwB7H6rfUjDrpShJHsExI8yP5fTwQCC67pkGaB722z
	 K5b0nrUBrrPLiTHakhSCWCQ5DJRUwdwjBNg+BO3jUXcp4yNwU5cM50OA0wCFv/gji5Pk9
	 Xw8b1l7rY13qQhWCGEhvxieYw991rlFuqETCTqRoKOQT4ya2+qGOzL1685VXma2ZGCDEA
	 IllrCXbBWGS/5tTtHlKJ4DhRcHnIGi2ISf7bI5eoVk4qfFM/aHbn5zB+csPfKgBvaj6WK
	 QzCIkvQaCPJWGJoAF5MmPRyBoGB6S7wWmc69/g2ZLnK/jlpfPFuYj7vUaCWWgdKkiXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021769;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AV07+q2wAJ+hqS8N0nWF4xTYltYpYdPz8Im20a7zl0U=;
	b=Yl8rGquhHdqojVyRuEWWMFvxYncZd16VxoFMomqZFr+ASkSvnJ6ZbtjW6PliU/xbiUpy
	 kqQGtN+OVvYwrAYs+aEJYvOb/5k7VgPMjRRQ1q4alv9awSPwLeWwRbNyCb3se/buCZNhM
	 wVy4BDtEOYP1AbJHwtMvdafBO3Zp13tTeFpsOCTonlet4HKBvjO1eUiCms5MlgOey35TD
	 APN01Yrl0q86mhTjWB2h8Bhu3AElNSapcm9QzpGJGBxh2JSLCxPDzktW57xFLDAHIq91P
	 lUPbb+cHPjnaYDeJSPDhxYMut7LFqUGaHF/19mqohEvvTbxTtJo9lVQXWpDPB4ftRBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IlgBc7lz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD74606A334
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 20:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IlgBc7lz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021769;
	b=KmEQzJ9MuwartACTm93uydnqo5eEsKLI9tHb3LmKdikOL32/M41uBKTr4lwUHwYdBwQN
	 djUWtYQ9XKNx45MDCOytfDor0HArppbWB+a+1Gj92009A9+2bRtA5Ot3uq2eDbwOHXrnT
	 tHNBj4LBRLB3dLA6YcwQvvgy8BbcMnIuXJObI8As7fBA0HwRMGwVGUdcHTtxnUqkpB547
	 rVSSSoTwus6NewhYmldXRIe8tlnoQYcyHT7Hh0E3c5LlGnqhmnbpP8W0IE7wOhfH6Atyx
	 GYo+TBO27TRLeC06RH1ShrGitCui2NR0u7ofWgUq+0BLSHc2a/wuXzy8DNTMjOscl3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021769;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AV07+q2wAJ+hqS8N0nWF4xTYltYpYdPz8Im20a7zl0U=;
	b=dM4n8Tzw+Rv9IRqgFt6utd6iuB6UWKdH9KUwuts/xRFnOntYhwnfxPM7Ismw/s4irHua
	 ErwTh3RVDqf1WMP4amY4PCU23vGHmRamO0rWClJmwJzfnELCSQJZM02R9geWLLb4OJ+BF
	 XLunfg6DEjygBsOiE2bCDisD0P4IYKQ7K4006myU1Et0x3QSHglAZ9Sm+nEiYXc8srs3S
	 rzhgK4m97qdOuEuxx3qaSqu7T0p1/R2+iElclDZ5VvaEbGfbifuE18ibIDtCahq04HHL7
	 kYr2zvP/Y9NZ7fIQdczMt6CiKlmxzekF17J1zzNDY4YZHBOeomSlJoJ2L5+dIHEnZtg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D52C11F01563;
	Fri, 11 Dec 2026 20:42:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021769;
	bh=AV07+q2wAJ+hqS8N0nWF4xTYltYpYdPz8Im20a7zl0U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IlgBc7lzJGzYjvXWBE0KlKu9zsiHownho62XidYqjqw/T9AVKluPsd65Eo/D1djpG
	 DJNGUSCyjkO4KrvW5inq8/0e4CziGDT1pWKoq0daT7/tJ6LYQgUnndIZNQPxXWN+44
	 ARCBpJ21Gcgt6b80Fu/8Tr8EeGpuVy/STzJNMM9HXKe8wd0hNJ1szUw35v7l6atSQR
	 eHFgWAzkG9dmxB5SKXP2/52uJxbnYrgNvlTkFrqQ19o/82iRrWPpPrr9+c8ItrP+wI
	 LmeB7Gr6qOruQYe95fJqnDqyIh+dZhN2e9hX0rJf78tAFZlVaBPb4KAMbZysBQFT6q
	 /Rz1//xVHIlbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 660A452A8E;
	Fri, 11 Dec 2026 20:42:48 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Fri, 11 Dec 2026 21:41:49 +0100
Subject: [PATCH RFC/RFT 06/11] clk: meson: gxbb: enable rate setting for
 vid_pll_div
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
Message-Id: <20261211-aml_pll_clock-v1-6-2c8087f6b0f1@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1458;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=9ytZLgxYFxPsSUImShE2Jjj9A+Nhu3wcIWUth52N+uA=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7ZMgl3SjeV8uTMbl+tMObTgYjHjv/+CX3UdBBRPGwqdn
 rVg672HHaUsDGJcDLJiiiz9cy1PvLt89MzXPeopMHNYmUCGMHBxCsBE1ixnZPh+auMVrgVW+wPZ
 Pyy+kDnb2cgxkmsNs3mwMWf9xen6fSqMDIei/36/9Lg6NLkxMHe7rgEDf2S704LX/5S/N7+ccco
 wmB0A
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Now that `meson_vid_pll_div_ops` supports rate configuration, switch
`gxbb_vid_pll_div` from read-only to read-write clock operations.

Add the `preset` bitfield definition in `HHI_VID_PLL_CLK_DIV` and drop
`CLK_SET_RATE_PARENT` so the video PLL divider can adjust its ratio
independently of its parent clock.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/gxbb.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index c2175da6c8d8..d30c38a31f85 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -1967,6 +1967,11 @@ static struct clk_regmap gxbb_vid_pll_div = {
 			.shift   = 0,
 			.width   = 15,
 		},
+		.preset = {
+			.reg_off = HHI_VID_PLL_CLK_DIV,
+			.shift   = 15,
+			.width   = 1,
+		},
 		.sel = {
 			.reg_off = HHI_VID_PLL_CLK_DIV,
 			.shift   = 16,
@@ -1975,7 +1980,7 @@ static struct clk_regmap gxbb_vid_pll_div = {
 	},
 	.hw.init = &(struct clk_init_data) {
 		.name = "vid_pll_div",
-		.ops = &meson_vid_pll_div_ro_ops,
+		.ops = &meson_vid_pll_div_ops,
 		.parent_data = &(const struct clk_parent_data) {
 			/*
 			 * Note:
@@ -1988,7 +1993,7 @@ static struct clk_regmap gxbb_vid_pll_div = {
 			.index = -1,
 		},
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 

-- 
2.56.1


