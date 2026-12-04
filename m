Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343419;
	b=ZnhlxdlDHk61AyDDIpEKmZhZz1ZRw5d9iq6rYImCx/NUgAJ3SS/bXlvGb7cSKkciWKlt
	 95IL/PYyZp9t4psOra9CE0N9XWrB2v+BuMBCnMErc0J32NXfLr/QePPjLg9Rkd0DgPMic
	 TO84Z0ZuaI0LwG0BnWdoMOKMzQQhFp5WkXny+S9TAnW59dVZEIat4eIkNPv7sdiXaJXqb
	 2fmqV4YwE+eItB0WMj6HkEmnSQ10lE5KPIjG0j4nOp42Hqk5FY93tEH0k3tkaDTd2r5J2
	 uiSXRrCQgI55gstrXjuQwzhC9SfcbGbqUYLI5E1//NSlQLj5XPuK4pBc7W0hTG+sIAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343419;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id:
	 In-Reply-To:References;
	bh=dMYXBwkdvlkbho+CCKxYMUD7CZmtgSmzrUaiOMZpkiE=;
	b=nmjfsbrGIfWhMOmdYpwLVS6Sqdcap7vIM1xOpo4tL9LldYD3GRVyy9psjrxJAd9Qr4tk
	 QBeYHVoYE6HObdNpgNpFupDRqOXx1ql+BjT414SnuQfwV5eLdn3dvC0XZBMCSmtRaVm+D
	 av4Hetw/ptQiZmjciUqKH7fVN6o4GmiipcqUogoLszbLWInwWWHZO6St00v/cOqVVTv5x
	 PAIdQmooA1PwtkIBWouA0TOcECnUkUeFd2Cr6ApH+isVtZIpKKTKNeyZFhVC/RRNx2MHE
	 q9BGMIurkAqsNnWfLcWwyBDaic5RYBdQ7AtS1c9cY6mK4h0GfGIKQiA9fI4j3ONm6EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=l8rNNkGO;
	arc=none smtp.remote-ip=95.215.58.219
Received: from mta1.migadu.com (out-219.mta1.migadu.com [95.215.58.219])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2631606A322
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 00:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2631606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=l8rNNkGO
X-Envelope-To: linux-clk@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=n8fAEwU/+V0+M4oOQiC6AP5vWDMrNoYiY/0fH+eOEuY=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343417; v=1; x=1796948217;
 b=l8rNNkGOUIO49ugljsdN3r91P3aMD9awd8bvy3Vy2Au0U9bfdkF8xLzS82qt99bvnSI/LnmE
 MN6ud+7RFs9hTLkWbHmnszfR4Pshra0KExeXQTtF/fB+NAJjRAuWa4dpr4i+rDwTsevT9OjnUlO
 +yaUsfNIZBT0GrEdzmZU2E6WDdU5fhR6lyyAzzzeVlqeTka3PnYCgHT1nTj9KXp0B0Uq0F7DBgc
 HJWprOBMkO/ISz/KnoHqBF+NCeJ87atMSX+Zm8MkwXp7uROvTMMAWQLmRsgBLUfuLF7Sq6bM39B
 RbrkV7ZLZDwdvDi6OSZ6Kp7ytG8PLjzDM6x1C7z98D4hg==
X-Envelope-To: linux-clk@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1b67959b15b3f755;
	Fri, 04 Dec 2026 00:16:56 +0000
X-Mizu-Trace-ID: 1b67959b15b3f755
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 01/11] clk: anlogic: Assign .num before accessing .hws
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
 Changhuang Liang <changhuang.liang@starfivetech.com>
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
Date: Thu, 03 Dec 2026 16:15:39 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-1-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>

hws[] is annotated with __counted_by(num), but dr1_cru_clk_register()
fills it before it sets num. With Clang 20 and 21, devm_kzalloc_flex()
leaves num at zero. CONFIG_UBSAN_BOUNDS then reports the accesses and
CONFIG_UBSAN_TRAP makes the first one trap during probe.

Set num right after the allocation.

Found by an LLM-assisted check of __counted_by users.

Fixes: c4e2f5e69ba4 ("clk: anlogic: add cru support for Anlogic DR1V90 SoC")
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/anlogic/cru_dr1.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/anlogic/cru_dr1.c b/drivers/clk/anlogic/cru_dr1.c
index 478a52d5fa36c..b4ab385455e8b 100644
--- a/drivers/clk/anlogic/cru_dr1.c
+++ b/drivers/clk/anlogic/cru_dr1.c
@@ -187,6 +187,8 @@ int dr1_cru_clk_register(struct device *dev, void __iomem *base,
 	if (!priv)
 		return -ENOMEM;
 
+	priv->num = nr_clks;
+
 	for (i = 0; i < nr_clks; i++) {
 		const struct cru_clk *clk = &clks[i];
 
@@ -200,8 +202,6 @@ int dr1_cru_clk_register(struct device *dev, void __iomem *base,
 		priv->hws[i] = clk->hw;
 	}
 
-	priv->num = nr_clks;
-
 	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, priv);
 	if (ret)
 		dev_err(dev, "failed to add clock hardware provider\n");

-- 
2.56.0

