Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908131;
	b=o23NteJlwP0LESstOsE4PLYad5KbhGoJPFhhhTK4OZ18cnggXYMwIiez94Gp9dux/XTh
	 7Kuz4exoViYS6NLTOZhX2g9Z7cUpLlF7U3l9jJDxxHz88nvAmmMeKAjxLfY49buWXNyIe
	 V4mz5LXtL4GhwPpa6314YARUr8AQdDwjwj2fmqC+0/SeIsKVo0csuJX8S1pvvjGyqH4qg
	 W3+89v2WUFeKcYI1F/wqgTeQ7/Hw7/HJj2zudGU4BVUKrkzBCiS3cWO0/ra0mhWQVjPDV
	 oi2pV3MCjGt4ddi9/s08DFkc9T6c+th+S6P2cUPVQ05PwxiQ5CDcSBOW/ajpF4DHPTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908131;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=AUj+utfuK/YvkmPauKXhgXzN+e80o8CjXZ0KWkfL6FA=;
	b=nTfAvMPvHGX8H7KxV98srpmg3Xdpb+WItRCyjQF0DuisuRvFYUWVjbalyw8s80cBtoMH
	 IccMiLARjgphVQR0wigyfy/VxwyNDrPmbb+HDPtdbz8DTU1GfE+qUeU2Mb2421GTq3c4G
	 B2vj+wLu0B6zQ8opMfFOS8rD/EheSQoZQCzg0OJxu0xLNrsrD8BTyO3zp65O/Cx78X6rR
	 ijRz58JiuaP7icqDmAgcJTAMKgZ3iGxciesJufS3oDwM0aRJLwrQWBKcwLyHWDrHhbBEy
	 +laPzYgnso+GQ+8YChQbDds3geJhQWu6vRMfg37zR2Pn+J1+zp9F/E4PaKHPkxJ+SDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Zd+rl89O;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70912606A330;
	Thu, 10 Dec 2026 13:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70912606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Zd+rl89O
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 707725b12;
	Thu, 10 Dec 2026 21:08:45 +0800 (GMT+08:00)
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
Subject: [PATCH v2 1/2] clk: qcom: kpss-xcc: Fix potential use-after-free on unbind
Date: Thu, 10 Dec 2026 21:08:41 +0800
Message-ID: <20261210130842.210774-2-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa260120c1003a1kunm0fbae6d9947d1
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZS0gaVkNMSU9CTkxLGUhOQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Zd+rl89OfCy1syeF1c+PU/u2Tpk11ud5hz2ErMGDjzXb9zQAjrLV0VgPVBC8MFwi0iA8H6UVWMd1QkY54KKlOJBPApzSYXOLgfSyJDIdRmH2q38jOAsdtN4yQPVzr2CrOx3el/ArhX0iuWj/msWez2uRTqQZBuKg8TqikgQOc4Y=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=AUj+utfuK/YvkmPauKXhgXzN+e80o8CjXZ0KWkfL6FA=;
	h=date:mime-version:subject:message-id:from;

The OF clock provider remains registered after devres releases the mux
clock. A later lookup can return the freed clk_hw.

Use devm_of_clk_add_hw_provider() to remove the provider before
unregistering the mux.

This issue was found by our static analysis tool under development.

Fixes: 09be1a39e685 ("clk: qcom: kpss-xcc: register it as clk provider")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/clk/qcom/kpss-xcc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/kpss-xcc.c b/drivers/clk/qcom/kpss-xcc.c
index 97bfb21a5e5e..60d95c33e4ee 100644
--- a/drivers/clk/qcom/kpss-xcc.c
+++ b/drivers/clk/qcom/kpss-xcc.c
@@ -57,7 +57,7 @@ static int kpss_xcc_driver_probe(struct platform_device *pdev)
 	if (IS_ERR(hw))
 		return PTR_ERR(hw);
 
-	return of_clk_add_hw_provider(dev->of_node, of_clk_hw_simple_get, hw);
+	return devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get, hw);
 }
 
 static struct platform_driver kpss_xcc_driver = {
