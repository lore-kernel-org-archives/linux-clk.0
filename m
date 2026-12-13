Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183010;
	b=XfBNNFT2h35FhCyw8gVUgwObdWmi75n0Ba9wthvQvSkXHMm15YY+Biq5ecF/k7CKE+3+
	 axr59J/TvJBdNGTlDCJx+/3c2Nt+KG1O2wV3Lf7p7l4+gDUyZ9+HxkKhjsQJF/ZTYJ/uQ
	 20vANJenQIGNCeXCc7Mb6AwZC87nfZK+hfNAaq7VC+OgO+TeeuYcnBpVuqp82hIual07b
	 /RksrKPMRfDhnt9gt8F2OTw3M4Qe5YxBnQvFgDY19WuVJefmizKlcUqFOZYs+VXf2Dsy+
	 RHQZLGXHpr9XugkOtRF8X7S2KUjx9+sjQ9WJhBXZySMG4MBDbNZ/T+W2V5EtfpCMDpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183010;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/mf6Ntbq50T4X0k+0efxvnoVB6ZjaggsUoqHbHAXopY=;
	b=OYgLM030X9ROLYdNvObuQ0PivmbF7TL+y/Mfm67BGD1BG5PtQcS8tc/lVlMD7hc0bEcR
	 sFeG5z6MrtV7TjBsiT9lGGd6of++C5gnTub5IBvNdk2vbZF8s1534EpD0NwP7w537N1tV
	 R2qFlf93KXL5ThwCmyJSf1bBHXlKTukWYpLlLJirfK7SV4uita96lanJZgGDQLTGClRsc
	 DrHdpEkjk/1aQvllNgBUAM2XWpd8c2zyo8WU/Q4DhN5AFdbgsb6Kxgm6CT1KuJKfbtL4+
	 asMsVoitU7degLD34yf9nT3I1gL1VkcDVfVSeSDEiyefFpHQiSOdIbFLa6/CCZRdfcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AF8Ak7/B";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D442606A32F
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 17:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AF8Ak7/B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 440071F00936;
	Sun, 13 Dec 2026 17:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183010;
	bh=/mf6Ntbq50T4X0k+0efxvnoVB6ZjaggsUoqHbHAXopY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AF8Ak7/BimwrNtaIgkmEwcxzalCPbjq1aH+iVt+FUJ4grVpciqzxvYkePq6BIHul9
	 1/T7+weSBP4/Fhn578Yd0wqtiWfULpyUdRWxpwsglxcaiWquLWMI2frMPPpZxkFhyn
	 Sz2ScghsAdMQYxNQoR92a+7OwzPZGT6Qm9e9JSyyo1iGLoSD7NabIoqNRjp3Bzmv+3
	 fAIYN/8MAvE0ptTVpFj0dPPI83l4QetJaJGKjqrS0dPKKJ5w1VtAxMiG8TeiRMZKzz
	 AyT3d9Mx9T4O62Fio9G5UHBRjb9Vi44TSxOrj/2e2xrfHdVwSsWoH9MPvsUyA7nCiS
	 wQw30n0kQXDDA==
Message-ID: <sashiko-outbox-267084@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: qcom: dispcc-sm8550: enable byte/pixel RCG parents
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261213171720.26318-1-zy349931@163.com>
References: <20261213171720.26318-1-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 17:30:09 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] clk: qcom: dispcc-sm8550: CLK_OPS_PARENT_ENABLE breaks DSI
  probe reparenting
- [Medium] clk: qcom: dispcc-sm8550: CLK_OPS_PARENT_ENABLE breaks
  clk_disable_unused()
- [Low] clk: qcom: dispcc-sm8550: missing Fixes trailer for commit
  90114ca11476
--

commit 6be7ae3b746e6af437dce2e2cc4925d707f80537
Author: Yong Zhang <zy349931@163.com>

> clk: qcom: dispcc-sm8550: enable byte/pixel RCG parents
>
> The byte and pixel RCGs use clk_byte2_ops and clk_pixel_ops, whose
> set_rate always waits for the hardware update bit.  That update cannot
> complete while the DSI PHY clock, the RCG parent, is off:
>
>   disp_cc_mdss_pclk0_clk_src: rcg didn't update its configuration.
>   disp_cc_mdss_byte0_clk_src: rcg didn't update its configuration.
>
> Mark the four RCGs with CLK_OPS_PARENT_ENABLE so the parent is enabled
> around rate changes, following the sm8750 fix (commit 0acf9e65a47d).
>
> Tested on the Xiaomi Pad 6S Pro (sm8550): the messages are gone, no PLL
> lock failure occurs, and the display keeps working.
>
> This change was developed with AI assistance: the analysis, initial patch
> text and the device testing were done with an AI coding assistant, and the
> submitter reviewed the result and takes responsibility for it.
>
> Signed-off-by: Yong Zhang <zy349931@163.com>

[Severity: Low]
This looks like a bug fix for the SM8550 DISPCC byte and pixel clocks.
Should this include:

  Fixes: 90114ca11476 ("clk: qcom: add SM8550 DISPCC driver")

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
Can adding CLK_OPS_PARENT_ENABLE on these four RCGs break probe-time
reparenting of the DSI link clocks on SM8550, SM8650, and SAR2130P?

Unlike SM8750, which omits assigned-clock-parents in DT and reparents in
dsi_link_clk_set_rate_6g_v2_9() after enabling the PHY, these platforms
rely on DT assigned-clock-parents and use dsi_link_clk_set_rate_6g(),
which never calls clk_set_parent().

During platform_probe() -> of_clk_set_defaults(), if an RCG is not
already parented to the DSI PHY PLL (for example on a cold boot without
bootloader splash or on a secondary mdss_dsi1), __clk_set_parent_before()
calls clk_core_prepare_enable() on the unpowered DSI PHY PLL.

At that point msm_dsi_phy_enable() has not enabled phy->supplies or
configured the PHY, so dsi_pll_7nm_vco_prepare() times out with
-ETIMEDOUT and leaves REG_DSI_7nm_PHY_CMN_PLL_CNTRL bit 0 set without
unwinding pll->pll_enable_cnt.

Because __clk_set_parent_before() ignores that error while
__clk_set_parent_after() still calls clk_core_disable_unprepare(),
clk_core_disable() and clk_core_unprepare() trigger WARN() on zero
refcounts, and the failed update leaves the RCG stuck on bi_tcxo.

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
Does setting CLK_OPS_PARENT_ENABLE here also cause clk_disable_unused()
to shut down an active bootloader DSI PLL or fail on an unpowered PHY?

In clk_disable_unused_subtree(), any clock with CLK_OPS_PARENT_ENABLE
unconditionally runs clk_core_prepare_enable(core->parent) before
checking enable_count or CLK_IGNORE_UNUSED, ignores the return value,
and unconditionally calls clk_core_disable_unprepare(core->parent).

If mdss_dsi_phy registers before late_initcall_sync (with CONFIG_DRM_MSM=3D=
y)
while the DSI link clock is unused, a bootloader-enabled PLL has its
prepare_count toggled 0 -> 1 -> 0, calling dsi_pll_7nm_vco_unprepare()
and killing early display despite CLK_IGNORE_UNUSED on dsi{0,1}vco_clk.

If the DSI PHY is off instead, dsi_pll_7nm_vco_prepare() times out and
the unmatched clk_core_disable_unprepare() triggers WARN() on zero
enable_count and prepare_count.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213171720.2631=
8-1-zy349931@163.com?part=3D1
