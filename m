Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151815;
	b=cygwmh00+nMyJ2Z7JTTaugce8GlDS/NfCdPNa+Den+br0kxKRi777dqm4TclKJEkSHN4
	 LV9M1OMjsvY8JuL1qWyEQdzgJ3YGr3+NZCCmvNbfWw5lFeLKSUeNJ2oEdqBtxK+h/lBMH
	 H0wAQbtw8gCoFLYquff+dRWQ98qeebzdEpph+8aYXzwCq4FXyIFMHnMc3GZfTPywecukg
	 +nsTMh30QInpVaT78qdSiS4AY1IaHND+SlvisLDiU9LcJnmkAzrzBwhSELCQOfUTYG3Xd
	 9c13GQC6P/5wJAWh4xchZzABkAHAZXpDniFJFARJbve5z56DWQLStO2ciuLnqkj/Vtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151815;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jMMCv8FKfhVbUhCUps637tuTfWEIaezuxQ5kjoz0NY8=;
	b=gLDxuEOIRExQBbKX88AaY61TXyE1LLT9THIYfTl1y+l9B4cuqGBighqc3TUkSE/4tRVI
	 PYEexxdzrLHOv3KUPxuq394bpyIorxss8lvYTyUNXfzVNtG8SOWV/IR79spUIoI2cqSu5
	 lXUUMCeCJvpOWhgmHzUbSkSSd9vkiCA3zECHFZeKPzNHNgXiLHHVcQMHve9/oFTO0PXUU
	 R/vua4JRY5UI4x+BOs1UfhPb9z7Au79bI6vrcb+259OEkAPomDlaGGqw0i9sFKFzgiM0I
	 xksjjUMAH8aPeaaNNA6a4h7pstf/fYx+q/cSnYLBgwta5C8cV6CVL2ID14hSOtJxKiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvrKmej1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 523BC606A31D;
	Sun, 13 Dec 2026 08:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvrKmej1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C100C1F01562;
	Sun, 13 Dec 2026 08:50:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797151815;
	bh=jMMCv8FKfhVbUhCUps637tuTfWEIaezuxQ5kjoz0NY8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WvrKmej1c2jTZEm8JDCDP5EzDcQu+37frHg7M82C9I4IlGxMV9Wh5aRNcIXqxWFL4
	 Upsz70abUkMignzxzROTqE7K6x3OotYW5RyJmqBhiOiT6PqkhTOA0B1DsrO6iSfWuo
	 eJIGjTh7ZywmkziJTutd7qPwW0Kj91y1YSHl9UzhAR4eDMNNQ+PAOubVcAOz0lQYV7
	 6WiaphNV3QxddaPpciry761hlKDQyezhkzIZMcZ4HkGbb/ikHXPivXsYI26k7QXuYF
	 +TT/48hGUWxN+0olxZjAiWnAN72Bu0R8jQBFxsTkz1tvp0v9FaGoyM/xfkHFdhaI3/
	 StB2oKAmM+ylg==
Message-ID: <sashiko-outbox-266483@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] clk: mediatek: Add MT6983 basic clock support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-clk-v1-2-040b3aa93f07@yahoo.com>
References: <20261213-aries-clk-v1-0-040b3aa93f07@yahoo.com>
 <20261213-aries-clk-v1-2-040b3aa93f07@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:50:14 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] clk: mediatek: mt6983 shared PLL fixed factors propagate rate
  changes
- [High] clk: mediatek: mt6983 MSDC muxes propagate rate changes to
  shared msdcpll
- [Medium] clk: mediatek: mt6983 GPU bypass muxes propagate rates to
  shared PLLs
--

commit a542f7cc23defe5aa9c0db2321c8c6704e964d32
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

clk: mediatek: Add MT6983 basic clock support

This commit adds basic clock support for MediaTek MT6983, including the
apmixedsys PLLs, topckgen and vlpckgen muxes and dividers, and infracfg_ao
and pericfg_ao clock gates.

> diff --git a/drivers/clk/mediatek/clk-mt6983-topckgen.c b/drivers/clk/med=
iatek/clk-mt6983-topckgen.c
> new file mode 100644
> index 0000000000000..8b3a7c10db892
> --- /dev/null
> +++ b/drivers/clk/mediatek/clk-mt6983-topckgen.c

[ ... ]

> +static const struct mtk_fixed_factor top_divs[] =3D {

[ ... ]

> +	FACTOR(CLK_TOP_IMGPLL_D2, "imgpll_d2", "imgpll", 1, 2),
> +	FACTOR(CLK_TOP_IMGPLL_D5, "imgpll_d5", "imgpll", 1, 5),
> +	FACTOR(CLK_TOP_MAINPLL_D3, "mainpll_d3", "mainpll", 1, 3),
> +	FACTOR(CLK_TOP_MAINPLL_D4, "mainpll_d4", "mainpll", 1, 4),

[Severity: High]
Can peripheral clk_set_rate() calls reprogram the shared always-on PLLs
(mainpll, univpll, mmpll, and imgpll) through these fixed factors?

FACTOR() sets CLK_SET_RATE_PARENT, and the topckgen muxes and peripheral
gates also propagate rate requests.  When a peripheral driver calls
clk_set_rate() on a mux such as spi_sel, clk_factor_determine_rate()
scales and forwards the request to the parent PLL, shifting the
frequencies of active system buses like axi_sel and mem_sub_sel and
risking instability or lockups.

Using FACTOR_FLAGS(..., 0) on the shared system PLL dividers prevents
this, as in 327eeb6c240a ("clk: mediatek: mt8195-topckgen: Drop flags
for main/univpll fixed factors").

[ ... ]

> +	MUX_GATE_CLR_SET_UPD(CLK_TOP_MFG_REF, "mfg_ref_sel", mfg_ref_parents,
> +			     CLK_CFG_4, CLK_CFG_4_SET, CLK_CFG_4_CLR, 24, 2, 31,
> +			     CLK_CFG_UPDATE_0, 19),
> +	MUX_GATE_CLR_SET_UPD(CLK_TOP_MFGSC_REF, "mfgsc_ref_sel",
> +			     mfgsc_ref_parents, CLK_CFG_5, CLK_CFG_5_SET, CLK_CFG_5_CLR, 0,
> +			     2, 7, CLK_CFG_UPDATE_0, 20),

[Severity: Medium]
Should CLK_TOP_MFG_REF and CLK_TOP_MFGSC_REF drop CLK_SET_RATE_PARENT?

CLK_TOP_MFG_SEL_0 and CLK_TOP_MFG_SEL_1 use MUX_CLR_SET_UPD() with
mfg_ref_sel and mfgsc_ref_sel as their bypass parents, so GPU DVFS rate
requests propagate through these muxes into univpll_d6 and
mainpll_d5_d2 and can retune shared system PLLs.  Using
MUX_GATE_CLR_SET_UPD_FLAGS(..., 0) here matches clk-mt8189-topckgen.c.

[ ... ]

> +	MUX_GATE_CLR_SET_UPD(CLK_TOP_MSDC50_0_HCLK, "msdc50_0_hclk_sel",
> +			     msdc50_0_hclk_parents, CLK_CFG_7, CLK_CFG_7_SET, CLK_CFG_7_CLR,
> +			     24, 2, 31, CLK_CFG_UPDATE_1, 0),
> +	MUX_GATE_CLR_SET_UPD(CLK_TOP_MSDC_MACRO, "msdc_macro_sel",
> +			     msdc_macro_parents, CLK_CFG_8, CLK_CFG_8_SET, CLK_CFG_8_CLR, 0,
> +			     2, 7, CLK_CFG_UPDATE_1, 1),
> +	MUX_GATE_CLR_SET_UPD(CLK_TOP_MSDC30_1, "msdc30_1_sel", msdc30_1_parents,
> +			     CLK_CFG_8, CLK_CFG_8_SET, CLK_CFG_8_CLR, 8, 3, 15,
> +			     CLK_CFG_UPDATE_1, 2),
> +	MUX_GATE_CLR_SET_UPD(CLK_TOP_MSDC30_2, "msdc30_2_sel", msdc30_2_parents,
> +			     CLK_CFG_8, CLK_CFG_8_SET, CLK_CFG_8_CLR, 16, 3, 23,
> +			     CLK_CFG_UPDATE_1, 3),

[Severity: High]
Will clk_set_rate() on one MSDC controller retune the shared msdcpll for
sibling MSDC and UFS controllers?

MUX_GATE_CLR_SET_UPD() sets CLK_SET_RATE_PARENT on these muxes, and
msdcpll_d2 in top_divs[] also sets CLK_SET_RATE_PARENT via FACTOR().
When mtk-sd switches clock rates on one controller, the request
propagates to msdcpll (directly via msdc_macro_sel or through
msdcpll_d2), overclocking or underclocking other MSDC controllers and
ufs_sel and risking storage I/O failures.

Using MUX_GATE_CLR_SET_UPD_FLAGS(..., 0) on all four MSDC muxes avoids
this, as in f235f6ae59e5 ("clk: mediatek: Remove CLK_SET_PARENT from
all MSDC core clocks").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-clk-=
v1-0-040b3aa93f07@yahoo.com?part=3D2
