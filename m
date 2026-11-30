Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001958;
	b=B31rrbKR+zlGOIo0jBISKPG3qpKDiXPeCO6bUPdoDPEu+Rq4XOTSbDXhPyCNomq7ZfLf
	 iTJAytThnP+fmsap9xo9ZRXsIxhK4W5ILjEHmxKGpIH9Icq6Mjr7eTYLKVtW1v0F0W16E
	 dvYfiBDALBKStiokzEXzwF5jErNKtgvzsPQl901xwxsyjRbva8vYk+lCjmcI/6B0IiMx+
	 EtCLsQvRvh4BqcaqE545kQuVnnU9MV9SZCY7eVJzeVh71OQPF4TWTpY8hB9gEAUnwjn9y
	 FZRTjzagILS9RXSQgR6CAohR6GGmx14lVe6XarKGJrT/nluV1kbkTfMM4iyzJ/RPYXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BNA79w9/r6NBy9bWG30+5ohz/9YTouTwVCKrfBSa+VI=;
	b=eQvjehmj+CqiVPuLzQ3o6rDJSU382KDqpQxaFLkMIdm45IVRjFNbd3U69MhZJT5qicyE
	 X8L8nXd2owhMj4EnLyC+S5Cm0+hyT3TAmeuYl7m3L1DEA1pBmnjClKZ1FF8KCsHwbqkad
	 gE3xE1MQk2LoY1L4dbqtLP4asEzrJlA67KFEK/YoEbgueDogWSnK9FyNeRAOFPWjnZmX0
	 iuR3SGQ4vJSmgZtN/OGO5ermFF4or1/T5TKrKNVPZz7YRI0L1GfxOEtdq80AU2czRkuhd
	 G0nTXx2EPNedIt+6FcJOOwMsLdk8sY80LTP33w7bCNSMFkC7jJFDcNyT3Vbig7LzkVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAyDdJOQ;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFDC3606A33A
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 01:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFDC3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAyDdJOQ
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491846221ffso8714199f8f.3
        for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 17:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001956; x=1796606756; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BNA79w9/r6NBy9bWG30+5ohz/9YTouTwVCKrfBSa+VI=;
        b=jAyDdJOQOFxPIwcCC6lrH/Sia14jYhxb4uQfxyPS1LI/ql7M3Ww8G+8JrM6tKzGuiG
         9Yakg5Yq7mTNCs1ASPaeuh8qk5SnPbDH2ZoQq1H14XuueZR7cnWGff6kM6P16FqPfe4b
         r3XE4LJ50zjpLgIgoYhe8fN+3zQaBF/AjqUfG1panxmsFBP7bjWWQkkg+BUSoPYO3+L6
         +461ndNg04HTNTt2baHxUJEX+lt+s1nRMttxSnLEFOnqlljeC7FyfX5S7ISOVwEAtnYV
         n9LPsQNXfJYKVaCzohABr1+0lEcpIrO5YNQofa6kU0ai8fpET1C2fagRbSo/i5Rmz0KY
         n2kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001956; x=1796606756;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BNA79w9/r6NBy9bWG30+5ohz/9YTouTwVCKrfBSa+VI=;
        b=tEx2hEd3Zup0Klia6esN7NW09q+8ArrrQwAU3ZZPetONzyrdtzJoapM86Imix47YJJ
         OV+7bZ5lDdAJBUWZCWcCJ7r/9yKE9wWsgcjlIwz0K8TWsPGgCUHud3dPTkSFVgF4RlBF
         hhmbqn8F2mfytYMCN2zCYhKFOgb5QitDJV/hLqN8tGRHAlrvZsi5ORXyavjv6DZ43toY
         iBi3XwFpSjLq9OKEGn1J+Z67uwQLJffXNvnO+Nkaix3oXZ6ZMaAUxV5mtstScEw7EuDJ
         UHRvfih7371AZrx4rSUQFGoVL0+lueYXFoAhtDpGpDowcCtRt4YiwQR/azwP9gzhADuD
         yj0g==
X-Forwarded-Encrypted: i=1; AL+hErFlXWvmpN7OHMiivoxS/fobbmCUzZFwHCA9wcSFxlgP/bDeeXrMVcIK93PhoLgi+FnvCl8gogfa8Tk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+pcMvsGs7YU0Rv5UoO99eNp8XiMnW20jLVHAFn6EwhClXy6cn
	eoI9dTeEpfxYeM9F+coo5spo27QMrtiVV6Rj3fI2eydH4K2GZGwYQOp1
X-Gm-Gg: AZFdTZdRjVICTvnuv0BSRJM7NlUwXRNOhI6hYzfX2EC8tGrkB1i7Qt1txlsaKD9jjVc
	plPZykW963oGD6afQPNF6EIqxS3AZXG2XuVlo+iYnnYZBJEUeZFOo6UwKud8PE5g1YfLWd3qSVI
	vPM7a8erZZo9jw0NZvUK27zte4NP5mUq/FqMpfzIQIRVAetQWpvYuOnowp+dJe/LeF3CfKF442m
	qjcN2wkY5rkgd6XDZi2zkkY3MLN5s6DOn3Vy/U0erwB7yCOoYzu4BS5aZy4ggbbLZ8KPUgSkw+l
	OFr0VIG65ZgK2jLbjsOIgJ7tYrSK0S4P7KuVHnTem84mBMspOqLIGoIQPV5/HgydWHtrVvLi41y
	8Z0OoV6boyUS86OUnGzKpkvM7wcxkLsYHL0LRqiJ70LbXSK+ZUgLC+kL0RDaRmwJcthBq2wAkbZ
	l3Y23b4MrkXRJGP2QIsXvsbHuNxDyKxBwHKRYShbFkGCZ0RU2Yabd0e8pfoqxdkKCeB8WNwrltB
	E7o8vleaogxAA8+rpOT5CZbydLjnBvSTK4pL9d2K2QnofJCWXFpu2YbWCOh2JG/XfTorji3AbWg
	sqYwx29RjCnc0MPZfEpz1caIQi/xfGPLzoI+nZv2j+NBjcXT+b+uAIU382Umiou6bJGfoOWlKNs
	bepnfIfYxp3rP7JsVqg==
X-Received: by 2002:a5d:4b8a:0:b0:4a7:b8ab:df75 with SMTP id ffacd0b85a97d-4abb4f5a070mr49489990f8f.44.1796001956051;
        Sun, 29 Nov 2026 17:25:56 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm36833570f8f.54.2026.11.29.17.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:25:55 -0800 (PST)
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
Subject: [PATCH v16 7/8] clk: en7523: generalize register clocks function
Date: Mon, 30 Nov 2026 02:25:05 +0100
Message-ID: <20261130012507.660547-8-ansuelsmth@gmail.com>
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

