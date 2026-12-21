Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860684;
	b=Xlza9sZvXVaMQNZ8dYcUtrMe2jk4WtTCBz+CsApKWCrqlEcSS79NoQOrc3v0n708nta2
	 iu8uw4rQNsbN+Bhs+54k6iG3zrwW7NkunCWHExamLqY+C3SCbTHK1AEEbx8f27pUHw3/X
	 ARGylFrxnvGH/GQDMNxtMbXA8IeMwhQK0KfiVi5o+20V3eLo4SvBazqqLqvtnPpAgEmVO
	 VZACa8rdC7CKpbZIGmuHozIrZKyWWJcFOJelmoiDRiU3gSLS8yC/txHyLaOf9VAbDyNpC
	 IAo0q1/4rTPcwK1nVzSd2vFEQubeK1FZ/nzYIawT9g8GP4a+4FoOfBy7PvR57YNV1MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eaTkBUWShiN8yiTaqzYmyfHLNfs51BIphPaKs/LATNs=;
	b=mIARZRLS35muiaBwmcw1e8aeI1/EWfOZK4i77rCvnNiHw3YBBsDO8kFuLUqXEdoWjDVt
	 gQVfQ5tAJfKJwOOZbXq+5G4M2FvyhSEYiuoFrXJHUXx/f7htkyxNXUPwQf3b7kefSz07+
	 OLWm3OuNgLKADW5Kli9O6mbrWKI1gFZipZ545d1LGScHS3tO1rZIsiCalGcxNaykuRYX+
	 htTT0pKZeVGXBMF0agvlF0ZYmx6jpNGuF8DGaKfp6aVL1nF6SOFhQNVsyvMd7OpOUDxXz
	 U1DUgr+USjioimvQaHe78r/OL6Cj0UHwqm4gVm4/5/4PJIomc+3X8Ei6K4hee8kC7Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zAFrh5MG;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 701AF606A335
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 13:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 701AF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zAFrh5MG
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38aa42d64daso2982986eec.0
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 05:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860683; x=1798465483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eaTkBUWShiN8yiTaqzYmyfHLNfs51BIphPaKs/LATNs=;
        b=zAFrh5MGUyy3xK7IZhvvgHjdOmsPJ3ifOqLadEV9VRK9WV+4SZ12diIhxUqTeKhCeF
         gBuWmlNxyEgBRUmrbwpGwilI9hmjo8wxGXnLlaXDTYJ9nVNctFRmj8aTINzs7ApGx+nU
         aMaZQbtLY2JdvVjz5vcGaLoX5GaJgfBhDy+x2+imiTwNM2gPV+FLXLEWNsn1sCHn8BSE
         3gTtUMPxlcF0/BWmqNuKFLG2IqEbmW9A7tDPH3VxN9R6OI1sqEZi79VHWZ4F9Uw9GTyY
         dAPMJEQFiXwoBpA/toPkopsvILqBf7l6Jse3cckdcibzYd8Jv94uzV5psWyBTpj1Gl7V
         /2JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860683; x=1798465483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eaTkBUWShiN8yiTaqzYmyfHLNfs51BIphPaKs/LATNs=;
        b=s8MtcbxHnWlHlMFy/Qvy6F2VJ5pdNOtIezydsJxEgwWy9Cr/EKSbiC2wrsvhOZ0V8B
         WkMJu2w3RF0KHqTOmBelvtAyYiiIJxRNV+2v+Oq/sIFRygfvt0AE2Edw+Edjaeoy5eQf
         BMMlA8c9gciHWlIZndOsCFmYTw9DhBLXNJLTmFdi0SnZ4a87K3ENrTJvHkrfRMEaLaW2
         t9OXsEgeAOPhYzh4IbjUX4/ARqpjQIGxaayERRVV6Ok/45/zLTDbF0ijtEJNHEF+o4PQ
         cBbaywiVYAZBGZAtH1o6IlwH6USnnHhcZxmaFu9OFLTV5pQC/x5zXvnYh07n61tl77Lo
         R9lg==
X-Forwarded-Encrypted: i=1; AL+hErGEbLWtx4F6A7RZvjwGmlG3uwLZfeKJsiNwUhWKyl0xJpk0F1UjEbmMC2P+kex9BI72fggTxur7OFQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQAibMOW6DmDtPT4mSP7QbQX9hdTSWBaLGxQOQElb3tujYOeOD
	YXB75cPwOn/cjNd87/goBjf9PFfr+ObnMtlKsmAAkXp5zxzrIzQAJtc+
X-Gm-Gg: AZFdTZff0S/lFjAbU/KbG/YVPMDdW+u04HMjfkhoXttlhvFWXZ6l0eTNnsEV9Abq7oA
	zzBN9QcuKeWlHosiH7lXEGi1x9tSBQW+q+pjMHmRpp5+e2HKku7SNzM8EmLkR7k4m4YZIuPmvyT
	vpEOj3v46YA6IwrlAxTj8AlPkDCLMlgSTNg0ba3YJH+K3jHrE2P4WLxlbVDa+IJJ+qwACOnZ/XJ
	e6yMc/VqA03WLA2IRpXgXn+PP9OmZKRP/+fsPRoUHXrWYD06ryFN7pyJGtGRDnmceZWSoK8uJrz
	O50AWZEbtVNvdYHHxIOwJCqe3Yg5pUHmhGo+oA3U3R4dsZCgEL6oXMyfT+UhG+kZR1HeuNTjqJD
	rP7c/uOLl/8gXN2lrbaIjdV/1cPnf3RNUS3sGWvxL4GMwTD91+EE4CwhJ+pOtL05NPKCXaBPLau
	BDW1Dkcv1azbF7WJOqcS+Aiso2D+9k4ZwXvXFDTFY8kKALgiH9tDTZdhWsYVkPru4vnUe/MnwhJ
	oBe6hFZsi6HRECj9zlf7g/vPt0n2iGsdI5sFMoeb6aS55uP+LWxrPH6ahw6iPuaREszhDePCoSc
	0dcGquZmhQE4Ig52QQpkNSvYn0NxUmuAGp+Yjr59A4BRmSAtOUb7Yt0CYK3GvG4=
X-Received: by 2002:a05:7300:7b91:b0:38a:45de:f6d5 with SMTP id 5a478bee46e88-38a9cfe7f82mr10319285eec.7.1797860682567;
        Mon, 21 Dec 2026 05:44:42 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:42 -0800 (PST)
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
Subject: [PATCH v2 05/18] clk: mediatek: Fix MFG mux notifier use-after-free
Date: Mon, 21 Dec 2026 22:43:49 +0900
Message-ID: <20261221134402.3672780-6-akkun11.open@gmail.com>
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
index ab1adcb0085f..d15099b4cab4 100644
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
 
@@ -628,6 +636,9 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 unregister_provider:
 	of_clk_del_provider(node);
 	platform_set_drvdata(pdev, NULL);
+unregister_notifier:
+	if (mcd->clk_notifier_func)
+		devres_release_group(&pdev->dev, clk_data);
 unregister_clks:
 	if (mcd->clks)
 		mtk_clk_unregister_gates(mcd->clks, mcd->num_clks, clk_data);
@@ -676,6 +687,8 @@ static void __mtk_clk_simple_remove(struct platform_device *pdev,
 		of_platform_depopulate(&pdev->dev);
 
 	of_clk_del_provider(node);
+	if (mcd->clk_notifier_func)
+		devres_release_group(&pdev->dev, clk_data);
 	if (mcd->clks)
 		mtk_clk_unregister_gates(mcd->clks, mcd->num_clks, clk_data);
 	if (mcd->divider_clks)
-- 
2.56.1

