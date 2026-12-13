Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190087;
	b=wTSKMuJORvZEXep6r+uHok/B40XxoUWVQRz9h4EPkqWGJu+Af2nDsSbKLy1jOZTyBsf3
	 QB0dMkNqzgeLPtiXTgze5VgnX5H3Jac9t1BGD+voLg0jDvAhxLiD8j3gZnRUppP01WsoV
	 zru+qb96X34J6jiRNEhk2NiCFfHh286qx7FLNwngz17865cx5GWXJjbNXfiWeYubuE+Al
	 ZBuZWFyVNnPOL67bdPIHvVjsl3XfcBHCzbAWdwGFeB1pIsqlJ3SlFtB384DSj/Zvw6skh
	 NPVAiQ1mSQ4iTynb/HKL+jNK7dyOTroW629K39r4zp1rwi2g+QMixYwMT9ZxCgV0I+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190087;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fRbdK5PL7QA+jnJVwfLDnN7yakaXfCMqwOj68fU3gNY=;
	b=1Ns6lqy5nVVJzBY+bVUY6JdQ/em4XwY5sq5tRxRS1f+lxPtnQrfX2lyEbNLBa0eSWd06
	 Wivp41q1WNQgB31Bs87C7CT/XYUZvCbCTtkgWuBlw1VxXtMoUitSKpdloTPnoJAQnDusr
	 kHzzrDtv2m35+/jgqo2xXJTfwVK/lvWptOVrGwpr/GP2jrQLJGVbACvaSUxK1RHMK9/dX
	 uQ8hnQ0JgLHqpQALFJFS9aMafuPhfCvn2IJCsL8oRUYChxapzgueSUQUeIiuX/bp5Dc1I
	 ZNUX9dvMp4dAYOCr6fIrwHyvilvxo2u+ANIsUdjVf4zjjPww1VFiq3vdIw/cIZe8WJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RgLorivs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 244A5606A31D
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 19:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RgLorivs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A65931F00936;
	Sun, 13 Dec 2026 19:28:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797190086;
	bh=fRbdK5PL7QA+jnJVwfLDnN7yakaXfCMqwOj68fU3gNY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RgLorivsaKAtcoDGQQyXEw3IIEOpjUfWwLl5yCucRaCW9SI9Fg1lbl9oz/duPhdlC
	 cbJE/o7fucG6YRrFnLAfq0JWW+hsxOrKsxUX70qkrPtvJ06//p+IF3+7+XLPOj5npD
	 Msl8fFlj7P4D49ihdzuLGiYcX9xvK9zF2vbyubMUO9/dHyoUx2Ch1RxOo7vSLDzcPw
	 vf2iu+TI+CM7Gsd1/QUlYq4mzo9ShLW4+xduG2BbjyQw0pK0h63ZxuTAWQiRLBZJ6N
	 6z4Bz12cNU7Fbq9f5kd/qmtTK1C+P6HFEVofy5CL8/ru7e8Zxv/pNhhL7HNVK8tDfW
	 TqFUa0ZkTa/7Q==
Message-ID: <sashiko-outbox-267192@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] clk: qcom: dispcc-sm8550: enable byte/pixel RCG
 parents
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261213191458.29097-1-zy349931@163.com>
References: <20261213191458.29097-1-zy349931@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 19:28:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] clk: qcom: dispcc-sm8550: CLK_OPS_PARENT_ENABLE breaks DSI
  probe reparenting
- [Medium] clk: qcom: dispcc-sm8550: CLK_OPS_PARENT_ENABLE breaks
  clk_disable_unused()
--

commit c0d0f9b7c99583c4a4bf3d2dfc0abfb5bd8f2f69
Author: Yong Zhang <zy349931@163.com>

clk: qcom: dispcc-sm8550: enable byte/pixel RCG parents

This commit adds CLK_OPS_PARENT_ENABLE to the SM8550 DISPCC byte and
pixel RCGs so their DSI PHY PLL parents are enabled around rate changes.

> diff --git a/drivers/clk/qcom/dispcc-sm8550.c b/drivers/clk/qcom/dispcc-s=
m8550.c
> index 030fc7ef1fbff..7c77112174cd7 100644
> --- a/drivers/clk/qcom/dispcc-sm8550.c
> +++ b/drivers/clk/qcom/dispcc-sm8550.c
> @@ -308,7 +308,7 @@ static struct clk_rcg2 disp_cc_mdss_byte0_clk_src =3D=
 {
>  		.name =3D "disp_cc_mdss_byte0_clk_src",
>  		.parent_data =3D disp_cc_parent_data_2,
>  		.num_parents =3D ARRAY_SIZE(disp_cc_parent_data_2),
> -		.flags =3D CLK_SET_RATE_PARENT,
> +		.flags =3D CLK_SET_RATE_PARENT | CLK_OPS_PARENT_ENABLE,
>  		.ops =3D &clk_byte2_ops,
>  	},
>  };

[Severity: High]
Does adding CLK_OPS_PARENT_ENABLE to these four RCGs break probe-time
reparenting on SM8550, SM8650, and SAR2130P?

Unlike SM8750, which reparents in dsi_link_clk_set_rate_6g_v2_9() after
PHY enable, SM8550, SM8650, and SAR2130P use dsi_link_clk_set_rate_6g()
and never call clk_set_parent().  The commit message claim that the DSI
driver reparents these clocks after PHY enable does not hold here.

Instead, sm8550.dtsi sets assigned-clock-parents on mdss_dsi0 and
mdss_dsi1, so platform_probe() -> of_clk_set_defaults() calls
clk_set_parent() before msm_dsi_phy_enable() powers on phy->supplies or
configures the PHY.

When the bootloader did not already parent an RCG to the DSI PHY PLL
(such as a cold boot without continuous splash), __clk_set_parent_before()
calls clk_core_prepare_enable(parent) on the unpowered PLL and ignores
the error.

dsi_pll_7nm_vco_prepare() then times out waiting for lock, leaking
pll_enable_cnt and leaving REG_DSI_7nm_PHY_CMN_PLL_CNTRL set, while
__clk_set_parent_after() calls clk_core_disable_unprepare(parent) on a
zero refcount and triggers CCF WARN splats.

Because clk_rcg2_set_parent() also times out and reverts the parent to
bi_tcxo, the DSI link clocks remain permanently stuck on bi_tcxo.

[ ... ]

> @@ -636,7 +636,7 @@ static struct clk_rcg2 disp_cc_mdss_pclk0_clk_src =3D=
 {
>  		.name =3D "disp_cc_mdss_pclk0_clk_src",
>  		.parent_data =3D disp_cc_parent_data_2,
>  		.num_parents =3D ARRAY_SIZE(disp_cc_parent_data_2),
> -		.flags =3D CLK_SET_RATE_PARENT,
> +		.flags =3D CLK_SET_RATE_PARENT | CLK_OPS_PARENT_ENABLE,
>  		.ops =3D &clk_pixel_ops,
>  	},
>  };

[Severity: Medium]
Does CLK_OPS_PARENT_ENABLE also cause clk_disable_unused() to disrupt
or shut down the DSI PHY PLL at late_initcall_sync?

In clk_disable_unused_subtree(), CCF unconditionally calls
clk_core_prepare_enable(core->parent) before checking enable_count or
CLK_IGNORE_UNUSED, and pairs it with clk_core_disable_unprepare() on
exit.

If mdss_dsi_phy registers its clocks before late_initcall_sync (for
example with CONFIG_DRM_MSM=3Dy) while the DSI link clock is not yet
enabled, a live bootloader DSI PLL with prepare_count =3D=3D 0 gets
prepared and immediately unprepared.

That runs dsi_pll_7nm_vco_unprepare() and shuts down the PLL despite
CLK_IGNORE_UNUSED on dsi{0,1}vco_clk, breaking early display handover.

If the PHY is instead powered off at that point,
dsi_pll_7nm_vco_prepare() times out and the paired
clk_core_disable_unprepare() fires CCF WARN splats.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213191458.2909=
7-1-zy349931@163.com?part=3D1
