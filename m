Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062394;
	b=vzL7S0sPiaa7k8r5vOYtZz/86FdZhTqgJjUQMpVyABzgmJKLYk8MBhAn/C+QIBpHqMUy
	 hgeK0rqjY5YmRrAsKnUextvdQKZjmffiRoLibh3AQMhRoV91qdmoRL0RIZ1Wt78WGBCiz
	 ZPluEM3BDuZe7M4y8IlpkbBspW9YOPn1pRdmmBaeH9+BT/WYNyVSe1feb/09bp40zV+2i
	 CaNHWKtRruhbVW+WLWzd49KulzJgRLJ34h9EaaG+rdRGHeSBLobgMZ5dGwmXQTHfx+05k
	 l/pNx1zlEXzS7WVBONiVnP3GpZZbv4a4I+rOzHw1zdxI2kzj0qN56kqIE1NW56CDvBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BNA79w9/r6NBy9bWG30+5ohz/9YTouTwVCKrfBSa+VI=;
	b=qRmm3pgMjb6JnRrMSyLru8MZuWHeoMBtdWJdenG68I6GKKLBbzCu9T1T9lRTGAggP7xx
	 htUuLVF9I3cIT8MjeAlU/2HNU7uOy3O5koPXR2HfVH3CFaiYqnA7mijlBO5/DnJSNDxcR
	 euodBQrdluqUWLkh32RNlIi279EDkrbjiIC+Yz9Dxa1SShwp8UNGNzBdmCxksfSxF0mcN
	 9pliDPJoDek4rMjTdka6RZOpRUk7dw1u57AKwd2LBWW9xL3PKgsd2BbLKTfB3Lg341dqY
	 sotKxE4sd9Bv8lgFcYQMzy3BDAJpzoUq/K+B7slea5xkoVHUEolDmzz9ISKqwL2hazw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5VflYMs;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDB5606A32F
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 18:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBDB5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5VflYMs
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so102398295e9.2
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 10:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062392; x=1796667192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BNA79w9/r6NBy9bWG30+5ohz/9YTouTwVCKrfBSa+VI=;
        b=q5VflYMsw8B1P98hUydxK5z9jOHQrAbHsok04sXgRq0pR4dYkXVmIWM+hyMjQPtXnD
         aS1tdZBfYqFnzqTQX51gxzp1Bpg5GsmObHoeKgViYBQoWDkvzeT8/SpebRJmDXql8Xpu
         1kCg2otBAdPB6jprAhSdJSJKX8HRC9+xVqn6qQK/bHgDQVe721cUAyCnWeE+rTF5/c4q
         X1i/lw4OYm1HGlvVUIlDLnLAxX9fgtCHl1v10763MXAz/kDa7WVGlWUXVvDyiJAkOdQy
         meLy2K58pcPJl+2aYj05xNE43djXDVrH1sgs7pQTGQXcJiZSRVbM29JvT/by0ghyUpWl
         PT8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062392; x=1796667192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BNA79w9/r6NBy9bWG30+5ohz/9YTouTwVCKrfBSa+VI=;
        b=xn8QkFnP8hoytMB8p1rfzdWFauL0mwW6JYRGJFoxizk7ER7eJJkbSRhGBEChcM5zQl
         JW96uHWIiHnvNVvby885+zTHIcqNl/3J0YicvqH/25vH5FkBNTk3+yYDFsg+ttwcznz8
         EbsOfUMCgEpOvcyEaySPjhUX20xo/7EzmRjAFxxpgNoX2X4IohMNc7IcrGPNyNR5CQMQ
         SzGsvsytO8ayx7s8uEK09C/Fmx3ikQKSinV8IOYOAx6qOf8RRWK/96LfrYl0ImmPwVgE
         rN4S2k/0FA/utCbGMBdheMOVksgyP82shhGqrXlHaJKZ3ABpoZZifrhT6DPMuTFIQIkj
         /zpg==
X-Forwarded-Encrypted: i=1; AL+hErHS7sKE8y3iW47eNnMmWwUZSN1z1XS08uNhO0FrVK0a8Sni3jcG2ySJJiSI1a/OqehwjvdWeofaXUg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8osfNUK3O75gikeK2L7v4D2OF1WJk431SeVyxGJyu0QGzbtOG+
	OXbN4gwtvYscduZjtiQPh5AqavTOd04d/PReYUTAr/WFRtm+pMC7wMCM
X-Gm-Gg: AZFdTZdijRqzfl0PclzNZERD75Nc1qlHD6GBpbJdnE8Txf3s8aJOrOBWb5eBxJhy2Qw
	2WtJHWCJpnhBLmQ0Rwbp+U9NeStSAtR/WGOTBMU2MmVhZ35JS/xfhHBX7uku7L4KoBwhZhxgFU3
	wxEwFHwHZNtMO89/1qdSmzEHboJcH6302aWQIPSmzEcRUFloSz8Q3GSSuK8i4r6r8LtHcMxXH0g
	77alH0aK99flnojFIFb7rN1zgMcsEajDX5I8bhuGYBDJUQSRfLf0ZpMXOZcDnfc7KnQmBDOu2Uz
	zemzhgTwT2xwDF6ifL/nI7HX88HsikbUrkL7RypX2iIBRMgNN0X7wf0eqAWjdwjwVP+HnPZPxZA
	y7TzbL9/EuQgiF+gc2SNEd7Xx3W00UazopneSK5FQI0rXQhAJPwcfzCYzHthG1QvhFIiv6MA21Y
	EY6+5r3ggY6LQrgKwJ30v+fhbRMO8uakawUA6R2Odm7BEtHRMXgsA8IQ179endakmHtMt8rkZyV
	RDqTVsemEIzhnXqIKtqv5VUSNPac6zrFkXXe/383A02R2pkIC0zp4ftndG2GUmZLTvsmxy7cI1X
	vtNV6Ul7nikjLh6vX8PLM5V6j2KtcljEEd3Lrh+hC6iTRwvcYPVjeo74vvdylbcWShRkSr5yvox
	lDYrIoSr4FXFW3wuJC7pm1A1Uyk/mfgmsTQ==
X-Received: by 2002:a05:600c:4e93:b0:4a2:190f:cf6a with SMTP id 5b1f17b1804b1-4bb8894283emr694674695e9.35.1796062392180;
        Mon, 30 Nov 2026 10:13:12 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm881685715e9.12.2026.11.30.10.13.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:13:11 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Felix Fietkau <nbd@nbd.name>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH v17 7/8] clk: en7523: generalize register clocks function
Date: Mon, 30 Nov 2026 19:12:52 +0100
Message-ID: <20261130181255.693022-8-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130181255.693022-1-ansuelsmth@gmail.com>
References: <20261130181255.693022-1-ansuelsmth@gmail.com>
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

Airoha AN7583 SoC will use the same logic used by Airoha EN7581 SoC to
register clocks. Generalize it to register clocks defined in soc_data.

Add the clocks definition in EN7581 SoC to support this new implementation.

Add the .num_base_clocks value to declare the number of base clocks.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/clk/clk-en7523.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
index 59eb41f9fa80..e91fb9c066c3 100644
--- a/drivers/clk/clk-en7523.c
+++ b/drivers/clk/clk-en7523.c
@@ -151,6 +151,8 @@ struct en_clk_priv {
 
 struct en_clk_soc_data {
 	u32 num_clocks;
+	u32 num_base_clocks;
+	const struct en_clk_desc *base_clks;
 	const struct clk_ops pcie_ops;
 	int (*hw_init)(struct platform_device *pdev,
 		       struct clk_hw_onecell_data *clk_data);
@@ -1117,11 +1119,14 @@ static const struct clk_ops en7581_clk_ops = {
 static int en7581_register_clocks(struct device *dev, struct clk_hw_onecell_data *clk_data,
 				  struct regmap *map, void __iomem *base)
 {
+	const struct en_clk_soc_data *soc_data;
 	struct clk_hw *hw;
 	int i;
 
-	for (i = 0; i < ARRAY_SIZE(en7581_base_clks); i++) {
-		const struct en_clk_desc *desc = &en7581_base_clks[i];
+	soc_data = device_get_match_data(dev);
+
+	for (i = 0; i < soc_data->num_base_clocks; i++) {
+		const struct en_clk_desc *desc = &soc_data->base_clks[i];
 		struct clk_init_data init = {
 			.ops = &en7581_clk_ops,
 		};
@@ -1602,6 +1607,8 @@ static const struct en_clk_soc_data en7523_data = {
 static const struct en_clk_soc_data en7581_data = {
 	/* We increment num_clocks by 1 to account for additional PCIe clock */
 	.num_clocks = ARRAY_SIZE(en7581_base_clks) + 1,
+	.base_clks = en7581_base_clks,
+	.num_base_clocks = ARRAY_SIZE(en7581_base_clks),
 	.pcie_ops = {
 		.is_enabled = en7581_pci_is_enabled,
 		.enable = en7581_pci_enable,
-- 
2.55.0

