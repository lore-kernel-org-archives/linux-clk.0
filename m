Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908170;
	b=glopLr7zM7Q65BrzMaZ+8nbbgqC0oYWwJg6ICjKy4EdkpJQ2ihZc4OR0vYPNr+4/RORO
	 xn8l5YK0+0Y3jRrC3QG5Cn8y1ITyURQRkVPcF5dOMWJEmuuOxzL3MAj9n79bsgx4Y+Kkv
	 0YVlu7RxuFedMpy3wz7EtZaXxwoAT3cIxonGn6DepJGoctqJSqKZa3apGZnrGX48KJICu
	 TwGY9zP40JLFLHg68KCa4vQ83YZieZJ8EpUQJbSTjia8en5BZcaGGMNseHydtj+YiUTCR
	 A6+7Ys+jb3kXFbIEPU2BS8fA+lJxd7dU4oAPrQcJnE5PLvvQGwq+ZTb0cFiPNnaxJ+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908170;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=FprteMQF0s5hhVQ+NbXzcWxdj4SSzvCx/qzsAJckVeg=;
	b=WpAOfly5buRlH1PdcTWtJvpWxk3CDrEKiQNaHRiOlwrO5D8vytFCp4QAjaHlSN3dmKmb
	 d+Ao2VChp14AbsL9r+FT+7XmDnJDlAkW6U0ox5OFnjleVh6/6XuAyW0K1LrPqEOGIKK8B
	 JJqK2nJYT4SHixs0h/i/jAhdF5rkZsPTEx/sozfV6rK4DYvFzwprOCxN3HLRyA/7IfztK
	 bSI0Dhv2+y/Wlkq/xx+xty8jziy4dKZERkDQ6rEfIjtB1mqHYSNccl60ax/33ZPqMYYLw
	 iW+u6q5U9fFer4cRvCjpKLdQdoDSCBEfvWLLDZtsLQUcbm9nA0JgkmcOqSjJDvU/QNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=ILcr1V8b;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E7F606A31A
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 13:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E7F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=ILcr1V8b
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 707728c54;
	Thu, 10 Dec 2026 21:09:25 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	sugaya.taichi@socionext.com,
	orito.takao@socionext.com
Cc: linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	masneyb@kernel.org
Subject: [PATCH v2] clk: milbeaut: Disable manual unbind of the M10V clock driver
Date: Thu, 10 Dec 2026 21:09:24 +0800
Message-ID: <20261210130924.211920-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa26012a8fa03a1kunm817431d89485e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSUJCVhoYHR8aGE9KSE0aGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=ILcr1V8bgbKvP/UMWSUOvmWYBjKn+M5sSVMclbOpu9apzh8cdY4MWPzwRmOCCvxDu6UM5cULzZnuMBeqJIXTMSGPc22Iz/ekHV17P7cEhbCcdDS6g2F7Y1MoW2KW8JFU4T8Ot2cvkmVvT0RYtxea0Rcq0Utxeh13nKHXO4BCTP0=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=FprteMQF0s5hhVQ+NbXzcWxdj4SSzvCx/qzsAJckVeg=;
	h=date:mime-version:subject:message-id:from;

The M10V muxes and dividers use the register mapping set up by the
platform driver. Unbinding the driver tears down the mapping while
the clocks remain available through the early clock provider.

Suppress the sysfs bind and unbind attributes for this built-in driver.

Fixes: 6a6ba5b55a72 ("clock: milbeaut: Add Milbeaut M10V clock controller")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Changes in v2:
  - Keep the platform driver and disable manual unbind as Brian
    suggested. Leave early clock registration unchanged.
  - Link to v1: https://lore.kernel.org/linux-clk/20261130-7242f82796-u11-0@mail.sdu.edu.cn/

 drivers/clk/clk-milbeaut.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/clk-milbeaut.c b/drivers/clk/clk-milbeaut.c
index 29c1e5f68c7a..07a9a6d2f184 100644
--- a/drivers/clk/clk-milbeaut.c
+++ b/drivers/clk/clk-milbeaut.c
@@ -602,6 +602,7 @@ static struct platform_driver m10v_clk_driver = {
 	.driver = {
 		.name = "m10v-ccu",
 		.of_match_table = m10v_clk_dt_ids,
+		.suppress_bind_attrs = true,
 	},
 };
 builtin_platform_driver(m10v_clk_driver);

base-commit: 32583cd2cd3f53ce140e72e1ec33ac2d355ee83c
