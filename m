Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679735;
	b=gWBuH1vobRfuTXnBvoRYRUjS9xiOPBBHeyz4BGjgJlAp0//r5SY3M5ZhzCVLmvs1URWu
	 PvDA3hbqPlQrAZW1WTbCT5KVrSjIsWk3aHxO8rI46MTswsOFLC9KTjiLIgx4AEJQHRw9D
	 Q1oFRisDpFwgy8Ss3p8g9z5ZcS7SVcbx15NEamOmMCgX8sHa7JdNKQY9OMkf5pIAVVaMm
	 HT2F7aQOb3SQGsqlTQrVeeXgWfuC9uTjlDXfmaN72D9i/woHkY/nOOd3TfQW66gcMhBvD
	 Fyb2aQw8soztd0DnM/EFcLlZFXAaNUkkDHpy81UOYT8slj458Gs1/4lLH4rBfy4e/5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=W9IfXNLB3m+dEFu6ocMZ+yJVRf4y84326QtVhoQ9kOc=;
	b=djvVmI1IlpmtvK4TPeuw/ZpE35THEco1pA6EY1EOQ2DNC+R+ziPcHqLWYtY0QPCau1yr
	 Pyasavjugblc6OwLGpJdK1g18TVIT/s4UbpPJNrDWypjrhjSOAcobvKgshszcs+rw06tq
	 ICJLU9Ab4WzoANaLVEWFUr8ESWu8TaVEtmPscY53Yq4fjcYaancMkLSZiarxCkw8MTxOP
	 jlMupkuY1SPilBmJLsf4Cgb2lmb2FEZaU2NIo0eqfubtmOtwsIGdrrSkDDPNgUCsVAJ31
	 Dwpi68q3r4LXzpNTdW1Pl47HDDABho3oIpU0YNWGL80F6cJnUy+5UYgv6y6f57PzRkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJlcf1ur;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32828606A334
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 21:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32828606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJlcf1ur
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so30396365e9.0
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 13:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679730; x=1797284530; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W9IfXNLB3m+dEFu6ocMZ+yJVRf4y84326QtVhoQ9kOc=;
        b=NJlcf1urInezxL6lICZgeGu9a5CEKEbXbR05eF6ZyBnqkhQNKZJDyRDwMY3VC1z8Ug
         tWe5NP/MMa6jpapfw2P9a7tcQ2Bik4l8bE17qGYbj1eiL9oHkWSNj+aa4OZKfseepH5F
         i3jwOWqlirBotd5/Y0Va2QrK2X5VFdC8Qa8xPi18btcifrVxuNenFOdKvF5n+GtaEsip
         EvmgFMWIgAT7wWknv5Ibo6vc+I0/4EETGLuq5h3FQNGIdSrJKcPvi7ZRHofD4LupyFT+
         AbARdabN4U6UpklO8yxV2veyv2Bu+3uXjXMEovMX4QAHI2Fb3qO+cJAXjO13Txa8rXS/
         cQgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679730; x=1797284530;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=W9IfXNLB3m+dEFu6ocMZ+yJVRf4y84326QtVhoQ9kOc=;
        b=Bj9+jjc7m0Ox/bzdPzICI5PbgEZg2ue+MvcAntZeioLS6xO44vucjiGQ1d1oZOUTzQ
         CtjEAuSlkW5+k5heKF04U+rRB6VXD8E5qI3UvJnj0PF+QmGARv9JNf90DYWRENUpqaVh
         sNPLQSuH14EYWiMl4FlJw/oDaDSi6zli5E2PVT3uECH0q9aXUL3G57bZ1TAe+/sTVp9a
         1XDI2FMPCjOJ4kFgrSyEOQEb7tz20QrMH7WYtdPGwIAvbfvxa5apRuXv2ceWXM806b7I
         mGW7O6fCdM3UORzd8XQ16T8pY3eOy8ZHNBVT2dvWfkitFANwWGBPfo3CI7u23LLr90VN
         gNHw==
X-Gm-Message-State: APuU4Z+i+dBQKqgBbRa71RETn9UPRUQzEUG+iWfdO/sy95DBC2YKQiWw
	VfVJRaMFbeDhGlP2wwsd3yHRNmiAwm/EY0uL0YGmP2uJ0ChafHrIDW04iCPFZH5P
X-Gm-Gg: AZFdTZcYTQ6c83Nn46PcC+y2k3p3nsJeYVB5JMQgVm9Y2Z+VwDN1DyMUT3gZAmpiPmc
	j31yZYySlmA17RW06VfQYOJh0msTKaqgtjQ1dMCotGMjQy5n3X1cTwStJ0f6n3TGG72EWwwf8Xn
	Vn9+XtjwF+cl4fEUBVZCoBawm/9+xspknKTQ//nSkhazmrHPpsPGo4T7UF/40GBXfDDUpfkK32N
	ka32lCPJg22K83NDd2bYHiuIef7UqvhYhEkWExNh32R8v9TRmU181WxTqZgy151a5awryMsl3St
	w7xbfxDbcgD3s+FJ5nyAk2rnvWZ8Xf78pkG6fyb3ff5pNS6591aPfcoKchWAkrfQYABPuphtoT2
	C1HP+/Sx+i4D2BnJJN0F5WFzcjldaEbcDHMREKnGaau8J4zcuZbL1bZsHWEmT+q9jxhEKZnCXSh
	+e0muWTQTfpxc6zZf/hkiseIcjXwdljIWJHj1+/CLqGrKGOSnZw6p20dThbe2s1ebQm+r4C5KhW
	KVIV6PnRfHv2Az8tukRlWQQIGajyYr8zy9dg7uADVrYOt+aexHnKX5p9I4XI3JuGcG122ca8YwQ
	Q/qUdIWvwezAqU01yVBVs5huypkq2Zhn8YKjc4EsBl52a9FuOIHxOdZucZgG2LftQU2nz32C
X-Received: by 2002:a05:600c:4f84:b0:4bb:6752:8400 with SMTP id 5b1f17b1804b1-4bbeb8d0df0mr247441775e9.17.1796679730368;
        Mon, 07 Dec 2026 13:42:10 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:1396:2b87:c9e9:eea6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3b1easm19507385e9.10.2026.12.07.13.42.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:42:09 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 08 Dec 2026 00:42:04 +0300
Subject: [PATCH] clk: mediatek: Fix memory leak in mtk_clk_register_mux()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-clk-mtk-mux-leak-v1-1-9ae8484523f8@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNz3eScbN3cEiAurdDNSU3M1rVMNDAyMjAwtTA3NVACaisoSk3LrAA
 bGR0L4ReXJmWlJpeAzFGqrQUAKKOZ3HQAAAA=
X-Change-ID: 20261207-clk-mtk-mux-leak-9a0220058750
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Laura Nao <laura.nao@collabora.com>, Chen-Yu Tsai <wenst@chromium.org>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

When a mux uses the hardware voter ops but the hardware voter regmap is
missing (e.g. the "mediatek,hardware-voter" phandle is absent from the
device tree), mtk_clk_register_mux() returns an error without freeing
the mtk_clk_mux structure allocated earlier.

Free clk_mux on this error path.

Fixes: be8999925937 ("clk: mediatek: clk-mux: Add ops for mux gates with HW voter and FENC")
Cc: stable@vger.kernel.org
---
The same leak in mtk_clk_register_gate() is already fixed in
linux-next by commit 187ab4ed5c13 ("clk: mediatek: Fix memory leak in
mtk_clk_register_gate()"); this is the matching fix for muxes.

Build-tested only (arm64, W=1); the error path was not hit at runtime.
---
 drivers/clk/mediatek/clk-mux.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-mux.c
index 5f4b07e7c757..d4c23a8ec510 100644
--- a/drivers/clk/mediatek/clk-mux.c
+++ b/drivers/clk/mediatek/clk-mux.c
@@ -290,10 +290,12 @@ static struct clk_hw *mtk_clk_register_mux(struct device *dev,
 	init.parent_names = mux->parent_names;
 	init.num_parents = mux->num_parents;
 	init.ops = mux->ops;
-	if (mtk_clk_mux_uses_hwv(init.ops) && !regmap_hwv)
+	if (mtk_clk_mux_uses_hwv(init.ops) && !regmap_hwv) {
+		kfree(clk_mux);
 		return dev_err_ptr_probe(
 			dev, -ENXIO,
 			"regmap not found for hardware voter clocks\n");
+	}
 
 	clk_mux->regmap = regmap;
 	clk_mux->regmap_hwv = regmap_hwv;

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-clk-mtk-mux-leak-9a0220058750

Best regards,
--  
Alexander Letuchiy <asalde.le1@gmail.com>

