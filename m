Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434327;
	b=2VPhTRGwyN5TH3gAPjnT6aOMYwGL8Huz6ZxjX9s20GSHgdVg8A+Tc0IOmppuzseM3hcZ
	 jTiAE4fjdFWmKKyPKEn9xObZ0BB/ME4CbQUWR7b472c82efmygC+GwPiTJMWn2VD5skQq
	 nbsIOlxAryc91uIK1IE+PC+6sIchIhzjUcY96rPo3Y+fvuXtqS9rl7Kicoa40OehGWkrs
	 jW1/ZFQ0t3oUCvO3urP9Uoz5JJR+Y3qH5TafpINVGZJanjT5+KNFdhoKIqo9Dlmb8LNLm
	 afVKG363fdGsmKNYStMY+1hNXvuQU951UDXgTKD/jwXTN3RnP+P1cZIPNCDrcf43crQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434327;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cZZmLCoXNAw1/WcVhzLqUZxrilZZHaD3wkOStq529Xs=;
	b=E+AM5ijFZyOE/N8A2KHARytXAVRBgK+Iw1FHkJg4kxc5+9hcHdVhqHnrNkkJjYgMgaNW
	 9Vx6GpSqjdnYyKdM3ehbfb723dw8L1GVsSoWlcHeWuIo3RL3HZlL6SMTxHcUZKDTH1o5q
	 PEifRw4rjXnbimIQwqJp+3opZX4/fY5YnHYpvzYxzzkhcdZbizOdHn793QhkCHQBVolyE
	 yWrkOvZKcFoAt8jndjZ/PBW/h2BHNIEix21ZR/lGZzVb7jYOzClA9IVbJQ4m/ZaNU34rG
	 YNk6yJHRqRUV1Ytk+DN1NLNPhe/W2IAort8zQsBoUfnztMpAsqssz0KYicHDjjSAHwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XXEy5IeH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A631D606A31D;
	Wed, 16 Dec 2026 15:18:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XXEy5IeH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02F8F1F00936;
	Wed, 16 Dec 2026 15:18:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434327;
	bh=cZZmLCoXNAw1/WcVhzLqUZxrilZZHaD3wkOStq529Xs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XXEy5IeHYdMqlPBNQ5khXipziSBGgLYir/7+nLuE9afTKOc3avRb5Ps1DxOzxZ5F2
	 o750iEk5jt7ormFBLBcQ8+R2Anirrf1BNeUrtu0Z7rNwg4AknyMjmy6YFLDJESfL5t
	 7xuTZ3f8PzsbIAqp/NXgvGTwSIIeFht8SfkvKDDXHW77JGz5ahbO0ZSVK8hT1qar+I
	 rtsNbYMBmNj9BPCKZZLZ1XNoVAg5LfQ/UQtzBqvSS9GKR2JiH1/6ZC+beLoyTaU/DQ
	 ICAytrojtrndIUhv5D0YvlrC7MiPwwRKE2Nm2lUG3C7GVcVYfgXAsM3vEsLpZ0+vaF
	 V/X29MA+yDdWg==
Message-ID: <sashiko-outbox-273293@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] clk: qcom: add the main Global Clock Controller
 driver for Seca
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-seca-gcc-segcc-v1-2-005852d6ae90@oss.qualcomm.com>
References: <20261215-seca-gcc-segcc-v1-0-005852d6ae90@oss.qualcomm.com>
 <20261215-seca-gcc-segcc-v1-2-005852d6ae90@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 15:18:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: qcom: gcc-seca duplicates gcc-nord instead of sharing
  driver
--

commit 742c834b948d1df7bf6d3545011916fe7421f7c9
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

clk: qcom: add the main Global Clock Controller driver for Seca

This commit adds the main Global Clock Controller driver for the Qualcomm
Seca SoC in drivers/clk/qcom/gcc-seca.c and builds it under CLK_SECA_GCC.

> diff --git a/drivers/clk/qcom/gcc-seca.c b/drivers/clk/qcom/gcc-seca.c
> new file mode 100644
> index 0000000000000..574ef0f528e87
> --- /dev/null
> +++ b/drivers/clk/qcom/gcc-seca.c

[ ... ]

> +static const struct qcom_cc_desc gcc_seca_desc =3D {
> +	.config =3D &gcc_seca_regmap_config,
> +	.clks =3D gcc_seca_clocks,
> +	.num_clks =3D ARRAY_SIZE(gcc_seca_clocks),
> +	.resets =3D gcc_seca_resets,
> +	.num_resets =3D ARRAY_SIZE(gcc_seca_resets),
> +	.gdscs =3D gcc_seca_gdscs,
> +	.num_gdscs =3D ARRAY_SIZE(gcc_seca_gdscs),
> +	.use_rpm =3D true,
> +	.driver_data =3D &gcc_seca_driver_data,
> +};

[Severity: Low]
Could gcc-seca share drivers/clk/qcom/gcc-nord.c instead of duplicating it?

All 79 clocks, 9 GDSCs, 31 resets, parent maps, frequency tables, regmap
config, and clk_seca_regs_configure() are identical to gcc-nord.c.  The only
differences are omitting QUPv3 wrapper 3 and using two different critical
CBCR offsets (0x52488 and 0x5248c vs 0x52464 and 0x52468).

Keeping ~1,700 lines duplicated invites divergence and requires future fixes
such as PCIe pipe clock quirks or halt-check updates to be applied twice.
Other Qualcomm clock drivers share one file for near-identical SoCs, for
example gcc_hawi_probe() in drivers/clk/qcom/gcc-hawi.c handling both
qcom,hawi-gcc and qcom,maili-gcc, or videocc-glymur.c shared with Nord.

Note that include/dt-bindings/clock/qcom,seca-gcc.h renumbered
GCC_SMMU_PCIE_QTC_VOTE_CLK and GCC_TCSR_PCIE_BCR relative to
qcom,nord-gcc.h under the same macro names, so keeping compatible IDs or
separating the small lookup tables would let gcc-nord.c support both SoCs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-seca-gcc-s=
egcc-v1-0-005852d6ae90@oss.qualcomm.com?part=3D2
