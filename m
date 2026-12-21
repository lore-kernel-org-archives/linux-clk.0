Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860676;
	b=Huqrwmc2H3AeBPdBnqFnI/eKc8Bf5OP52SGD/2N+0Moi/EguikPxcvnse0WOAESlyH+P
	 JKX3UpO9aumz3/czE+UGth0QwhthvA3s6f2gL1A+YfS2Q4j/XHF6nMXnDtakPwr6vxvrp
	 wX4PxrpuyP96f/ZiFwDulixDW7HnX+jUKuIrwD1bY0isUqU1wWJ6ZwDuOvb90ClveDqsV
	 RcjFYGjBRoEe6vby444Dme3CZmhIgH+P/QUBLEwURlR+cr3ANNwo6T8cyQzgKmSIATZeB
	 lFJ4v8WQdil4bx0ilJmW4Qt40U323H9Zw9ADuPMlj/40Yny0Et8ykpynWLHpMyrPO9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zHqKYMOuV+ME76BgtNdH0N52ohInoBVZAzhxtS2MCKg=;
	b=Yo2QaLOHIP6nGx2SnxUxpQ4JOkVdz5ZSfXkF5iDYkp4hvQttL4RnEVvE3zC8GkgYzGxO
	 0qZe60dokvTQXPibOhm6qtg3jVIvM4/fHIuFgvApds2kQylZG5gkkMfOJYZ3Cn1XWvdYl
	 pU0gZH8afS1vGduKgNvWK9aBnH2qjlAuit0lrhTuKXULWlperdIAMQs9I6NwKh0Fehg/u
	 ZSDLjFKV3p/BGi7MQYhLCztNtvoBgzjPdihTOI+EKdE7xpyDC0M74eKlpEGpIgryDJARc
	 2+5iAHozGQGDXprOezbTSV4omxwQgqTapnbsmQuQMs+TEak1xe9YxmIwLkuOyJwi2rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2iAv9kW;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB937606A6B1
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 13:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB937606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2iAv9kW
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso7634417eec.0
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 05:44:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860675; x=1798465475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zHqKYMOuV+ME76BgtNdH0N52ohInoBVZAzhxtS2MCKg=;
        b=o2iAv9kW08fA79bp5rZNbD9FlPNHdzcpETYljBVf5mvaBsxsdwVv2mXL3qrnfwfIWX
         TKmJtdQYtcMmcS+E1gx9NutLVp+KfSu4l3Pt0rKzsqnMNgIfkYmtx/jEW/c4aFc+2VLw
         bCSH9besgFOGKPzAVUEGTudaOo/df2NQphY353VqI1HmmFpoX7ayBwIiM+a3hzJdD0GU
         KPK4+GJH9PJ0KXMKsRJD3q+wXHkWxKrY+GaHYiX1trmrVzSdEKKXNuJ4eVmTv+o4KSCA
         fZfqw+X/49avjf450ZWTtua4bJsH4rD1gEPbjAQQFPfPT9yyk036PG1NLFXyHMZRQuLy
         BeuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860675; x=1798465475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zHqKYMOuV+ME76BgtNdH0N52ohInoBVZAzhxtS2MCKg=;
        b=2jF9WsBdLo3SpbWL+euBIxVkRvAfRV42PWimL/g2aaE1a+A/3W4Wb/EnO5MwpFDHYh
         h4D7wTJT+a7EoZKH8l0mDjfVIaPXu2nvkJ0bwFTblcQpHD5xZItognmxVGq1i4bDSrXF
         3Us8x2GEvYyU/n1MVvFKrcpvAmIMia7ELzRv5l2x22QfIAAf1ySmDuaEIWTKXtcPeEqS
         YG4F3SmdWzFpZNcfrs5v9Kv5/2oOWAqpA7w6AhK63Sw+uredMOaqGabzgwOttpZD65K3
         KvN0WLsgBJWJZKYxzFg7PDl6BgdkzW0WeAKDjnXua7sGkJ9oWnuZcD1RviKbao97bGrm
         0XiA==
X-Forwarded-Encrypted: i=1; AL+hErEFXcQIEWwtrCbS46vEotvgM1y3/BQiNiKuPxG24M4uMyxCAIzT2DAX5i77xjUI5PYO164/akPXKdI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4hYCfZDd8uI6EC7LpzIvQQKlMHh38ek9yk7B/F09AsZoE6MxN
	mtHFvNrbBu89UMDHHAk834oZ3ckjvDwJgbau+H+Bi7JkAwMCCBIFWsPQ
X-Gm-Gg: AZFdTZc8ZhpQiaBh7y4f+MN8T07RxTiLeoQUHMTW9H5Nyi0uBvI157ByrPKZNengtGJ
	8JF7eJqSCG9lcCL76UyuijdtWjRxe1VU8sjgZBU1wWDy+fxyWQGxJo/IN+1S2riehJ4y4HaEhPJ
	2HJ2Ng7bwD/clmUirc0r70ELSRwkojc92Y3ducjoe76R2AOOPvp1r5ngvtzFVadYY0JM76348gi
	wPbGJ4Hl79KOduKbae9o3GFGEm7iw5IpWz1bueZznDZVtC083bA1WGfV5Ml7eYqC9Vn71MaEWZW
	FnfehhcJVAmb+kdTP10czjR8RDKSy4IxAiLYRS7J+qgx9G3QZh+/yXsQBbqzIgolAtdFQSfOYaP
	58EeHr9tDVgr0x6hN/dNHc8KFxviQjP8P+vyaX7JU8QW2cdyF8jeeD56mZOlxYl5ikC6Qu/7PHi
	kFTavN3/+vfdvlUz/2/ZFoHXiKEK54qqbJq2JeJRnmH68gLnczOBegtWw7a61O6Otb+cr1Kkezg
	jgsESQjNxSFohlGKrOWyiUqgQy7ZRUMSZunFFNOuJlvpW2Ed3O4uUs8RF5m1Jrz6z2hArx0Zu/n
	BfT3B/yhoFHK8WyNVJRHlACenAYYHqqnOjNFe91ubJlWqM4Jnc8TeT9syeO+qCXt66zKO6d8YPL
	3RYGW/Loa
X-Received: by 2002:a05:7300:3b21:b0:386:b494:864e with SMTP id 5a478bee46e88-38a9a3c2e34mr10761006eec.15.1797860674781;
        Mon, 21 Dec 2026 05:44:34 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:34 -0800 (PST)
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
Subject: [PATCH v2 03/18] clk: mediatek: Drop unused shared_io flag
Date: Mon, 21 Dec 2026 22:43:47 +0900
Message-ID: <20261221134402.3672780-4-akkun11.open@gmail.com>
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

No MediaTek clock driver sets shared_io in struct mtk_clk_desc.
Moreover, the of_iomap() path enabled by this flag lacked a
corresponding iounmap() on driver removal, which would cause a
resource leak if it were ever used.

Just drop this flag and its handling.

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 17 +++++------------
 drivers/clk/mediatek/clk-mtk.h |  1 -
 2 files changed, 5 insertions(+), 13 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 5d8bcd09c9b5..ab1adcb0085f 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -11,7 +11,6 @@
 #include <linux/mfd/syscon.h>
 #include <linux/module.h>
 #include <linux/of.h>
-#include <linux/of_address.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -497,27 +496,24 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 
 	/* Composite and divider clocks needs us to pass iomem pointer */
 	if (mcd->composite_clks || mcd->divider_clks) {
-		if (!mcd->shared_io)
-			base = devm_platform_ioremap_resource(pdev, 0);
-		else
-			base = of_iomap(node, 0);
+		base = devm_platform_ioremap_resource(pdev, 0);
 
-		if (IS_ERR_OR_NULL(base))
-			return IS_ERR(base) ? PTR_ERR(base) : -ENOMEM;
+		if (IS_ERR(base))
+			return PTR_ERR(base);
 	}
 
 
 	if (mcd->need_runtime_pm) {
 		r = devm_pm_runtime_enable(&pdev->dev);
 		if (r)
-			goto unmap_io;
+			return r;
 		/*
 		 * Do a pm_runtime_resume_and_get() to workaround a possible
 		 * deadlock between clk_register() and the genpd framework.
 		 */
 		r = pm_runtime_resume_and_get(&pdev->dev);
 		if (r)
-			goto unmap_io;
+			return r;
 	}
 
 	/* Calculate how many clk_hw_onecell_data entries to allocate */
@@ -667,9 +663,6 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 free_base:
 	if (mcd->need_runtime_pm)
 		pm_runtime_put(&pdev->dev);
-unmap_io:
-	if (mcd->shared_io && base)
-		iounmap(base);
 	return r;
 }
 
diff --git a/drivers/clk/mediatek/clk-mtk.h b/drivers/clk/mediatek/clk-mtk.h
index 11939e3e0b38..1628f073eb29 100644
--- a/drivers/clk/mediatek/clk-mtk.h
+++ b/drivers/clk/mediatek/clk-mtk.h
@@ -259,7 +259,6 @@ struct mtk_clk_desc {
 	size_t num_plls;
 	const struct mtk_clk_rst_desc *rst_desc;
 	spinlock_t *clk_lock;
-	bool shared_io;
 
 	int (*clk_notifier_func)(struct device *dev, struct clk *clk);
 	unsigned int mfg_clk_idx;
-- 
2.56.1

