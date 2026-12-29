Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798544685;
	b=tER6timjIHbwndAzp760ZpFPZijLhHtPjY80/lRqlqg4o1hI8TReWPj8t0uPOBbL2uxZ
	 popQMuFlcj8y4snxAoNGMkyCU1IT/62q1YbaJhSk9H2ParCflDK2f00X9N2WazS7xzSWv
	 bZzludaT0omFtqNGMqvQ7XT38D4BETxuOnqpoa1VpLy2zMt7JPO6m096xMYGvE9uzE7jk
	 f3MIgnasuLhxktRIqVfmMrCRKHkVfrsRpdM8aFm+C/25vNFy5/qAO3LklREqpYR+GNxMV
	 vnm/9G2HgutIJRpEbvaY6AVKWQyKzTcAomgNTCwSMjGu1T04gPU9aoUYDaxpuc7o4HQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544685;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cLzJzBeBEjTvTqoEJubBZnmrocnm8pHsFLI6twY98aY=;
	b=A9O1eYcNIIuyaoaafTNJ1gmGksu81eASZKE47YoRPBSKVMDL3bR3CNJ1W1+fj/K5qfBO
	 cynbcytLm8484tW5/CJuL8RFKWTrerhc3CcWNm1aGKv5CbHiU0wBzu3vRqHBfZguZwhdK
	 d7H3WvyUirmYFHhLDCwfpG6bIygQ2ybT3MpIgFS9or4vXHQ7rsmqJoCtqVkHcWdOyc8UI
	 3f/YxZRfNKQ5GB/SfNRaONXObQppiJxvensBbfI8ey7WhV/cbbt4QcfpE3WHdZB3QldHS
	 Iskjz+jofM6DujR+X5kOmDVnB5PBVvxUmkPYPHZy2qw5PcY6gOD2tbMK2iq83L0WoXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dpru34M0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20EB4606A6A9;
	Tue, 29 Dec 2026 11:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dpru34M0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798544684;
	b=m9AZKGhrbln7Ep2KsA97VXE0WKUIzJCUhfBCG2PapI55yA8TztkcqhISagqXf5KXBwru
	 +PvHgy/cwbyv+XnmEomNZoSKoSra8++TtmhAczVbvWECImxYXfWby0Mp24llx1Y1AJ0+D
	 AoS3QlY2dtqePhLaSK/G+ZhZLtXgUMz2ZwoV/6H1bYwcfBrsPWY/FoWVsfa1rpPImogfe
	 zmaN8/FH3TGSqT6O+GqgHA+Vm7H+mc3zP5R8YsSwWfFA/nMIRzQZ7Ggt8g9G/OFJiej7o
	 Gt4Y33USZaczNBsxGBTwHwGFC51dErRDLJok/cxx5iRf1q28VvgBUmdAFVlbEJzqCDg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798544684;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cLzJzBeBEjTvTqoEJubBZnmrocnm8pHsFLI6twY98aY=;
	b=eXD7VG0akwAgAxpiDrcDGOQQtKV+ePjh3FGTkDRMnUtx9vfrDIy6UoNctf9446O7I8lI
	 KEZGlH1BJadN4MyzjzIg9BsGF4OjC2qLQYaRjtwScg/ooKP5w9Ip17W3NNkiCW+N80GOk
	 IddEzsfIetYLEADlyAp1FaMXxw2PrsPVy0YfoS6SsD4bgZ8d6GFhEEAUxTYsEDE4hWYbK
	 5P0fTXMzA+yqnaQ1IcIlITnW+N3hjCQgmkM8QiAnY8GB45e/KqXI4WbZZ55N3WAchzq+S
	 EkYh2tsIsFNBOfk1BHEQ5SJmciBg8+is9hkrqrGjDJCt7NjOdTZdOZnYuiLhWbj/rxw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 895111F00AF6;
	Tue, 29 Dec 2026 11:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544684;
	bh=cLzJzBeBEjTvTqoEJubBZnmrocnm8pHsFLI6twY98aY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Dpru34M0L8gSvqckgT/64uBovDcFt/LthRg62K5CvBIS3W7oiolyvd7dd8ykx9Xaf
	 +YlYw6LjHx4iKhRyjQwnsGCHYKyop7+gTXEFs1JtJ9/Cjo0P5omzOihXVhziT9gVAQ
	 /ysV4mXlPvh2Axkxu4xQMakkXxX5Y4kW6FZYee0jdM4noTmyvb3aok89xY0XuSM4a0
	 2QrELedUlfWPzoLHUXiHZ5CpG+06TnkdYGSfiEvwAZa9WpauL1aTwoibyefstLpJ7S
	 MNuSv3DHKVb6a4IM9zw7QCCWVrsAZ+niM/YvwrDRf4BWCD100w6LDeoVFYGmIC3n1j
	 3aNgbA8vg+gHw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 70BA55864A;
	Tue, 29 Dec 2026 11:44:33 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 29 Dec 2026 19:44:34 +0800
Subject: [PATCH 10/12] clk: sprd: Handle divider_get_val() errors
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
Message-Id: <20261229-clk-divider-get-val-checks-v1-10-7a2384e5ab56@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798544668; l=1404;
 i=jian.hu@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=cM4L2jaLdJ0ed+jYj550A72wgX60j82caZCuj6dvMb0=;
 b=75lIq7/OzciRny+NXz3JwKqafXNgcDYzl0tvMFfF8lM7FPcdAzMw+ieKAdJCtqzLai9ww76rM
 jKJBdCMjV1+BXD1jPfIWFQDyeglIQg04TCUvl/1CMu7ASBm+WvjJ0Xs
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=s0vLpX6fGNATP1IjsnrN0QwjwQX4WKz+dLjyhwULRvU=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20261225 with
 auth_id=1994
X-Original-From: Jian Hu <jian.hu@amlogic.com>
Reply-To: jian.hu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Jian Hu <jian.hu@amlogic.com>

divider_get_val() returns -EINVAL when the requested rate cannot be
represented by the divider table or flags. sprd_div_helper_set_rate()
stores the result in an unsigned long and writes it shifted into the
divider register without checking for an error, so an invalid rate
corrupts the register instead of failing.

Store the result in an int and return the error before updating the
register.

Fixes: e3f05d3b18e6 ("clk: sprd: add divider clock support")
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/sprd/div.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/sprd/div.c b/drivers/clk/sprd/div.c
index cd57163a7204..a00a3dfce76d 100644
--- a/drivers/clk/sprd/div.c
+++ b/drivers/clk/sprd/div.c
@@ -46,17 +46,19 @@ int sprd_div_helper_set_rate(const struct sprd_clk_common *common,
 			     unsigned long rate,
 			     unsigned long parent_rate)
 {
-	unsigned long val;
+	int val;
 	unsigned int reg;
 
 	val = divider_get_val(rate, parent_rate, NULL,
 			      div->width, 0);
+	if (val < 0)
+		return val;
 
 	regmap_read(common->regmap, common->reg + div->offset, &reg);
 	reg &= ~GENMASK(div->width + div->shift - 1, div->shift);
 
 	regmap_write(common->regmap, common->reg + div->offset,
-			  reg | (val << div->shift));
+			  reg | ((unsigned int)val << div->shift));
 
 	return 0;
 

-- 
2.53.0


