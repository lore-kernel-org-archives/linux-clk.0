Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798106444;
	b=bW2agxyQB81Qgt8IrfM60UU93fdLAN64Fh6h3+78MgBs8+saDS2Us6qFa6kDoVBf7oFW
	 3YKVoa1bN8PsjgK10GbSLDMyF0qPodoKQ6oVEWcWZgPgzulHM2lBZIy0l+/+yU0x1sIbc
	 RxvEHcSXE1JAxYP3IJsqBsXtXCOm8yxl0Wwk8CD1s423hWgLkOA+Q3ToC7z/Sj9hKkDz/
	 JYYy7qpeWX18oHwPU59Jo9be7Ba5qJ/9E5mO+R3DwLkHEYQ47WRBsvgMG1oayOXIX7/n5
	 F2EN8/7J5vdqdg6GovqP73TtJ5b7y3QvWgitdvU7DiIAnhYt5Y+QbZWyKX/VZBLWf4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106444;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7GV/5M8dkWnbkkdvIo+V52upb4SyZXTd8PWrHJosIRg=;
	b=MGVtI5fbJKw6TE/cz8ajdFtsjosuGBRbClvtLP8GFHLIok+Kjihcl2ONkmVTWhwAumP/
	 qA652D6EPK253QHl5BWywgujXz/IHRC97K6BeaFlw9GssV8bQfGDtShka39CwlVT4ZGy1
	 W/HiX7Y0xJEvGAGE0ivnJ2TBc5u5JfVmC+NbukEomCdWbcFloCBLdMfP0TxBadbom3Wmc
	 TDSlOxUHaWuVNnIUufTLmWf1ArJapC/7j2MI5zEBsPV4DjjSjOoHJrO6dUU4ICww2e7RQ
	 WVVOSCKrUBzz0cRFuT/Ij6D1SXs73qukMJd8Ude/KAiV5HEMzdDH/WxFt45OXHsSQTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1tMWxCJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C9F606A31F;
	Thu, 24 Dec 2026 10:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1tMWxCJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798106443;
	b=Q1UA6+OXG3+sJ/l8FkNQ46KFu/FoCnjZSXXoVn9/MSiQmNyK3PBD5CnwFqQ4XK6+cwfv
	 roeUn8E99fxt63aRZiRE/+jqDQ4mRpHa755dDPT65ftK/IinC6DxmTmCbeZERqFEsTpig
	 k1PBrERh6apL8UG+pboP3581QxNqFX/3drvZ76MnQa8vIG1nnnBlp4LPVbpjWHt/0dk+X
	 LZ5ppIZQ84H33W+m0zu9qd+VYFXJhHDHADbJ5zaNIvkGHixdT2nqskUWlsq34Vyh2qQ/8
	 kYtk+NinOlD6ucXv5oQ6LZhzieX6ZPZCB6+aVBuQxvqqCZpR+rVp2LbkcWWZG27HVDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798106443;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7GV/5M8dkWnbkkdvIo+V52upb4SyZXTd8PWrHJosIRg=;
	b=H2MfJ/eiFHu11skD9PAdggmau+NUf2SaOrMfXyhqArI6E2r2Zg5z5Qr++2G+sV/1t0Wm
	 BQ8AN7jL2ML93fIpYgNCkND0prE9sF7PsJGYT5njPVwQO7Skho4B4gAed+LIxn7/fUVhB
	 rSyYuOsekQLxFTr6dHCvo28PW+lQiXAfAf/t+z8Hzv3MgSQC1DlEJdyVDPklrtxnFqTCK
	 +fyQrRouVffHyX3caGd5WRM2FcGmiPFDrC+eSDtHrxABsJ+JiAnrZLNxF6wIDubUezOe8
	 G6BBBF04fU/V3HJWS2iQbnvpyr//ty5UlWrXpE6IB5VwSOAffFono0oIUI4fZcv/F/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 503F11F000E4;
	Thu, 24 Dec 2026 10:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798106443;
	bh=7GV/5M8dkWnbkkdvIo+V52upb4SyZXTd8PWrHJosIRg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=L1tMWxCJzn3Cfx2/j3y4HcwuSlLa1wcedd89y3dcZXrbhLJpESADA7P9zpBemX6Tq
	 jq0mmsr+KAlvIcPBmUmALPH4l6UMHTqP+Yq4lRRLKXaWFcEjWUYH+JKFZuoDKC1YLJ
	 +CFqEUL3+aKGsHtjr/ynycPYx28bMtWyyRMYzOVA3AorDDd6qi3UKlNUsc1JjB7OJ/
	 A1pxQIVt0YxRdPu9Lsw9Kkn88R2Ar/LIfzRSo44rkC7gBGr7bMDuq7EGBIlBGTn5RP
	 7oTqiKwE0T1vnIAoWFWBGC9nWPfZUvDS6RC2TYbA5T4GXdnwXPyPynQKEv57EZFxlc
	 3wU/4OyCgQP1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D271D57485;
	Thu, 24 Dec 2026 10:00:42 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Thu, 24 Dec 2026 11:00:36 +0100
Subject: [PATCH 1/2] clk: qcom: dispcc-sdm845: do not park the MDP clock
 the bootloader left running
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
Message-Id: <20261224-beryllium-dpu-v1-1-0b1ce731df8f@protonmail.com>
References: <20261224-beryllium-dpu-v1-0-0b1ce731df8f@protonmail.com>
In-Reply-To: <20261224-beryllium-dpu-v1-0-0b1ce731df8f@protonmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 David Heidelberg <david@ixit.cz>, Petr Hodina <petr.hodina@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798106441; l=985;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=HoKskvstok+01cCz1KpxCH4duDipdv2QEHQr92n6R9k=;
 b=k3ZoQ3oC5dNwlIX+kF8o/7SPFtY1CftcbEEON83wKxoD6k3qeJ91faXhai4oS54KuVgNYHV08
 QwksMydDyfuBzUtK4MTX8KkDEP56uGZoV1QHcGxPyJ7d/rwNkjbXAif
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Reply-To: petr.hodina@protonmail.com
Content-Transfer-Encoding: 7bit

From: Petr Hodina <petr.hodina@protonmail.com>

When the bootloader leaves the display running, the clock driver parks
the MDP root clock on the 19.2 MHz crystal clock at registration, which
slows down a pipeline that is still scanning out.

Switch that clock to clk_rcg2_shared_no_init_park_ops, which leaves the
frequency unchanged at registration.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 drivers/clk/qcom/dispcc-sdm845.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/dispcc-sdm845.c b/drivers/clk/qcom/dispcc-sdm845.c
index 6ad6c4f5d337..e060097be413 100644
--- a/drivers/clk/qcom/dispcc-sdm845.c
+++ b/drivers/clk/qcom/dispcc-sdm845.c
@@ -265,7 +265,7 @@ static struct clk_rcg2 disp_cc_mdss_mdp_clk_src = {
 		.name = "disp_cc_mdss_mdp_clk_src",
 		.parent_data = disp_cc_parent_data_3,
 		.num_parents = ARRAY_SIZE(disp_cc_parent_data_3),
-		.ops = &clk_rcg2_shared_ops,
+		.ops = &clk_rcg2_shared_no_init_park_ops,
 	},
 };
 

-- 
2.56.1


