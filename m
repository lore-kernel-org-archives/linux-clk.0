Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343433;
	b=BN7GBUEZlmcZGaHuB5AS6neznVyFsG8NWAAzdElpz9Wcp+jvXIPEBNJFYpqwTce/M5qD
	 p+vA/VSr9H3iLbh+owFvxXkfTdUrvjeW25QKQuztkIkNAf04M9D4fSamcmqfZUIU2jqBe
	 ML2tGcQmWlDbO4Iep0QN2MT8x7kbVzc1OE1lAd9Tme0KPcpZBLsZ+p85mF2uRA/O/eX3U
	 L4W+C8dWJElW0bH0uYagSAHR2xZxgnen3PAxZ043DzJpZvoN32BAOPH5ZCg/F8KZsg87B
	 vXyqxrBpmR2evhSWRNCprT5WbX45KHF3u/aRso6d2h5qN0sCB3sOATASm2+m5+dfvTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343433;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id:
	 In-Reply-To:References;
	bh=k0ERjbySl1rpZJmxmzQMVKhaZj99ztIy06CbadqNmmk=;
	b=CP3yjiLEE4sGGKDRrNbjrrUbQzveBUKME5U2BOwkXoj0a38vaRAMuH5JSZhPZSizxUy5
	 QxWzsjUjQ5AWpvJVV0V8/lp+Grm8R3ogbGQu7wLtvQuTqOQoQTwr8Uggc0zarFsUqNHnI
	 UhWTsnEJXFAJ/Xnl56Z3HvqOOz++btYxdpPjYb8nKDu7MEop87/NFlPCC2o+93KYS8hGB
	 N8SsB6iJTPPamFRY10QG16P8D0ufKMlrcq/rrEMVJZHyGv+cwuTv4DIuP7ifc+0bT3r3z
	 garYlTtb85Ds+cMi5+MV5ptd229yrpTglDH+Q/5EU+5LnoL6kNjyXjtVFmE8GCb/pFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=S661rHdX;
	arc=none smtp.remote-ip=91.218.175.200
Received: from mta0.migadu.com (out-200.mta0.migadu.com [91.218.175.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EADCF606A32C
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 00:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EADCF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=S661rHdX
X-Envelope-To: linux-clk@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=plaSZPz4gmfUf5+sIpO5/g5EKaqwuJUcuCcgMHUkzKI=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343431; v=1; x=1796948231;
 b=S661rHdXe25e8z+g24ZkVZ9vbZGCWvtjpiM+wH9Swf+vimU8FS7cY6xHjt18t5z33qdVr+s8
 kGxyXfrJUGl/hcBEtycGgJWQ+RTKoUgmiOCT5RKWi+7ECDJEgTZyTXvj8b5rkpt6kXurGd2cV1a
 rDmBA/QVVgmzHKGR1cs8MSg14j7+0eUEd3wrQGqYqhCygafirbhIIwmKiYx4x7FNO3vLNVJppY2
 ilbIwSVzKIEctAMwA9JrfCvYIvcjX/v8vd5GT0eanypgd3Np1JFV5uEGn5L55nDIggCNY26dYwP
 hiJgxTsVjkGVAEmMjUlqoeKFzqXoyce9mm3jeSR1iLY2Q==
X-Envelope-To: linux-clk@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 12d2d10f5d005853;
	Fri, 04 Dec 2026 00:17:11 +0000
X-Mizu-Trace-ID: 12d2d10f5d005853
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 03/11] clk: mmp: audio: Assign .num before accessing .hws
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
Date: Thu, 03 Dec 2026 16:15:41 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-3-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>

hws[] is annotated with __counted_by(num), but register_clocks() fills
it before it sets num. The count is still zero with Clang 20 and 21,
where devm_kzalloc_flex() does not set it, and on v6.6 to v7.3, which
use devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS
reports the accesses and CONFIG_UBSAN_TRAP makes the first one trap
during probe.

Set num right after the allocation.

Found by an LLM-assisted check of __counted_by users.

Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/mmp/clk-audio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mmp/clk-audio.c b/drivers/clk/mmp/clk-audio.c
index 19233684fbf9b..6b74aaed64b41 100644
--- a/drivers/clk/mmp/clk-audio.c
+++ b/drivers/clk/mmp/clk-audio.c
@@ -340,7 +340,6 @@ static int register_clocks(struct mmp2_audio_clk *priv, struct device *dev)
 	priv->clk_data.hws[MMP2_CLK_AUDIO_SYSCLK] = &priv->sysclk_gate.hw;
 	priv->clk_data.hws[MMP2_CLK_AUDIO_SSPA0] = &priv->sspa0_gate.hw;
 	priv->clk_data.hws[MMP2_CLK_AUDIO_SSPA1] = &priv->sspa1_gate.hw;
-	priv->clk_data.num = CLK_AUDIO_NR_CLKS;
 
 	return of_clk_add_hw_provider(dev->of_node, of_clk_hw_onecell_get,
 				      &priv->clk_data);
@@ -356,6 +355,7 @@ static int mmp2_audio_clk_probe(struct platform_device *pdev)
 	if (!priv)
 		return -ENOMEM;
 
+	priv->clk_data.num = CLK_AUDIO_NR_CLKS;
 	spin_lock_init(&priv->lock);
 	platform_set_drvdata(pdev, priv);
 

-- 
2.56.0

