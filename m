Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798544681;
	b=R3tKTThY6aiXOwzTa6muB8FUI2OzRjJytxCXQR8FkRC8rTsjJM/I3q1DegCAV9Fn5oEE
	 a33uCOZiQPeMORH+7Eu+zAyOsDNFmu2MtQcEEVHpX514lJbLNJb0o8FrEuWdUKT2dIlBv
	 9O5GLLwFdltqgfjIN/GSYGxE/GIAjxsB3it/79b/f+y2c2pVkLHbcpenkjo4cT/xRO6St
	 8SCP/WnKd6YuOetf5sx1L6TFL52Rlrrtl7zYS5f3urjxwifovhGFWY6cgxs5WrTGmE2R2
	 0v/bq814ckn2S5prkspj8+RE45qa4A2tjL01BTM3Tsm3lP8ykPpezQyZrjotjHIiimw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544681;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qGSyihpoor77LWXeDvgE8Ac/8sx8lm//+QWwuF9tn40=;
	b=t+YVp4w+AYV41BUliRzvGWAP5BvCN5k1+1uleexTqa6NbmZ7kCd+aXOn+DP8KobEBrn7
	 EGxEFoQX+2hSC1iniYjHzbWRo4cvtSrXnOWgWiHrG7Kl6VkGudYG1YNcrJVR+CRjeg1hd
	 HRSpTnAB5CkVth2H7otjcs2qGPRePaHyDQLCM7CTwcTaOUYlIaoKIdcmxqTXOhbxQNlbh
	 /oEGoTqVWctNAAQScVZmCTtNGG9L2chljXDzpG3LDr8FuvYkBZMn/zxh9tXBwnJ6HNF9E
	 XP2WyyeAjEb9xpJfHTmfjzbyGj/nDCVhY2RHzOsdsg1bJxykdBUuHWPuyomHBgGxEUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U/fxwB8p";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF98606A699;
	Tue, 29 Dec 2026 11:44:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U/fxwB8p
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798544681;
	b=wDy6jgMTFZ+RGnwmxaigc6nIxrm1NUawgXlqs3w+OCKN5oDivYpTQrHNfI1F6TKE52Ug
	 eaQtm/0A8Ldg8Jkizhonp1YNQ7t4O7HDiAV/AgSXmBCSuJJ/5v3JCGg8mOxnLF0bICxX4
	 aAY6VJtxy+fNuUUBFdEgRA5keZxiEPS56hKy9bQ0Rq88qEFY3EMBqxj95kuPsTMnaVXmT
	 pvRR8637bUGbvY1uAzoxSgBIva7z0oUKupkYNyWm425+egpZ9yL5AmUWxgRWOuJCxOGUS
	 O0SNfBoGcRQqsYxoOAQwJJ6RdsFSQjs5Z99z2jcyAwP328a7UQyDdpABn6tBV82vF7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798544681;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qGSyihpoor77LWXeDvgE8Ac/8sx8lm//+QWwuF9tn40=;
	b=p+sI6E3TCEVEml37S5UIm66aADPMWNIJq8eC/4fB2Dlpieb4cobLGSmIBDTW3JiaIOk0
	 CAhj6V292XVL2CsLbzjeHZMA/lHfDILUApDwBcLvLLA5iALSp5Llvgaoc3gm/50MnT9cx
	 29o6jMwpMubWZ5tpwbgixXe/5e6XanZL3kDTSOgO2RU4MTqOesxvixdHsddSxQNdrfWH+
	 O98rQId0YnAfpuxfWR8YIhqHVjDtYCNwAGSHnotsinkesWK/RepS5tYoaKreXeQGDPV6F
	 eq5rb+wKoTxKsNaJ9EToXuJ7yZ6/BZtZth+go7BzbxyvK9m6POjLi/lgimmPKux3z3Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0F42F1F00AEC;
	Tue, 29 Dec 2026 11:44:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544681;
	bh=qGSyihpoor77LWXeDvgE8Ac/8sx8lm//+QWwuF9tn40=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=U/fxwB8p3iRCoUjXRLwFTtUu70TfYoLn5QugGqX8piulGd/f/Av0t9IOlgK+gp9SI
	 xQHMmBLBhbfOM8WMY4ZTDr2PFaKgAVS7b4GETEqbUoVq9CyqUGs3ecLPLUuZRXbbsD
	 lQ4EPmSddB8har8N5QtPvOFaWIpjKYUYGsLcixLaGlfxPUKj/M0tuFMY9VOTS3X69v
	 lIc+oDL2owW8adUWdlPaNFMlFe9VhahCvwpy/kvJSSANHBS8CTpA2EHSYRCqI3gx2K
	 kMwzDzmSMca1IVqehioLjoO7rVKUAq/tzSDAcqjrEGvmdkwPlJ0Mzy29sJdtOAMcRi
	 soNlpZTRc6qkw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2E29E58646;
	Tue, 29 Dec 2026 11:44:33 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 29 Dec 2026 19:44:33 +0800
Subject: [PATCH 09/12] clk: sophgo: sg2044: Handle divider_get_val() errors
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
Message-Id: <20261229-clk-divider-get-val-checks-v1-9-7a2384e5ab56@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798544668; l=1232;
 i=jian.hu@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=X34YJiC5g7/hLXTk7puK+KVCmfpzugFAGSuOkUMdcF0=;
 b=u7LdjFGKIfycQ4pkdVPmHOxoI+3lUOoUxrlVRwWa35JrqgQ5Tw2SRWzwSCWgruErsiyXi9uXj
 B/Dl02SKac7CIy2+tKAtjdv4vFQujQsiGvSAICAGLxMOP1Og0DsEPHi
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=s0vLpX6fGNATP1IjsnrN0QwjwQX4WKz+dLjyhwULRvU=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20261225 with
 auth_id=1994
X-Original-From: Jian Hu <jian.hu@amlogic.com>
Reply-To: jian.hu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Jian Hu <jian.hu@amlogic.com>

divider_get_val() returns -EINVAL when the requested rate cannot be
represented by the divider table or flags. sg2044_div_set_rate() stores
the result in a u32 and passes it to sg2044_div_set_reg_div() without
checking for an error, so an invalid rate programs a corrupted divider
value instead of failing.

Store the result in an int and return the error before updating the
divider.

Fixes: 41b08610dd26 ("clk: sophgo: Add clock controller support for SG2044 SoC")
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/sophgo/clk-sg2044.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/sophgo/clk-sg2044.c b/drivers/clk/sophgo/clk-sg2044.c
index f67f99c926b6..f031e6e9cd57 100644
--- a/drivers/clk/sophgo/clk-sg2044.c
+++ b/drivers/clk/sophgo/clk-sg2044.c
@@ -178,10 +178,12 @@ static int sg2044_div_set_rate(struct clk_hw *hw,
 			       unsigned long rate, unsigned long parent_rate)
 {
 	struct sg2044_div *div = hw_to_sg2044_div(hw);
-	u32 value;
+	int value;
 
 	value = divider_get_val(rate, parent_rate, NULL,
 				div->div.width, div->div.flags);
+	if (value < 0)
+		return value;
 
 	guard(spinlock_irqsave)(div->common.lock);
 

-- 
2.53.0


