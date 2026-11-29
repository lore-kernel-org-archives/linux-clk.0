Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795923101;
	b=TcDm4YAC6r/rk9TH8O5uAUBxBcdOW/KLoXzJDH2zsjjXZkWoCx8N0+EZPnLh4jmRwynB
	 QaYQLxHylTcYk2OPbC6xJFIsLLE0HhJ+rBRlMDqyoqpXz8vCkgJxdlHCcD8NWzZtAQAOM
	 E6aMTTto7M1RPzF0cgAptpSSi3wDo/mvpv6Tmjty01MwPNkF4j6nYnq9oTjC8iHymnE6t
	 F/Q8gyGQYp0OZ0IB2YZiedgu0l9M12s+nFR/42WEV2Em+gHIs8SUQHuMtErTETfXn0OYW
	 6Ay3OTcEO/IpMnt/+jp6eulao3IhL2ZUONJE34u6Q3H0MMGmF+iJl3F93DxFb8lnxig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795923101;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:
	 Message-ID:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rrGfFvjq84ooI2sj57jBxVSH0LJ5NesXf9YLoZXvKEE=;
	b=4sb+fAqqB0HS2Oo5ndFWaujHttwsCNOnkrZhOeOWkBo7MUOeqPn3JFLRU9JWOsCNbWCw
	 W/S48USvsieGuFg97KiI2TdAgkWf19A5GXlY34LOvyI8fKgDExOL3B+EJmwisB0gxQLN7
	 bLeekJv1CeQIRQMrbFkhHdSksn/w5veXZYvDZuWCukDZn1spJkROpSBxvSmhO8yOIK3RU
	 7zZ0Dv1KDAhlAEtRPDV4ripQw+IG3AC+vCfrxlrKZGOE6tc7wdiodcHZGr1IcYllsuIeW
	 qssQ74ubeNZArL+af0/T4G23/jhGnBaso47taSCtXsgd4zTT3QZhuxus4XKlE8A6rDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m8jCIbkm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CLiOIAZC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF27F606A324
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 03:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF27F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m8jCIbkm;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CLiOIAZC
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT0GFIb3313064
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 03:31:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rrGfFvjq84ooI2sj57jBxVSH0LJ5NesXf9YLoZXvKEE=; b=m8jCIbkm95kcq2BS
	KV8VmEwTJHLcIur54ZEObq/LLRSTiHdOyG6DmWiJG4E+IO3uBqQ6qJZCcL5Ss0NH
	h/hTwNV4XOR9WQp4/JZcuV6jFzBIpwKq1RWo3VvaaEfJxVOJ7y4tl1X9jdKFsk7D
	D2w4+yxePfx+8woRRFOGJ6jvFiIEpyuVYf4m4q7Tfgx/3RpdmybXM9q3RWbso/Fz
	iIljjlX0D5n954DXE0buiUbxmgFK54YIGXPiixizmo1mIy3+x068fPoXYOkOrFAG
	KiW0rhJaW5Isc7FaGQNUTIdc5R8ibgZ9Ir3AzknDYZfLp5K06dIjJgekeWpzBs+u
	vHnteA==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnejfh3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 03:31:40 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b155f4eb8eso119450087b3.1
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 19:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795923099; x=1796527899; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rrGfFvjq84ooI2sj57jBxVSH0LJ5NesXf9YLoZXvKEE=;
        b=CLiOIAZC+HVkHhdvBBvTFFCdpbq/43HTq/J8D0/sbqucJo+GMVVzGmXwbAc4Yu6vMz
         Rw7NVtMeGZ91eE8BUN3QrWCzLsSL6uDKPMOetnXop+ONjxzTWhWpP81u9XkBAYIyQtIa
         XEJc8lzKI8C+FM+yYVL4K0t8cwuhEIOJ8Gqy1v0F0/YuqFPSMI5f4WCQ7cD5n29NN+yk
         gSZEQxphLCBy7vh9aXiz9r9kHDSR7hOcQ7Scnax4Lzk56LkKuXGL6WJ5an5GrSgGIw3T
         U36/VEdQhXVHTJzE8LXdAD6wcaUTRDNEsR4v7Qov8ohzn3sKL2iFQk2W8s76baWjYzJ5
         TtvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795923099; x=1796527899;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rrGfFvjq84ooI2sj57jBxVSH0LJ5NesXf9YLoZXvKEE=;
        b=RdnnhcDm+IL3hG6RNK/zqTqkjomXQ1zXICzauatZLtzujIXmfj76xPilXPlFsZyFOV
         JTQyhHsaM1+nvLX+om7gzeKDwiWjey5iLIXt7ZJoCoZ16JyVBX4z7mIXOJrNufUWpMnJ
         AqboAr6C8+WF72kkvJGxHdmfZ35zzHzNWkScC8gCaQaWF7RMUl+6t9HVd8TrTejQ0HUI
         qVF4QXAe+YmFfHNBwOy9Knw38uhnZIm0RTGYDGTO6oZr8ZzmGz9GlUx2NGxVJyKx2O1T
         OlAn8FDb9ZHwyJgCdl3EeSzN3CVUElrRShBc5dN2bM0zMYS2WMaSRMF8G2/q8zDWtDGs
         LC1A==
X-Forwarded-Encrypted: i=1; AL+hErHygLoiswficVvxIoJlckaY9L+ZOR5l0Ho8gdS2SsKjz4XBNY7wDrWTrl2LFjwn7GsNLU+FG0AdTbE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FbEG7gF3CXsJm1V/3QLKzgYX1CSUohx6eQeXMVfyQunjRxt52
	z04wdp/W86b3enJdyqldIOE55OOmvhCRV0w5H2qML2PYZBCQOsi1bH2ngC7KTHSoNa/0k1Q9dAE
	WAewyC69fq6Smimr1aJAfWXhjR1fTcUMzZz26L7tf4lLcnYR4QOOpPcQc+L0o2Qw=
X-Gm-Gg: AZFdTZejszDWlWEMhqNKlO+NfPYroODdFGPncmEsieuK5zPmoiewdE7skpPoIqJKdh0
	9dsM3cnlku/Fg0pZu1VaNoTX83Sy9fgFxhvzZMkeMQ/fykuvTfa3+RZgtm0mg6HYUysBE1Dkj5H
	eN+R1J7+hfjZfZfYyMwJ2h4GNwYeKGkQANsWZ620g5qI8oEk8+GFKg7mqj+VBWV1PSCoFr0MwnZ
	CdaF+NwE/bTgnFVOlZSjit+rtGTuE/dN0bMixmYa++XH6JXJZ+wVoMSqHvgwLDGbJPvH0bEJNj0
	fqF64OciHky7iHuFNRdEemJvzVrnnmwD7eLV/otbHLkpKTTcXCyBLF8cB9NwLRfYDd9JS1n2lQE
	cicPc8DiacVEqxC8mgqj6x9b2dyGBlVINbPueAdkHjkBFt+6a4cXvr8GVkv2nTPlLupIHNuDp9k
	uAmCa8ZvUGrw==
X-Received: by 2002:a05:690e:1698:b0:67c:831:4a2a with SMTP id 956f58d0204a3-67df445362cmr10497421d50.59.1795923098967;
        Sat, 28 Nov 2026 19:31:38 -0800 (PST)
X-Received: by 2002:a05:690e:1698:b0:67c:831:4a2a with SMTP id 956f58d0204a3-67df445362cmr10497381d50.59.1795923098081;
        Sat, 28 Nov 2026 19:31:38 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33e01e1sm13324388d50.23.2026.11.28.19.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:31:37 -0800 (PST)
Date: Sat, 28 Nov 2026 22:31:33 -0500
Message-ID: <96f49428e3a3f9ea4e58ae8f85bc66ac.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Cody Kang <codykang.hk@gmail.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>, Yao Zi <me@ziyao.cc>,
        Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
        Icenowy Zheng <uwu@icenowy.me>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Sarah Emery <sarah.emery@canonical.com>,
        Ze Huang <ze.huang@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Cody Kang <codykang@vsit.ai>,
        dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org,
        devicetree@vger.kernel.org, spacemit@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-clk@vger.kernel.org
Subject: Re: [PATCH v3 09/17] drm/spacemit: add Saturn DPU hardware backend
In-Reply-To: <20261121-k3-display-v3-9-ec419e8e96b8@gmail.com>
References: <20261121-k3-display-v3-0-ec419e8e96b8@gmail.com>
 <20261121-k3-display-v3-9-ec419e8e96b8@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-ORIG-GUID: MSARZOYJhSIJQNAZ3Bv7BOzOQ_ODeGgF
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0b9c9c cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=Q4ON_txRMTLcrLp_3zoA:9 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfXwZ/m0cHu7byS
 lrv1UUg50/71TeLD1ADjyrbWZT9FbevxelAy6hgEViFgpvbBue+spR2uv8UE+1PGhod+t1goSuZ
 MY/NlDRpG6Dw7cLI4XNuoaRMizvuG4yqjiaDsu4Tto1m+YUTNJ57MIcoyxMtsIgkWTWY3ufX0iE
 ghsuWTCKQHf8TUzQDUW5J9OmBuoH2UMYG51dxxM/I04P7QjQriKHK1zioT9y8R1+um79nE5iely
 Qzoq/rm8d5p6pRvG2MJjpFnysGyvCSA8/uKxJB4TZgM6KfcnhueF/s7GAjqX3wPjp1JjNhmea03
 dCfbLkMOkSyFcm0hwipVDJp7NbKj4xYkw3w/0+IQbsorf8e1MrYE8FyComOXwWC+0dJVUWeijhE
 hwnGVJ0iA13HX3Xo8A0Lqr94Mo7mm+fowiWBgQdBDyLgGgZG0i7zcqYMCih2eqz1p2Jz76HZ/m/
 ITIienayuRYXcDjm2qQ==
X-Proofpoint-GUID: MSARZOYJhSIJQNAZ3Bv7BOzOQ_ODeGgF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfX5bXZBfqBvGD0
 hLjtJWXqitjuIVrtuLOA3jSwUHEQulHRmGh6ztiSFh6y7Zy1V2B1w3547vO+ALrlAmaTQ2jO5LU
 igDIoB8k1Uqhm0b7BsdlCzXviDohpmM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1011 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290013

Hi Cody,

On Sat, 21 Nov 2026 15:40:48 +0800, Cody Kang via B4 Relay wrote:
[...]
> +int spacemit_dpu_enable_clocks(struct spacemit_drm_private *priv)
> +{
> +	struct dpu_clk_context *clk_ctx = &priv->clk_ctx;
> +	int ret;
> +
> +	/*
> +	 * Rate left alone: the mode's pixel clock is the DP PHY's PLL. This
> +	 * input only has to run for the "lcd" reset to reach the DPU.
> +	 */
> +	ret = clk_prepare_enable(clk_ctx->pxclk);
> +	if (ret)
> +		goto err;
> +
> +	ret = clk_prepare_enable(clk_ctx->mclk);
> +	if (ret)
> +		goto err_pxclk;
> +	spacemit_dpu_clk_set_rate(priv->dev, clk_ctx->mclk, DPU_MCLK_DEFAULT,
> +				  "mclk");
> +
> +	/* The escape clock only has to run for the "esc" reset to propagate. */
> +	ret = clk_prepare_enable(clk_ctx->escclk);
> +	if (ret)
> +		goto err_mclk;
> +
> +	ret = clk_prepare_enable(clk_ctx->aclk);
> +	if (ret)
> +		goto err_escclk;
> +	spacemit_dpu_clk_set_rate(priv->dev, clk_ctx->aclk, DPU_AXICLK_DEFAULT,
> +				  "aclk");
> +
> +	ret = clk_prepare_enable(clk_ctx->dscclk);
> +	if (ret)
> +		goto err_aclk;

Could these five calls be one call with the clk bulk API?

> +
> +	return 0;
> +
> +err_aclk:
> +	clk_disable_unprepare(clk_ctx->aclk);
> +err_escclk:
> +	clk_disable_unprepare(clk_ctx->escclk);
> +err_mclk:
> +	clk_disable_unprepare(clk_ctx->mclk);
> +err_pxclk:
> +	clk_disable_unprepare(clk_ctx->pxclk);

Then these labels could go as well.

Guodong
