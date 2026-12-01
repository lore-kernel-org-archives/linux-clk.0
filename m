Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133738;
	b=e1laOXH+nNzUrgAHBKCrzq1ude0euHV+ESNPsL+53BtPvcVUIhknAsYmwBLQBYJRb9Er
	 K7xvAnEt4FA7T0a1wOzGNuzJUrokV4KLTbJnRFqJP7WC8qiDyw4MBCKwB2JHK23IzcMzE
	 kW9l+vdLCuNSutX5aKTqCuQMrFgV7sg093lLgI2QNTAKEZ9GYAE87LAuz4CV14urKHAPM
	 PXRAPXoB5EDu7onwUOdaQ++Dr1+4edghEejwHY+CMA8vfZ7qdCEtIuJlnbYbFBQL5z5Bq
	 eIeBQBYScw7Rl5WlpWSRP/P8i2P8e/99Fx9g7ueUGkdqOpIGA/k+eyRVGnx1DaI6rWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133738;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=yinA03L0mfnK+ZL5UezK2qp4xvKhsQLsvACR0IBfHcA=;
	b=YcahUTOtYIE4b6WR5blnGTc2L0OXZggLPZeQ23xBMZoFjY8oasA5xxUzu+0EysmP14m7
	 uPS/ybzAS6d1JhUbpzwYJ9lrAOHWOwNb47ertvXoj97HsxTAtnzLKJp85kjHsUGbgL2gJ
	 YgpXZ96rJ40hrlmQKl4SYjDTDphIe12RTwmqjKkR/B9pbJi/GZAqooKw1LTpL8YmIMi9Y
	 FpR5lQZpPTlQZ84N17xDH168v9IZp1HmXM9yuI7JtCVg/qpHI3fTajghy6Ep96Lef4l9+
	 FW+ikwyu7GwPo4qU/V6NLxF1ye5s7JJ4UipKucFNlFBvopsZA3KYbFo8TmBX/V9layA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=WLQXyVXT;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4593606A320;
	Tue,  1 Dec 2026 14:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4593606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=WLQXyVXT
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56b0815f5;
	Tue, 1 Dec 2026 22:02:11 +0800 (GMT+08:00)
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
Subject: [PATCH 1/3] clk: renesas: cpg-mssr: Fix potential stale power-domain provider
Date: Tue,  1 Dec 2026 22:02:07 +0800
Message-Id: <20261201140209.3318099-2-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa231e9bdf203a2kunmb1509dbc487bf2
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCT0sdVklJT00aGhoZHRlCH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=WLQXyVXTfmnxn9vo/nFlvpSy8LljiJ4W/qn4NAhuBMrriMGw/hN6/sPkWytohTNGnDIScFA0M3fyShyLHe2LET36DuFQwpVJjLyGEz06AZRgew68mQrPRzDHfgCTU2qmjbdxlYfBD0y2JW3XAMXGT/7XJAbf6WvacqnucO3GuVM=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=yinA03L0mfnK+ZL5UezK2qp4xvKhsQLsvACR0IBfHcA=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

A later probe failure removes the clock domain and releases its managed
storage, but leaves the OF power-domain provider registered. A
subsequent lookup can therefore return a freed domain.

Withdraw the provider before the existing managed domain cleanup runs.

Fixes: 6197aa65c490 ("clk: renesas: cpg-mssr: Add support for reset control")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/clk/renesas/renesas-cpg-mssr.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/renesas/renesas-cpg-mssr.c b/drivers/clk/renesas/renesas-cpg-mssr.c
index 1ed11ce4a04c..d3b8d9b0387c 100644
--- a/drivers/clk/renesas/renesas-cpg-mssr.c
+++ b/drivers/clk/renesas/renesas-cpg-mssr.c
@@ -670,6 +670,11 @@ void cpg_mssr_detach_dev(struct generic_pm_domain *unused, struct device *dev)
 		pm_clk_destroy(dev);
 }
 
+static void cpg_mssr_genpd_del_provider(void *data)
+{
+	of_genpd_del_provider(data);
+}
+
 static void cpg_mssr_genpd_remove(void *data)
 {
 	pm_genpd_remove(data);
@@ -708,7 +713,11 @@ static int __init cpg_mssr_add_clk_domain(struct device *dev,
 
 	cpg_mssr_clk_domain = pd;
 
-	return of_genpd_add_provider_simple(np, genpd);
+	ret = of_genpd_add_provider_simple(np, genpd);
+	if (ret)
+		return ret;
+
+	return devm_add_action_or_reset(dev, cpg_mssr_genpd_del_provider, np);
 }
 
 #ifdef CONFIG_RESET_CONTROLLER
