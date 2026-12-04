Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343481;
	b=LL3d8qq/U3piM3cFYeA1KDqhrKOQ/wijkfubfrIFACulL2xBVFLlujuIdA0Qti1RomRA
	 4l/AULKTsjAPDb0yUoSg3p49nAwq1a1SttkUO8Sz//LPfjM2weKs80+jxxys4z1dvJHPW
	 MPmM5uCQkyuxTfeyKisdw/77Y7v54hkonnRCyqYitWH5HxDH3WU6ffn4ck2nACAYj2JIR
	 IHdKqQVYnJpdW4n7VcRoTvWlR5qUwfsf/sZmsBJ6tMs4PTNmeALzNZtVm2zdNNl+giojh
	 3ZHaBjr6PpLl+q6KCCErKIeU2rAw0dl9hyJMWAr0C/NwW/V8QxBvD5/8RpqsMKK4fDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343481;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id:
	 In-Reply-To:References;
	bh=O2K/A8mvQTc62hkuCTON0P5FcW0uRfySVvnM6wyXdqM=;
	b=WJvw9axC/ehRFHh024T+NXtr2iZF74mLeSzdGhwaYiiC4ijkkkQMp9hKdud+nGLs/1c7
	 Kb2dAQKh8IWATunVe6wePuI9vVapt7w9CEFiiVMFXuy0qBVsXxIKyjRiF9Yqh2Of+jdYW
	 CaNb6YuMDv+nFbZKJq8W+mcC0Bmqo4YFdtObKc0p5eBvcdJbOVzQJXBg3PDTXHAKAy5ef
	 CsGC5IAP18Xn2lWGV2VdHlcPxeqTE9buPvXpTTahpRbEfBhFeB+Qekck8yrBV9J26bFIx
	 BCSJMTnxz6xOwJYPGnN22N8r8DxWfA0DbzNlLc+0IzPqJGxPa607+9/5wdzM2JEIMTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=IR+OcPVz;
	arc=none smtp.remote-ip=91.218.175.15
Received: from mta0.migadu.com (out-15.mta0.migadu.com [91.218.175.15])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE90606A32C
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 00:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AE90606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=IR+OcPVz
X-Envelope-To: linux-clk@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yWPjGqK6by/9xduL1Bx+Br/dtCg1VI+8REo/r3pYBOE=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343479; v=1; x=1796948279;
 b=IR+OcPVz+YN10ht5hS7cHutFULu+BW8E4IxPZfvQamJZjF7YuA/AVuaZ3+oB35faXwjQFnaQ
 D1LN3IppRBKmUD6C/wtXnbr/5KRgX3H20G1u49NchSLnQpvwpvdtEVhrpruhKq/embJLzOPhRVa
 t7UkgD9oJXtuq2tnVSiJKDxfGxDglbEA/hBF68sIPA/hcFFbCiI+NUs2TQ2YjjJRfIb4mIXj5zh
 z7/YJnk1VfoSm8lE6PVGaFwDBHUjC8juLXr5CpDxEf9o7i1nv46qGSrmb2CnC3AYCa1XQfigjL/
 uxaul0htDXWjhvcJOu2BrMnreDlfu1PQQbRGuyfKPNjXg==
X-Envelope-To: linux-clk@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c609a6034af4ef88;
	Fri, 04 Dec 2026 00:17:59 +0000
X-Mizu-Trace-ID: c609a6034af4ef88
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 10/11] clk: bm1880: Assign .num before accessing .hws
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
Date: Thu, 03 Dec 2026 16:15:48 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-10-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>

hws[] is annotated with __counted_by(num), but bm1880_clk_probe() fills
it before it sets num. The count is still zero with Clang 20 and 21,
where devm_kzalloc_flex() does not set it, and on v6.6 to v7.3, which
use devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS
reports the accesses and CONFIG_UBSAN_TRAP makes the first one trap
during probe.

Set num before the loop that fills hws[].

Found by an LLM-assisted check of __counted_by users.

Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/clk-bm1880.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/clk/clk-bm1880.c b/drivers/clk/clk-bm1880.c
index dc13d90bdd919..e2511991eeea2 100644
--- a/drivers/clk/clk-bm1880.c
+++ b/drivers/clk/clk-bm1880.c
@@ -893,12 +893,11 @@ static int bm1880_clk_probe(struct platform_device *pdev)
 
 	clk_data->pll_base = pll_base;
 	clk_data->sys_base = sys_base;
+	clk_data->hw_data.num = num_clks;
 
 	for (i = 0; i < num_clks; i++)
 		clk_data->hw_data.hws[i] = ERR_PTR(-ENOENT);
 
-	clk_data->hw_data.num = num_clks;
-
 	bm1880_clk_register_plls(bm1880_pll_clks,
 				 ARRAY_SIZE(bm1880_pll_clks),
 				 clk_data);

-- 
2.56.0

