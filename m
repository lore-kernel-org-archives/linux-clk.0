Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798587635;
	b=Ea3CzLenVgHeNJkEX4aC7guVKgGxk62Hx7kDMmLudnWElp9KmG780QInVo/NGvmkvSfB
	 S/1zMV9Tjz6phQUC/0RrsDTE2HLdqSj95GajHzmXQAhwXFkswQKMnE1kMNU4Hlp9D2e9g
	 aJEUWPygoPFlXi7gygnTp7/bDk3B5boORbm6JWzsxY1GOXpR3nSPx5PqK2IJEecVv02ak
	 jFCklbepddPecK0bLV0mVDUhxar7QKi2L2N92BGxdvJztIAAJreUM5gmNvIa34I5AmTdc
	 IVBo92vo6iset1uqbM8AIDrnj3Xo+uAx0Ot19KIgQMEhKdKdYS/i+nHbPofAZw4iH1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798587635;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=5ercxjr/FyJ3trYfibO3phVpnbC53XAMyYYvht0C1KM=;
	b=PuPLMDvhfAY8rbL4JNSqNaBaoj8EgnKFEvvZPkis+BJzWnMmaZIpXhpgMHYhl2RiSq9u
	 hQhq0cE4PoXo+e+DhpUEgliLTavHitHaqynv/DshIlgOXnv5I40701+4CB73qcSrcoNKK
	 e7zw21pz5pTSqXvE651kJkig3F2xVdt0w0R5ROK9i6DVGiY7wuafcctIVTNlOPMtJ7dAw
	 r2RGJrBiq0lL8YNkiwD5hv+zmKiwQBKqUcwOpTGyiXs7++SiZtQFKH29hcYTN1Fc6q2Wd
	 jPoJ6eGnwhBnuM9l6Fk1f/fCloS6La4NGBCt7rpYHotP1V0+s4RgLcDIYjiA22xgpOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bydra.dev;
	spf=pass smtp.mailfrom=bydra.dev;
	dkim=pass header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=F0kiBO6+;
	arc=none smtp.remote-ip=136.175.108.224
Received: from mail-108-mta224.mxroute.com (mail-108-mta224.mxroute.com [136.175.108.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E08606A335
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 23:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17E08606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bydra.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bydra.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=F0kiBO6+
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta224.mxroute.com (ZoneMTA) with ESMTPSA id 1a2c42d38d9000b42b.005
 for <linux-clk@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 29 Dec 2026 23:40:27 +0000
X-Zone-Loop: bdf6ecc743f4461568fbdc21293a6051ad72a2da4691
Received: by filter007.mxroute.com (Postfix) id 4jzV7Z6dHvzWZpN;
	Tue, 29 Dec 2026 23:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=bydra.dev;
	s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=5ercxjr/FyJ3trYfibO3phVpnbC53XAMyYYvht0C1KM=; b=F0kiBO
	6+S9bERXNYITGbWcBi8lKKLcx0nYi3kRh+ACSJo1MDOHR9/4yrnUnnHueCWsEcT8juskXvM6kCOGx
	iRGJ4G21fqfKr6Z4vgRYAl3GZ1a5S2vEcuIParPrJxnQ5PQQ2n6QdBl+/mqbZlv8XJHacga2OTDyT
	mjpZHPsaN8SlvMVIhIZVpDU+xvc4zAtbNi2F0cXQMTUNfgAcEzy/12Am6NGGhiA9zh2XMCr0qVofL
	BuaXwj71GdyIxoXsmPskQIIPJke93GEaHhOdJJEvoBdzhh43CAURRohw0KqHjbY32VoK77FNYCkkt
	JZw+WNrJIP4qwdSJmb5OMkgRGKUQ==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <oss@bydra.dev>)
	id 1xignp-0000000GRRR-1WJk;
	Wed, 30 Dec 2026 00:40:25 +0100
From: Dra <oss@bydra.dev>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: linux@roeck-us.net,
	linux-clk@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] clk: Unprepare critical clks that fail to enable
Date: Wed, 30 Dec 2026 10:40:04 +1100
Message-ID: <20261229234005.41505-2-oss@bydra.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261229234005.41505-1-oss@bydra.dev>
References: <20261229234005.41505-1-oss@bydra.dev>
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
X-Authenticated-Id: oss@bydra.dev

__clk_core_init() prepares and enables clks with CLK_IS_CRITICAL. If the
enable fails, it calls clk_core_unprepare() to undo the prepare. That has
never worked, because clk_core_unprepare() refuses to drop the last
prepare count of a critical clk. It warns and returns early:

  __clk_core_init: critical clk 'critical-test-clk' failed to enable
  Unpreparing critical critical-test-clk
  WARNING: drivers/clk/clk.c:1122 at clk_core_unprepare+0x104/0x124
  Call trace:
   clk_core_unprepare+0x104/0x124
   __clk_register+0x9a8/0xad0
   clk_hw_register+0x38/0x4c

The registration then fails and the clk_core is freed, so nothing can undo
the prepare later. What stays behind depends on the clk and its provider:

 - If the clk has an .unprepare() callback, it isn't called.
 - If the clk has a parent, the parent stays prepared. If the clk also has
   CLK_SET_RATE_GATE, the rate of the parent stays protected, and changing
   it with clk_set_rate() fails with -EBUSY.
 - If runtime PM is enabled for the provider when it registers the clk, its
   usage count stays elevated and it can't runtime suspend. The same goes
   for the provider of the parent.

If the provider is probed again and the clk fails again, more references
leak.

A clk that was never enabled and is about to be freed doesn't need the
protection. Clear CLK_IS_CRITICAL before unwinding, so that
clk_core_unprepare() does its job. Critical clks that did get registered
keep the flag.

The bug was found with OpenAI Codex while reviewing how a new driver uses
CLK_IS_CRITICAL. Claude Code wrote the fix and this changelog. The leaks
were reproduced with KUnit under QEMU, not observed on hardware.

Fixes: 12ead77432f2 ("clk: Don't try to enable critical clocks if prepare failed")
Cc: stable@vger.kernel.org
Signed-off-by: Dra <oss@bydra.dev>
---
 drivers/clk/clk.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4f6396725057..8cfadf3290b9 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -4162,6 +4162,13 @@ static int __clk_core_init(struct clk_core *core)
 		if (ret) {
 			pr_warn("%s: critical clk '%s' failed to enable\n",
 			       __func__, core->name);
+			/*
+			 * clk_core_unprepare() refuses to drop the last
+			 * prepare count of a critical clk. This clk was never
+			 * enabled and is about to be freed, so stop treating
+			 * it as critical.
+			 */
+			core->flags &= ~CLK_IS_CRITICAL;
 			clk_core_unprepare(core);
 			goto out;
 		}
