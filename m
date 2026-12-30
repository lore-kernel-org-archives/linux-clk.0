Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635623;
	b=O1c4JUEgPFV8rMHPd0jJTAYfQULHDKpvCI9ykm72unK4RYlSb+7KcdqIgMsY6qI7nqUk
	 teMM8oY8pGdqG+NX08Ss6IonHd/CtbECjKpoAmGpwp5FdDBcBkXK/MYsC/9y2+ltMVtdM
	 Lwm0ok1jnaofTDQ0InZR5OMNe8kxfUkHolcAzz/Tk/MStRC5f0K++kbAZr0IWpVzXCvfc
	 y+5XU6mAghE6z3DfYxc2jSNHXjjpnNQNqm5FZGRv81DI9iUg+2Nyu3Z1djU4KTNAtcqeT
	 mswkuLQdxb5LQLSbf+CZkY8wYDIvq4xPWS8N2fXiwb2ZXnLKvMXRgHSqezyDXxqf1DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635623;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=9wvgucVXm459KC8Vh3GP3qhidtHRHiKCsQcl+A5T0nc=;
	b=gJpp5GDbaGwH9aN7x98hW9PCkG2DVDBraTvcFsamDAWf7t5WfAI5yohVjiNjFM3YgD6q
	 A37I3eQVPXe7ySTx0b7cyItQFhNAlCTkUN7RqIl6Io/BuEpKoPea9bKifUVDhiR8LepX/
	 jWBZpi14HpIbdox2fniitAwtlV5QGg/mawyleXQBIj3RKYMrTkOoAN3hBCDVZG23V5luO
	 AHAvPM8JBLMA3mlVEKmB7M5WeNsA7UBxJjBJkKgKcIQIG5Si/QYad+Svq+N09MNwiYB4q
	 dH/EPZXYcl+vEQFQWXL9pBXBI+MTA2EWWXaxP75eTIBL7mS37Yk/s8Z/rSZh27pg2JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=FGNJiqgz;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9E4606A31F;
	Wed, 30 Dec 2026 13:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C9E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=FGNJiqgz
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72c05cb7e;
	Wed, 30 Dec 2026 21:00:13 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: andersson@kernel.org,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	ansuelsmth@gmail.com,
	quic_srichara@quicinc.com
Cc: abel.vesa@oss.qualcomm.com,
	konrad.dybcio@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v3 1/2] clk: qcom: kpss-xcc: Fix potential use-after-free on unbind
Date: Wed, 30 Dec 2026 21:00:06 +0800
Message-ID: <20261230130007.1743351-2-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230130007.1743351-1-liguangshuo@mail.sdu.edu.cn>
References: <20261230130007.1743351-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2c7096e5903a1kunme1c32dc99e81c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGBlCVhhIQhlMSEMZTUtPQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTE
	xJVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=FGNJiqgz42TZY3Rv9zJReR9kDdu2DFHtnvdaQCicbiusQAH83PCLQCmJPly9EE0yO4bCb8XuqKP3J6fRPrlKWepzIE7hzm7PevIhXj5DjYsOmkskn1fRePq9yx2sztaMRNk8gJ+s2btx3ZkDo2133e01OEaEkOokVi1z7IMTMMI=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=9wvgucVXm459KC8Vh3GP3qhidtHRHiKCsQcl+A5T0nc=;
	h=date:mime-version:subject:message-id:from;

kpss_xcc_driver_probe() registers its mux clock via devres, but
registers the OF clock provider with of_clk_add_hw_provider() without
removing it on unbind. After driver unbind releases the mux clock, a
subsequent OF clock lookup can return the freed clk_hw pointer.

Use devm_of_clk_add_hw_provider() so the OF clock provider is removed
automatically before the mux clock is unregistered.

Fixes: 09be1a39e685 ("clk: qcom: kpss-xcc: register it as clk provider")
Reviewed-by: Christian Marangi <ansuelsmth@gmail.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Changes in v3:
  - Collect Reviewed-by tags. No code changes.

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
-- 
2.43.0

