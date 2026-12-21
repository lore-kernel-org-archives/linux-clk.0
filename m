Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860668;
	b=dEd30tVVJA/WL4dnQ2eEwSoEXigoeyqJn3MSjEu1nxVB3TDQtadeKjIJ5EfuKKsgwdAS
	 un1agIIZioSogQeZ2RsmGrLFqKIRyr3BIBUlozQZnA5uxVrv8MlefM3RFlwhU3onjlzo5
	 uR5zyyXgwDYDz96jm+jXVG/vg7oqGL5BBKc17OgeF1RSwCWS+Ful1EtsazsK2SD4c1n2v
	 WG6p4QOvnVb47uXOi/Eqw5wK/04sgLMprjqFXNw5i+l1qm+4v1b8o0ywRTF3kztm6sC3A
	 BKx4UpjdPn4Y0mqjcODcP25AjkFhWdbspjhNEsWyYrmdXnUh4ol31kyV97NOKMr9v4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A/ifxuW4O77zhizWYs4s7TYo5l85bgiog55/n7sd8K4=;
	b=fm/uwKaqbJ7nRadmWIJ+OWHtpJOq1ASHEGYOT63ns8kdU0lnnsmmU5sTdtRfLvi3oDIy
	 ExbXzX/ijbusWeRP1DRU8OIo/0W1m2jTGkCEVOVTV7xTn/7fmfTeSS6LV9rWEuAoWbkX0
	 uCw4hqZSaHnW6m1UuUwetYB5km/QPAYNmEinfxC39EoLCruUvwo9VDXN01AFSHbP0olvL
	 9fbvhwnVFbqkMJPbud9zRimDGrp6C+sAL5G7Rv1eSwuZ3C1E0BvQu2bQ7kW3HIojYmgNX
	 ZaxQ8FiGNPaZB7VM1cqGi3xpA7+CRU7dCbTZhRzoakqk5D6WBlxX451HhK8egQvy+Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V+jJ9ijF;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A14606A333
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 13:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A14606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V+jJ9ijF
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38aa42d64daso2982597eec.0
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 05:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860667; x=1798465467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/ifxuW4O77zhizWYs4s7TYo5l85bgiog55/n7sd8K4=;
        b=V+jJ9ijFzLxEIuvnZy6eM/KWefuXUP/QC/I2gQoZV98iegp3GbiBFflKzWucs8vlVQ
         urMGXgSB6UfBR89e8GesF6L6tJJPAezUyxcXl4KG5G57WZNHL5hrv7ehkbhj2Ed9BaYe
         wcGx8r8lJXW8wx+RE9BVNq+7CqgnfssCz390oaqrqP48wnNTWG4mhfrHzq62e+MibF9x
         MHlKMknUWOh7UZJqATybFCs9azahlf9YB3zRLJqWBXl2kU85l02nW2wpfpJ2Xjac8TWB
         1GuRXGv/XE0MLBPYWWzO4KN/gQwfuX/9phSy1rV28zRSQv2NSN6XAevYOLnj+p6hxQer
         xZqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860667; x=1798465467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A/ifxuW4O77zhizWYs4s7TYo5l85bgiog55/n7sd8K4=;
        b=XMW8Xy9q1NoHvzvf5vhtg37UIA2vRRW/lLlQRj+8TUJoGJE+YP74OFZ9xdJhzTk27F
         ga0s0JacFdgBv0+msRLLype4CL77UMLpNTQNXSdwH0zDuqCmLYDys/9j3zmsur5rcMTn
         NZn/Hi3u4JjrwunJforL/NwSP2eLdaD87+K6GUAjX1RpUGtn6WzCDEJZdnYm7Z79d3kJ
         igpEtrl2LIyu6E4gffMAXwnvmf86u07DYCLjpfgbtBd+h2FB8Bvan0s/T/BmPG3nTHsW
         K6n7aQcQ/TNfq462g8XvFhUaaJYR4V7O+33OP7+WtHnqOCnMEg+FXE8GAs3i/2ILcn/c
         JXQQ==
X-Forwarded-Encrypted: i=1; AL+hErFLkDaIV2XiqcQhMcBl7h+zBjN2Pq7kYOpDwFJFjU2x13Gy5VngHwej553PdQFNHZ2Jl1nun7sjjZk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEy0TK1nazAkZlT0wPGhMLzLwRGixsjLKh2F3W+07DEA95ZoVgX
	j9OFZMKpbeSZH0i+OviYm2tzv9EJa/0ePpiOZNh0pRJiQTvnNGfPdUxG
X-Gm-Gg: AZFdTZcc2ELMJKu3sOHYhYHiY54k1/uv/ImgYdd0hiAE6h6QZgIm7nsT8XqFrpeKaOo
	5pbO8qJdGMpXIs2p4w5ohJdCmy7VxF7xpkllddaJSs6EgHGFOmyBmdHdiHZxDp5DBIuGkTEKxaD
	cIlVMGt0ib1nI/BZbYZ5qPLdu4Dr4iijK9prZLgdctYZKtym64hftybXJ5cjLwEFj70E1RZ4icT
	GewYXeW9IgedC39HmHOYfiwU5ktL5C3F59wbyEmR+cmOyp9+xYvAH30yxTt0PZ5Pvhwc5mprzaK
	zOLFM3uqxO+JabtzqpKbJL8Iw6eHY9AMSrQ9uTTsJA+S0GcUV3kfOfWPOx79Iq8EFxkDwEYvNyR
	6h10eWlXyRWcHBL8veXNpQhG4X2nKiegPX0yCUmJ4j1xEhaHIijpSAau4dnNEx82WFXV40hjO6U
	FtRqUA/IVURRdN54NwMnJYTueqEpeq3xIyp89p1O3rmKjNm0o0y7EHTcn3cxKtCpm8FJt1r11h0
	XgfiilHGhSrRpwqrZMqzpWDdYM5h4kZF1k6dfbnpwRXcnfu7CIvWEogQXulx/ZRBej8RabO14VU
	mCc0VdhsB16AivH0SBBfA5+UfFwkg/W/6TbX6KXln9Dx2RC+e/EIsG6ib35ofotyf+Q4dxKKqLY
	YRaBL4OZW
X-Received: by 2002:a05:7300:d508:b0:38a:cad0:620 with SMTP id 5a478bee46e88-38acad00ed4mr2446539eec.17.1797860667314;
        Mon, 21 Dec 2026 05:44:27 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:26 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 01/18] clk: mediatek: Skip common MMIO mapping for PLL-only controllers
Date: Mon, 21 Dec 2026 22:43:45 +0900
Message-ID: <20261221134402.3672780-2-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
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

mtk_clk_register_plls() maps the PLL registers itself and does not use
the base address passed by __mtk_clk_simple_probe(). The common mapping
is therefore redundant when a descriptor only provides PLL clocks.

This change was mistakenly added when adding PLL support to the common
helpers.
Limit the common mapping to composite and divider clocks, which
actually use the base address.

Fixes: 5a5a9ce0c656 ("clk: mediatek: Add PLL support to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 26e5e177929f..f5938672ba20 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -487,7 +487,7 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 	}
 
 	/* Composite and divider clocks needs us to pass iomem pointer */
-	if (mcd->composite_clks || mcd->divider_clks || mcd->plls) {
+	if (mcd->composite_clks || mcd->divider_clks) {
 		if (!mcd->shared_io)
 			base = devm_platform_ioremap_resource(pdev, 0);
 		else
-- 
2.56.1

