Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969541;
	b=2H6pdDl69xOGE1wONURfPa8wChzsTmG9urLDJ+fJbG3TLKVwqaepxcPtX8fdsPkl3Qd3
	 YJAoGGyctCiF215ijN8gRfr2DzAgRgCb4YIEWpqISSg3+CUkpl1+p12/anXEQPZ/NPHYu
	 2UxiHppBWOR+YjaTN/jzIjTMjJvs8qxHxr0Z/km7Rs1aOuYAktQcBL1cP2NTWhaJNlqCJ
	 8bu9LCC9Jd6xaoWzJ+TULSVsm0U/q6bH+jbvX3EhK+YR42aREmmk3HiNXM/7UQOKIriKA
	 Odg7y3bZ4PhP0bj+3c2z6j/JDdUq/nj27NXRdiGLs38gxR+WzLhpX30Ys1p3HMUqEYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969541;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=Zjo1hpn/tFePhMa1fmNyqjGWlp3QnFjxXMd1enrxYPI=;
	b=UvLP3rzR0pJt7e7jy7ZJyqtf5yzk6T4YO7j1i9iobXjBpXpDSiYB3xnWv4P3A1HvYTDF
	 3urkmV/ASgG8wR52jn+KbuNkQeltYN2dEme1pDw3bKg4aH9TFZyQSfUuoBrW6rRMZOj26
	 MPlfsHZ9cVX7NkJLjEWQrPIKYS7+TviXcGCvhpo/IpdVNHQDRxCEGnckxII5K4sLggUcH
	 qG75PGcUrRv0r1NEArjfF884WR44Xd10YsQFS8SG3lmKLAai1sS/Yo6LbWaUd+av4aEqx
	 MlQY6gtAhXqvpMtNEgz9cPkEOSDRGhQfa5uJCNqSZF0N7MTdi51+HaJ6FeBvM12OOGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=WQBIJysc;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2FC606A331;
	Sun, 29 Nov 2026 16:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA2FC606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=WQBIJysc
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56645601f;
	Mon, 30 Nov 2026 00:25:35 +0800 (GMT+08:00)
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
Subject: [PATCH 2/2] clk: qcom: krait-cc: Remove the OF clock provider on unbind
Date: Mon, 30 Nov 2026 00:25:34 +0800
Message-ID: <20261130-7242f82796-u09-2@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa228204cc303a1kunm3fc091404a2a53
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGU5LVkhMTkJITk5DGUpNHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=WQBIJyscYBiof98cBSizz2ide5PNak2DoqC/63biz02glXpUcCltJN4UgLv89vD6CwS79RFN3lw3/heSB3RZZDMv7G0N2AxherU8pljlWnXYYKdgQ9IhCacSDG/4Uba6g2Tn0wEiuc8twJwqAUX0V3lr3tiKQpmSbIPVgIr7QjA=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=Zjo1hpn/tFePhMa1fmNyqjGWlp3QnFjxXMd1enrxYPI=;
	h=date:mime-version:subject:message-id:from;

The Krait clock provider returns clocks from a device-managed array.
Unbinding the driver releases the array while it is still reachable from
the OF provider list. Remove the provider before devres releases its
lookup data.

This issue was found by our static analysis tool under development.

Fixes: bb5c4a85051e ("clk: qcom: Add Krait clock controller driver")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/clk/qcom/krait-cc.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/qcom/krait-cc.c b/drivers/clk/qcom/krait-cc.c
index 37fe990ef6b8..cbcff3726bcc 100644
--- a/drivers/clk/qcom/krait-cc.c
+++ b/drivers/clk/qcom/krait-cc.c
@@ -434,8 +434,14 @@ static int krait_cc_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static void krait_cc_remove(struct platform_device *pdev)
+{
+	of_clk_del_provider(pdev->dev.of_node);
+}
+
 static struct platform_driver krait_cc_driver = {
 	.probe = krait_cc_probe,
+	.remove = krait_cc_remove,
 	.driver = {
 		.name = "krait-cc",
 		.of_match_table = krait_cc_match_table,

-- 
2.43.0

