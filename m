Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908108;
	b=IGqL3XKKP2LAkdg1oYt2h/R4pFBMBz5+qkYbSluqLWGQj/bcOdc0fknLnZp9opMrZ38O
	 L8ncDJcG1pCebxwfAV4rgd9Ew5iPUTA5zsz5B48w0tq1KMZFiYHQgh8qfXlhDBqjPpGgX
	 zGBjeA5heLYmG/gDub9PK62LPV9tvS5bZmJg2t+BwlSWHLDxnja9vJ9JVHimsFFzrp16r
	 CWl87ABfSP32X4IO128ZtV7JNTJ/FIwwZ48UTrvA25p4Y9hxGGQHEz2sm/pBlacIjzkNt
	 pMO+zK4WLEW8oIi1DtUF73Gx0/ERsacIwT1S3KGK8YovxxxIUNfmALJHfAVcm3jpyDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908108;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=tF6ejqCKEbWtfRaLl/+VvVjKT5Old9f8TLY7RoUB7ug=;
	b=XbwmlUrxa3efjv2UDWjE6282VeRJO0SSm2nzdsxg9XuF+/bCQkrLcHE1DSnYwO1a/pVH
	 MIF4j5jr1dnF+4ZNRJ/TWJoBDZXGCJCKxAUiKk6qKw4eQghtxyhskoY5gunmw3l/m7s3S
	 Q2B9ev778LMfZHepq592l8m/P44hFwi774/KC1aeWxvcP5qnfUuAPTt/OZQiSjF4X0YJg
	 CSmy3xh3HKvLKuayvnnGd5nhKHuy07dVlwnCQPsStzazlMeysOwuTuHmfR8H4556YvdMF
	 ArJo4yXFGCLXs/NUpnOyjzrrEOhbEG7wRw/HtFEjsKbMsieXHApXKtMlew9QYGTyUDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=TO4Mb+qe;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC45606A330
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 13:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFC45606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=TO4Mb+qe
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70772220c;
	Thu, 10 Dec 2026 21:08:22 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: ryan_chen@aspeedtech.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	joel@jms.id.au,
	andrew@codeconstruct.com.au
Cc: billy_tsai@aspeedtech.com,
	linux-clk@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	masneyb@kernel.org
Subject: [PATCH v2 1/2] clk: Add devm_clk_hw_register_divider_table_parent_hw()
Date: Thu, 10 Dec 2026 21:08:19 +0800
Message-ID: <20261210130820.210112-2-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210130820.210112-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210130820.210112-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa26011b3ab03a1kunm81d65da994776
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTksZVh4YSENJSEhKGB8ZQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=TO4Mb+qeA+07PcGH1Bd7arjuEQ0MfsEfSDN5+LAYh+ELbyf6wsxLlYPFxwu9OSDOmZH8NQUhVliF8laeM9EtlbhUt3a0TGeb866AOpYqO2Ies+llT014dW3bMTl45rp2w++slnmlIpGEgm+yQfXPZkJBY5+mDuvmNRHfL1k9TTs=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=tF6ejqCKEbWtfRaLl/+VvVjKT5Old9f8TLY7RoUB7ug=;
	h=date:mime-version:subject:message-id:from;

The managed table divider helper takes a parent name. Add a variant
that takes a parent clk_hw so drivers such as the AST2700 clock
driver can use managed registration without looking up a name.

Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 include/linux/clk-provider.h | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/include/linux/clk-provider.h b/include/linux/clk-provider.h
index c2b80cb3ab0b..f2c1456419b9 100644
--- a/include/linux/clk-provider.h
+++ b/include/linux/clk-provider.h
@@ -1032,6 +1032,28 @@ struct clk *clk_register_divider_table(struct device *dev, const char *name,
 				       (width), (clk_divider_flags), (table), \
 				       (lock))
 
+/**
+ * devm_clk_hw_register_divider_table_parent_hw - register a managed divider
+ * clock with a divider table and a parent clk_hw
+ * @dev: device registering this clock
+ * @name: name of this clock
+ * @parent_hw: pointer to parent clk
+ * @flags: framework-specific flags
+ * @reg: register address to adjust divider
+ * @shift: number of bits to shift the bitfield
+ * @width: width of the bitfield
+ * @clk_divider_flags: divider-specific flags for this clock
+ * @table: array of divider/value pairs ending with a div set to 0
+ * @lock: shared register lock for this clock
+ */
+#define devm_clk_hw_register_divider_table_parent_hw(dev, name, parent_hw, flags, \
+						     reg, shift, width,		  \
+						     clk_divider_flags, table,	  \
+						     lock)			  \
+	__devm_clk_hw_register_divider((dev), NULL, (name), NULL, (parent_hw),	  \
+				       NULL, (flags), (reg), (shift), (width),	  \
+				       (clk_divider_flags), (table), (lock))
+
 void clk_unregister_divider(struct clk *clk);
 void clk_hw_unregister_divider(struct clk_hw *hw);
 
