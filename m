Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343453;
	b=SRCTPHlnmvtwX+0jEhqAxDgXlIOWYXpILhgK4pny9kSufOzOyL333mK3EJ3WMqp5/QfL
	 nhp2J6FVPTDemRZyTTu2bZaQhsKLWGLdpEr7trhCty02FeLw2gsWq/xFFpUpfJfNvKMl5
	 UUAXVO/HjLmOLjrrhisgrNGwJszYwg+imULea814CRvCw+Y6Vkj4nu2Vu7u5lesZDC8a9
	 eXeif7oMrXuGLslI60PT99196tyJGQcaTws/PqMrlBxS1YygQSHKXAUayPEojAXSyyNo1
	 R8bsRW0HyE4Q7/D2NJAGMq9l8hJR5SF8PoPrD5cqKp/Rh4IDCtb2GH1OaNJbkZjZUCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343453;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id:
	 In-Reply-To:References;
	bh=WFDFCXSBUfzAcrmB9IwTLlqBBTqofzrYmEenVg5yHWA=;
	b=pPoEYX1E/7pBv4C871iLjSmP2357ee/y/a/86pHWKr/2rQsrbHWjdFR6moRMGr2UHjND
	 LXl4qJSBHrhzP4LRP1rqn+GnKsEewnHultwQrJIgG01Dq9KYNod+hDXXeYgTYDypJhb8g
	 FSHGi3RwS/P2+kmPeEcFZgStehrdOJtMqjYNRZAfDXqB5YI8azAobUEYUYWv3WAeOULBh
	 Lyh+mM9lsipQS5E/UMM2LdDKDVek0HxwylyOwqaRq63wmJIDL/kL0UtWDME9xyhtj4ax/
	 aOLB5qOhv5FrrcGfdzZ10aXruTH+G3MCvk3HBiC2KAOFTRe/xzyUFCzlRrGIafK86gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=tDoVe+HE;
	arc=none smtp.remote-ip=95.215.58.8
Received: from mta1.migadu.com (out-8.mta1.migadu.com [95.215.58.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08796606A32D
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 00:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08796606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=tDoVe+HE
X-Envelope-To: linux-clk@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yFAPeB+5AFkm0K4xbtFSnTSjDK5EnnzKR0ke9yqXooY=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343451; v=1; x=1796948251;
 b=tDoVe+HEYbvGJY2AZweySbz7DPTLQrNvSO+uvrdLKAJ/4fHAT6BCB1MWjQQi6HKsatyhS7o7
 d43ciGlfJVHMu+daRDjIYws48cVP+3+zrmULjSfGZAzsOMtBr2wcfAcw1VQ5wLMsNpOn6TpVZiY
 upjowFDjBwJFMeBoeHPMkVfdT2oWcgLDimDxdoQfs1Y277bCSeT4MXfRn4cVANiW0KLyYQJKrK8
 eeBQ4f2D5AOuYQBtHa+Cwy4r7ugcmNqi45Qxw6NM/pXK9N807FRiyOtekFz+Vu+3aHwqBHSwSYn
 PNKXFDD/DGm+qFvIIjhPkRs8cMBeH4G2cGiGUZX4YffiQ==
X-Envelope-To: linux-clk@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b10ec1d39e9f9b4c;
	Fri, 04 Dec 2026 00:17:31 +0000
X-Mizu-Trace-ID: b10ec1d39e9f9b4c
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 06/11] clk: clocking-wizard: Assign .num before accessing
 .hws
To: Junhui Liu <junhui.liu@pigmoral.tech>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
 Michal Simek <michal.simek@amd.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Emil Renner Berthing <kernel@esmil.dk>, 
 Hal Feng <hal.feng@starfivetech.com>, Nathan Chancellor <nathan@kernel.org>, 
 Kees Cook <kees@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
 linux-hardening@vger.kernel.org, Harry Austen <hpausten@protonmail.com>, 
 Changhuang Liang <changhuang.liang@starfivetech.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Date: Thu, 03 Dec 2026 16:15:44 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-6-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>

hws[] is annotated with __counted_by(num), but
clk_wzrd_register_output_clocks() fills it before clk_wzrd_probe() sets
num. The count is still zero with Clang 20 and 21, where
devm_kzalloc_flex() does not set it, and on v6.13 to v7.3, which use
devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS reports
the accesses and CONFIG_UBSAN_TRAP makes the first one trap during
probe. Nodes with xlnx,static-config do not reach this code.

Set num right after the allocation.

Found by an LLM-assisted check of __counted_by users.

Fixes: bb487924b161 ("clk: clocking-wizard: use newer clk_hw API")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/xilinx/clk-xlnx-clock-wizard.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/xilinx/clk-xlnx-clock-wizard.c b/drivers/clk/xilinx/clk-xlnx-clock-wizard.c
index 9f8830b40122a..d1e9b11da2011 100644
--- a/drivers/clk/xilinx/clk-xlnx-clock-wizard.c
+++ b/drivers/clk/xilinx/clk-xlnx-clock-wizard.c
@@ -1302,6 +1302,7 @@ static int clk_wzrd_probe(struct platform_device *pdev)
 				     nr_outputs);
 	if (!clk_wzrd)
 		return -ENOMEM;
+	clk_wzrd->clk_data.num = nr_outputs;
 	platform_set_drvdata(pdev, clk_wzrd);
 
 	clk_wzrd->base = devm_platform_ioremap_resource(pdev, 0);
@@ -1337,7 +1338,6 @@ static int clk_wzrd_probe(struct platform_device *pdev)
 		if (ret)
 			return ret;
 
-		clk_wzrd->clk_data.num = nr_outputs;
 		ret = devm_of_clk_add_hw_provider(&pdev->dev, of_clk_hw_onecell_get,
 						  &clk_wzrd->clk_data);
 		if (ret) {

-- 
2.56.0

