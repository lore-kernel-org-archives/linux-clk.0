Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545245;
	b=Fg5bDqev2dm4sbcObSPB50GXUf1kZK8ajJIlbkWHrJX22B7ZrVJuhYEXeA5r+rHHH1rr
	 B1vqua9k3mH6gjYt4VF3hDo1Z8ZEUz/UNXKybcXFDaUWMuSoU5skov/qc35Bcyq4li/R4
	 euqNizf9uxxYe1+ixZ8TsfRxShcc+IMkaPDnKQL6Kx+BELMcQx2DgnMwMMJsoZI5G+2Ej
	 6lyr03PxGY8kwSzE1lG+4QexiFG2baF3Z+wFW3RP+MyR1qzVHEYlQzEN1YkjElXmOhVMd
	 ehWItJ/+QlMcsE1I8ebDwwOWU8xpKr8/AzuJ9iG3BEXBngYsCyFnxCjwbppkOWc39Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545245;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SY9IzY9C2VJ6ff/n5GXzRM/eR2VwQLpW343RZ90ts00=;
	b=YvXYk4ZZhHOGtAEudD0ep6xSACa2Oq+FqBI3ErZfGyc5WNwWEbwX3JmmJAsPPXFwS1Nv
	 n3Kk6cryqhFFEaDDOuf36FxkGF6UOhvBCuQtG0bUaloGxcF1sVzgCsQWlIpLOpZF/07tY
	 ErB4X9I7Jk882cbyis9BRc8BY3Qo+NyEXODkAD37HUVWJKk6qxfNqln2/dN5H8abjiZek
	 rbhbrow2RbuT4f8I3S92GXRiRZwYDVykUw0oewI+FP5EHnoUMmPNxfIlZ1aEFmOMgCIVo
	 GlKoLgjry0oOpOMNOynTRdr4+DWOZRJest+SahIggYmzsxjYRbQ++YqhIUxG8W3HMrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SksWGHq3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FC1606A682;
	Tue, 29 Dec 2026 11:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SksWGHq3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB3B11F000DB;
	Tue, 29 Dec 2026 11:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798545245;
	bh=SY9IzY9C2VJ6ff/n5GXzRM/eR2VwQLpW343RZ90ts00=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SksWGHq3Dymbmk5jNgFXb2Zo/G65UX9NnyIah57lRPk2/5behDIhxePza7N98UzU7
	 A/Zf75pN7WPRG05Yc5cFyaOH2E2MYpJF7K4cKx1qc0JKPaNuHCHdTj5xFk2S/1RR7C
	 kc6Vltj5w+5+rnGL21fCNYWd2U1+iYoWBXjDPptDWqXdJTNFjBadHOWNj5YnEMzaPV
	 AesJaqxjhtGZmlY8/Bs7m3N5GRHgROJ7xq93U2ixzeqpKYuYGLKm/Pz6BXefWd+Gjb
	 CkV+DPy66dnVvOoA/P7j8SXQtXL/S0EQ9Xj9GtlGlYh4nq52smZLkCv4gZTPhSfQ5O
	 PChYATVMwHuSQ==
Message-ID: <sashiko-outbox-291466@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] clk: amlogic: axg-audio: Add S7 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carlo Caione" <ccaione@baylibre.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261229-s7-audio-clk-v1-2-3e46e97f5e82@baylibre.com>
References: <20261229-s7-audio-clk-v1-0-3e46e97f5e82@baylibre.com>
 <20261229-s7-audio-clk-v1-2-3e46e97f5e82@baylibre.com>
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
Date: Tue, 29 Dec 2026 11:54:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: meson: s7_audio_hw_clks omits TDMIN B/C/LB gates but
  keeps SCLK/LRCLKs
--

commit 706d6ebc6080cdb9591a2b4cb749677f5916a198
Author: Carlo Caione <ccaione@baylibre.com>

clk: amlogic: axg-audio: Add S7 support

This commit adds S7 audio clock controller support to the Amlogic AXG audio
clock driver by defining s7_audio_hw_clks[] and matching the
amlogic,s7-audio-clkc compatible.

> diff --git a/drivers/clk/meson/axg-audio.c b/drivers/clk/meson/axg-audio.c
> index ab8c05b0509e1..66b465eb32ba3 100644
> --- a/drivers/clk/meson/axg-audio.c
> +++ b/drivers/clk/meson/axg-audio.c
> @@ -1303,6 +1303,128 @@ static struct clk_hw *s4_audio_hw_clks[] =3D {
>  	[AUD_CLKID_EARCRX_DMAC]		=3D &sm1_earcrx_dmac_clk.hw,
>  };
> =20
> +/*
> + * Array of all S7 clocks provided by this provider
> + * The input clocks of the controller will be populated at runtime
> + */
> +static struct clk_hw *s7_audio_hw_clks[] =3D {
> +	[AUD_CLKID_DDR_ARB]		=3D &ddr_arb.hw,
> +	[AUD_CLKID_TDMIN_A]		=3D &tdmin_a.hw,
> +	[AUD_CLKID_TDMOUT_A]		=3D &tdmout_a.hw,

[ ... ]

> +	[AUD_CLKID_TDMIN_A_SCLK_SEL]	=3D &tdmin_a_sclk_sel.hw,
> +	[AUD_CLKID_TDMIN_B_SCLK_SEL]	=3D &tdmin_b_sclk_sel.hw,
> +	[AUD_CLKID_TDMIN_C_SCLK_SEL]	=3D &tdmin_c_sclk_sel.hw,
> +	[AUD_CLKID_TDMIN_LB_SCLK_SEL]	=3D &tdmin_lb_sclk_sel.hw,
> +	[AUD_CLKID_TDMOUT_A_SCLK_SEL]	=3D &tdmout_a_sclk_sel.hw,
> +	[AUD_CLKID_TDMOUT_B_SCLK_SEL]	=3D &tdmout_b_sclk_sel.hw,
> +	[AUD_CLKID_TDMOUT_C_SCLK_SEL]	=3D &tdmout_c_sclk_sel.hw,
> +	[AUD_CLKID_TDMIN_A_SCLK_PRE_EN]	=3D &tdmin_a_sclk_pre_en.hw,
> +	[AUD_CLKID_TDMIN_B_SCLK_PRE_EN]	=3D &tdmin_b_sclk_pre_en.hw,
> +	[AUD_CLKID_TDMIN_C_SCLK_PRE_EN]	=3D &tdmin_c_sclk_pre_en.hw,
> +	[AUD_CLKID_TDMIN_LB_SCLK_PRE_EN] =3D &tdmin_lb_sclk_pre_en.hw,
> +	[AUD_CLKID_TDMOUT_A_SCLK_PRE_EN] =3D &tdmout_a_sclk_pre_en.hw,
> +	[AUD_CLKID_TDMOUT_B_SCLK_PRE_EN] =3D &tdmout_b_sclk_pre_en.hw,
> +	[AUD_CLKID_TDMOUT_C_SCLK_PRE_EN] =3D &tdmout_c_sclk_pre_en.hw,
> +	[AUD_CLKID_TDMIN_A_SCLK_POST_EN] =3D &tdmin_a_sclk_post_en.hw,
> +	[AUD_CLKID_TDMIN_B_SCLK_POST_EN] =3D &tdmin_b_sclk_post_en.hw,
> +	[AUD_CLKID_TDMIN_C_SCLK_POST_EN] =3D &tdmin_c_sclk_post_en.hw,
> +	[AUD_CLKID_TDMIN_LB_SCLK_POST_EN] =3D &tdmin_lb_sclk_post_en.hw,
> +	[AUD_CLKID_TDMOUT_A_SCLK_POST_EN] =3D &tdmout_a_sclk_post_en.hw,
> +	[AUD_CLKID_TDMOUT_B_SCLK_POST_EN] =3D &tdmout_b_sclk_post_en.hw,
> +	[AUD_CLKID_TDMOUT_C_SCLK_POST_EN] =3D &tdmout_c_sclk_post_en.hw,
> +	[AUD_CLKID_TDMIN_A_SCLK]	=3D &tdmin_a_sclk.hw,
> +	[AUD_CLKID_TDMIN_B_SCLK]	=3D &tdmin_b_sclk.hw,
> +	[AUD_CLKID_TDMIN_C_SCLK]	=3D &tdmin_c_sclk.hw,
> +	[AUD_CLKID_TDMIN_LB_SCLK]	=3D &tdmin_lb_sclk.hw,
> +	[AUD_CLKID_TDMOUT_A_SCLK]	=3D &g12a_tdmout_a_sclk.hw,
> +	[AUD_CLKID_TDMOUT_B_SCLK]	=3D &g12a_tdmout_b_sclk.hw,
> +	[AUD_CLKID_TDMOUT_C_SCLK]	=3D &g12a_tdmout_c_sclk.hw,
> +	[AUD_CLKID_TDMIN_A_LRCLK]	=3D &tdmin_a_lrclk.hw,
> +	[AUD_CLKID_TDMIN_B_LRCLK]	=3D &tdmin_b_lrclk.hw,
> +	[AUD_CLKID_TDMIN_C_LRCLK]	=3D &tdmin_c_lrclk.hw,
> +	[AUD_CLKID_TDMIN_LB_LRCLK]	=3D &tdmin_lb_lrclk.hw,

[Severity: Medium]
Should s7_audio_hw_clks[] omit the SCLK and LRCLK clocks for TDMIN_B,
TDMIN_C, and TDMIN_LB, or restore their missing pclk gates?

AUD_CLKID_TDMIN_B, AUD_CLKID_TDMIN_C, and AUD_CLKID_TDMIN_LB are omitted
above, while all 15 of their SCLK_SEL, SCLK_PRE_EN, SCLK_POST_EN, SCLK,
and LRCLK entries remain registered.

If those blocks do not exist on S7, these entries expose nonexistent clocks
backed by reserved registers (AUDIO_CLK_TDMIN_B_CTRL,
AUDIO_CLK_TDMIN_C_CTRL, and AUDIO_CLK_TDMIN_LB_CTRL), which CCF reads during
registration and may write in clk_disable_unused().

If any of those blocks do exist on S7, the omitted gate slots stay NULL in
s7_audio_hw_clks[].  meson_clk_hw_get() returns NULL for sparse entries and
clk_hw_create_clk() passes NULL through, so axg_tdm_formatter_probe() would
accept a NULL pclk past its IS_ERR() check and leave the gate disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-s7-audio-c=
lk-v1-0-3e46e97f5e82@baylibre.com?part=3D2
