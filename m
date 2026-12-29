Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798544673;
	b=yvFSEdglSWwdiHc1yfieYoP7FNbMFfSBGX61ViogW2pdyvfKhu0lfj1d7sKdQEcmNjts
	 dx9khkueuyqFJ8YT5XnWTqJ6aU37gRG+IsA2+pIgaHGy9pGLVrKQ+j+m+fP55EABzG80z
	 5unBkHl7+k4FExsbYvPTDJV6yG/Vzd4WXpJWW/2WoPdMcBZDn9pry9w3CQFuFcnfwZcGQ
	 XihKrncbVTcETWMUkkh+L3BEsnORYOLF0Pibn9RKJdZHKk/wVdw9wbcnLryRRwj5lE7Ce
	 1GOqJ15YEJkPzO9k7d0hjMRzWF0YlUbRFp3JRpJGEsENwittwTdqSUX2ORxmmvVCvVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544673;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k70L9Dj9AB3c6xG1l4JV5bLh+npelPoak2dJHx250zQ=;
	b=1wwdrhys5uMaAWi+8/JcKMl2lOfhe/kvC70TRXPctkUCH0bsMvqu59YtLaN3NzqIeO0F
	 qFX6KJVsW5ULaNswch0PJWrs4QpWzQ8GVaE4zhWuGM/y0mIhVoO0EesKlOaY8AezNjsOi
	 jQJA9n5O1GwarXLT9PccCICH1DSYl3g+BAumVQBZkZOo+qjJh0oKvwWqYHRaLrAGAzEZE
	 HCih4rZQiUKQk7a8ECxsUcjbHFgE0/kNbT/F3BTwB1s/ohKFrvmflx3UqZ3UotKwf+ZxE
	 Z+NGZDAjQD+hu4NzhF5qq72ezIbCmD1vUmdwfJPVxVHe+eUbtDCuDUDVQ8JlRAJ+dKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHdf5h4h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E11606A6A0;
	Tue, 29 Dec 2026 11:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHdf5h4h
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798544673;
	b=MC7/xoZIYFr1gud27iXyVdgDVKv5epPImizR/5k70wV3ZgNt7ZTGqB573RFprFc2x2Ua
	 y1iKDEwT3jxOwruUknu3Zq5mRYI+bkG0och7eDHkXVcxdMBDVBM99a3QryV0dy5FXZS4M
	 cxY8BFlVg9awEfVcrcLESfWB3HtqF3ubJJKLjK6Vux/x372dhbP626q36KBeRLKVfzKit
	 Mq7WAbjk/1zl/xfth2V/sR7360JfknLTXU+P+ZK7HWvpq2GRDj8IxGieC9iF7FgQwqb1o
	 ZGWWF6Ie5e8cf1IPRqNTNoDZ+wYg9qAMx1LgngB1ZgI59OHsKb2ncDNsJfOHTrwmbsQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798544673;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k70L9Dj9AB3c6xG1l4JV5bLh+npelPoak2dJHx250zQ=;
	b=qmtYOB0bUh5VikryXXUrYCG5roho1MPW/FpNnIW2NQjW8fVGsUfOQ05Enz3TYp+7M5j5
	 hDewjC9TQClu0IN5bqX01zBkR/yVqOvGruJXm7CNyJCuPfgB1xQnTxCfsPJJMpWM3dWdl
	 kPx217Kq5BRFU+gZiNmEF3Nk2Kv5qkKJp3FsNWDOT2fIm9MRsKRD8sq/XUGPisZX40YAe
	 pGJGJk6Kc7Okp5hmB0PnXqWIbkVgdGmmH3XJsr2A7uwWfw0ME6gMrz6ZQOIJ31sAFHGDX
	 JuENVbzJ4N2OwVcld+VyC/d2/fphvin8eINSe6Rfk5hnuusrDwtZs+TGB6SrDyB3nIA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9A4711F000E7;
	Tue, 29 Dec 2026 11:44:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544673;
	bh=k70L9Dj9AB3c6xG1l4JV5bLh+npelPoak2dJHx250zQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LHdf5h4hrlaAZuVqKGx/GZo9UF+dQSwwB7cN8RBXcIvkssxylSsq0WOb9E5VxVMk1
	 ZLa69QOIe0d1rgxCYVWEId01r9mcQ56BiMg5MaaIGQPaXz+QH0tWbq6HtpFRmyd2Ns
	 bxeRpL6hCnWZ62mLL4IZ+rjIUtUtPegp8ZR07Q3PvNChdBUNhPhkkDkg0E+U37epW5
	 C7lZJys9kSOEfidRLzikAEe+1oj1C2KvtCyNrcGkoWfL90QFRSi03kWXpGJwiKw+tL
	 CvgFPMdQqjNaEOe1GXDGg+jgp1nnlMeml+h4b/CmfpAZu8Dce9ND0EhpD2nYmKzSKJ
	 /cCpzdd/d1xFA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8508C5862F;
	Tue, 29 Dec 2026 11:44:31 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 29 Dec 2026 19:44:27 +0800
Subject: [PATCH 03/12] clk: hisilicon: clkdivider-hi6220: Handle
 divider_get_val() errors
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
Message-Id: <20261229-clk-divider-get-val-checks-v1-3-7a2384e5ab56@amlogic.com>
References: <20261229-clk-divider-get-val-checks-v1-0-7a2384e5ab56@amlogic.com>
In-Reply-To: <20261229-clk-divider-get-val-checks-v1-0-7a2384e5ab56@amlogic.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 =?utf-8?q?Andreas_F=C3=A4rber?= <afaerber@suse.de>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Biju Das <biju.das.jz@bp.renesas.com>, 
 Zhangfei Gao <zhangfei.gao@linaro.org>, 
 Haojian Zhuang <haojian.zhuang@linaro.org>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Bintian Wang <bintian.wang@huawei.com>, 
 Michael Turquette <mturquette@linaro.org>, 
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
 Vladimir Zapolskiy <vz@mleia.com>, 
 Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>, 
 Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
 Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Archit Taneja <architt@codeaurora.org>
Cc: linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-actions@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Inochi Amaoto <inochiama@outlook.com>, 
 sophgo@lists.linux.dev, Chen Wang <unicorn_wang@outlook.com>, 
 Stephen Boyd <sboyd@codeaurora.org>, linux-sunxi@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, Jian Hu <jian.hu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798544668; l=1360;
 i=jian.hu@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=lZ44G2xqZmHW4OSv/ylrz7HiP9R8/UxQpwMLeTkHnpM=;
 b=0JZCMtC9YopckvkaKYf5JQFcxAJrBo9uamkcFldA7OCy5h0hEEY1Dbmxhk2p8BRQSI1DqwPPo
 IZtinXLO0EvCtR8i2yh47PO3ov1twkci3lSc4pfHCDmdC7s4lBWlcef
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=s0vLpX6fGNATP1IjsnrN0QwjwQX4WKz+dLjyhwULRvU=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20261225 with
 auth_id=1994
X-Original-From: Jian Hu <jian.hu@amlogic.com>
Reply-To: jian.hu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Jian Hu <jian.hu@amlogic.com>

divider_get_val() returns -EINVAL when the requested rate cannot be
represented by the divider table or flags. hi6220_clkdiv_set_rate()
passes the result directly to the register update without checking for
an error, so an invalid rate corrupts the divider field instead of
failing.

Return the error before touching the register.

Fixes: 72ea48610d43 ("clk: hi6220: Clock driver support for Hisilicon hi6220 SoC")
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/hisilicon/clkdivider-hi6220.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/hisilicon/clkdivider-hi6220.c b/drivers/clk/hisilicon/clkdivider-hi6220.c
index cc53d0a33e3c..858348ce2a18 100644
--- a/drivers/clk/hisilicon/clkdivider-hi6220.c
+++ b/drivers/clk/hisilicon/clkdivider-hi6220.c
@@ -74,13 +74,15 @@ static int hi6220_clkdiv_set_rate(struct clk_hw *hw, unsigned long rate,
 
 	value = divider_get_val(rate, parent_rate, dclk->table,
 				dclk->width, CLK_DIVIDER_ROUND_CLOSEST);
+	if (value < 0)
+		return value;
 
 	if (dclk->lock)
 		spin_lock_irqsave(dclk->lock, flags);
 
 	data = readl_relaxed(dclk->reg);
 	data &= ~(div_mask(dclk->width) << dclk->shift);
-	data |= value << dclk->shift;
+	data |= (u32)value << dclk->shift;
 	data |= dclk->mask;
 
 	writel_relaxed(data, dclk->reg);

-- 
2.53.0


