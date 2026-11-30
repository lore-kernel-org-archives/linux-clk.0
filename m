Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001947;
	b=KR9TOaQpa+zCWgmBazE4K5AvMo9sboX7L1933XTxloAuO6wHB0LXCOaUuNwEZwIiu76J
	 1ipzVh7kX51588uZa+MwoX4u9cJHe1UK+aASTehIugxKutQzI2SCd0zD5pBWDUGWHTelP
	 6bj3/XXYC7DuqqDTJlFpN6uvbWOF0h1prlDkUJTHPSeKJfY2X6yU1VWXK1Kj4dGq6JYms
	 fmtlpBhB+u114BPdndYpkYxeJef+egqTLVZaX+3GTGOPsrLsEonM/p30o8iKHhi5XVXd2
	 m6BVmAOWrmwkLlklr+zfikZZIyIO+/0kNleANUVswEvwRXBXhbp+mIbOGeYnmg/xmYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=66a2MIzjAaSXzv6cOesXGPZBge5lG7nS7LLHyDsUF3A=;
	b=qWXOmzsWYh3la1d77nqhCu85NcfR1F+3McWFuvz1nqextnreijD+N/v9by/Be4W6Xqz7
	 NlMxbyijUlHljORNF6qQhZYDigyLHesRIe57evHCOBqasVZv/B62yPEeexu7e+0+QPZQQ
	 a6/45fru7eGgyc1zhMawSlM+N6cz47oWsfEGt00Cug+HNgNa6uaghkaTdtDSz/j53Hkmq
	 1z9tzJZNP69HqffkBzq/CWF69dMs0+Nyl3rtGW90CBxt7fYuavSGEjZD86SO/uen71yzn
	 +1Uh9RkwcY8ZpWxrWV2iOaE3cMqI+8hw4SXDsP1Y8P3+EJiE93y52ZOzxBOh4PDMuiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEY9XZ7L;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D34606A33A
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 01:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6D34606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEY9XZ7L
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so93629915e9.2
        for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 17:25:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001945; x=1796606745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=66a2MIzjAaSXzv6cOesXGPZBge5lG7nS7LLHyDsUF3A=;
        b=nEY9XZ7L9yZGnV47tyWzeTT99HJE3YAICGpua7lC4xDfSXKNkSWvqbq+nhE1cbgOuV
         PE8Q7IL4Yk3Xeyd46CHljq8tUOUAL7hbeQDu+NLn00n9bClfGYMAG06P5SXM/0rPsXKY
         MZmmDDA4g6g4b9cmcHGNzq2GnO0/fS9ymv95ddxJ2e1+pdbd4EE8ilfrEIFcmGULnFkC
         hB/yLtQGgBJA2GwLdJLIxBFTInaLLtudZiigzFzKbfCbZo/m2dQWBG8WL4FUUX1qvDEh
         N41wUv46Xjv3n2Eo7BF8RR1pDm7zeXOXGrRq58hheP5WSrkZDpl8Q4tS7btZfi1iQWiv
         dJIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001945; x=1796606745;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=66a2MIzjAaSXzv6cOesXGPZBge5lG7nS7LLHyDsUF3A=;
        b=zm5yqKmuQD7IkcYaQ/vvHLsulbQ0/KedDIo0/5DsyZ8MRJwd9qmvKyHvVCyXjn6uqo
         Xx650OwY/x4M0XzEPk6KuDTmymYkajswvphhzzwuF5DDxU+OSh9JuDaXbIiq8RAn84LA
         AimS8auy6Cw+ZVTv3hLgqZpBTdRRNNYmCYKtXxnJ4NRtUTnZ07/pAz/jm5gP1x3UrOFH
         Q62jKyBnOIOTtfAHpIeYHUFfGaXjmUmi8uF+qdZTnEqDhkipn5WEHq/T8tiuU2X99r8j
         l13htmza7XRLwjUbcg2Wf+ilb1x/ec5uchakRnFox615DFz9O5s5zuyKZzfxscPYtpYP
         QK3A==
X-Forwarded-Encrypted: i=1; AL+hErFFLmcetMOWYZx4cuAWn6AE/rAwmEfFrV+0CFbaNepM0l5AV1genY2I+TMCQ9ShJIZGsb/ZLLFRTtg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VxhsUc9jBdGYo3Eoib+3VpuanPXPdVnx2fNrAAJscPkMujPvT
	3NZlJOHvvqgWAel7KZhL2zETY6Iu4bEEOtp8ISPzz8LsNfil7HyMRpfG
X-Gm-Gg: AZFdTZeZp76h0y4sqknjK+JH9LutwkxB3cn+RG+Ek2oQFU2p4opNtnhrgsyttj0Igd5
	R+pCRyzAB+DClpSEFG3n5mbjyZe8TqYtdZvivGkYATwfxJfpf6T1VBd0+pr4E8Cc3NvALitkTp7
	0997TLQRCsg1y69UCDP0RhoOxscWFr26TlLJT7WtvnM3JKsshIvXx+V3hp3aoSe4pCQkM9iV1Ug
	wgCgCtlTI9/XxbBNZdn79UtRa+vZTjiTLesZUbvN22KPFYyD+OYkn8tZCE10otSmHdEbkUN8w4F
	jaQCvdEqEFcsmK10hYXoeIKR62MlliXbNzKaXvU9cwRf8awbWmWK7EhzyXGV64mVkz33HKqcnMa
	T1IAUbGHLcYpMN1IcRsXcImjq3hZY3ZRoKe2RlH7VyTwR0pOj+4AJNj4TGsIWL3FzjiycEaEK1L
	tjETUc+vkql3+nrMyyWvN+PxU5N1P5LSBAb8pxcwo/KnAbuKYxpY/JFy1YqZ6NomT5wVxQNVwr/
	bIDoo10ia0KJZBEB5ThrVtapBylNts6j9GJU1r3j4w5aCsXl2OWOk6n50wikuHqId3zLWuY76Bg
	GFS62j4qKIwPtE0pMNoq4wCmatz9hezLWBFv7iEmNiGtaLMtXhT9QvFu1mUVTudll7gKDAfVoh+
	b7TDz9OHNj9V9ZuPHHA==
X-Received: by 2002:a05:600c:4e87:b0:4a7:6bc7:f778 with SMTP id 5b1f17b1804b1-4bb88938d38mr653756155e9.30.1796001945221;
        Sun, 29 Nov 2026 17:25:45 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm36833570f8f.54.2026.11.29.17.25.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:25:44 -0800 (PST)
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
Subject: [PATCH v16 2/8] clk: en7523: use devm variant for clk_hw_register and fixed clock
Date: Mon, 30 Nov 2026 02:25:00 +0100
Message-ID: <20261130012507.660547-3-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130012507.660547-1-ansuelsmth@gmail.com>
References: <20261130012507.660547-1-ansuelsmth@gmail.com>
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

