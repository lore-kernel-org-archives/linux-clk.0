Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916868;
	b=pblfc6xwN9gSdFMY8AXryTl7c/j7Mpi9blnnim9NFE6zGd+oW59XbEfJ0gxf2yVtzCRX
	 r9DCf6m+gEtBP6gAHnYw3hxBnhSVGsNuS7ABSwgtDr7dcbkoPrRdOT1WMwbgNJ8ErijPj
	 5T9LOdRLRmjP0m6fwNO2QeXCAPYE/S0xe2Wp0kYldsV53klUOw+Jfj3FJSSevb0heQJ4I
	 UZ9POyXv2n8EOS/T0orJrYr5ALcZ/aFUFjTUUYdw7qt4c31/gCtzg2K6wOGuhC9nsZlhC
	 TpAZ5oVWjIsckDl+/dH1FH6e/QQ+3W7DiLZl5J4REH31TfcyWBK6TBjxaZcm1PsIfrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gxmafbuu1HN6FghIzZbRblt9LhXtDkdNPE+G9oqqajs=;
	b=TqOdRx2zZSuXFyYpB8kRY+VAzDxz9cG1NiSL7qkLo3zxk/J5vBbM4974Dg54yAaqbplW
	 dkbAf8qraM+48PDZjdynqCjniK5ud4yUvM9+q0Xhzi23tf2GyO8st7FO4gjHNJEo6Zt+7
	 LzIpk1ncxeNB9d/6Y3Kf7zlrgDqS1NDShZJzx7jRU2uf3vtsHzuIscRPRfA1wa5156NVK
	 KEcGTq6DIHIYPepn8XJiu+M19Oqmb6MoyYcX0mMBkrbcqmuqpfgvqxK6EdM9egB78BZeK
	 7mp8N98bhlJsYFtu/jlZLX/ZuYy1aKxnp6Ski+k9+1OMRE+1riC4DGt9ZMU5iZ15/Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BVNh8+vd;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49396606A33E
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49396606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BVNh8+vd
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso909329eec.0
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916867; x=1796521667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gxmafbuu1HN6FghIzZbRblt9LhXtDkdNPE+G9oqqajs=;
        b=BVNh8+vdrEA+F/q9Jo0mgmlm79+uIsTDom9RbULmEP8ZXD0aQihPkY3YwbtaiDoTnZ
         uOAI8CMNjGcYmzMQrIdGM2n5ZK0kZX7SkYIPW4QfRyL887TgSE38NjtGw5HqIPJUPZsc
         flfu4zDyAcOcO5MMRoB9nvpS0qJ0Tng6IedqrxNc1kdwFz8bZWKnjL68Wu2HP73wrcre
         HfEBxYkBJgTNVl+bXTPfxWnRZ7NWnpsXtoliQmDkyeWH/Cympwsq4JsqjHuTGKXxYNKN
         2tC9/0VZXbdViqydKNF6UZWpGaSURcvcozvaoFh5/nWwwxZauBw1wpx9Xe5lPrAnlmqi
         mbPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916867; x=1796521667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gxmafbuu1HN6FghIzZbRblt9LhXtDkdNPE+G9oqqajs=;
        b=XCRkkCnFJXnipGnmwgDkp2+wm1bF3x8VZ2+zU4+dqKxod6cqgn2/4bxE+/NNj136J3
         vyYZNLmDBU2Yh1wycnqWJDKtfS/0iLwlu2ESPDIa8qQJcFd1qsSz5B1P9yp3PDDdLsdb
         aysGFEpYMJHxRtv7q9+45PogECx/2GkbCsjitjIT+x3lUE6KjGu4IkBKlR0vbM1+1Pyc
         uSX0SxssOKzGpObPHBfkKyOHzP1d6uT2srKof4SFZNRDEbASsgGgKyV7nUOi1KKK7ksq
         0Teel5jjZVy/P5nn3Krr9H5lx0PgURwZcTUpXuLgl4s8WpBI0uij/OlGrMo5Z0magV6L
         K9QA==
X-Forwarded-Encrypted: i=1; AL+hErH7VeLLlToKjdXBuYDNU9dPoNVO8RHwWde7kqt3VCDXBeOzLWrUyA3JsrPurvVSYKcgf0E6OhSPoLM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8O+gqIimhs/xO5dHfezGC8G9Z4PPqxsrv90lNuRv6oKPHfWqw9
	nVGedmQi4IhaRW0M+7kSFBrd45NoxzwwvbOu6iz62gnX3InlsfUg9jrC
X-Gm-Gg: AZFdTZehGjJoVdGJvN3QBcNhv98tSSR8SHXCF2LEly9takWuKvp4GIKp6uP4k3rhfA5
	IrwXlx9zbzws/h2WLOkjGwoK0H5lvxmNRac3dmSv/+ltn7TX+paq9O2gyToBQadMRNcnNIZlx4p
	hAVefY4O7qiMVrn7CnRemt9lNcEVEHmvpY7vlULJQP9kHSwbyUjZ7DvB3LKlzlwyRKrdh5DvATQ
	oRCpEHwGFvJblhEoebTRaMuxTdr+0dqXlPj236R6/eBUGdrnbiBRzNDueij8JCCeOYfh+72LHW9
	USqvlCl/eYxlG1gWuIjJZ9BQ/EBypIz74a7lZOQLbVWK5CHEn5ybqSCqpdVo1NSv6du5k3dxDQp
	DuZdcf3bG1c679MvTLl7Ux9iyCMy/bKMOF9+Y2JtnmmIqIcj9o+GqoTKp+2R1VtihW3W6WS+SRQ
	Oh8XiXJjjGoavng5Pv2iS3c7g5SvH+BJqs5Ac5bXw+dnZZeH+KQbEckI0erC3qsyxzVt28QETu/
	Cxhqj285hg2NS5MlbTNU9dTpeTfWfZ1FyB/bca2CnpfQ8egfi/yoXRvwEpUct4MLq+w7bQgSM4x
	BM8j0DgyOgazfDlu5LSwrR+/smT8oN8F8U5dXhlcYw==
X-Received: by 2002:a05:7301:418a:b0:381:3b6:6c3d with SMTP id 5a478bee46e88-38571417ca8mr44314073eec.35.1795916867464;
        Sat, 28 Nov 2026 17:47:47 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:47 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 03/33] clk: mediatek: Drop unused shared_io flag
Date: Sun, 29 Nov 2026 10:47:15 +0900
Message-ID: <20261129014745.3375923-4-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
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
2.56.0

