Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133738;
	b=sXXsg7sB0UtIcS4ygC6Sx4gfTTQha1PnRwYIiQBa58D8YhEr7gjevn0+LvPiiMVH5cwj
	 viBo9uEhV5HbDAfmVxLupb2T/tuqNEN+DafVJU7fod0X0SFTIsa6sIF+YXk3WpmTdvoju
	 O2yemU+eeyZNg1Wm2ZCdRjeQwj3mKDGKerNBtQ0kVImSbpfxCPhYD1idRbHttCVPyz0m8
	 fIto325mDyGn+QxHuuNaDyi5AWI+wC0lx6hsO6WHBMR4UZFqENfbWGQZ32oubtaolnu4x
	 Pay41c8UD5CXmUwA1UWCnZb8OsuGpEIAbu23bTUkDaIYwWNd8AwN9IfXZLtAnsn4oEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133738;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=5p+CMUB7QFzqeAc8tWzVkcJMOxXa0nP3bas5e3InuXY=;
	b=0IFQ+yl00DJLNT5gKWtXnGn6h+GJ47vwmYyHcjR9E6WQYlBUEUyS+hid6iq9MsMT1Kh4
	 G3YpxHDzfc2iWzs/+p6ZcTMxOujefRxsdDWPcRglFko7InIznTRGByuTM13u6lidgORWq
	 h8XXy1Y7FcXMEkUxSsnYXD4188mYm8YrUDnU8irn/i144NqDr1bxy37vmCvn4HK/yheAd
	 JYpglGS2iLoYDOWo8iVZ4BOaqO+aYOUav3LXue8FdjrxzNcGzojeeeoWG5gAANLDIUflj
	 KhajqhXhKUS6mzG3jh5T05c/tDJIw0IrdoymDae8X9IBPyBH2Jw8ZfnJ4SIw7WzB27Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=PLsj92kk;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7F3606A325;
	Tue,  1 Dec 2026 14:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D7F3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=PLsj92kk
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56b0815f6;
	Tue, 1 Dec 2026 22:02:12 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: geert+renesas@glider.be,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: p.zabel@pengutronix.de,
	niklas.soderlund+renesas@ragnatech.se,
	linux-renesas-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	biju.das.jz@bp.renesas.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com
Subject: [PATCH 2/3] clk: renesas: rzg2l: Fix potential stale power-domain provider
Date: Tue,  1 Dec 2026 22:02:08 +0800
Message-Id: <20261201140209.3318099-3-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201140209.3318099-1-202300460064@mail.sdu.edu.cn>
References: <20261201140209.3318099-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa231e9c1ad03a2kunmb1509dbc487bf5
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGUNIVkxNHkJIGkNJTU5MQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=PLsj92kkIshaMtSutBGXxI8eqvjG/Asjy4lXV3AvFjI9RBS649ld3CAXB/BdP6f8qa/M2yieIJ0RucGR1PL0A2n9taTrS7qM2262ks4PmWo+HmP9zq82XX5gCp6zPaFuYZYV8o10G/FXvjRaii8mMELl4HFrOGznYWhhPW516yk=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=5p+CMUB7QFzqeAc8tWzVkcJMOxXa0nP3bas5e3InuXY=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

A later probe failure removes the clock domain and releases its managed
storage, but leaves the OF power-domain provider registered. A
subsequent lookup can therefore return a freed domain.

Withdraw the provider before the existing managed domain cleanup runs.

Fixes: ef3c613ccd68 ("clk: renesas: Add CPG core wrapper for RZ/G2L SoC")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/clk/renesas/rzg2l-cpg.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/renesas/rzg2l-cpg.c b/drivers/clk/renesas/rzg2l-cpg.c
index dc2bcbab18f1..104c5f05d1ac 100644
--- a/drivers/clk/renesas/rzg2l-cpg.c
+++ b/drivers/clk/renesas/rzg2l-cpg.c
@@ -2588,6 +2588,11 @@ static void rzg2l_cpg_detach_dev(struct generic_pm_domain *unused, struct device
 		pm_clk_destroy(dev);
 }
 
+static void rzg2l_cpg_genpd_del_provider(void *data)
+{
+	of_genpd_del_provider(data);
+}
+
 static void rzg2l_cpg_genpd_remove(void *data)
 {
 	pm_genpd_remove(data);
@@ -2613,7 +2618,11 @@ static int __init rzg2l_cpg_add_clk_domain(struct rzg2l_cpg_priv *priv)
 	if (ret)
 		return ret;
 
-	return of_genpd_add_provider_simple(np, genpd);
+	ret = of_genpd_add_provider_simple(np, genpd);
+	if (ret)
+		return ret;
+
+	return devm_add_action_or_reset(dev, rzg2l_cpg_genpd_del_provider, np);
 }
 
 static int __init rzg2l_cpg_probe(struct platform_device *pdev)
