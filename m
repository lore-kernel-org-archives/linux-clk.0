Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812496;
	b=KOQxj1Hp8Vpx1sBZsCm1Vw5NjbrVUbQ818zuE4S8zQGadKCvd/lVtY2fpfkuanYQZHBg
	 48WDWVC9uKnpfy0NGYfuGSIa9HtvApt2vEPPWTIMfK1fWd3Xq4khY/NzQhLkx2DHWaK2k
	 bbwQDVFB8tcKVbknt3iA5D6MhVyp8tJiEdCRILhxXt7mel/MAbTa9ULNt3N3TXRQQeO45
	 V54KkgvBp1Ha+fXDAFXm09zdz9iGE8a0y0XueMUg/m/phwbJJ0XZgFcNyFNpz6Kw3IxyN
	 M5woK58YQ2tq6+gPrvUxChP+JeZ29kDLxnpeYv7RDVkL48OijaE0oIvvnBifdNQk2Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812496;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YaSFhmLwSpeXE19lWZwaAv3q18up+jjP9ijHgPfwW3M=;
	b=4CkBcTD/ENzYM4WEh0y2jiwCeSbVcZsrzBpZ8xH4KHblXliG8GwKa5i50swkT813pWSh
	 Gc7oLuEXXxBEfOl36n3HRCrhHnttxN18ebDw3g24daGEWgtNLCG8Zqk/kbRV17r7x+P8w
	 74SsL+0Y3jQNYWv+Lp9uKip+k68Kh9yp9qb01WgUqf0Sks7WxsgCqPAi4drLTst3XjsZV
	 pV8uyOPMeehY/4MqOtsiCbGfVe28ADUowghNG93YBMhxkw5grQl3l3Y/qs01KvkDdpGJM
	 htaNCHyQT7Rj17hKnjhs76B335sYzP3enGdcp2/aYWn9rWKF2u8AbuM5XyXc3Q68oOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2ucpNbG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF41606A31A;
	Mon, 21 Dec 2026 00:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2ucpNbG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF60A1F000D9;
	Mon, 21 Dec 2026 00:21:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797812496;
	bh=YaSFhmLwSpeXE19lWZwaAv3q18up+jjP9ijHgPfwW3M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f2ucpNbGAi3wryavAPZBLVBzyD9TqUawJ46fcbsG3d8j4XYJi2SuuX/Xom9sRQrdU
	 oc9Aac7Dn/R3jrYdEzt5XNBnbZEAy9I+RJicT14TkPKWOLJJM9sJWwnnw4JbTFVnl0
	 rspWAg5GaN18E9b3G9whZvOiPakjH9ZFED/na8eX5iJNx2dgHEsLbcnRSKxOIiImDE
	 sAyseffIN/3NxhoruytYvrvePceKFm1MMNgWnWD8nVV9If6Tm+xKoHOpToUhsy6cC2
	 5YrsHy1YJMyqKIFWyS4cNZ5nfYYAjThP4swoA2BNg2GQj+OORhdHluSBF3immetSHN
	 TmAJ5Y777PvCQ==
Message-ID: <sashiko-outbox-280743@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 17/18] clk: qcom: mmcc-msm8974: power cycle the Oxili
 GX GDSC at probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-17-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
 <20261219-msm8974-iommu-upstream-v2-17-12882002dc07@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 00:21:35 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] clk: qcom: mmcc_msm8974_collapse_gdsc() bypasses GDSC init
  and mem retention
- [Medium] clk: qcom: mmcc-msm8974: oxili_gdsc collapsed if oxilicx_gdsc
  collapse fails
- [Low] clk: qcom: Fixes trailer cites wrong pmdomain sync_state
  deferral commit
--

commit 1df1f891355f7f2a85a9d16f07a5f5785c7641c3
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

> clk: qcom: mmcc-msm8974: power cycle the Oxili GX GDSC at probe
>
> On msm8974 the GPU never initialises: the first hw_init already times
> out waiting for the ringbuffer to drain ("rptr/wptr =3D F8/12") and fails
> with -EINVAL, while RBBM_HW_VERSION reads back fine. All later attempts
> fail the same way.
>
> The bootloaders power the Oxili GX GDSC on and leave it on, with OXILICX
> off. The core does not run from that state; it needs GX to have been
> collapsed once. Downstream gets this as a side effect: KGSL drops both
> rails at the end of its one-time init, before the first real start.
> Upstream used to get it from genpd powering off unused domains at late
> init, but since that was deferred to ->sync_state(), genpd keeps GX on,
> and by then the GPU and its IOMMU already hold OXILICX, and thus GX, on.
>
> Collapse OXILICX and GX at probe, before the GDSCs are registered, so
> that the first GPU power-up starts from a power-collapsed GX. MSM8226
> has no GX GDSC and is left alone.
>
> Fixes: 13a4b7fb6260 ("pmdomain: core: Leave powered-on genpds on until la=
te_initcall_sync")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

[Severity: Low]
Should this Fixes: tag cite 0e789b491ba0 ("pmdomain: core: Leave powered-on
genpds on until sync_state") instead?  13a4b7fb6260 ("pmdomain: core: Leave
powered-on genpds on until late_initcall_sync") still powered off unused
domains in late_initcall_sync(); 0e789b491ba0 is what deferred OF genpds to
->sync_state().

> diff --git a/drivers/clk/qcom/mmcc-msm8974.c b/drivers/clk/qcom/mmcc-msm8=
974.c
> index f2e802cf6afc5..c6aa7da577d7c 100644
> --- a/drivers/clk/qcom/mmcc-msm8974.c
> +++ b/drivers/clk/qcom/mmcc-msm8974.c
> @@ -2747,6 +2747,22 @@ static void msm8226_clock_override(void)
>  	cpp_clk_src.freq_tbl =3D ftbl_camss_vfe_cpp_clk_msm8226;
>  }
> =20
> +#define GDSC_PWR_ON		BIT(31)
> +#define GDSC_SW_COLLAPSE	BIT(0)
> +
> +static void mmcc_msm8974_collapse_gdsc(struct device *dev, struct regmap=
 *regmap,
> +				       struct gdsc *sc)
> +{
> +	u32 val;
> +	int ret;
> +
> +	regmap_update_bits(regmap, sc->gdscr, GDSC_SW_COLLAPSE, GDSC_SW_COLLAPS=
E);
> +	ret =3D regmap_read_poll_timeout(regmap, sc->gdscr, val,
> +				       !(val & GDSC_PWR_ON), 1, 2000);
> +	if (ret)
> +		dev_warn(dev, "%s GDSC failed to power off\n", sc->pd.name);
> +}

[Severity: Medium]
Can mmcc_msm8974_collapse_gdsc() leave the GDSC or genpd state out of sync
by running before gdsc_init() and duplicating gdsc.c internals?

gdsc_init() clears HW_CONTROL_MASK and SW_OVERRIDE_MASK and programs the
FSM wait timers.  If firmware left either override bit set, collapsing here
times out with SW_COLLAPSE still set; gdsc_init() then clears the overrides
and samples PWR_ON without polling, registering it on as it powers off.

This also skips gdsc_clear_mem_on() on oxili_gdsc.cxcs (0x4028), leaving
RETAIN_MEM and RETAIN_PERIPH forced on during collapse if firmware set
them.  Handling this collapse inside drivers/clk/qcom/gdsc.c after setup
would reuse gdsc_clear_mem_on() and gdsc_toggle_logic() cleanly.

[ ... ]

> @@ -2763,6 +2779,10 @@ static int mmcc_msm8974_probe(struct platform_devi=
ce *pdev)
>  	if (desc =3D=3D &mmcc_msm8974_desc) {
>  		clk_pll_configure_sr_hpm_lp(&mmpll1, regmap, &mmpll1_config, true);
>  		clk_pll_configure_sr_hpm_lp(&mmpll3, regmap, &mmpll3_config, false);
> +
> +		/* The bootloaders leave Oxili GX on; the GPU needs it cycled once */
> +		mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxilicx_gdsc);
> +		mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxili_gdsc);

[Severity: Medium]
What happens if collapsing oxilicx_gdsc times out and this still collapses
its parent oxili_gdsc?

If oxilicx_gdsc stays on while oxili_gdsc powers off, gdsc_register() ->
pm_genpd_add_subdomain() fails with -EINVAL because genpd_add_subdomain()
rejects attaching an on subdomain to an off parent.  That aborts
mmcc_msm8974_probe() and leaves earlier GDSCs on the global genpd list.

Returning an error from mmcc_msm8974_collapse_gdsc() and skipping the
oxili_gdsc collapse when oxilicx_gdsc fails would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-msm8974-io=
mmu-upstream-v2-0-12882002dc07@oss.qualcomm.com?part=3D17
