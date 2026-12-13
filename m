Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201472;
	b=UbxWjt/sFQ4JDjw8p+WDCebhI/QoYMY0/Q6/kj2zOJWpN3ddV7gFhp2ZlN7mFQuaBGX4
	 kX3WjjUiNqqLJWrDIS7CZdxwq4vAhXhzvL6g8mu8t9USjK+ZWwuJN+68IPJurb55OKh6T
	 He34ImSo63cCnCzcvh8r9nK5YaMOhIW6Nd6Pe3o0bHxj5+2tZuDhbfTYU0bHBW82pyroq
	 oLxGlEqe1RzBkwHZ+z9SqQYBQet3hBvqsNGzsS02j9jjvn9h3sMycfDCQRAyi49GZ/4wg
	 pBl/occ5pfuUT485McHjnHCf41EM7M7L/cEwZQ3etwUzrjpQ4u2uAwKR8KKynCEPuCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201472;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=/BIFKuk0qf74wOKAhpxIIigpWLmmCmtvRpc9BRNoa/I=;
	b=pwTQqPg5Aeem9BYiVOe2BP+mHNSjr/+1nS/AHJuuYbtyCJ8l2pXSUkKn4zfg3Km7KyBk
	 z0UzFpA1N2oJPP8tBYwYvB1R48dFw6980Jpa0jLY20fTMT8kw9/PIlB7yCJrIlUw8OC8C
	 +EzSAVJSo4975GleVs093B7anIt+3WzIP6/pG9rDcM64/TcunO1YrewRpS7CGwNq37hz6
	 LQE8+UTqnXGFhOJ5ZdPXE7nR+Bj+dA7qPTuRLubmrvCG2JjAFa+Nf/zU87lsEFUn1PZMS
	 mzzFVm77C26tazswSxOLxbr8cAcMab0NWbeLJ8h5bxpxkAr3SwM/eDhsVBgXVAJuyFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dOhOgz14;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB22606A687;
	Sun, 13 Dec 2026 22:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AB22606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dOhOgz14
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=/B
	IFKuk0qf74wOKAhpxIIigpWLmmCmtvRpc9BRNoa/I=; b=dOhOgz14EzOlYShz/T
	k56eLzGyRE9a97USKiC/9RF5MSmjteQcwG/Qgof6ejKiYuuWDjC94tAV4HO7ZaEk
	3at6VpQDXBUUfvK1tgm1i62yvAOgNhT5SZiFyi1/IAcO8P2bHzJSCLfHUmMWaHMD
	St4+lXrntSQV64a00lH0I9dQY=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3v9X8HR9rE49_Pg--.65338S5;
	Mon, 14 Dec 2026 06:36:49 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: robin.clark@oss.qualcomm.com,
	lumag@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	sboyd@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	airlied@gmail.com,
	simona@ffwll.ch,
	abelvesa@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH v4 3/3] clk: qcom: dispcc-sm8550: enable byte/pixel RCG parents
Date: Mon, 14 Dec 2026 06:36:43 +0800
Message-ID: <20261213223643.15250-4-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213223643.15250-1-zy349931@163.com>
References: <20261213223643.15250-1-zy349931@163.com>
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
X-CM-TRANSID:_____wD3v9X8HR9rE49_Pg--.65338S5
X-Coremail-Antispam: 1Uf129KBjvJXoWxCryrGrykWr4fXw1UCFyUZFb_yoW5Xr18pr
	WxGFn8JFW0q3Wa9FnrJF1DGFWrGrZ8JFWUKFnrGw4fAasrWFy2grn2ka18CFWUKF4kJrWI
	grZFgFZ3Jw1DuFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zi-B_bUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6gEqL2sfHgH1bwAA3f

The byte and pixel RCGs use clk_byte2_ops and clk_pixel_ops, whose
set_rate always waits for the hardware update bit.  That update cannot
complete while the DSI PHY clock, the RCG parent, is off:

  disp_cc_mdss_pclk0_clk_src: rcg didn't update its configuration.
  disp_cc_mdss_byte0_clk_src: rcg didn't update its configuration.

Mark the four RCGs with CLK_OPS_PARENT_ENABLE so the parent is enabled
around rate changes, following the sm8750 fix (commit 0acf9e65a47d),
and with CLK_IGNORE_UNUSED so that clk_disable_unused() leaves them and
their PLLs alone when the display driver has not taken over yet.

Tested on the Xiaomi Pad 6S Pro (sm8550): the messages are gone, no PLL
lock failure occurs, and the display keeps working.

Fixes: 90114ca11476 ("clk: qcom: add SM8550 DISPCC driver")
Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/clk/qcom/dispcc-sm8550.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/qcom/dispcc-sm8550.c b/drivers/clk/qcom/dispcc-sm8550.c
index 030fc7ef1..cc668097a 100644
--- a/drivers/clk/qcom/dispcc-sm8550.c
+++ b/drivers/clk/qcom/dispcc-sm8550.c
@@ -308,7 +308,8 @@ static struct clk_rcg2 disp_cc_mdss_byte0_clk_src = {
 		.name = "disp_cc_mdss_byte0_clk_src",
 		.parent_data = disp_cc_parent_data_2,
 		.num_parents = ARRAY_SIZE(disp_cc_parent_data_2),
-		.flags = CLK_SET_RATE_PARENT,
+		.flags = CLK_SET_RATE_PARENT | CLK_OPS_PARENT_ENABLE |
+			 CLK_IGNORE_UNUSED,
 		.ops = &clk_byte2_ops,
 	},
 };
@@ -323,7 +324,8 @@ static struct clk_rcg2 disp_cc_mdss_byte1_clk_src = {
 		.name = "disp_cc_mdss_byte1_clk_src",
 		.parent_data = disp_cc_parent_data_2,
 		.num_parents = ARRAY_SIZE(disp_cc_parent_data_2),
-		.flags = CLK_SET_RATE_PARENT,
+		.flags = CLK_SET_RATE_PARENT | CLK_OPS_PARENT_ENABLE |
+			 CLK_IGNORE_UNUSED,
 		.ops = &clk_byte2_ops,
 	},
 };
@@ -636,7 +638,8 @@ static struct clk_rcg2 disp_cc_mdss_pclk0_clk_src = {
 		.name = "disp_cc_mdss_pclk0_clk_src",
 		.parent_data = disp_cc_parent_data_2,
 		.num_parents = ARRAY_SIZE(disp_cc_parent_data_2),
-		.flags = CLK_SET_RATE_PARENT,
+		.flags = CLK_SET_RATE_PARENT | CLK_OPS_PARENT_ENABLE |
+			 CLK_IGNORE_UNUSED,
 		.ops = &clk_pixel_ops,
 	},
 };
@@ -651,7 +654,8 @@ static struct clk_rcg2 disp_cc_mdss_pclk1_clk_src = {
 		.name = "disp_cc_mdss_pclk1_clk_src",
 		.parent_data = disp_cc_parent_data_2,
 		.num_parents = ARRAY_SIZE(disp_cc_parent_data_2),
-		.flags = CLK_SET_RATE_PARENT,
+		.flags = CLK_SET_RATE_PARENT | CLK_OPS_PARENT_ENABLE |
+			 CLK_IGNORE_UNUSED,
 		.ops = &clk_pixel_ops,
 	},
 };
-- 
2.56.1

