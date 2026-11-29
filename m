Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916874;
	b=dFaxb/CcVZiMfXbxP+B78uSxU6VrbWz0gtt2mTYEN3ExDZJ3QyuXo14hSF0a27Ta42WX
	 q+HUD5c2VPRGMJGg/VuPHh0i6eSVPOwqVNZMDIu43LXCwFo+7RFk3ODVOdqa6RhzM+ZmQ
	 3fRsUr7CU7Zs7msdGpqtb79/KyYKeKFWswIeo8ehR6yz5GxjJRykHQzA6fOKRGfUSzA1G
	 37Do8Eg2uMxe7MImI1S9AC8Ay8PSZzHBS1MceAYX/OJ3xLzyAldILHOdTQVh58D8k/AFe
	 3iXJYFWjODyO8xXy6T25c582mWIxIOnln2NjWWEwPpMcRgfuao6DB7n/vyTO+mVUWlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hI5XeCo61hqhGglKxmNVIKXNsHoBDs4LyLn/04asOGU=;
	b=p2qpzxbmpdIXNw2nxWfHKs0JY8j9hhGNUzyMHcBOtx36Z3AaFiQTdrcB8rQ/yiawnFHj
	 1HH74ddL2SzVgh1YJK5PAQt82v0h04zer2FTT+Ke46ehWn9QB15HtuDRuQNiUwy0tEumZ
	 HTbaNd5m2RMs2hmXsbE4pZxASy23QQvacOPPdjLy+1LQ4Wa3JgUpq8afzG/lu8A7GF5Qk
	 xhnXE0yT1m2traCuWcxsFZC2PZn9qmxbYa6QrogslZkRabXavyd0rVIA1bFR9EVa4P2nh
	 Urws0k/CDqjmebel0xTvAP5KM2ycOP01Nm1f/ke3tOCo+9mr+Fz+zbLwakYhrLKFxUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r8+1jDUX;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09767606A33C
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09767606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r8+1jDUX
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3866a784546so13040974eec.0
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916873; x=1796521673; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hI5XeCo61hqhGglKxmNVIKXNsHoBDs4LyLn/04asOGU=;
        b=r8+1jDUXR8mxuy0Ebzpybhlf8GYa5ILyXIR5Jz+uaFlLQWioX/fjqN7EvYwe9dXdiJ
         pwXrcQLjKG8M6jIgYzYwD24tVhqtS/8fHgmMyVsoj7n6CMglKEkp74P2xif1TFPwnEBc
         BySnKFSdH/Pwy0zNeYz0C6H5Dq54e27XkADJ1q5LkqGx06jSy5gXfAkia8zxd8ZJYdg5
         W1vWSpFONkXLth1iaJqXWasO9dA5XL++pH3sG/RObE5YwTvXYcKNCA8yUkY6HEKQhZQ/
         gzu+3LxgqALemtGqm6yn9lw6p9m7Ll1wew5dWAxDng9ZiAfrEB26KSdrRf8T1V7o68W4
         oziQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916873; x=1796521673;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hI5XeCo61hqhGglKxmNVIKXNsHoBDs4LyLn/04asOGU=;
        b=eMAZL4zrRQaiG0DPNbPrZSlJsaJPBT89xG6/fiUPY/ocpNlPGKw7eD5cz07QMM+5kp
         K61ZawxO89uzID67xaKEUkIdH5aVtTSLN7bNf0hC4vlNmfxUiac/NEQhWJnKEUsETpiN
         AsDrtB0qHFYkID+5K/fyDWQ/16tU5JQqgofJ1clAvzzbxWQLJj2behjXa5HoCQ5kNubU
         2Mj97QhyZ0IkE0GJKv//3nszQJugq/7eBoicqeBj8zJpskVolkYA0L6Q7EExxhM+UCnx
         xF/MgN3QZOHuKQq79OXD1X9z2Sf29IawgAzfxtTXXxzNzavx98p25n46bJvjIVY7GnV6
         uN+A==
X-Forwarded-Encrypted: i=1; AL+hErFM1Fh1EQEAxIih7T6PpleHeAOvx9RMq86ydpt0sDzXJlqoYxvKEUmtDu2v+6LjeD/RJHR7VxOQJaA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qlc+YljLEKb65aBwvgHdS1CY4n1QvvUmQYwllHzgoUySKVf54
	oea6/f5jYFn+/UZ2wyPxJadoIoFRslYW1ENAuqPGEE/025z2jgUHI1u1
X-Gm-Gg: AZFdTZdWYzKFMLLuH9/DisoXLLIhw0LqfG+3Tcg7ZVy/N1nv2wIJPm/a6DHt1d2VawJ
	vzkWlFb2Q8DSLAjqCoZmVIrmpiVm+fVFM750u5b5k/nnsltnQvUoW37/T+KKfCrjNa2zMGJjFx7
	yJzIavB/AcGbVJQp7m6ubLhQ5B7RRYUzPIDHT8D2rapQ1LhczGy+egA993WdW/XZY8ITPJl4db4
	9dCV89GHJl2j+4U/mIko1SZCHuBInU+GyV0uyJzif3H/3bdOd6j+YxBUezpxpvnUebOgP4A76NH
	wgx5lbnYucNzZmGQnlzylmrJz4mL7BNxE/GGYrJvvydYHemOQncXE91IOy7RpNubmLb9+kSCKxP
	MwKG7h4+4fLcd6frh9nzThReAAv9+gEMmroLhvg1uYCBBJRk1xF0rJz2Mzc26y0rIoASuQt8/tZ
	zD0utpqDEPP1gAARogIqx+F9Knhol6JdkOVQPQNFwnH7eUjEZjEBoiUmXgZCOqGf9us6Hf3WLmX
	DSZJy/ZRHEbk6Gvypjx6pqWRYQBty6HRCYzIzQdFKjHB/Fn1GZidYbanMTAgH5vIUbZ3jTjp8sT
	1pjN7hw4c2RHSz/C09yckMMWwa3R41d4BkZLuqtqu7y4c7rkCdZV929js3zlWeM=
X-Received: by 2002:a05:7300:f496:b0:385:551d:854a with SMTP id 5a478bee46e88-38570845477mr27453887eec.28.1795916873026;
        Sat, 28 Nov 2026 17:47:53 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:52 -0800 (PST)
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
Subject: [PATCH linux-next 05/33] clk: mediatek: Fix MFG mux notifier use-after-free
Date: Sun, 29 Nov 2026 10:47:17 +0900
Message-ID: <20261129014745.3375923-6-akkun11.open@gmail.com>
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

The MFG mux notifier is registered through mcd->clk_notifier_func()
using devm_mtk_clk_mux_notifier_register(). However, clocks registered
by the common probe helper are unregistered in its error paths and in
__mtk_clk_simple_remove().

devm resources are released only after the probe callback returns or
the driver's remove callback completes. As a result, the remove paths
free struct clk and cause a use-after-free.

Place the resources acquired by the notifier callback in a devres group
and release the group before unregistering the clocks. This ensures
that the notifier is unregistered while its clock is still valid,
both on probe failures and during driver removal.

Fixes: fd9fe654f41c ("clk: mediatek: clk-mtk: Register MFG notifier in mtk_clk_simple_probe()")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 604d3a7d21b0..d09efe7eb2e5 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -591,16 +591,24 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 	}
 
 	if (mcd->clk_notifier_func) {
-		struct clk *mfg_mux = clk_data->hws[mcd->mfg_clk_idx]->clk;
+		struct clk *mfg_mux;
+
+		if (!devres_open_group(&pdev->dev, clk_data, GFP_KERNEL)) {
+			r = -ENOMEM;
+			goto unregister_clks;
+		}
+
+		mfg_mux = clk_data->hws[mcd->mfg_clk_idx]->clk;
 
 		r = mcd->clk_notifier_func(&pdev->dev, mfg_mux);
+		devres_close_group(&pdev->dev, clk_data);
 		if (r)
-			goto unregister_clks;
+			goto unregister_notifier;
 	}
 
 	r = of_clk_add_hw_provider(node, of_clk_hw_onecell_get, clk_data);
 	if (r)
-		goto unregister_clks;
+		goto unregister_notifier;
 
 	platform_set_drvdata(pdev, clk_data);
 
@@ -627,6 +635,9 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 unregister_provider:
 	of_clk_del_provider(node);
 	platform_set_drvdata(pdev, NULL);
+unregister_notifier:
+	if (mcd->clk_notifier_func)
+		devres_release_group(&pdev->dev, clk_data);
 unregister_clks:
 	if (mcd->clks)
 		mtk_clk_unregister_gates(mcd->clks, mcd->num_clks, clk_data);
@@ -675,6 +686,8 @@ static void __mtk_clk_simple_remove(struct platform_device *pdev,
 		of_platform_depopulate(&pdev->dev);
 
 	of_clk_del_provider(node);
+	if (mcd->clk_notifier_func)
+		devres_release_group(&pdev->dev, clk_data);
 	if (mcd->clks)
 		mtk_clk_unregister_gates(mcd->clks, mcd->num_clks, clk_data);
 	if (mcd->divider_clks)
-- 
2.56.0

