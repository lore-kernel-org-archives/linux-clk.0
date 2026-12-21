Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860672;
	b=KVJqm6TgBFzm/W+rhuo4M9+/rW3ZXj0x6yBHmw0Vfl3H9kPiPmnMQ1XDKSVg51II5irC
	 2348GPMS6+8zG6koStr+Sq8w8cioEZH/7ynCOOh2OzIuibQuQSJweatO+LgslNzzEbGai
	 v8tdi5g/9kR1JUIB3wVsQxbWtIEK6JL1IQ2KegghkXXDhIv9HQ3Hz+7qgDVhrqAIvLInZ
	 uY4+qWN6zwoctLUWNjXQUL8hQ9HYcbGvM76mXb+buFzbNQT2B/ckLg8IKWUSzcKoLm4mA
	 UBWqzeeJHBUxBItVKb2VT/CpeV8z7gzFFSmSWgtGl/o00k344Nq/AzDymZHs5ZaeMwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VNNk5Roc0lR/0vdXvGKFhO2SI3GwPnTg/9FmP1e7sSo=;
	b=HRWLNqtr9x2pv8uQQ2Jblq1dcU2RyBG84SoxMGgwco8i8MSMHK3hSfr0tmZTHakg16dp
	 qZRL3fDY2IEJbrzpxaKeGA0ihZlgBlB98guO29GRnuuhpYNVh955J+lb43qU8nzawagGo
	 TCxRLdZmQIyGIyprZsixJKuFByBEaBqOZ/2RvYLa1Ta2Y/tUES6dfIDMZjHyjDbza3m0K
	 juPCbR6punupwCW7ewyj7h+7Im5nEQzT/F0zWegQka22MBxxge//8uGk0lhK9Ms9PlQmf
	 b4XrX2ssKhFN/S++nmuE8ReapgSvIaL8Gr7TmTWNxKKpHfiqvNfqvpIOZG8WGARO/oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VRzD4ESz;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03177606A333
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 13:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03177606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VRzD4ESz
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso7634313eec.0
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 05:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860671; x=1798465471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VNNk5Roc0lR/0vdXvGKFhO2SI3GwPnTg/9FmP1e7sSo=;
        b=VRzD4ESzoYt13NwzggiZEnNjoQHdwE+fcMpcvdRmV/kjp4mQg0333iMtrnaYjhxG8W
         rDfXTiYzTu6zwtG7l38KwSRlrm45r5npFxRFffijxlPJGwQFwRuAWOUub/rlLnUJCqB7
         +HDQLFDnqYZnyKN/Mz7xe6dL7P7zfeV5RWdaWom5n4N20YY6U6KNCPvOjGwGFUjkGYfp
         mOLxKZniqjHQvli054nX24Pz9TfOn4slA71NWVRTqgOVyJcebxevGZYwHIw9wSV3cnZf
         sIhZE1umFvVO/gVNKsK7vUEggzNuH0lyIaTLc5d6zWOjq+N2MuK7Oe49szHRGVelcemS
         jafQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860671; x=1798465471;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VNNk5Roc0lR/0vdXvGKFhO2SI3GwPnTg/9FmP1e7sSo=;
        b=fCJaLgA81+4YDh642KE3NYvE1WixdZlwSr8t8TIFX2CLmvO8f3o+raMgbZ4++zirbn
         b9wIShG6ETBG1fZPitPkieEiDUq69cej98o8qq6k+C2kGZFz3ozg7d8/qRAKjqXpNz7D
         Bs6VkptYyIFotj53aa2TtyhgbzCkU/Uv5LUK5TgVMxg+gzwx+3IL6nO+AK5Ap62mTh/e
         tzNwMVsEY8vs4YBT3DpPRWo5PT/M9ynsu3i3HE2VNKmkJ305nPvu4S7HjZ+AjegHsq24
         Hy2ixvy7Lf7Syz4UV8T/Sz37Md2x96UlhkMsjSnZOHAJQbmLk61dI5eNDyRWGnQK9p07
         zQ5A==
X-Forwarded-Encrypted: i=1; AL+hErFnyGRyxXA3Zs13LtJcEYcsAj3Bh5uKGulrk3TXwlWHXHqVRSwkQc6ww5q7/m8pl1yxkcKLQS+ZYns=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjewc0eNPnejWEGcNUr+7akl9m7OaAu03AvRVQERvsqgFlrRaa
	AC+ozJV4+2LdWOc9CB4xhwsjB7zQQdEHUGbGr9PdcPr/IbcyxnEB32mU
X-Gm-Gg: AZFdTZf/joonjARuK3MvNF0SVe0QFj7y4GZhLNeXJscYbctcU1slXul4x5vXoMnqCm0
	sE6+SSdKRRgT9oEgVNRNW97VI31IAJ+rqXUbwXvqQzLLaNnqdnYWw09yjYkfey/MPrctvZq4x6d
	MkT9jC4d/EDWSwd3QjkhLFA7J2vaGMDekLN2uxAD4q2/nyajc7MKmTTDIKpneJi7S1WpvkB0lkA
	B9JN3TC2otVoYURPpZObvewNSDR9EOQc+l4yB3EPIhhhcHbl9pv+XgKv3kLA2YgEU4NJha/HQa5
	pEp0H+TIVtvf2R83JzNuN5iQEzvbmTyNUxhYD4Vhf6oSnGxPgE+4mz0U3KkSBNup5M/BXw8zZeb
	8XfZmmC5KOLjJ0SFs5tu4sM2noXr0iLbJDIGNVIqeHPiYBrKP+L9ezxRDQeBCa2MPs6ohWMg0UA
	kDjUFnpxkmcPj9Zw6rOtSzoN6iEcKK1DTi7kbvKmJRs+vlCIfvgpqOwha8Dk9O76iAxSZIkHqf5
	RVD3/jbIAtCFw64Mh8aJsi/0UWX1+KydVTJ2/K7llKui/KlXMt8vuSO1Y+p4GOez+MjO6h2kQTO
	OmUzOyLJ0PXfJ99OrV6rXaRYWUa4Fcxbhhh/hINyqiijgED52W4s/azD2RqDn/E=
X-Received: by 2002:a05:7300:f691:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38a9a024865mr11048535eec.1.1797860671040;
        Mon, 21 Dec 2026 05:44:31 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:30 -0800 (PST)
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
Subject: [PATCH v2 02/18] clk: mediatek: Fix NULL pointer dereference in pdev remove
Date: Mon, 21 Dec 2026 22:43:46 +0900
Message-ID: <20261221134402.3672780-3-akkun11.open@gmail.com>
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

__mtk_clk_simple_remove() only calls device_get_match_data() and does
not fall back to platform_get_device_id() to retrieve mcd,
so when removing clock drivers which are not registered from devicetree
such as mmsys, mcd becomes NULL and should cause a kernel panic due to
a NULL pointer dereference.

Extract the descriptor lookup logic into mtk_clk_get_desc() and use it
in both __mtk_clk_simple_probe() and __mtk_clk_simple_remove().

Fixes: 252091242404 ("clk: mediatek: clk-mtk: Introduce clk_mtk_pdev_{probe,remove}()")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 33 +++++++++++++++++++++------------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index f5938672ba20..5d8bcd09c9b5 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -466,25 +466,34 @@ void mtk_clk_unregister_dividers(const struct mtk_clk_divider *mcds, int num,
 }
 EXPORT_SYMBOL_GPL(mtk_clk_unregister_dividers);
 
+static const struct mtk_clk_desc *mtk_clk_get_desc(struct platform_device *pdev)
+{
+	const struct platform_device_id *id;
+	const struct mtk_clk_desc *mcd;
+
+	mcd = device_get_match_data(&pdev->dev);
+	if (mcd)
+		return mcd;
+
+	/* Clock driver wasn't registered from devicetree */
+	id = platform_get_device_id(pdev);
+	if (id)
+		return (const struct mtk_clk_desc *)id->driver_data;
+
+	return NULL;
+}
+
 static int __mtk_clk_simple_probe(struct platform_device *pdev,
 				  struct device_node *node)
 {
-	const struct platform_device_id *id;
 	const struct mtk_clk_desc *mcd;
 	struct clk_hw_onecell_data *clk_data;
 	void __iomem *base = NULL;
 	int num_clks, r;
 
-	mcd = device_get_match_data(&pdev->dev);
-	if (!mcd) {
-		/* Clock driver wasn't registered from devicetree */
-		id = platform_get_device_id(pdev);
-		if (id)
-			mcd = (const struct mtk_clk_desc *)id->driver_data;
-
-		if (!mcd)
-			return -EINVAL;
-	}
+	mcd = mtk_clk_get_desc(pdev);
+	if (!mcd)
+		return -EINVAL;
 
 	/* Composite and divider clocks needs us to pass iomem pointer */
 	if (mcd->composite_clks || mcd->divider_clks) {
@@ -668,7 +677,7 @@ static void __mtk_clk_simple_remove(struct platform_device *pdev,
 				   struct device_node *node)
 {
 	struct clk_hw_onecell_data *clk_data = platform_get_drvdata(pdev);
-	const struct mtk_clk_desc *mcd = device_get_match_data(&pdev->dev);
+	const struct mtk_clk_desc *mcd = mtk_clk_get_desc(pdev);
 
 	if (mcd->populate_children)
 		of_platform_depopulate(&pdev->dev);
-- 
2.56.1

