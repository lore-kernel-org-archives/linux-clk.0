Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916871;
	b=jU2JhYyW+9aYxB1/unaUhFJJVC2hRq/0Cbq/kfd6SH96fo6rZAAI4agWABGuo6aUcQrs
	 meWIxbqOOMCYcCCcCHVWza/GsTjy7kV7g3R/tyIUhy6N3HXKLtP21FhRprzf0mLNo2MLr
	 1JPoxZHNE7j44jziTK7SXzG2/0MvaIuibzl9cXu15MavKnKUr/cB6HrcbpqkbKm1pLaoK
	 BBrmHCGRWAGuKZP93WnsKhuSsNYpFWizA6emuN0IKeZpH6BfU5xTm3k7WaE2uBHY/tcOC
	 gQ477zTSOE6WdmkVTVBNAqnLHJ1Fjwgs4+1u41lxP9I4OcbZgZknpEO3h+PCO3QkrwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CO2OehO+5ukGxVBqAilLlGztiqABcKtJIPKEI6Pc8UI=;
	b=M0tOYlWF4+w+MSFcZjIxkzs0jb+H/hk0HRHeUG0Tw51jT1DNnfJq5J7QRNRdjKp+ahrB
	 lAwSbTx797og//BGXoTS9i11ZLMZEuEefUqK36PLAcx78n2ZyEJTX55RzFEsn4Cpw61GC
	 oHztHSWWOped31udRpA3DD3DamPWDzSJjwWAEXSDJOYB1fjkqcYuBCX20/xQGkiURBctr
	 tyiuMMqiP3xxolW5tM2UZTeH3MdXa2o1q0glwrzTY4VmuqKGzw/lQy7hnMNUgrpnHas7k
	 IXsSeek1kzAQ9FwAg/ntCfXBxjG+hHmz5jKMxKIpSYOUv0ljNrpJpMITYY8R2eLkVvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RzWDZk+H;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B4C5606A33A
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B4C5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RzWDZk+H
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386ab9ab619so13392916eec.1
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:47:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916870; x=1796521670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CO2OehO+5ukGxVBqAilLlGztiqABcKtJIPKEI6Pc8UI=;
        b=RzWDZk+HVzvXelySWhaMfdJjf3JVHKZTRoU6JbjBUEW5yEn4gQkEgmbJaxCb18yWha
         udodoAgniuJEEuOSC9qnR7w6g0Rf1JIZptRTky3/Dpsjd9cSJRfmK8WNBsG7RFpJwWQE
         OjH5wzyy9D5vgY6V+WUV9rK+O1TfDsYYJxd3HdunFTm40JHzlOdqoVZzFl8DSVGu/APz
         b5s6nImSfQK1uwJK2K9OWUvkmmhF1x9ekNvgULjDJWVo+Mcjqu8ZYrWnPNXMxyzyaPNP
         tsN6F2ni7D1+1ves58ChojMbccNcjSJTxGPEZ2YaXLy2h0AgmwQT86Qyew/DEbvEVlN1
         cBgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916870; x=1796521670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CO2OehO+5ukGxVBqAilLlGztiqABcKtJIPKEI6Pc8UI=;
        b=ElGF8GasRfgqYNnUDFp4S8HJ2iCnlPJyo36Tjq8nR9Ir7X0Dvf5ji/wD7dJWG3rvdO
         cZOFbVoXX04lZxC20F3PC1hAhuTdPxwFSYO71uqZtwMqkUPtJGLULOO5DOEVn143PyXM
         uppme2vl50FqBQJPQV105JGzfYIxltP7W6TeuI5zBB7Cod8IPY7Nyr4l0YttY9HO3HD1
         BBPbDmD9bS5LdBNOLX5CvD9umZtjvaqyrBjTH9qlYPc3lsnOrXOEOuPr6yDlJ26/xlZ3
         1xeZepkL9955y+wqcff5hpT7Yp9wnDM5Kr3rUYTUySqsKd+O6z6AvORtXSEkj17dE3Yt
         0tUw==
X-Forwarded-Encrypted: i=1; AL+hErFuAGJJD+iga98Ml9CnOujUyZIhJFee9bT5i2hOtg5Hqw3MLwhC7U3V4Kjy2FKL+jAqgJun4Q3VeX0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9X/uV53CPBr5unasKr64QR4/ubBWBCA1b+6jhAzXeZ+k9VOFdr
	bZ70jlo1Xj/1LTyppaY/hHl8a75CgVwIa6pcc2efEhW0wtw3uyRhDsy4
X-Gm-Gg: AZFdTZcTA4fTfG6BI6fwAsMzVitsEYkwknyl0ziMyjmRs0iJdKlZa60idpFAO4bS6u7
	TqVX2vqwOtGIxNK2475OH7joQNDhJhFP4+ULeG6XupVO0lDUpI/JMWJ1c2r8CHImwV7mepUHBGl
	gGfNS2Q7jCl+peWmmYitrD/ZQ/JNPCG+qi5rl+Ypn/1kE8g+gKxo2bxnwOta/VbGjNdmQk3Pd5a
	k5k9LdU7kwjk2JhrJftr0aWnnnNT2tkBq+Z6KCRmeFlFNG7qCjVxKVybUjzeIwMYVesTiHTWNFD
	clogFazv9rwTlD3Li/bpOj6bmorOf+hWBbARY/g3BkmcqG/jStql9wvdV4Vh3lbjjry3y7L28u7
	uv/DlUa21VsxPYC3gMDQv11v3KKYyMM3HVnZL99UoriX2zi5zhlqrTOHN2rNnBTCSiL+9P00bN6
	lqzwlaCZzyRWb+cMDlpFLC+1KSxtYbh+fQ7T6UxxjXoULxv5J+XHxWOCkbtxeJDpBd9+gQmDsG9
	HTYC1G0kZTDruBoXO99WnZgzFUb85H4/m/haQ5EGBjycJypJYVt70wwPlntk9i2mdfolcSPn/em
	d98yhjelZdh24C/iOqgEHgHEMsqutZxIu1yOrVNoALbBcOf+5q+ZWX8BuX9cSY4=
X-Received: by 2002:a05:7301:5093:b0:36a:31b2:8643 with SMTP id 5a478bee46e88-386992b3f3bmr24948499eec.38.1795916870224;
        Sat, 28 Nov 2026 17:47:50 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:50 -0800 (PST)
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
Subject: [PATCH linux-next 04/33] clk: mediatek: Pass node to of_platform_populate() in common probe
Date: Sun, 29 Nov 2026 10:47:16 +0900
Message-ID: <20261129014745.3375923-5-akkun11.open@gmail.com>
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

__mtk_clk_simple_probe() passes pdev->dev.of_node instead of node to
of_platform_populate(). When probed via mtk_clk_pdev_probe(),
pdev->dev.of_node is NULL, causing of_platform_populate() to populate
the entire root devicetree.
All drivers which use populate_children are probed from Device Tree,
so the issue is not currently occurring.

Fixes: afcec47eb847 ("clk: mediatek: Add child-device population to probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index ab1adcb0085f..604d3a7d21b0 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -612,8 +612,7 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 	}
 
 	if (mcd->populate_children) {
-		r = of_platform_populate(pdev->dev.of_node, NULL, NULL,
-					 &pdev->dev);
+		r = of_platform_populate(node, NULL, NULL, &pdev->dev);
 		if (r) {
 			of_platform_depopulate(&pdev->dev);
 			goto unregister_provider;
-- 
2.56.0

