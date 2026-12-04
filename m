Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343444;
	b=C5WsdRYirr2GAGDh3fc8pDwz+5kif9yHP16YLWX1Sj48/7RBqfFY5O7RlrQ6WlZd3VGL
	 0U5gam7tLtUVwUr5r38A38/rfZMbAaYgnsn1I3955lorAV15FtpBbWznDBsrX8WXiBCWQ
	 ZrUteW43F9wMymfMk8Ai+WrBKlbWq0C2yvwbIiV5A+dcqmmALktsR5/rJh0N64cJJdVBE
	 44ds+ONG+iIDISIcvq7kdZ9DpP1NF+UU0fLNAfpA4mwA/19Js8ys6l4p/oy4ohRvH1P6J
	 bUkyIoNCv7OKc2GTrhdY7PDw7xKFV3ezEfHJkggfBRtH5kwsdW2+e/OafE8+2HqnVUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343444;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id:
	 In-Reply-To:References;
	bh=yrk2fAAu5bl2Q2FRYXDXfNpKzmtjAQL0BUnHwUF9Bek=;
	b=GpVH23dH4YtOx+rsFxu52Dzr5T27jaR41mVFAejlvbhxw2/4OgXFm+ZAUr+n2NW0+Qoq
	 C29LoU3n2p+kDMgvEvmmc4wyDX61UPyk7qt2Y48ZJZqCfQdSTd7pIRs4rJ7M6YganI4y6
	 5iI77FfWHltYb7Hnk+eygMz1Fie7DQ91/s6iixtoN3OUCCe9baefsastMuPf5Z5MDGd4h
	 mllUHMLFATDBR17MQMFvYEWiS0SDotepuJKcCiZgv/GkBFpqQ3QLCWSvkdFqaGWDUkQz9
	 xMfkEsPLOM7Xyn6EF//aTFrHzPkqx3QKVZCxjdu5z80spIiQjTid8MfEpZF592/u8TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=hgjnjv33;
	arc=none smtp.remote-ip=91.218.175.216
Received: from mta0.migadu.com (out-216.mta0.migadu.com [91.218.175.216])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F8F606A32C
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 00:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7F8F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=hgjnjv33
X-Envelope-To: linux-clk@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vAH3y8zfNw2qit5p/ficje5O3vU4kELNr1k4m7VLlN0=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343442; v=1; x=1796948242;
 b=hgjnjv33GTRCeIMz9bupyJB39obpv6Fyi4pbf2t77LdGp9X0rnNohi2ylDMGEnoeR/fCBy/k
 Zoafj4HDP2RSmjq7NRbcbq/gNjk/WeMA6mR+JQTjLsHzgwKVYzjIaCs3JRvhxiEomgvCDtNh/pc
 hFnZPBp4pewk/wjud3D9DA6kzrsktSjpuaSiDhn41lnuhGAOxXHDmsCi7P5bZb2S6OSQvp+7XiB
 dnjdMOvyMXlcnrf9ELs/OaF4foXWoyDQoFk7QjbS06TlnCJbmS9HR6wIWuBa1tgitN8H2BLnxJe
 KMu2W1QwNX63zT1IsuHunUyujF+dCu49F44H3cJwa3VBA==
X-Envelope-To: linux-clk@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7af5b2ab0d37a0d6;
	Fri, 04 Dec 2026 00:17:21 +0000
X-Mizu-Trace-ID: 7af5b2ab0d37a0d6
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 05/11] clk: visconti: Assign .num before accessing .hws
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
Date: Thu, 03 Dec 2026 16:15:43 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-5-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>

hws[] is annotated with __counted_by(num), but visconti_init_clk() fills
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
 drivers/clk/visconti/clkc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/visconti/clkc.c b/drivers/clk/visconti/clkc.c
index a75163b69751e..f8bb93d7027bc 100644
--- a/drivers/clk/visconti/clkc.c
+++ b/drivers/clk/visconti/clkc.c
@@ -195,9 +195,9 @@ struct visconti_clk_provider *visconti_init_clk(struct device *dev,
 	if (!ctx)
 		return ERR_PTR(-ENOMEM);
 
+	ctx->clk_data.num = nr_clks;
 	for (i = 0; i < nr_clks; ++i)
 		ctx->clk_data.hws[i] = ERR_PTR(-ENOENT);
-	ctx->clk_data.num = nr_clks;
 
 	ctx->dev = dev;
 	ctx->regmap = regmap;

-- 
2.56.0

