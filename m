Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973842;
	b=NYHsEUsmtMOCkPchccrMBd5shJd5UbXwsPQnOFW8lVE5lijeKW4IgfddtP39QFZRsONy
	 uEkFJ5T9xruSrDSxjLRWK0Z1+VnHMSE4WNVwxmhR4WLxmDJ7V0QpgHOfPqtRUxEmxqFbp
	 HEV3y9oLLCUhQKsxhHmbDOsOECkU18axAzgaD1ktRNYMz1BLzW0CW9F/JM30LsVcug8ze
	 pIDSyVnpLtg02pCEhhh8I5CnOio42dej2+LhfvigwsJZGfXVZjALiXPIo3QZ15U5pPKM9
	 DgNF1CnQa3c8Ihnu3hAVxbX4DlwgOzY4a7cOfGirxUoe/VYgrX0z4tjaU/IMiQffrWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973842;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E+qFG081MRcAlSp+4OhTd13WEu17brQ3SwmHmVMMLyA=;
	b=jKTt+LMTXv6SR1+u2qh359Lnuh3Lsz+j4LK8LFQqoTy8FC4NR22VGRgQqsQcfR9Eh3gf
	 4YMGGKoErVD606aD9LUxVWz43CUSFoiruVg7DLIL7kBl1P71178mys9zc8HSJRqNj/+9B
	 7L9lHlEj3ys3XWwkJwFXjWkui1CYfZ5EPPgvbTVF8/ZXXxGCj8NGeMMqY1zXXmLR4ip+e
	 1Qg5OKzjHm+5VAhU00YKheZKhgIkE9jkNg90KRUfFMLPcHXZ+3DMYopY7zlqIZZEgJnL7
	 lsf/1/UIzwRISoUUQUvT10I67noFnNVx6YFCfvYPw9oRMpXYgVh8xqrshBHd+/m+3+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vpmg15S7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8E4606A33F
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 21:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vpmg15S7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80F831F000DC;
	Tue, 22 Dec 2026 21:10:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973842;
	bh=E+qFG081MRcAlSp+4OhTd13WEu17brQ3SwmHmVMMLyA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vpmg15S70gIR70kn0pa+XRE9h4vrvTt+kRw20lcuJlJddHcxE4yAClz3Hfe9suq8I
	 CIsHPnP8pV3F6YTBHtl2Sgy6wCwQicDB7KWo3SGyg/BTCP+ZmfQZAoThuXpDn1S2PL
	 UdMHQNpP7eWDcg4vYItQXe1gP4nWL2qqCNcBRCJq+lIPKgjv3uYHEJsWWmmwSkfDWY
	 vw3ZTmPDBoypvHkMdRHggDBetLX0DQGqGS0KIxG+ARKcxgI/wtAma1B4GYPF2HYuE+
	 OqJCwsk7y/gi1r+v6aCtOegamI+OD5m/DIJiqILqsSH8MuyfNLcZDA+Ghaf7v79Bjf
	 RKMkHq77h0u6Q==
Message-ID: <sashiko-outbox-285013@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 13/13] clk: meson: g12a: allow reparenting of the
 CTS and HDMI TX muxes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261222-aml_pll_clock-v4-13-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
 <20261222-aml_pll_clock-v4-13-ea35e7707803@aliel.fr>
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
Date: Tue, 22 Dec 2026 21:10:42 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] clk: meson: g12a: cross-pipeline reparenting of cts_encp_sel
  and hdmi_tx_sel
- [High] clk: meson: g12a: missing CLK_MUX_ROUND_CLOSEST on CTS and HDMI
  TX muxes
- [Medium] clk: meson: g12a: g12a_cts_enci_sel omits reparenting for
  interlaced HDMI
--

commit ef2b5ee17ee4746242940b43470f020ece1ad91c
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

clk: meson: g12a: allow reparenting of the CTS and HDMI TX muxes

This commit removes CLK_SET_RATE_NO_REPARENT from g12a_cts_encp_sel and
g12a_hdmi_tx_sel so clk_set_rate() can reparent them across their parent
dividers.

> diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
> index 4558d1a0b831a..de5edd7180cdf 100644
> --- a/drivers/clk/meson/g12a.c
> +++ b/drivers/clk/meson/g12a.c
> @@ -3839,7 +3839,7 @@ static struct clk_regmap g12a_cts_encp_sel =3D {
>  		.ops =3D &clk_regmap_mux_ops,
>  		.parent_hws =3D g12a_cts_parents,
>  		.num_parents =3D ARRAY_SIZE(g12a_cts_parents),
> -		.flags =3D CLK_SET_RATE_NO_REPARENT | CLK_GET_RATE_NOCACHE,
> +		.flags =3D CLK_GET_RATE_NOCACHE,
>  	},
>  };
> =20

[Severity: Medium]
Should g12a_cts_enci_sel be updated alongside g12a_cts_encp_sel?

Interlaced HDMI modes (hdmi_use_enci in meson_vclk_set(), such as 480i/576i)
switch CTS_ENCI_SEL across vclk_div1..vclk_div12 just like CTS_ENCP_SEL.
Leaving CLK_SET_RATE_NO_REPARENT on g12a_cts_enci_sel prevents
clk_set_rate() from picking the needed divider for interlaced HDMI.

If the muxes instead keep CLK_SET_RATE_NO_REPARENT and rely on explicit
clk_set_parent() calls, all three HDMI muxes should be handled consistently.

> @@ -3902,7 +3902,7 @@ static struct clk_regmap g12a_hdmi_tx_sel =3D {
>  		.ops =3D &clk_regmap_mux_ops,
>  		.parent_hws =3D g12a_hdmi_tx_parents,
>  		.num_parents =3D ARRAY_SIZE(g12a_hdmi_tx_parents),
> -		.flags =3D CLK_SET_RATE_NO_REPARENT | CLK_GET_RATE_NOCACHE,
> +		.flags =3D CLK_GET_RATE_NOCACHE,
>  	},
>  };
> =20

[Severity: High]
Can dropping CLK_SET_RATE_NO_REPARENT on g12a_cts_encp_sel and
g12a_hdmi_tx_sel reparent HDMI clocks onto the vclk2 pipeline?

Both g12a_cts_parents and g12a_hdmi_tx_parents mix vclk_div1..vclk_div12
(HDMI) with vclk2_div1..vclk2_div12 (assigned to gp0_pll for MIPI-DSI in
meson-g12-common.dtsi).  Without CLK_SET_RATE_NO_REPARENT,
clk_mux_determine_rate_flags() compares all 10 parents by numeric rate alon=
e.

Whenever a vclk2_div* parent scores better than vclk_div*, clk_set_rate()
silently switches the HDMI encoder or TX clock onto vclk2, decoupling it
from the hdmi_pll domain driving the TMDS PHY.  If the mux is already on a
vclk2_div* parent at that rate, clk_core_set_rate_nolock() returns 0 early.

Preparing the reparented clock also invokes clk_core_rate_protect() via
g12a_vclk2_div's CLK_SET_RATE_GATE flag up through gp0_pll, causing later
MIPI-DSI rate updates in dw_mipi_dsi_phy_init() to clamp to stale rates or
fail with -EBUSY.

Keeping CLK_SET_RATE_NO_REPARENT and selecting the intended vclk_div* parent
via clk_set_parent() would avoid crossing pipelines.

[Severity: High]
Do g12a_cts_encp_sel and g12a_hdmi_tx_sel also need CLK_MUX_ROUND_CLOSEST in
their clk_regmap_mux_data flags if reparenting is enabled?

Without CLK_MUX_ROUND_CLOSEST, mux_is_better_rate() rejects any parent whose
rate exceeds req->rate by even 1 Hz.  Because g12a_hdmi_pll_dco rounds to
closest and vid_pll_div_calc_rate() rounds up, g12a_vclk_div1 frequently
exceeds the nominal pixel clock (e.g. 65000002 Hz for a 65 MHz DMT mode).

On such modes, clk_set_rate() rejects g12a_vclk_div1 and silently picks
g12a_vclk_div2 at half the requested frequency, jumps to vclk2_div*, or
fails with -EINVAL.

For comparison, g12a_vid_pll_sel added CLK_MUX_ROUND_CLOSEST in commit
"clk: meson: g12a: enable rate setting for vid_pll_div".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-aml_pll_cl=
ock-v4-0-ea35e7707803@aliel.fr?part=3D13
