Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797105472;
	b=KdcgqFakW0/ePDNwCOtKXOgo2UYXszNzMh+HaUAEj1rrG7cdpA2XLMr0cOxC2Je9dEKb
	 NqnpeYHwXhKgbu7TYO3EZvritRVaQsB/o0s//kEYO3EnAxzEtTOWyeDgjlE4s19rSs8qJ
	 1Nhz8TWAwdYDCjLMXCCF3W1UJGzuxg6hVMVR+q1soDN7nQX7uuMS/8+ne9iXGQpcAQs3k
	 jUFU5IwRNiwUpKnj/qMRTgj8AOr4avs+oKXxQjOX3R5Gk1saECfB5fX5FxoktkKH5wN/T
	 YXLyMCMdCN22Oe/L7MoGsi2ddNaffze45z6Aq+AvJPgubQKRW3FdTqrwOSpH/+HrXFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105472;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kvpen1OdlBBI3yJc+OkU/8jfLK4DYKsiXtfSqdP+Du0=;
	b=iqdC7NMdkpd4oc3scNeSjHvdbVur6q3CepSg+ITLUvcKIAHCzNhcngZ6qWwlxgjKV4S6
	 oH7tzXnBsZFYGFEEmY3fKMEw3TuRzPQqLSp3mKhN5mXaXSk0PdDQgdf8m7z8x81jHSSCA
	 HLZBSXPf9ax2s6AKLYK4m/61fRaeFCoKrpg7Yys9Wyo9NqdZ/AysaBLFlmI2r8v8vZL58
	 WgkIxoj8k+jRsYkDeRXOc3CECN8RIKrauChHxIl9l85/l3VbtKRmuVaxNxHbYVGpolSFf
	 V1eyXBYpRxrV1egwwTaurPD+vsk9jgMLsa2/ep+QrwNKUlBYDT+hKa3Je+1Xm+4J6dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d42EkhB8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82861606A31D;
	Sat, 12 Dec 2026 19:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d42EkhB8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797105472;
	b=pysZDYcp3g3/YkZQyfgt7S5uYp3ORqhn6XAyeysXXxPGBlcp2RqJAwvQZrXsq1d+Z3z8
	 kUXpLjm8+xW3OxQIKD7vUdXWHuiXi8uIuNq6pWnuYIyAAkaqLXab2G2x4cSiO/g3XPVMe
	 +6Ei1jl6rS8tcwWz4p+JeW2Aodi2QchNyaovD4VhPhqNl3BxGQgkzFzo2mT4rH0MmCPNd
	 uowR56tFN23lZ4T+CxicktblhKWyPNEa3OwPaD6Z9nLwuR/bUbjupm1GKGpdKYQIht0Xk
	 grhRGOL+n3SHBzwD5QXifBk826nROO+WUElkr4oZYGVaQn6vV9T45MnP4DbOG5Vebdw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797105472;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kvpen1OdlBBI3yJc+OkU/8jfLK4DYKsiXtfSqdP+Du0=;
	b=lHRGt6V6D6cLCkoLHvy9kkvk46SPnt6G95K/bf+YIPsiR+aAbbL5njJP3XmuRlfGJf2Y
	 lAlozj+Lplpc4HzOZf9MKsTJ9kaLpuFTUcbwZjv76rS5F3+VDcPKmg4OhB6DuNtH0VdLh
	 HLMxW6Zv30OogKEjmdoUsBQ4EAIIFk/bwI7ZEd/0074KIMKt2dYaS0bRaT7IscUsNSpnT
	 5KNYnuB5BzKgY7aoyONNYswf7PcUJd/vw3xEbU9qkqywY6YuGiJFImn2I1Yh/w8Jngh4S
	 RYf7zxxQvMRnO5GqZkab+/PcZND/gN9u6fEyR0fO2Cc2mdpTH6SIVorQSlbpHRctHKg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7140C1F00936;
	Sat, 12 Dec 2026 19:57:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105471;
	bh=kvpen1OdlBBI3yJc+OkU/8jfLK4DYKsiXtfSqdP+Du0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=d42EkhB8IhK6/jyx4b2OJtxcNpvgLe894wiQDEmvA4rWeIgzNFv0lmIN0In5pIBdx
	 HNq9KFOEqB6yEQF+oAopgQdS/aYvMxA0okA+LPZLPdTYQSwoFtvEUv2x61Nfk65X0P
	 sFJD34vmq/zrOktGkJ7J0+U6LhHSXGikl90BZ3uCXbHp8oRIV6DmmiAi9hLjec4AyY
	 edkK/QclCdzfY/BVVv2I72a1Sc2/4cIGrRUc4F4OyF966nM/DhUO+GVFBPmKb602nT
	 Rm78PTTkZq/OxcJiSsSWJ+XYYl8Xs9MuZwHBJ68sa2v0YQT94WRUWzaLrLVSjFcCyI
	 I+OraHRaEgdsg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BAB715303A;
	Sat, 12 Dec 2026 19:57:50 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 19:57:50 +0000
Subject: [PATCH] clk: sunxi-ng: h616: Lower the GPU bypass clock to 300 MHz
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
Message-Id: <20261212-h616-gpu1-clk1-300mhz-v1-1-782d4541f7a7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrDuQiRCxVyldmDia0WolUZGKd
 2/U5Vv8v0PkIBzhme0QeJUo3zGBHhk4X40to9TJoJU2pEmjN2SwnRZC9+kJc6UG/0Nb5o01xEV
 VE6R2CtzIdn1f79txsR27+ZzBcfwBwe/m+HkAAAA=
X-Change-ID: 20261212-h616-gpu1-clk1-300mhz-b93fb61e7ad1
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797105470; l=2104;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=DbPtpNikmUw1deo4oqx3plT3CMf+6s/2ZSkll7arnq0=;
 b=CILkSYiAchi8r03vPccQIjZ6W2DaOODZ6NWlXVyRIMrjgPRqLA1P453RuqxFMZjCxtcYpqFRL
 VkwiTGYpD0NCRg6H+uSltR9CKSIhmnc1iIZ5rKl57405d/r4uJr0ROp
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

Chen-Yu Tsai pointed out that the GPU runs from GPU_CLK1 while the GPU
PLL changes rate. GPU_CLK1 is 400 MHz, so on a switch between the 306
and 336 MHz operating points queued in sunxi/dt-for-7.5 the GPU briefly
runs at 400 MHz on 0.81 V, where that table allows at most 336 MHz.
No failure from this was seen in testing.

Set the GPU_CLK1 divider to 4, for 300 MHz, below the lowest point.

Suggested-by: Chen-Yu Tsai <wens@kernel.org>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Tested on an Orange Pi Zero2: with the GPU held on GPU_CLK1 at 810 mV
hot, 400 MHz for 1936 s and 300 MHz for 1924 s under dEQP-GLES3 gave
no failures in either arm. The patch is OPP conformance only.
Developed with Claude (Anthropic) as a coding assistant; I reviewed and tested it.
---
 drivers/clk/sunxi-ng/ccu-sun50i-h616.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/sunxi-ng/ccu-sun50i-h616.c b/drivers/clk/sunxi-ng/ccu-sun50i-h616.c
index 8f53605eaafa..8a6d3ee52ce4 100644
--- a/drivers/clk/sunxi-ng/ccu-sun50i-h616.c
+++ b/drivers/clk/sunxi-ng/ccu-sun50i-h616.c
@@ -1164,7 +1164,7 @@ static struct ccu_mux_nb sun50i_h616_gpu_nb = {
 	.common		= &gpu0_clk.common,
 	.cm		= &gpu0_clk.mux,
 	.delay_us	= 1, /* manual doesn't really say */
-	.bypass_index	= 1, /* GPU_CLK1@400MHz */
+	.bypass_index	= 1, /* GPU_CLK1@300MHz */
 };
 
 static struct ccu_pll_nb sun50i_h616_pll_gpu_nb = {
@@ -1224,11 +1224,11 @@ static int sun50i_h616_ccu_probe(struct platform_device *pdev)
 	writel(val, reg + SUN50I_H616_PLL_AUDIO_REG);
 
 	/*
-	 * Set the input-divider for the gpu1 clock to 3, to reach a safe 400 MHz.
+	 * Set the input-divider for the gpu1 clock to 4, to reach a safe 300 MHz.
 	 */
 	val = readl(reg + SUN50I_H616_GPU_CLK1_REG);
 	val &= ~GENMASK(1, 0);
-	val |= 2;
+	val |= 3;
 	writel(val, reg + SUN50I_H616_GPU_CLK1_REG);
 
 	/*

---
base-commit: b5bf2acdefc53631921a0877243bc2c9bf18143e
change-id: 20261212-h616-gpu1-clk1-300mhz-b93fb61e7ad1

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


