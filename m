Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532552;
	b=K/zL+u55uRPCw/Fo1gDKwLLTeaKRe2BHaMljT7FHKQbGCrMN+tpJwSwI/jzloenQIhxH
	 EPSmRLtI59lsf9jY3DmAoJL0oAtmfDQwNu6WBbMS5+mEIvpPJoNHpec4k9GxbsKaLZxle
	 B9VN7sUNhEGhB8jgSJCnCqfZIUPFY2gJ0oLcrXsZc0Ml2wd+TSmvH2u+2v/dWeqWDnH6+
	 kcZyNRpgkto+RBtyp8lqzejXoNHXKVaiecSJUXI5X5WhYxY2CMxqt+lGvAM0k+FXE0Qk8
	 CRdKwSqqWDbjEy8kZHI4+Ud9wHJr3IWO5jcJhjbP7sGktY1w1PYxTJQqhyHesb6z9ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532552;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RRvbVFEjY2RraNkuKGEaDwbU7/BaiYJtLPX30D1VCxg=;
	b=DObZXshLBi/f1NQygkV+7DAwfAqiuQtd+7KtwTk7y4Ihb6i0lYQxxcQCisE1PzUSoINA
	 8CAZ7t76+2BJ/IhSC6rXXRy4Y18utNXFg/Yj4eJX81lj+JRjB7Ic93+ifwlLj6dnHtwn7
	 Vtt6dV/9TRidH3Bd2QY/O2CxkzWanjnlYd207GfZdSHvC1o2JJdL0MYpJZZ6BOlcypLEx
	 IMXshTMvHlfNJnE1wDVJ3R4cxudNFDU6/lVHd6F9MRNqFli7XtIcxA9uu3vG8oXXyPD/E
	 j4GL6BqMX6r6ywEY74bX1LVB1BEWpRhAUkzM5W1H7hgvK5hTyOn4X6gnv/DYJx97wMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gToM7KZs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05EE606A329
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 18:35:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gToM7KZs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 781281F000D9;
	Thu, 17 Dec 2026 18:35:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532552;
	bh=RRvbVFEjY2RraNkuKGEaDwbU7/BaiYJtLPX30D1VCxg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gToM7KZs0nrbmiMMSbyyck3rGvlIJJLFkEUR+71zbdxbPlAKk92DljLjMNsJ8uxNA
	 UjkWkUKQySWbzpZOlAeUkwLTHesINRNVwfztlcJsdnxVnsMwILPm85pzwC4JNsOI6k
	 9Jecro8IYbnwJ2IT5de/HAIYb7EZGJMA3a/dFg/3g5v8ShLwWuZOiYE1Ut0r9a9gUu
	 UY8fzN8IpdMqlreeAAYRroiH+LBFu2zo4MGjOrNoYS6JM/SJVMvnHgvqE+sfO4ItZc
	 D0NHN4aPjJFYTHNNMMON4zEBsHYlbBeVbveKeJdkKUv7+lDmoYc2BvXjkUzT/etqSw
	 RU4RwZRaUkvSA==
Message-ID: <sashiko-outbox-275928@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v3 08/11] clk: meson: gxbb: only expose vid_pll
 input 4 for vclk2_sel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261217-aml_pll_clock-v3-8-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
 <20261217-aml_pll_clock-v3-8-a4a73d5a8d9a@aliel.fr>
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
Date: Thu, 17 Dec 2026 18:35:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: meson: gxbb: omitting mux value 0 orphans vclk2_sel at
  probe
--

commit 09825895987e0110b76bb00a090edf0388b49486
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

clk: meson: gxbb: only expose vid_pll input 4 for vclk2_sel

This commit gives gxbb_vclk2_sel its own parent array and mux value table
omitting hardware input 0, so that clk_set_parent() selects input 4 for
gxbb_vid_pll instead of input 0.

> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
> index cd3bc460e042c..ae459a0badae1 100644
> --- a/drivers/clk/meson/gxbb.c
> +++ b/drivers/clk/meson/gxbb.c
> @@ -2077,11 +2077,24 @@ static struct clk_regmap gxbb_vclk_sel =3D {
>  	},
>  };
> =20
> +static const struct clk_hw *gxbb_vclk2_parents[] =3D {
> +	&gxbb_fclk_div4.hw,	/* hw value 1 */
> +	&gxbb_fclk_div3.hw,	/* 2 */
> +	&gxbb_fclk_div5.hw,	/* 3 */
> +	&gxbb_vid_pll.hw,	/* 4 */
> +	&gxbb_fclk_div7.hw,	/* 5 */
> +	&gxbb_mpll1.hw,		/* 6 */
> +};
> +
> +/* Input 0 is a duplicate of vid_pll (input 4), leave it out */
> +static u32 gxbb_vclk2_parents_val_table[] =3D { 1, 2, 3, 4, 5, 6 };
> +
>  static struct clk_regmap gxbb_vclk2_sel =3D {
>  	.data =3D &(struct clk_regmap_mux_data){
>  		.offset =3D HHI_VIID_CLK_CNTL,
>  		.mask =3D 0x7,
>  		.shift =3D 16,
> +		.table =3D gxbb_vclk2_parents_val_table,
>  	},
>  	.hw.init =3D &(struct clk_init_data){
>  		.name =3D "vclk2_sel",
> @@ -2091,8 +2104,8 @@ static struct clk_regmap gxbb_vclk2_sel =3D {
>  		 * vid_pll, fclk_div4, fclk_div3, fclk_div5,
>  		 * vid_pll, fclk_div7, mp1
>  		 */
> -		.parent_hws =3D gxbb_vclk_parents,
> -		.num_parents =3D ARRAY_SIZE(gxbb_vclk_parents),
> +		.parent_hws =3D gxbb_vclk2_parents,
> +		.num_parents =3D ARRAY_SIZE(gxbb_vclk2_parents),
>  		.flags =3D CLK_SET_RATE_NO_REPARENT | CLK_GET_RATE_NOCACHE,
>  	},
>  };

[Severity: Medium]
Can omitting hardware value 0 from gxbb_vclk2_parents_val_table orphan
vclk2_sel at probe?

At reset, HHI_VIID_CLK_CNTL[18:16] is 0 and nothing reprograms it before
registration.  __clk_core_init() -> clk_regmap_mux_get_parent() ->
clk_mux_val_to_index() then returns -EINVAL (truncated to u8), leaving
vclk2_sel and its downstream subtree orphaned with a NULL parent and 0 Hz.

With CLK_SET_RATE_NO_REPARENT, clk_round_rate() or clk_set_rate() before
an explicit clk_set_parent() returns 0 instead of reparenting.  Even after
meson_venci_cvbs_clock_config() writes 4 directly, CLK_GET_RATE_NOCACHE
recalculates from the cached NULL parent, keeping clk_get_rate() at 0 Hz.

Migrating HHI_VIID_CLK_CNTL[18:16] from 0 to 4 in init_regs or a clock
init callback would avoid orphaning vclk2_sel at probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-aml_pll_cl=
ock-v3-0-a4a73d5a8d9a@aliel.fr?part=3D8
