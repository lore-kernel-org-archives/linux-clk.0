Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908131;
	b=5NUCnmLoITvA4GtrZMlzRY2a9VP/8OtoKfObxQ5uogPa0t725AY7nCIWg4DyPB47BzGi
	 fRS6Om0TuHqXUbQPbyiSix1umhKjaDJhXAjJ56F3LxVWfIVAWvzh3B95D6ufQN/1ovsoM
	 Kn601OezMyHc7JIICGX1q2mGZ1Vltwv3wHsERmZ6gLA2BX8HQBaXXrumpIeMJFjL8oLoY
	 mR0tgS/75vCejqHpza+qviHl/eQ3EFscQVDWjUU4Y9Igp7+ET2oZHXqGAW3nrIEhzIc1I
	 Y03ZUF7TA/D8S2EUgptp2LdFGCKv+cO/sMEUHcmpKhXsOTCFz1uY6KyADXbuIG6ZR9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908131;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=eFsU/QRTDU26f+DK26bvZB2x/xjp+AzWNBfPmUsWWn0=;
	b=r+os7OZJTIONJnk7qzDUxzkp4eX3Z7h+4+sip6QwQsV5atCaxckFHvg0X50K3Wfk0/qZ
	 fb8PODbW4VlsymUBbpQa2CeznuunOY4/OUBL5Af2lKpJypKyqixWlEbigIiKygDe7681U
	 PB8XMGsN6Iah/TadiZK7drdkXWKI/rjeEUQ5a/ke95wFXdgNkjonG8crVcs/BMIUtC7Lg
	 xBKqAhdXhvvUgCI0Hhz7Rs34koiVkSmzxJQoFcUleTRt8V3h3JrZZMDwlRa8K11opHMm2
	 6w6QcR9QiBykXNYk+KiHSNFtmQK/S79FkMYNnLnE5ygmUWsYqV88yWe3OQc8/ewrZeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=AzmE8Jr8;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658C2606A32E;
	Thu, 10 Dec 2026 13:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 658C2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=AzmE8Jr8
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 707725b8f;
	Thu, 10 Dec 2026 21:08:46 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: andersson@kernel.org,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	ansuelsmth@gmail.com,
	quic_srichara@quicinc.com
Cc: abelvesa@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	konrad.dybcio@oss.qualcomm.com
Subject: [PATCH v2 2/2] clk: qcom: krait-cc: Remove the OF clock provider on unbind
Date: Thu, 10 Dec 2026 21:08:42 +0800
Message-ID: <20261210130842.210774-3-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210130842.210774-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210130842.210774-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2601211bd03a1kunm0fbae6d9947dd
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTx1PVkwYSx4ZQkhIGEhOTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=AzmE8Jr8NmuuRmEhdPw+uxVkwXCAB3lTzae16wBHqDo/gw02hzZyRQHuzMyIGQ0EWdShXFM2H6HZ6QxTO3T586/kh57TG6djd5n7LHqc/mwHFw2ehmt6+zHmcfLThf8cL7IsXqQM9vmHV3lzFhZoY15FvfxcLzAHKt6XBJUwN4I=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=eFsU/QRTDU26f+DK26bvZB2x/xjp+AzWNBfPmUsWWn0=;
	h=date:mime-version:subject:message-id:from;

The Krait clock provider looks up clocks in a devm-allocated array.
Unbinding the driver frees the array while the provider can still
access it.

Return the clock hardware from krait_of_get() and use managed provider
registration so the provider is removed before the array is freed.

This issue was found by our static analysis tool under development.

Fixes: bb5c4a85051e ("clk: qcom: Add Krait clock controller driver")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/clk/qcom/krait-cc.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/clk/qcom/krait-cc.c b/drivers/clk/qcom/krait-cc.c
index 37fe990ef6b8..9ab552abc2f2 100644
--- a/drivers/clk/qcom/krait-cc.c
+++ b/drivers/clk/qcom/krait-cc.c
@@ -323,7 +323,7 @@ static struct clk_hw *krait_add_clks(struct device *dev, int id, bool unique_aux
 	return pri_mux;
 }
 
-static struct clk *krait_of_get(struct of_phandle_args *clkspec, void *data)
+static struct clk_hw *krait_of_get(struct of_phandle_args *clkspec, void *data)
 {
 	unsigned int idx = clkspec->args[0];
 	struct clk **clks = data;
@@ -333,7 +333,7 @@ static struct clk *krait_of_get(struct of_phandle_args *clkspec, void *data)
 		return ERR_PTR(-EINVAL);
 	}
 
-	return clks[idx] ? : ERR_PTR(-ENODEV);
+	return clks[idx] ? __clk_get_hw(clks[idx]) : ERR_PTR(-ENODEV);
 }
 
 static const struct of_device_id krait_cc_match_table[] = {
@@ -429,9 +429,7 @@ static int krait_cc_probe(struct platform_device *pdev)
 		pr_info("CPU%d @ %lu KHz\n", cpu, clk_get_rate(clk) / 1000);
 	}
 
-	of_clk_add_provider(dev->of_node, krait_of_get, clks);
-
-	return 0;
+	return devm_of_clk_add_hw_provider(dev, krait_of_get, clks);
 }
 
 static struct platform_driver krait_cc_driver = {
