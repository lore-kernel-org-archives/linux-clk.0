Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674069;
	b=rWDfyJkwN/ND3dquqvVvsoa7C4gog7rU3QUPEZVcfBodFKh8my8CURmGHp2ns9oHVbie
	 hVkxL38gQivYTvvA9Igm/ysotebNVfs19x4A2jeduSagFvGvVbaFUt9O4CHiHjwaN0dSR
	 xFSvCa8wCbVQ2iPOHrTxTfImEUN6TPwvq9hPyOU2i73FAIDuKHG0n9mh+B1W/Jiv+dyMu
	 qxGHpiOppmKWL8AbRqJ5ZknShYiPdKSkYkjtKYnMu4WZUCskJaQC2jC+bxa3Zx9sysAtD
	 zDYTydmdxZxJkq76nr3ZUwLqZyMZeOxOR+EcVPTRt+78RcHeRJpxyWggaioJ9uG5ssQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674069;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=J4hIamb0OEoBWgVChUDCOTS65Z+k/jbxg62hiAH6A6c=;
	b=Ye0XEo4z9gPSJQA0wZoSRxpx1g8b7Fy3R1NZzLtJ37ZotWcSDltYOxdTJgJufY+lk7tE
	 V4v5Niaw7qy0mHSIcKb9qCwyF5ApC8GZnNWvD2v36cyH3RJw6qPYRF0CynoR651WbJebm
	 D5l10Q0qEMb/ch79tgrqiUHSujpgOeDMET0tqZIeN4jtMKHJx2phM9R/hFDJA33qelONm
	 243pMMcRRAbGeB2bQ2eQsQGBSnonxzfIsOsl1EFxpsq/mItzOC3J/v6WnLqyFVoLwsk8d
	 AwOKrqI1AopbK+5Zbam1QMUR91IDaqp9UPW+8Wnr72pHaUdbotImqkPG9VEr7PF63dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izx9lQXM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B7A6606A31D;
	Mon,  7 Dec 2026 20:07:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izx9lQXM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A5491F00936;
	Mon,  7 Dec 2026 20:07:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674068;
	bh=J4hIamb0OEoBWgVChUDCOTS65Z+k/jbxg62hiAH6A6c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=izx9lQXMDHxPKdQ+UvBHMv8TU2Ks4acsTyFE5COyVNigY3PuOYT6opAyUxFo43vy7
	 w9KhtUSbkQbGPRPrre8hXy9BnQZcBlzbf+WfoqC6eM3DkZKYQ3VP4aC3Va4CcgAggA
	 ixLFO9cYAHvPkfl+UzzVImrRxuHDTPZUUf4Xww8zmhb293twKNQgvGarEEgsekhTwf
	 FNaN67XO2YnGl7546Kv3HqBqwrTa4iABpdTW0PMfAwkUXE1uU+/yq3CdE+x9YOjcxS
	 mLT/T0aKKMgFgSkRnd9hOYz8OiOLeKKr9bBrPE7/PudCMMDMxkrN689o7U99GdWqpX
	 rQht7JjRWrXdw==
Message-ID: <sashiko-outbox-254973@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/19] clk: mediatek: Add MT6895 GPU PLL clock support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Letuchiy" <asalde.le1@gmail.com>
Cc: linux-clk@vger.kernel.org, mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261207-clk-mt6895-v1-11-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
 <20261207-clk-mt6895-v1-11-50b3bea13c96@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:07:47 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] clk: mediatek: mt6895: missing GPU mux bypass notifiers for
  mfgpll/mfgscpll
--

commit f3c9905b1c17e48a0483989b8393be281983bc3e
Author: Alexander Letuchiy <asalde.le1@gmail.com>

clk: mediatek: Add MT6895 GPU PLL clock support

This commit adds the MediaTek MT6895 GPU PLL clock driver registering mfgpll
and mfgscpll as separate platform clock controllers.

> diff --git a/drivers/clk/mediatek/clk-mt6895-mfg.c b/drivers/clk/mediatek=
/clk-mt6895-mfg.c
> new file mode 100644
> index 0000000000000..44606b2e864d6
> --- /dev/null
> +++ b/drivers/clk/mediatek/clk-mt6895-mfg.c

[ ... ]

> +#define MFG_PLL(_id, _name) {					\
> +		.id =3D _id,					\
> +		.name =3D _name,					\
> +		.reg =3D 0x008,					\
> +		.pwr_reg =3D 0x014,				\
> +		.fmax =3D MT6895_PLL_FMAX,			\
> +		.fmin =3D MT6895_PLL_FMIN,			\
> +		.pcwbits =3D 22,					\
> +		.pcwibits =3D MT6895_INTEGER_BITS,		\
> +		.pd_reg =3D 0x00c,				\
> +		.pd_shift =3D 24,					\
> +		.pcw_reg =3D 0x00c,				\
> +		.pcw_shift =3D 0,					\
> +	}
> +
> +static const struct mtk_pll_data mfgpll_plls[] =3D {
> +	MFG_PLL(CLK_MFG_AO_MFGPLL, "mfgpll"),
> +};
> +
> +static const struct mtk_pll_data mfgscpll_plls[] =3D {
> +	MFG_PLL(CLK_MFGSC_AO_MFGSCPLL, "mfgscpll"),
> +};

[Severity: High]
Can reprogramming mfgpll or mfgscpll via clk_set_rate() glitch the GPU
clock?

MFG_PLL() leaves .ops unset, so both PLLs use the default mtk_pll_ops.
On clk_set_rate(), mtk_pll_set_rate_regs() directly reprograms PCW and
postdiv and waits 20 us (PLL_STABILIZATION_DELAY) for the PLL to relock.

In clk-mt6895-topckgen.c, mfg_sel_0_sel and mfg_sel_1_sel use MUX_CLR_SET()
(which sets CLK_SET_RATE_PARENT), so GPU DVFS rate changes propagate to
these PLLs.  However, topck_desc registers no mux bypass notifiers to
reparent them to mfg_ref_sel and mfgsc_ref_sel during relock.

Leaving the GPU clocked by a relocking PLL risks clock glitches and GPU
hangs.  Because struct mtk_clk_desc only has a single mfg_clk_idx field,
supporting both CLK_TOP_MFG_SEL_0_SEL and CLK_TOP_MFG_SEL_1_SEL requires
extending mtk_clk_desc or registering both notifiers in a custom probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-clk-mt6895=
-v1-0-50b3bea13c96@gmail.com?part=3D11
