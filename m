Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680029;
	b=kXLdM67z/dp/jlt5hEOGvcLqwyqeMWFqFBvB5/LsjbymuK/QYU+eXTOJqF3/K+I134qV
	 0lr+FQYdx6LOga4g8hjCxAA6WdhmCFVdZXIej5WAwM/d2Uo5FLkb1+UEupRdmo86v1yAL
	 BmJMlt2F8Q1AS0NP4QrOtkFg98eFtCyo4Kos48vPTiiz/jj4mY2V0rhAxq0D4NluaxlQW
	 oUyv+DeZ3T315gmrf/sAKI9O/hf+ISHesIObgg9bsLeDX9v7u8Ws6epVqjAPfrqN9NjTG
	 0oY2yvSFIQBHZkU01ShMD/8HGiUjIgXI/jEGq3CDZp00NpleXW5gm3Vz1Jkxi1PmgsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680029;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/xMFVQw2qHZTU+Q5P4mvxG01z4nMZUTeM+qQevn6eLc=;
	b=wfVgxs96ECyS5q5ch2FrwJTvkWoAGP3JR/PmBB8xwXqCHUzC3VYB+hf8iUcuy36LIQnp
	 nIHQo9YjZ5dipqwcQ8u1ofbbOb2NffxVBrOK/Vd0suNHmyPabzIZU1nfEG7rm+nK5Iuz+
	 ZLLEdImX0sF9zuG1Bf5tvyrmS1VQyzVUQ1aUfueUhWw7K/8cBE4cCS1rMYCaEnJ5h/piW
	 Lu+lnhO8/NRblfTlYV6o5sUb6TD4Dix0vKq8sLxVsxClgP/eEZXhP9OSWqxzm1xZz7eBk
	 +AdDOvR3LpFLBJ0KOhSIo8roInpI2Siy6CeqmuKEbxeHzqtl3VGuQhrCc/EA+uGBhQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=mnlsPYeS;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 905F8606A336;
	Sat, 19 Dec 2026 11:33:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 905F8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=mnlsPYeS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680146;
	bh=/xMFVQw2qHZTU+Q5P4mvxG01z4nMZUTeM+qQevn6eLc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=mnlsPYeS7/cvMAhN7/etu/5VS3BWawwP8b61DM2SoV32E6E2QYnrXtkesatMPSp/Q
	 yOdhjCIQzNPdJdLNlf4UPj68jJfV7NaKHVMJXSsqfRjLO4syEA3Z1fDrHdCbSXLxR2
	 PSan+V43LBwEBnkawZc3eM3CMCXQL9ubHEa+i1LFWQr5yGjZ5MO0uRDjINhX9n16zI
	 EN9fJor1zzV5iotGcyLnTKcnD/UsusimCXa0PYKnfFsmCRb07wtMNHWGuZkKXJRxZV
	 HAeyARlAtLAzaSg2ksnqxhD4LVD/hsY1xIpIjJt4JAFRADOw3l1F9wjUEttvjmOjN0
	 iMh8mWXDs86iA==
From: Jelly Jia <Jelly.Jia@cixtech.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.murphy@arm.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	tglx@kernel.org
Cc: devicetree@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jelly.Jia@cixtech.com,
	linux-clk@vger.kernel.org,
	joakim.zhang@cixtech.com,
	radu@rendec.net
Subject: [PATCH v6 3/6] clk: cix: Preserve Sky1 AUDSS interrupt and reset context
Date: Sat, 19 Dec 2026 19:33:16 +0800
Message-ID: <20261219113319.2901444-4-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219113319.2901444-1-Jelly.Jia@cixtech.com>
References: <20261219113319.2901444-1-Jelly.Jia@cixtech.com>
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

The AUDSS CRU saves its clock configuration before runtime suspend, but
the save list does not include the AP interrupt gates or software reset
state. If that state is lost across a CRU power transition, restoring
the clocks alone does not restore the configuration of its consumers.

Add INFO_AP_IRQC and INFO_SW_RESETN to the existing save and restore
list so the interrupt gate and reset configuration is preserved with
the rest of the CRU context.

Reviewed-by: Brian Masney <masneyb@kernel.org>
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/clk/cix/clk-sky1-audss.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/clk/cix/clk-sky1-audss.c b/drivers/clk/cix/clk-sky1-audss.c
index e096b8121df3005774a6c744f6b486f842bba4af..1da86f6def4f71c828b2399117c9edeea95bff5a 100644
--- a/drivers/clk/cix/clk-sky1-audss.c
+++ b/drivers/clk/cix/clk-sky1-audss.c
@@ -18,7 +18,9 @@
 #define INFO_CLK_GATE				0x10
 #define INFO_CLK_DIV				0x14
 #define INFO_CLK_MUX				0x18
+#define INFO_AP_IRQC				0x54
 #define INFO_MCLK				0x70
+#define INFO_SW_RESETN				0x78
 
 #define SKY1_AUDSS_CLK_PARENTS_CNT		4
 #define SKY1_AUDSS_NUM_CLKS			(CLK_MCLK4 + 1)
@@ -28,7 +30,9 @@ static u32 sky1_reg_save[][2] = {
 	{ INFO_CLK_GATE,  0 },
 	{ INFO_CLK_DIV, 0 },
 	{ INFO_CLK_MUX, 0 },
+	{ INFO_AP_IRQC, 0 },
 	{ INFO_MCLK, 0 },
+	{ INFO_SW_RESETN, 0 },
 };
 
 static const char * const sky1_audss_clk_names[SKY1_AUDSS_CLK_PARENTS_CNT] = {
-- 
2.54.0

