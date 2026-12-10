Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904014;
	b=epITr5fQv0O90TPYH1A5p0jLgu+iSpHXIKSTnQJCS+oGrc9IQEVMuWY5iELEstMomyis
	 EVi9v3Wa4OeA4HQ+uQV6Vs0/xxObv4cNHrepTEK1VAJwif/u+0/5a5UwF020LOmrX1ANF
	 7qlKZ+SSklpU36XBKIUxYMUnLK69W3lG78N5XwpEhgsfqJau2gWMcmDWrWSLNIXU0FduZ
	 Shmlyy+f1/fWglCx0MsYQH3I8+8yxXO+nNiNrFXFhKIPSUb5z1sk1JndnKrP8SNYL3/UN
	 1ZhULCvh0lOu8jyVSQAl9hq0ikMp8SUnU/JvTWh5Qy/0VmKyKxlIlyEGmwDOQ5mKynw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904014;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UHCdB29zbCJbO2g12KM1q8FcTFNkwRkkC4scU1e6+3g=;
	b=yaIsHdEQi+rbdLlpjVOvOeianT1NaGKYrkRyBtBtviGF6n5T8CpquWquh3El4oXvnovZ
	 9wzbVVH1tXazq2K8kc9ERosOG0VAyim4jsrnVfjkW4C3D7rv8rfep3jjQlCOKqnZpbTFf
	 4I7ZZUed3oiLd6VTvy5D+5oP4Wp26nLIeBlrz3L+mHhuyyaP3XH+OlkzhVV9BfWUhilbE
	 FNLQeHa9oypC70xjHQgz7X3nRSPw66MeY463AleuZkHl0BNTQb2QtfdV1/0A/OzI6K27Y
	 3x8I7GA+LUde32ptsqvM/jlyAXeQKLdax6rluYdcUNSaqFlGs5uXK/UuBKPuET0Pc0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrhEkqst;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E5A9606A339;
	Thu, 10 Dec 2026 12:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrhEkqst
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC5471F00A06;
	Thu, 10 Dec 2026 12:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904014;
	bh=UHCdB29zbCJbO2g12KM1q8FcTFNkwRkkC4scU1e6+3g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TrhEkqstqw9Jwry124RQ107wCsVEFLSdgEWMVUNHSDXw1XYx8iglY9hSRO9BAFw31
	 c9+9ca8cnMc7sAR03tEfo1lFNyCQ/hWiPpkfU0qIcUlM5TC4t0aGr7nMDt7cK4DPLJ
	 ddrXJxSO3zSstfZ8Y2sWfsDuLL5ICcnDzVWspUPcPyQ8SLibrvjgnWDN+NkQFOnQJD
	 fEJLWZZG/+VNsgLAL0PNCUNt+jDgR290kT7J39cvXER/XUOgFfLFeAQciyu9Lr+A7f
	 KyWEUvHi45+GDcjbySVHVp4eX6ClTJN1hbufpnn+1nn/0w70+zFa1Dogz/d0CKhFTZ
	 KogSR2nKe/LLQ==
Message-ID: <sashiko-outbox-260967@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 13/14] clk: meson: t7: Model the PLL pre-divider
 as a divider clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261210-meson_refactor_n-v4-13-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-13-c9c808b4a7ad@amlogic.com>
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
Date: Thu, 10 Dec 2026 12:00:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: meson: t7: stale 0 Hz rate on t7_pcie_prediv without
  CLK_GET_RATE_NOCACHE
--

commit 475385efb759c7c0a82344aa98201ea403b5eccd
Author: Jian Hu <jian.hu@amlogic.com>

clk: meson: t7: Model the PLL pre-divider as a divider clock

This commit replaces the PLL n pre-divider parameter on Amlogic T7 PLLs
with standalone divider clocks and makes each pre-divider the parent of
its PLL DCO.

> diff --git a/drivers/clk/meson/t7-pll.c b/drivers/clk/meson/t7-pll.c
> index 0a622f45fa368..ac6a3c0340488 100644
> --- a/drivers/clk/meson/t7-pll.c
> +++ b/drivers/clk/meson/t7-pll.c

[ ... ]

> @@ -292,6 +340,24 @@ static struct clk_regmap t7_hifi_pll =3D {
>  	},
>  };
> =20
> +static struct clk_regmap t7_pcie_prediv =3D {
> +	.data =3D &(struct clk_regmap_div_data){
> +		.offset =3D PCIEPLL_CTRL0,
> +		.shift	=3D 10,
> +		.width	=3D 5,
> +		.table	=3D t7_pll_prediv_div_table,
> +		.flags	=3D CLK_DIVIDER_INVALID_ZERO,
> +	},
> +	.hw.init =3D &(struct clk_init_data) {
> +		.name =3D "pcie_prediv",
> +		.ops =3D &clk_regmap_divider_ops,
> +		.parent_data =3D &(const struct clk_parent_data) {
> +			.fw_name =3D "in0",
> +		},
> +		.num_parents =3D 1,
> +	},
> +};
> +
>  /*
>   * The T7 PCIE PLL is fined tuned to deliver a very precise
>   * 100MHz reference clock for the PCIe Analog PHY, and thus requires

[ ... ]

> @@ -345,10 +406,11 @@ static struct clk_regmap t7_pcie_pll_dco =3D {
>  	.hw.init =3D &(struct clk_init_data){
>  		.name =3D "pcie_pll_dco",
>  		.ops =3D &meson_clk_pcie_pll_ops,
> -		.parent_data =3D &(const struct clk_parent_data) {
> -			.fw_name =3D "in0",
> +		.parent_hws =3D (const struct clk_hw *[]) {
> +			&t7_pcie_prediv.hw
>  		},
>  		.num_parents =3D 1,
> +		.flags =3D CLK_SET_RATE_PARENT,
>  	},
>  };

[Severity: Medium]
Can t7_pcie_prediv stay stuck at a cached rate of 0 Hz after the PCIe PLL
is enabled?

t7_pcie_pll_dco uses meson_clk_pcie_pll_ops, which runs meson_clk_pll_init()
only on enable rather than at probe time.  If PCIEPLL_CTRL0 bits [14:10]
start at their reset value of 0, CLK_DIVIDER_INVALID_ZERO makes
t7_pcie_prediv cache a 0 Hz rate at probe.

When meson_clk_pcie_pll_enable() later writes t7_pcie_pll_init_regs
(setting PCIEPLL_CTRL0 to 0x140c04c8) directly to hardware, cached rates
are not refreshed.  Without CLK_GET_RATE_NOCACHE on t7_pcie_prediv, its
rate stays 0 Hz and t7_pcie_pll_dco and its children recalculate to 0 Hz.

In addition, CLK_SET_RATE_PARENT on t7_pcie_pll_dco has no effect because
meson_clk_pcie_pll_ops defines no .set_rate callback and t7_pcie_pll_dco
has neither .range nor .table.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-meson_refa=
ctor_n-v4-0-c9c808b4a7ad@amlogic.com?part=3D13
