Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062391;
	b=OyFu1m17pB3VyzRvNlMwC/lUgW0m1CFzjuZqwIG+sff0QaIHTzyHrbkERWPpxLT/qtqo
	 H86wQUCRVD6LKvvVMtJ+XnP3oGMqy/tqYrV6LdeBFsXU4FHPL7y1aNSCynGaYpopzqwCQ
	 YgP6TLFNG/c164MK8nt+bsGIRtUBUzXmarMGZLnqvh6WViyxVDytEr5hjLelUx68usu2O
	 /Uxaye1P1cyJgpBNuRMbUz5DEax4IDcslfM9SY3vmYufG+6xijt3w2vfR2V/0C6w3YFAW
	 j85hfpHi6x9ofCnIuVWySucmAQB23WKjTJH6qPIbVCUnO9C+4XwKSwzIlVRsRjOFvOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=66a2MIzjAaSXzv6cOesXGPZBge5lG7nS7LLHyDsUF3A=;
	b=LfX4f+IAtAbF392AdIGQ3ZmveALwtIqzyt1FdO91tqLk43sccr6ksNdR56ms4UIblXNb
	 TzjrbEPKPUm1YbLiPK/tdofSkBdWqC/EoX5P3h0ZbrC3SQNH/NSJ9VkT75/X8lE7osbu7
	 JpU0sDhR7KliwtW8NW3/4KiZaAeQl19nVLvID8PDFzjcd9R30K9K1hsTTWlAmRsSteH0N
	 DtM/nEBAhnOB3yIOY5G9ErzMhdZDbqdX3bVAovoD/q1FokKFUSCOv1RxOBk9gKvhAdovr
	 KrJ2I0Jffd9mDSVgnAAHfFO/+EHS+Vbk3rfqH0qWxpXL01aebWkocCBbXwBREU23uIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AW5u6jrI;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C26606A68C
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 18:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90C26606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AW5u6jrI
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so49045205e9.2
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 10:13:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062386; x=1796667186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=66a2MIzjAaSXzv6cOesXGPZBge5lG7nS7LLHyDsUF3A=;
        b=AW5u6jrIwEtv5eC+DKMh/HFnBZggP6/O6gJMdmfK/2t9RIlHKZXVzKOP3bATKL0Ulj
         CvaDS3QLMwxh8JmfgJkbwZJxOMZwQDcYgdYCewrVQuT909VYZFA0HRNT60JukrCOKOzJ
         iWn7ceuNQcudgz3Nw3lmFFl/f4CZnPn7OWjsRGMpkJ5W5ERjHtWvca23e0mSS+JXlu3m
         2l2fb3SMYXwNJIgGEntFYsMTyEiY6dFlry+Fvn8zJCHkIrCXpRuLV6Dgsq3ZSlG1FuIL
         5buFuckC8xzLtwVebRzLb2bU49GUZj3NxY1imw9eJVykkFp/eROV8OmHKbd4AyLXfKQ0
         mP1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062386; x=1796667186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=66a2MIzjAaSXzv6cOesXGPZBge5lG7nS7LLHyDsUF3A=;
        b=HFI+ysr9ddAacbYH896xHwrwv05/pSuRbfxvdvI8N1RG4fyDynbPtp2lNKEbtN1zBZ
         b0N2y041spA/R8HPoYpMWiT/acgktf6DgrTVqfu2bEiDweGBNu9YrOYUuYDfwpXpu/MS
         HBjl5oS5xMfOVpTIZ4QpQewbxJpDZHFa4kQKXEHNEI9em2N1KPiGwrCMWTn2BEksL/ux
         fLi1vc3pGtl5/ONIc8ikWHpIlrJ5unuTEtegSFPxUzAziJdsbwq2tu3xxYknQsYZsV4H
         pufRL8kBb6t6AQ6LHvrDoQ/Z+hS/k06NfqTa+m7FHz2bfjq9ZriO7g16l0kSaF/bo4V/
         3/wg==
X-Forwarded-Encrypted: i=1; AL+hErEos8i7X4X6bccEnKSQdsp5byEoJwxQkV0m5GLU+dWclgUbYgH+fNg9ImVZIYtnEjeqdszu+mqV1xk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mw7JP2rCXth3ZjcxB++Vl60RE2wzN/+gsxEKkFtKbwMfHwGj2
	RRbdCggKuCbfU9HyZKB5rqGVC8bt6LUTZcZDTPRlcB/+Rym+dtjz8XtO
X-Gm-Gg: AZFdTZdMI+WCY43hzDdwtvhu4nJcA4khAPKCXNV/EU777LHHR+uI9VRlTkSA3urU6+n
	+93wldL4SAE1rex2J12bIkk1TgGa5LrA+P7cfJ0X5oTen8JuUdY5I0YBeTIqH/9U2VUXZ8ehQl8
	sGmuohDgqYob8alHIuflaDpmCaLQ1vA0+tClD6mS12PwoDJ1nH9YDW90C0EPwITsi4DD36z+0/R
	gDS9iMGGZhQcmytka9+iEdnFK40abSkrNgf/p0fmHGazn7hFAe0qkRr5iOkEWxL0bHrUz0Qfvl3
	Vu/t8QvOC7iPKPZvzHvC8kgKq8X587oH/O0Ra0yZqD3yWVcH7b7OQQwHguxTdLCjqgCKugYI0oI
	G3qCDKWPECeiIOW+PP04WB9LYTgKOpUxY/lkC9eY3wy5vbRHVFvoTc5rvQdMuXtzFcJCFDQd3Zq
	pgy6BFR5IP54XwoTpz19plrsmAVWw1usTtTyhpBF5n9nt6m3mksnR67v6TGZlAtzz0ZimnXBURg
	g0LiB3SmHoTJyRTx/3TjsNS/1CXwsPBzUObdwWHMTiSB2kYzPxBhDHFyqIbzYEN/9PfZ1GHUyIE
	buO32PUYLxI8iCKBQTD8+BkWkZtabMl8igNcU0TLZFqfWhC2xHZX4n4+MEAZ2/Qj4qFIYBeXbcM
	pcmc+UI9nuQIkPROk8fVu8Q4DwRHR3+Y9mnDrPhHZMDnuNnPzYR8xzg4=
X-Received: by 2002:a05:600c:6708:b0:4ba:7e6:53d6 with SMTP id 5b1f17b1804b1-4bb88940848mr615457285e9.33.1796062385822;
        Mon, 30 Nov 2026 10:13:05 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm881685715e9.12.2026.11.30.10.13.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:13:05 -0800 (PST)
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
Subject: [PATCH v17 2/8] clk: en7523: use devm variant for clk_hw_register and fixed clock
Date: Mon, 30 Nov 2026 19:12:47 +0100
Message-ID: <20261130181255.693022-3-ansuelsmth@gmail.com>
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

Use devm variant for clk_hw_register and clk_hw_register_fixed_rate
to correctly unregister the clocks on probe fails.

This should never happen under normal condition but it's better to
handle these cleanup.

While at it also switch to dev_err instead of pr_err for register clock
functions.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/clk/clk-en7523.c | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
index b38d7b5dc0ac..ae34506ce211 100644
--- a/drivers/clk/clk-en7523.c
+++ b/drivers/clk/clk-en7523.c
@@ -651,7 +651,7 @@ static struct clk_hw *en7523_register_pcie_clk(struct device *dev,
 	if (init.ops->unprepare)
 		init.ops->unprepare(&cg->hw);
 
-	if (clk_hw_register(dev, &cg->hw))
+	if (devm_clk_hw_register(dev, &cg->hw))
 		return NULL;
 
 	return &cg->hw;
@@ -707,10 +707,10 @@ static void en7523_register_clocks(struct device *dev, struct clk_hw_onecell_dat
 		val = readl(base + reg);
 		rate /= en7523_get_div(desc, val);
 
-		hw = clk_hw_register_fixed_rate(dev, desc->name, NULL, 0, rate);
+		hw = devm_clk_hw_register_fixed_rate(dev, desc->name, NULL, 0, rate);
 		if (IS_ERR(hw)) {
-			pr_err("Failed to register clk %s: %ld\n",
-			       desc->name, PTR_ERR(hw));
+			dev_err(dev, "Failed to register clk %s: %ld\n",
+				desc->name, PTR_ERR(hw));
 			continue;
 		}
 
@@ -755,24 +755,24 @@ static void en7581_register_clocks(struct device *dev, struct clk_hw_onecell_dat
 
 		err = regmap_read(map, desc->base_reg, &val);
 		if (err) {
-			pr_err("Failed reading fixed clk rate %s: %d\n",
-			       desc->name, err);
+			dev_err(dev, "Failed reading fixed clk rate %s: %d\n",
+				desc->name, err);
 			continue;
 		}
 		rate = en7523_get_base_rate(desc, val);
 
 		err = regmap_read(map, reg, &val);
 		if (err) {
-			pr_err("Failed reading fixed clk div %s: %d\n",
-			       desc->name, err);
+			dev_err(dev, "Failed reading fixed clk div %s: %d\n",
+				desc->name, err);
 			continue;
 		}
 		rate /= en7523_get_div(desc, val);
 
-		hw = clk_hw_register_fixed_rate(dev, desc->name, NULL, 0, rate);
+		hw = devm_clk_hw_register_fixed_rate(dev, desc->name, NULL, 0, rate);
 		if (IS_ERR(hw)) {
-			pr_err("Failed to register clk %s: %ld\n",
-			       desc->name, PTR_ERR(hw));
+			dev_err(dev, "Failed to register clk %s: %ld\n",
+				desc->name, PTR_ERR(hw));
 			continue;
 		}
 
@@ -1103,9 +1103,9 @@ static void en751221_try_register_clk(struct device *dev, int key,
 	if (WARN_ON_ONCE(key >= EN751221_MAX_CLKS))
 		return;
 
-	hw = clk_hw_register_fixed_rate(dev, name, NULL, 0, rate);
+	hw = devm_clk_hw_register_fixed_rate(dev, name, NULL, 0, rate);
 	if (IS_ERR(hw))
-		pr_err("Failed to register clk %s: %pe\n", name, hw);
+		dev_err(dev, "Failed to register clk %s: %pe\n", name, hw);
 	else
 		clk_data->hws[key] = hw;
 }
-- 
2.55.0

