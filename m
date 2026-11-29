Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969538;
	b=2HdU61ydXdjHQYM+10JQvyMhE7Umx1atPCDa6vn+zcBA/5cXbsVuoMkjAZsKqzNH0eox
	 +tq8Zh7gGUpdgriBAWXfNfOVmQSPvP3kA0VsndmCppkSalTXsNXRnCUV4fXlKWfl1PHVS
	 Epa+p83UYLqoBZorZHOpCcjGvMt+3Ho0gA0x5FIFfaA8ynVNL80Vjkt8MiVcDt7JRhE0q
	 sI0fsZmw8YWAtFQwyy23NnA3KEbUWA7wDChaDTMitDgp62QmAaswwUSG35L7dHv/ZiGYf
	 RMAU2zsN6KSn6CMzPWcEAixb7t+j2cA2gkYP9X15/NsVpaEQer4umS5PI3c8vKabuIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969538;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=6SNDeg3+UK8nB9/8vbgOyh9v2YOqS1MNb/rtdlJT8HE=;
	b=iWOHLt3XVn29ZzNv6TyLE7MS4OG1N00wKrndWV597ocS6qlJIfdipMWtdvTMI9BKti7O
	 u1dh8hUjMMyB/gYCiniZlybgiYRIo+73DeWDintEuASBKFcS5vANO8PKRmFMxg920HsGX
	 UbWj/tS1Hq+dfxdhQT1Cj9JpA47myKTIgTUyLP631fSZRw1yKipJy8N4swJwLDSMbJkTb
	 i/CW85VzOgXO4YWteo3zoYH+c7twwohfBel3hjRkUQQrZOgtrj0oWiaRomaCp6l9BTOop
	 DSUSc69KHvImPHh7iSG4Qvn4uNWmUHIcBavFCqAeMjXUnBeTMgIsU8YzOeDM9zfuKhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=ad1H+3HK;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63384606A323;
	Sun, 29 Nov 2026 16:25:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63384606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=ad1H+3HK
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56645601e;
	Mon, 30 Nov 2026 00:25:33 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: andersson@kernel.org,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	ansuelsmth@gmail.com,
	quic_srichara@quicinc.com
Cc: abelvesa@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 1/2] clk: qcom: kpss-xcc: Fix potential use-after-free on unbind
Date: Mon, 30 Nov 2026 00:25:32 +0800
Message-ID: <20261130-7242f82796-u09-1@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-7242f82796-u09-0@mail.sdu.edu.cn>
References: <20261130-7242f82796-u09-0@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa22820442b03a1kunmb4bbb82c4a2a3e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGB8ZVh1DSx1LT0pNH0JMGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=ad1H+3HKzGvwqYrdHPcVRA6DyY/S5FDxLFQznIBqntfeuEvey9dskH3GBzL8CA8cAa3JDXdBR8+t9mj9aWWPI2wZR430WyiZOfqW0uNH1UPyeczFn7PbH9EauRJOQu3ayrwWRfo/FRamT2WAJwlFrrfSlFJARf//a2UijUrrMt4=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=6SNDeg3+UK8nB9/8vbgOyh9v2YOqS1MNb/rtdlJT8HE=;
	h=date:mime-version:subject:message-id:from;

The OF clock provider remains registered after devres releases the mux
clock. A later lookup can return the freed clk_hw.

Unregister the provider from the device node during removal.

This issue was found by our static analysis tool under development.

Fixes: 09be1a39e685 ("clk: qcom: kpss-xcc: register it as clk provider")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/clk/qcom/kpss-xcc.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/qcom/kpss-xcc.c b/drivers/clk/qcom/kpss-xcc.c
index 97bfb21a5e5e..568a290551db 100644
--- a/drivers/clk/qcom/kpss-xcc.c
+++ b/drivers/clk/qcom/kpss-xcc.c
@@ -60,8 +60,14 @@ static int kpss_xcc_driver_probe(struct platform_device *pdev)
 	return of_clk_add_hw_provider(dev->of_node, of_clk_hw_simple_get, hw);
 }
 
+static void kpss_xcc_driver_remove(struct platform_device *pdev)
+{
+	of_clk_del_provider(pdev->dev.of_node);
+}
+
 static struct platform_driver kpss_xcc_driver = {
 	.probe = kpss_xcc_driver_probe,
+	.remove = kpss_xcc_driver_remove,
 	.driver = {
 		.name = "kpss-xcc",
 		.of_match_table = kpss_xcc_match_table,

-- 
2.43.0

