Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907177;
	b=XiDp25uEa9sGPdu8sgxNh5u5I9zeAFGDhdf2uBvGKtmoM9VwPMiH2MTedDVRzlZWuKjX
	 NPrV70Py34vtYFoZfGx0z6EHFJYNohseP9WAoYP3jhxoWy0qxvS4Um22biYKJhwyBNUjn
	 FIUbxarQ6AoAabFCmxWopg2HYxsbWmFprj9ong92Y4K/k80FrqCxKgX8pK1EDNboJdIN1
	 phd+AU0qQISNruSvZZ3qkzkogVvYoZ5Pwoj4CqIi1cNndnySBX6k4WIxITzXyRh/MGoQn
	 BXMGUhj5v7waoYG4c/KILKmwFeD0TkhB0/vN4Xk97poYcTRrqwH/MEXfqJx5DGEcxaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907177;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=EWEvIf25inbQUgfGldIeXAQ8PYkqGQocXz05cFBMXIw=;
	b=rENIb3pqW7YcxTux1ljS8DVpedOCYed6nbCsT6xylS8b9gwuEkVobmnLhAUzBx2RvSgt
	 RSnAFK/1ULIWY3ke2HWaeIYrggBdJ3my8fIw5LHBzhS3wXInft5+Z2RNCz7Q+Eu0M4a3d
	 Dj+w44Lc3eGXbEcOP+3azVmRh9Uwb1yWkhhDEdm976mtJZewhvf27h3uQPjuiIV5TdDKd
	 x3BKKvcVlQXDvlmCdjCs4XQnmArLnBfShXMpHP2i+XM12wXmIsrTXnNK9CTLL8VJVWVv+
	 lj59maVUfr1kd4EK74MuuRC3+lEO/CxFE4BOBnermzMmPOFduLrWyVYs7U4WlX3w6+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=gYaALGo1;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756A6606A338
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 12:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 756A6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=gYaALGo1
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076ca6d8;
	Thu, 10 Dec 2026 20:52:51 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	nobuhiro.iwamatsu.x90@mail.toshiba
Cc: linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	masneyb@kernel.org
Subject: [PATCH v2] clk: visconti: Fix potential use-after-free of provider data
Date: Thu, 10 Dec 2026 20:52:50 +0800
Message-ID: <20261210125250.181888-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa260037e0e03a1kunm6bd7488b93a3f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHkNJVk5IT0tKH0xPS0xOT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=gYaALGo1UrUgUw9lYYYfc/YrO3cxADLHLRzv7rI+jAKX7zMRWVtutbjZ2mkPsTiA+DCyZ8D/ItBwa/gfMkjYAkR0KJk6gzEgpRrJDhcBT/25ZHQsHAScJJLP/0BZxZ5/YSSRdoAgVy3EY7zg+d12ugniicV4ptxBV91F2CpYkL0=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=EWEvIf25inbQUgfGldIeXAQ8PYkqGQocXz05cFBMXIw=;
	h=date:mime-version:subject:message-id:from;

Unbinding the clock driver frees its managed onecell data without
removing the OF clock provider. A subsequent clock lookup can access
that freed data.

Use managed provider registration to remove it before freeing the data.

This issue was found by our static analysis tool under development.

Fixes: b4cbe606dc36 ("clk: visconti: Add support common clock driver and reset driver")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Changes in v2:
  - Align the data argument with the first argument (Brian Masney).
  - Link to v1: https://lore.kernel.org/r/20261128-f81b700d6c-u18-0@mail.sdu.edu.cn

 drivers/clk/visconti/clkc-tmpv770x.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/visconti/clkc-tmpv770x.c b/drivers/clk/visconti/clkc-tmpv770x.c
index 1e2e8d6437fe..55f46cc0b630 100644
--- a/drivers/clk/visconti/clkc-tmpv770x.c
+++ b/drivers/clk/visconti/clkc-tmpv770x.c
@@ -347,7 +347,8 @@ static int visconti_clk_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	return of_clk_add_hw_provider(np, of_clk_hw_onecell_get, &ctx->clk_data);
+	return devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get,
+					   &ctx->clk_data);
 }
 
 static const struct of_device_id visconti_clk_ids[] = {

base-commit: 32583cd2cd3f53ce140e72e1ec33ac2d355ee83c
