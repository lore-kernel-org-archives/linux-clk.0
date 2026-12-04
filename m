Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343488;
	b=xN6AWtoLU1VycHaoDAxquQVmdh6BKDzHb4QnJ6SEBMfHGpskdIF4T/NrX/WJf9J9/KrI
	 wLb2rpyoz+E0vP2n76cOMuZcXomBl4nDclsEueKpAHle0OWc+KEr96rYrsbe+n/qqjmSO
	 i8RQid5AqANeuWLr07ACn5lxOAaVY4qHy/4EKMa0L4/5wW0iVI63/nSKuNPUBlWuz5JUk
	 egGa9KFtz9L9gaGWaiHQ/1xdZ8gmmI4MbzzKNSPlzOoaQg2zg3DZxYCD1YRv1MhIPIRc0
	 HHl/AQznzxgSlsfOwYsTX/QOl0NlACBiknzy0s3JuI6mdJPNxXLVtDSEnwWq1kNK+bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343488;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id:
	 In-Reply-To:References;
	bh=IN5oX0cDWCH3S7V5E3zkoJXEGmhbTbd+IaJ1IZew/AY=;
	b=GkUSl3zmhHTCqdz34KPZiAk4pvJWXy+RicCUSa+I6DuH97CMiyL5vQUKoJZZ7wSyba0S
	 dt+FC6C0lFGbukwPyMBa3CEd5SCbvMnhNGfaonLCPV1UmV8GXhbfOMKA225m83meMVBn8
	 xHrChJ95IzNLFLA0j+Rp2FXtIBk+BOYJEEvPPps6mAiGdFO8Z2Iy9CVxvJPIs4JnP0FEt
	 wrcQItSZhHABAQCi5jK4AWu/+g+O4LoudKQ1cwifpTXwX5tlThXnEsLROuy9+r/1ODdlm
	 sbBe5zOHjQQk4P15q3lVDPeMShg3BgQuW7zbwdKzIbbTSNRlLFjQBEggoZJ0qI+Z3Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=lVXjk2qt;
	arc=none smtp.remote-ip=95.215.58.58
Received: from mta1.migadu.com (out-58.mta1.migadu.com [95.215.58.58])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA05606A32F
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 00:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBA05606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=lVXjk2qt
X-Envelope-To: linux-clk@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4nnbaKxQaTLgvYoCPNe6XbdCFGSlfEhNBKtagRMP1ls=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343485; v=1; x=1796948285;
 b=lVXjk2qtw4oIW/0hmhzMXcL1EDW7hUIuf3IrQ7xlj/uEjns24LTszFqquHsXEQWhWDSrzuXB
 iDFsssnyVsBtFF5UkgAohWfESMSc0x5cTADj6Rw6J17JepdKNqZ/YrB58KOwBCkNB9GP2H9dzq9
 aGep8UyEPX0vazY0feHUnS165hzpdDdEKA3HGrqzUysHQKVz7sAq/pEloaXjMnal9yHlLpoeCul
 vY/sEEfJ/JeX4qKO7cxxvACo8zKrSBGDZ88aFrghrVWH++NPn778ua7HSQ0JcOIQ2oiU2FltxZu
 hZG2wLWRRvRF0Wcz4u3DHQFqwAvMJCJtwS+BEGguBh//w==
X-Envelope-To: linux-clk@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b78d2cd71d4e1bf4;
	Fri, 04 Dec 2026 00:18:05 +0000
X-Mizu-Trace-ID: b78d2cd71d4e1bf4
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 11/11] clk: zynqmp: Assign .num before accessing .hws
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
Date: Thu, 03 Dec 2026 16:15:49 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-11-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>

hws[] is annotated with __counted_by(num), but zynqmp_register_clocks()
fills it before zynqmp_clk_setup() sets num. The count is still zero
with Clang 20 and 21, where kzalloc_flex() does not set it, and on v6.6
to v6.19, which use kzalloc(). With __counted_by enabled,
CONFIG_UBSAN_BOUNDS reports the accesses and CONFIG_UBSAN_TRAP makes the
first one trap during probe.

Set num right after the allocation.

Found by an LLM-assisted check of __counted_by users.

Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/zynqmp/clkc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/zynqmp/clkc.c b/drivers/clk/zynqmp/clkc.c
index d62f1901d0ab5..88d1281c284b8 100644
--- a/drivers/clk/zynqmp/clkc.c
+++ b/drivers/clk/zynqmp/clkc.c
@@ -762,6 +762,7 @@ static int zynqmp_clk_setup(struct device_node *np)
 	zynqmp_data = kzalloc_flex(*zynqmp_data, hws, clock_max_idx);
 	if (!zynqmp_data)
 		return -ENOMEM;
+	zynqmp_data->num = clock_max_idx;
 
 	clock = kzalloc_objs(*clock, clock_max_idx);
 	if (!clock) {
@@ -772,7 +773,6 @@ static int zynqmp_clk_setup(struct device_node *np)
 	zynqmp_get_clock_info();
 	zynqmp_register_clocks(np);
 
-	zynqmp_data->num = clock_max_idx;
 	return of_clk_add_hw_provider(np, of_clk_hw_onecell_get, zynqmp_data);
 }
 

-- 
2.56.0

