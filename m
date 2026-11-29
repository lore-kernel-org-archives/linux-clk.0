Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916866;
	b=Q/jdyA+0Km3C3G4dO3mMOO6PFW7tegsEDS6YLfh1Olle79KG2/SfcS2HlIX9T7+r5Wn0
	 z8v7l9USnwsQVoaq253K/QWldu+13bAhec9PeTIoPxW0JPsm1kj6AjAPxgWwzFNEipi+E
	 LeL5hMWBmP7fdBd1p767qA0kur+wyPnejrtZ2h05Ip9SsG8b9NN0uJF6iVY/G+GG6qLF4
	 2rhNwF/HbE4dfFId+ILR4+xIHKCByvH+Vy71Ne9Hj453CWxJGCFUQxLPsMvxP3XW4CI8p
	 elzZa8AIpago2tl6pT9mTHQdWTkfKM1r/fQlYjHjPcv40WTw6YDUW5zqSLtnnWuOJ7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ut3bnuQNwVsgkQ7udU3Hy03eXQ/IxTSiV3XcEyi/d38=;
	b=ggQuU6WoNbZz+ldwwU+JJJPzkJ0pLLZBy37088sHevpV1X2KJ/MAjwCQrUn4uFtm9VTQ
	 F0N6ANBbRiNdAM+HmXsxf7XK0/Kwhsm4bFZkg7ZcvZ/eEjR69c7+tEnUrHJ79hfPTfeO8
	 NiH7hJg+sIifo5hwWaccPjZ50UeHO36u/qfedttp2UzhvrixC0vGl4H0mzbfPV4fFII7q
	 cR4aq72jbqBYLdHpkFRDjU/goMNJcZE1+xEyLW/nOESwjwba581T9RlchJY+XExIqaMWS
	 Y5i4rl01rbgMLOezLTHpY/lI22J/5JUeAIv0YNop2fRfGA0VikVjw4NxHdQlbXkStHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fQM378zc;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F25D606A32E
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F25D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fQM378zc
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3866a784546so13040852eec.0
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916865; x=1796521665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ut3bnuQNwVsgkQ7udU3Hy03eXQ/IxTSiV3XcEyi/d38=;
        b=fQM378zc6yYAFGWw1R8y2+4YfJm4s+CkREXRncX93cRJa65g0JMyx/9S8K0g9Qz04q
         f/RrhGLdo1i3hXI9ndFuln6bc3KduAJKB6kDKmQx5okmzQj2a8UM9Gx+c/wusNh8LV2T
         tOmLWOCzWvR42BMH2AEjavagnTZkAYpxGUahcluEbhLXzESBufZb/pUXk6UDONYiapwq
         3OorLYAx1Z5bg2lfIR7yR6kxqP9OQfBWhkTfZ+o3SUTNReki27vLd4ghGbaZFfUoGQx2
         mbUZ8TDmFRZuvMYAUJLSXs2CjL0MJj02Aux+g2gFBlVLcSifdOCVoNrFGKCmSSa1p0QQ
         HP8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916865; x=1796521665;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ut3bnuQNwVsgkQ7udU3Hy03eXQ/IxTSiV3XcEyi/d38=;
        b=L6dBzP1SGG4R3yz+AKr6fuyXAJ/GAqcHp7D5mc0o/wMfXCmFEhc87LPyPcEqcG2YuW
         BVc1E8ybjFgWabsT9pZasqAAH1325E8CfzQduaBSbvNqbf4WzfQ5wJwSA3kCNx5uLYYX
         sO0erwhzlTbbCJ//CLDklUD7Pzqa/B/4G+fHS6/MjxO5MDGj2hknsJfk9937iYWchA1M
         v66DoTkC6N74JqGyfGF8SXftFh3lWG51xhNEsY9Bh7sxA4P79eujmXUg1Tv4iRTuYxbb
         SmbfuYyyr7UqQRjJutIL1S1JzbeuZKcpdBJPPvrNsbdnvZf5NwRxGtXmT7aFcy2RpYEM
         /JRA==
X-Forwarded-Encrypted: i=1; AL+hErHHjZsr9svuOwrBnJvmi+xzLfiNp80qYgwhvXyf6WtKUezDQuXBobqHu2OLaJjhnSeChVgI0XYWQxw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8sFlbfSXrAeNHlVfgQx/xScuxIj8qboha54Nl3d6u+vagJzYI
	wQ8THGy4UhTP21zPUSdQNTBrKpTvxP00YjDdGnW+ZnzIBDnht7OjESqY
X-Gm-Gg: AZFdTZfGqND/XAJAaDvwemqlJVVxNzPfnBcaaZ/xu1BrPiDF3IPL8aIoscporfdE0pR
	6gEYl0YWKyBxG+MJrvB+sZg/cbgF8s7VHnIL1QLbFQQPdZboHJS2bUfPXunm9F2fGYOuSEK0KLP
	roNzsvt7bTBqZrsqFnml+Dtc4YHyj8heJn2Fy4HRyBaNGkXMdqbTmPbUGTzlc6J6lh5Yc+tmLhB
	ILdcfdmfwGJMXIfhUtug3t43Lug2hPD//uPEIjtT0w0l91okEmBBhXV7X849B9pC24UHMXI7Pw9
	DBU4N/P8UrRzSliE3PC4g2AjKkIqrj/uSYLqe15ZSI6U6lLzdaPaMsksVIYp30E0J8JeuV5LhZ2
	rEukTXWIV7tnTo0ULFM92iV/VGP93h7ShCk5cSxkrx4bnMAV+tiFjOStRL2q0XsYZWUvmnYRoBG
	SlsJR+Nw4PMiWwWLgbQPDB2gGGvH9qezlRM+ZurfoChDtzdfmhgtYN+z05pC18RS12mwzTXgNEQ
	rpYV278mKWEsnZ4W/Ljp5FPwjjIwL81HlOASGLZ3gZZ9Qgzgosgg2PsIGqkCJWf5uVQq157yBxQ
	xnGk45I5tWteGGhKIBw6LObkp368EupCRw5c6LlFNQ==
X-Received: by 2002:a05:7300:c011:20b0:386:b100:467f with SMTP id 5a478bee46e88-386b1004ac7mr22231249eec.11.1795916864695;
        Sat, 28 Nov 2026 17:47:44 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:44 -0800 (PST)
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
Subject: [PATCH linux-next 02/33] clk: mediatek: Fix NULL pointer dereference in pdev remove
Date: Sun, 29 Nov 2026 10:47:14 +0900
Message-ID: <20261129014745.3375923-3-akkun11.open@gmail.com>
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
2.56.0

