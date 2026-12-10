Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903604;
	b=HtcbN//LCv5APAcMBZjM6PfqwdF5I1Ji2PMonS+ZttQAC7MNU/aCnUQTFX65coLaD2wf
	 LzoM/6PYxQlIQozKaKf326IqX6j/WuhcWGSQXIvba2Ywt0IF1OeIXIU4P+GUhb3ackha2
	 3FlTjYIdi9u7yXftoL5WB7MKLH2/k4Lv6tUH5I0g+8qCVcX2K/wZ+A+KRDEYhhF2bcOYM
	 oInOPz4rExxt0ZsZHBIVObR9mfL7wsq/55zq/j4b1ZU0wRmLYHz6a6PH8Hp9SjhAUIrAE
	 x7uuBP34JlyRMRkRLOES4feQssuVR744qS8wlrOsy25Hnx1SK66qOmfBbs6q9IpTEJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903604;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8rqFxLVVN+iRBP0hAIhiOYfc1gTqvrEiZI6wOENi43o=;
	b=ddEps4RLtnGEwv2yfmrO7gXb+TFlW7MFGuMANLblDiC29bwIdMRhImj+VMXRD9vKCrWM
	 hXK5Bgj85Ig6/YLEVJB56PXDAnlp/8sAjagXUfj9YDUFRi2q71FTD8z47idjxD5DGoU+8
	 sKsj0ZzTnbc9VWD42f4xgtW6fM1h7tWffNK/oq8yS/VTsYHFHFU9ZIWx1IeX9Fk9wh+71
	 PgDTBeoTPiIB2PW9vfEXU3gYaW8n82e8/OltejKWyjE+jqMeB4ZRidQUdAPFlFlHSTgXM
	 5KQTnJGrBt4VvKqd7MjHxa+IA8rafSf1s2OciRGi9zaR7uBS+rRyxHyMf51qoHEPbcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gC1vHFeP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E32D606A33C;
	Thu, 10 Dec 2026 11:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gC1vHFeP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0B1E1F00936;
	Thu, 10 Dec 2026 11:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903603;
	bh=8rqFxLVVN+iRBP0hAIhiOYfc1gTqvrEiZI6wOENi43o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gC1vHFePFimI4aqJjS/8u47TdjFJnqbQhU3aObO+zIrYEKOIgF4T8wl8cAZNhakoI
	 LT0zdqoHkfD8Y8XGuqylqjNqJLSo/Cmk6OXHXMzHLil8aatZJuFsC6etsKpArjkmu4
	 ifIQwlktlUR97Z1WglSj5jyHUDpZSfhkIK7FudmdlzEJM5T0QlT3ahvARkj6VpER9z
	 a/XXyI8UPrKhOasJDCttGkSVSnSEYry6Q+wtly3yHrfEmYhxXrQpr+a7wPBmnXN3Pb
	 LOK+NBPtkQeZF2e7onHlD5IeF5Gttm3bHhD+oyswrzTIembHazKyzp/wnSr7IKKpR9
	 aCpLbBzt2VvXQ==
Message-ID: <sashiko-outbox-260953@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 10/14] clk: meson: meson8: Model the PLL
 pre-divider as a divider clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261210-meson_refactor_n-v4-10-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-10-c9c808b4a7ad@amlogic.com>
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
Date: Thu, 10 Dec 2026 11:53:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: meson: meson8b: single-entry prediv tables report 0 Hz
  for valid N
--

commit 7b37b750a8a70079107e1573066038bec716cd64
Author: Jian Hu <jian.hu@amlogic.com>

clk: meson: meson8: Model the PLL pre-divider as a divider clock

This commit replaces the embedded n pre-divider parameter in the Meson8,
Meson8b, and Meson8m2 PLL DCO clocks with separate divider clocks wired
as their parents, and updates the GP PLL parameter table accordingly.

> diff --git a/drivers/clk/meson/meson8b.c b/drivers/clk/meson/meson8b.c
> index bc029c6ab622d..41919e950a0bc 100644
> --- a/drivers/clk/meson/meson8b.c
> +++ b/drivers/clk/meson/meson8b.c

[ ... ]

> @@ -185,17 +201,42 @@ static struct clk_regmap meson8b_fixed_pll =3D {
>  	},
>  };
> =20
> +/* Force the pre-divider at 1 to minimize PLL jitter */
> +static const struct clk_div_table meson8b_pll_prediv_div_table[] =3D {
> +	{ .val =3D 1, .div =3D 1 },
> +	{ /* sentinel */ }
> +};
> +
> +static struct clk_regmap meson8b_hdmi_prediv =3D {
> +	.data =3D &(struct clk_regmap_div_data){
> +		.offset =3D HHI_VID_PLL_CNTL,
> +		.shift	=3D 10,
> +		.width	=3D 5,
> +		.table	=3D meson8b_pll_prediv_div_table,
> +		.flags	=3D CLK_DIVIDER_INVALID_ZERO,
> +	},

[Severity: Medium]
Can this single-entry divider table combined with CLK_DIVIDER_INVALID_ZERO
cause divider_recalc_rate() to report 0 Hz for valid boot-time pre-divider
settings?

Previously, meson_clk_pll_recalc_rate() divided by any non-zero 5-bit n
value (1..31).  With a table-backed divider, _get_table_div() returns 0
for any register value not in the table, which divider_recalc_rate()
converts to 0 Hz when CLK_DIVIDER_INVALID_ZERO is set.

If the bootloader leaves HDMI PLL, SYS PLL (meson8b_sys_prediv), or GP PLL
(meson8m2_gp_prediv with meson8b_gp_prediv_div_table) using any other
valid pre-divider value, the pre-divider, PLL, and downstream clocks will
report 0 Hz until reprogrammed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-meson_refa=
ctor_n-v4-0-c9c808b4a7ad@amlogic.com?part=3D10
