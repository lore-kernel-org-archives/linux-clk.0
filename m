Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685439;
	b=xu3VTtdnPYe0sRSMxbcpQgZ78oreQMvEpDVx0cXUCid+TFHgTsBFZMJ1Vz3ml9Peo1FB
	 mShu39fzvq33FNbrFjlgo8AeINw6c0i+P9q94EYOhxPClQ6V6kyVmVn+5Y/fqCl8BGBh2
	 uEG5v4kjRE6NUL1dfIJDw+wor8xgfvW+VbN/xL9QXcUBbsFvW9wRmytvQmP1hO3HiR1cz
	 7+cXzHB/hfDY4XtugDicQ/Pwnf9y+TXiAKNAHqoeGm7a6l9DBBhLKJVcuw+v+X08rhlfi
	 p2aXXwp0+2/aM0hadIVZ0uQoe+00ll9lsKU5i+gq88J9jXQl6ebFEmfcEzcf5cEnTdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685439;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G9il4LfvfE8fC+MAB5JevayTgNnP16E1EdBTmsmbI24=;
	b=4d3fxCsOqJBpIv7tfumixmFUCvusGFem5cXmyit9RdJkFgo0TbIt/8WmjmgykUE0QYK6
	 eHYTbamkdwAYOqvL+46czeFPR7VZHntNShz8+EAkf4xpwwcz9CpV3swodfwrFASGFGH57
	 QvCSvIsZlrBY0FKfMW1Lr8DGlCQlwa/KS+NOhOt5gIEHcR9mtCZD9yaC6XS3ePbMu6gGZ
	 E2+3/POO63syvVmiWBriagghM0HSDvqA9X1oRUdq6PsuwThfgorep8ikykoUJD/AKSP4o
	 yrOiXTNjk8TGbpvkJFiAKe9I08fn6Dt8ZN7yGoDc6QdwsV0PRGyFKPgKTPrlDzI7b4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=U7lr+FSG;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6208606A32F;
	Sat, 19 Dec 2026 13:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6208606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=U7lr+FSG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797685540;
	bh=G9il4LfvfE8fC+MAB5JevayTgNnP16E1EdBTmsmbI24=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=U7lr+FSGwLSTQwdKpULGSuIdZZCl2W3orodBCaLnGLKqA+IhogzrTnzHU0hshFQvI
	 DySKF74r6vVLo3Ylq8BKA5da7lSF7LUE9TvM69YMHtZz9WtnCOV9VYgbm+gCPrAvdP
	 CJDHZ1spH6Mz0a/vIP/bShuV4b4ny7SZXRfuaP5xSfUyLSDgf94oBkRL5oDZbfG9Ar
	 0rBnItxRN5CCpTTtRd15J5IqsWGLZNUErn8CAvIm2Mp7xOpTRBpds5Boy2RVnz/wCW
	 5VoSWK7mQ3M3fzEbUCJ0WxZRmXLY2siPWrbSWnN7SEDL8xsyVfm6A6Et4prZ1BcPM2
	 YWVtOMpoby0Dw==
From: Jelly Jia <Jelly.Jia@cixtech.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.murphy@arm.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	tglx@kernel.org
Cc: devicetree@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jelly.Jia@cixtech.com,
	linux-clk@vger.kernel.org,
	joakim.zhang@cixtech.com,
	radu@rendec.net
Subject: [PATCH v6 6/6] dmaengine: arm-dma350: Honour dma-channel-mask
Date: Sat, 19 Dec 2026 21:03:36 +0800
Message-ID: <20261219130336.2909371-1-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219113319.2901444-1-Jelly.Jia@cixtech.com>
References: <20261219113319.2901444-1-Jelly.Jia@cixtech.com>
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

DMA-350 channels may be reserved for firmware or another processor.
Read the optional dma-channel-mask property and register only the channels
whose bits are set. If the property is absent, preserve the existing
behaviour and expose every hardware channel.

Skip masked channels before accessing their channel registers or
initializing their interrupts and virt-dma state. This avoids clearing
or configuring channels reserved for firmware or another processor.

DMA-350 supports at most eight channels, so a single u32 covers every
hardware channel without an additional 32-channel guard.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 421685818d486927bf022505f0460443092b41e9..946c1accf3f0b58a834916eedb44493e5742a4b6 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -20,6 +20,7 @@
 #include <linux/of_dma.h>
 #include <linux/overflow.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/reset.h>
 #include <linux/scatterlist.h>
 #include <linux/slab.h>
@@ -1273,9 +1274,10 @@ static int d350_probe(struct platform_device *pdev)
 	struct clk *clk;
 	struct d350 *dmac;
 	void __iomem *base;
+	u32 chan_mask = U32_MAX;
 	u32 reg;
 	int ret, nchan, dw, aw, r, p;
-	bool coherent, memset;
+	bool coherent, has_chan_mask, memset;
 
 	clk = devm_clk_get_optional_enabled(dev, NULL);
 	if (IS_ERR(clk))
@@ -1344,6 +1346,15 @@ static int d350_probe(struct platform_device *pdev)
 	dmac->dma.device_caps = d350_device_caps;
 	INIT_LIST_HEAD(&dmac->dma.channels);
 
+	/* Firmware-reserved channels must not be accessed or registered. */
+	has_chan_mask = device_property_present(dev, "dma-channel-mask");
+	if (has_chan_mask) {
+		ret = device_property_read_u32(dev, "dma-channel-mask", &chan_mask);
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "failed to read dma-channel-mask\n");
+	}
+
 	reg = readl_relaxed(base + DMANSECCTRL + NSEC_CTRL);
 	writel_relaxed(reg | INTREN_ANYCHINTR_EN,
 		       base + DMANSECCTRL + NSEC_CTRL);
@@ -1353,6 +1364,9 @@ static int d350_probe(struct platform_device *pdev)
 	for (int i = 0; i < nchan; i++) {
 		struct d350_chan *dch = &dmac->channels[i];
 
+		if (has_chan_mask && !(chan_mask & BIT(i)))
+			continue;
+
 		dch->base = base + DMACH(i);
 		writel_relaxed(CH_CMD_CLEAR, dch->base + CH_CMD);
 
-- 
2.54.0

