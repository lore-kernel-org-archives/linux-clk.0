Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797108356;
	b=nlVXiIfw88ZEhnAahVfbqFN06Hctqkl5Dyot5XnqdF660HzxtrChUKpv51TnOP74d7O1
	 vsCM+MGE+I8FYN2hUsnL76OI9iaH5j46AsYn99cJlpYVyJMJs4tk8vnFas59XBx6gLMBk
	 DtByPE5Qxp6dYs3puPjeG+GAaXWxAazJmtHKEBMmXvT4rOXGicoPNYk/WI1/5j9jgpgLH
	 vOZDf/56n/Pd/r3DGe9JFXbgbsxjnQ8eCAru0Cipy2VSR/gcVg8cTAsFjelRtAIPvtb1X
	 1v6ch4uKlF/kmufEeNbRMGAS+KB8QUbw+N7II3DeheW8EEVaYDm0pnYDmKv+To39MxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108356;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AV07+q2wAJ+hqS8N0nWF4xTYltYpYdPz8Im20a7zl0U=;
	b=afYFXSxJ7Of6DMRxFdt996AtngnhTF52tCLNoSq36A+WBJQ+TkUJangGjFR7yniFu4/+
	 6e06FhpGY6eFsQ2uwX7gWMZ2DlAoJFzUuPJB1yc1G7bzEuWRmMossXZ4d9AQTJRtmkmW8
	 0+4oo8xPPP/7+XcAuALtK1wNgGUpvd5JrcNDkkMzChXEYt5rrivdGgQ0FDuqXf1okW8MS
	 wiVG58krlnEMgtagMwCJwGJ0nYkFj4SVnh0IF0nvtePu0veQlYWUAupgrLRPOHOQn0Pey
	 pOXMrHh0SQ9qOVzG8L71VmJCu/Uj32iVY61AECEF8sl1Zn3d07Sic/AlSn0u0pW+rnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9z9EyGX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8372606A689;
	Sat, 12 Dec 2026 20:45:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9z9EyGX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797108356;
	b=VNxoLGIgGkLzckjG1MD5xi/xLqDAGIid8C1IHQjBJNBWvd/HrjwYBtfRI21xFuYQJ48i
	 ll6J8f3HnKVrOpJdSVBEo2jiZCkvM5HWZQhgqZMXLvHV2SsB6bEDPUPIlkOFjGa4+UGts
	 4hyp30Xi/BNbZYrIkrMnuyOaH7tk+umdQ+THb1mIB3ujJeTIZcHQW5g+EUjzrATCrCHsI
	 D55eAkihj+7Lr+VKBX6HsNFxPA0vuv9pcoZ6O9xpZl4bZHYiHgAUI4g4yYj4varP2caAB
	 Qqzk82gFAvMqak6yaXMhdsy3bAYH5Pft3rk4COuND2e52Yu+Qu3UOltFPDHthtg6F8A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797108356;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AV07+q2wAJ+hqS8N0nWF4xTYltYpYdPz8Im20a7zl0U=;
	b=lgVtoRhCpARvRZEXYrwTEiXSUnBvhMyESwvPTG/LH9SZIZcTmug7JuDX9FvzlIWFylfe
	 5FxSxyWywBzK6BcA717vXTk0F1WMGr25W1g7Y8fCfWzYMSMQJey/aTrip4e+Li1UVnoGG
	 6uyxL48ixaRnhpz9qAONJy3FwNG/ggHLFLDc2xMpMPjBIwd/7l6BqL3i1K3t/hQLaZEVI
	 hGBtl3XsmJrSDnA177GJfpHwulo26d9ck1aH16Af6MYr7hgiyCuNUl9F1OwJFAI5Uj3ur
	 7E4p4OVI3Qf6XIn+WggHZSDhSnQRqT1i8i4NiOnJsjCys+6vHhDEaSMbayAgd8KaYnw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0931B1F0156B;
	Sat, 12 Dec 2026 20:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797108356;
	bh=AV07+q2wAJ+hqS8N0nWF4xTYltYpYdPz8Im20a7zl0U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=b9z9EyGX9F5otDJab3v1C+2wEUfJ86rF2tDs6iuL6OWYa4Mdz+WFqIZHJ+4NOD4f7
	 R++1Rv5i2OluRsxGBmSsWtgS2u9LM4Ya/9oLB/pnykioLblosJsS2cgaztRWawbpiL
	 uH5OsJy6q8LSdVn403/U42ii2t6RGs/+9KnKfFpycVmFwK30AgdOhteX2AkNXr/pRc
	 rG0iZeblFyBGwJtQRGBvJdW3/wgA2AZh9USF/XaK59ZGxq/UibTjDzP84Ib5cIJeEt
	 bQDRz55qeKHAd4nAmKovY899vfsldU/ZX/Y32KfSEFH6WTqhhFp/6tafy/pM+B2Lui
	 V88zygX5VZ95A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 642D153089;
	Sat, 12 Dec 2026 20:45:54 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Sat, 12 Dec 2026 21:45:03 +0100
Subject: [PATCH RFC/RFT v2 06/18] clk: meson: gxbb: enable rate setting for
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
Message-Id: <20261212-aml_pll_clock-v2-6-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
In-Reply-To: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1458;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=9ytZLgxYFxPsSUImShE2Jjj9A+Nhu3wcIWUth52N+uA=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bspvzrh7+cmDfB/sc3+4UdIWFfzsoVMLAu0lppEf+ue
 ENmpzR7RykLgxgXg6yYIkv/XMsT7y4fPfN1j3oKzBxWJpAhDFycAjCRadEMf8VnGTK4Hvw0e2pG
 6hG7tsm8QjypXelxLfe3+x25Hb1QTpvhD+8+3YBLPrWX501Psdm+m/37v0lnFbZMsDNg8TimPiM
 6gxUA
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


