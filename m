Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635630;
	b=hMxsYIfpb/2LkRpiHtW5+EkrYACj/dBcWJsJg+LJ+byTJCuP3VgnV7YbvV337HLAuRgy
	 T0VFi5rXH6c6WjUaYtDynctp2triVfSFZZdcgo3i9fGBf0barPOg4zlBeAoOX3tk3w44Y
	 6YgvLeptRb4DKK/VVu0WyUg/ge2IGJH+gIsofyawu0BtyBOivh0NVr08eOdAohLdpGXE5
	 5CmqBqmEtwboYed5Jp3BxB0s3WvJhFyhmbUt2s7bDg7I4wxwNUsI8iiBK0zS3ix7hng8Y
	 Z/GN8spWOGpDu2amLh0MB6FBXzCJnS+fIIsvhUu+BDqUDv59dT17ytwVFNcRS+fVJug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635630;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=Y3qmguBbPRoonbUct+F8NoacDmsrdFlzl5CILxd30uo=;
	b=nY+pu4fPoCFhowfR9Kn29ff58OxFfLP2GfARO7b2zo5/5/26R5dA55FsTrAe/vR1tOuv
	 f7PHAk0VEb+TgLXz5XVfXFlAs9KQs8mODG5ChNHt992isp9VhGPJ3CTnLI415k/8Gvyyz
	 BO8nU99RBYVCJxjV9JKdPSmPXNPWV4bY7nU5cPcCeKC8WHA09I+wXJCSwM0guRWESCUfh
	 fw6JC23JpjAuDkD5LpBhd6++RCoUTJ994XJfF1f1wS6HcP6Vos1c09vHDQeypg4/1v08c
	 fkMVkh34mUSh5mjwmIhzE+De7aGefSnMNhDFrX8SJHjhXC3KUy1BzJ+VxvZNGypU0mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=TM2kFrsY;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658B1606A686;
	Wed, 30 Dec 2026 13:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 658B1606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=TM2kFrsY
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72c05cc08;
	Wed, 30 Dec 2026 21:00:20 +0800 (GMT+08:00)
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
Subject: [PATCH v3 2/2] clk: qcom: krait-cc: Remove the OF clock provider on unbind
Date: Wed, 30 Dec 2026 21:00:07 +0800
Message-ID: <20261230130007.1743351-3-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2c7098a0a03a1kunme1c32dc99e82f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHUhPVkMeQ0lOSE9NHUxIGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTE
	xJVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=TM2kFrsY70zf+xvfUZxS21SWa8dhygr+fWlpUCWtiIglwkuHdc5e1UtqIhKZ7vTd3SvJ+tpP0IaHNg9YNyPMisxLOf2BvgVdyAh2zurufrZGIv1eUN6KtuVQDvNPk/rHNO5CIWU3+R/wuoUzWkPyxBzp+Fsiu+GMJv3NKxSP7o4=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=Y3qmguBbPRoonbUct+F8NoacDmsrdFlzl5CILxd30uo=;
	h=date:mime-version:subject:message-id:from;

krait_cc_probe() allocates its lookup array with devm_kzalloc_objs(),
but registers the OF clock provider via of_clk_add_provider() without
removing it on unbind. Unbinding the driver frees the lookup array while
leaving the OF clock provider registered with a dangling data pointer.

Store the struct clk_hw pointers returned by krait_add_clks() directly
in the lookup array, use their struct clk handles locally for initial
enable and rate setup during probe, and register the provider with
devm_of_clk_add_hw_provider() so it is removed before devres frees the
array.

Fixes: bb5c4a85051e ("clk: qcom: Add Krait clock controller driver")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Changes in v3:
  - Store struct clk_hw * directly in the lookup array and dereference
    ->clk locally in krait_cc_probe() instead of calling __clk_get_hw()
    in krait_of_get() (Christian Marangi).

 drivers/clk/qcom/krait-cc.c | 33 ++++++++++++++++-----------------
 1 file changed, 16 insertions(+), 17 deletions(-)

diff --git a/drivers/clk/qcom/krait-cc.c b/drivers/clk/qcom/krait-cc.c
index 37fe990ef6b8..1302534c67c8 100644
--- a/drivers/clk/qcom/krait-cc.c
+++ b/drivers/clk/qcom/krait-cc.c
@@ -323,10 +323,10 @@ static struct clk_hw *krait_add_clks(struct device *dev, int id, bool unique_aux
 	return pri_mux;
 }
 
-static struct clk *krait_of_get(struct of_phandle_args *clkspec, void *data)
+static struct clk_hw *krait_of_get(struct of_phandle_args *clkspec, void *data)
 {
 	unsigned int idx = clkspec->args[0];
-	struct clk **clks = data;
+	struct clk_hw **clks = data;
 
 	if (idx >= clks_max) {
 		pr_err("%s: invalid clock index %d\n", __func__, idx);
@@ -348,8 +348,8 @@ static int krait_cc_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	unsigned long cur_rate, aux_rate;
 	int cpu;
-	struct clk_hw *mux, *l2_pri_mux;
-	struct clk *clk, **clks;
+	struct clk_hw *mux, *l2_pri_mux, **clks;
+	struct clk *clk;
 	bool unique_aux = !!device_get_match_data(dev);
 
 	/* Rate is 1 because 0 causes problems for __clk_mux_determine_rate */
@@ -373,13 +373,13 @@ static int krait_cc_probe(struct platform_device *pdev)
 		mux = krait_add_clks(dev, cpu, unique_aux);
 		if (IS_ERR(mux))
 			return PTR_ERR(mux);
-		clks[cpu] = mux->clk;
+		clks[cpu] = mux;
 	}
 
 	l2_pri_mux = krait_add_clks(dev, -1, unique_aux);
 	if (IS_ERR(l2_pri_mux))
 		return PTR_ERR(l2_pri_mux);
-	clks[l2_mux] = l2_pri_mux->clk;
+	clks[l2_mux] = l2_pri_mux;
 
 	/*
 	 * We don't want the CPU or L2 clocks to be turned off at late init
@@ -388,9 +388,10 @@ static int krait_cc_probe(struct platform_device *pdev)
 	 * that the clocks have already been prepared and enabled by the time
 	 * they take over.
 	 */
+	clk = l2_pri_mux->clk;
 	for_each_online_cpu(cpu) {
-		clk_prepare_enable(clks[l2_mux]);
-		WARN(clk_prepare_enable(clks[cpu]),
+		clk_prepare_enable(clk);
+		WARN(clk_prepare_enable(clks[cpu]->clk),
 		     "Unable to turn on CPU%d clock", cpu);
 	}
 
@@ -405,18 +406,18 @@ static int krait_cc_probe(struct platform_device *pdev)
 	 * two different rates to force a HFPLL reinit under all
 	 * circumstances.
 	 */
-	cur_rate = clk_get_rate(clks[l2_mux]);
+	cur_rate = clk_get_rate(clk);
 	aux_rate = 384000000;
 	if (cur_rate < aux_rate) {
 		pr_info("L2 @ Undefined rate. Forcing new rate.\n");
 		cur_rate = aux_rate;
 	}
-	clk_set_rate(clks[l2_mux], aux_rate);
-	clk_set_rate(clks[l2_mux], 2);
-	clk_set_rate(clks[l2_mux], cur_rate);
-	pr_info("L2 @ %lu KHz\n", clk_get_rate(clks[l2_mux]) / 1000);
+	clk_set_rate(clk, aux_rate);
+	clk_set_rate(clk, 2);
+	clk_set_rate(clk, cur_rate);
+	pr_info("L2 @ %lu KHz\n", clk_get_rate(clk) / 1000);
 	for_each_possible_cpu(cpu) {
-		clk = clks[cpu];
+		clk = clks[cpu]->clk;
 		cur_rate = clk_get_rate(clk);
 		if (cur_rate < aux_rate) {
 			pr_info("CPU%d @ Undefined rate. Forcing new rate.\n", cpu);
@@ -429,9 +430,7 @@ static int krait_cc_probe(struct platform_device *pdev)
 		pr_info("CPU%d @ %lu KHz\n", cpu, clk_get_rate(clk) / 1000);
 	}
 
-	of_clk_add_provider(dev->of_node, krait_of_get, clks);
-
-	return 0;
+	return devm_of_clk_add_hw_provider(dev, krait_of_get, clks);
 }
 
 static struct platform_driver krait_cc_driver = {
-- 
2.43.0

