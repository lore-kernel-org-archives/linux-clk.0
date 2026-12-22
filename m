Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973262;
	b=1AYtFYsCc6VEi1u/7bNMX0dveG3XfLKxUSTOP3CTcxY6yRteRVAJVh/RALymwF8I/j22
	 d25QyV876308vJVIWfZUH+O0enH+ZNms5lDZGe/30lB4B70IoXjT0+VvOw6DxA4S2It89
	 Oh+cCDMsj1W8W6Ez+cE9NA96yeh16JMSq3+QtwNd5LDi0Fns0aPN6aU/IKFrhJGigOy12
	 oIimns5kCZur15l+7+U667H0v/mnaTQw7SiA7U5+XF9FklJEpiEc2vk3Ghsyg6VWcxxzA
	 Mmay5Wk3HiNSHCj4l1N2Li65Bf9LUH36vJbac1aXOWnTQYkLz/N5m6NCUhrgqzazsXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973262;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pPo15jwdP3ERov4w/ZnsKwnJ00J6+6WwhkWCsl2wS44=;
	b=jrDgA1Ukez3GkxDKzv27shHRSpUJUODQx6uOw+t+6RXn+im6IIoO/is7jExsAVGEHeIH
	 OOKSu+BMJQwzbBZyijq58iqDhcQ74GH0AriDt38doWtf3EGvht4TzgxNRL9kKBjRl9tb8
	 pPaJlp2QqA3Sf8tVIxLZVmeChgCZCW/qAUPHKWh3juxw81s4P2ZlmzUhOg+19615QpMuk
	 y7XtX/prdW4maAompte7FcCgMG4eZ9WnS5xm+Tb9LX0WAXZtBfZ0fjr7EORZu2tFpFizA
	 QbKo7d9sMLPzm3koRp3tP78VKbOBiC1/Fyz/jmyAiYdQOMFioRlCceOPiRRAKQfdIeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1xX0qqt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA945606A31A
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 21:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1xX0qqt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 605491F000D9;
	Tue, 22 Dec 2026 21:01:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973262;
	bh=pPo15jwdP3ERov4w/ZnsKwnJ00J6+6WwhkWCsl2wS44=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R1xX0qqt45CVlpCQlfodGHz6l2wDS339f5jZsYAn370FXZysYVLddI/CljTl2ELVm
	 lQ5V3LD8iGlxj5VD2TLE3FVWOo+1dk+3umxRopooxfLkVZHnWxqf5y69YZ87nIe1le
	 9b5MNZ9dtHYc20U9DsGZsyo3AF3viL1ltAlIRVu3FfVXoYYq3b7NR3Qwx3rg3hXmj6
	 glyT5ErhTuvcM/5l4DzewykmbZqRZSwI5Vg+lc8xJPx2BBe6sYfgmZ16+JvkwqP9Tu
	 45mz/pGcrt3zUD1oisgx15ceut9jmzmus9aw09RwK6Ox07hF4wkq7Ay7MGf1hqvdq2
	 dB5LoBO1dzcbg==
Message-ID: <sashiko-outbox-284987@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 08/13] clk: meson: gxbb: only expose vid_pll
 input 4 for vclk2_sel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261222-aml_pll_clock-v4-8-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
 <20261222-aml_pll_clock-v4-8-ea35e7707803@aliel.fr>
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
Date: Tue, 22 Dec 2026 21:01:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: meson: gxbb: omitting mux value 0 orphans vclk2_sel at
  probe
--

commit 73e06c27fce96f930d09811586367cd5455b80ac
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

clk: meson: gxbb: only expose vid_pll input 4 for vclk2_sel

This commit gives gxbb_vclk2_sel its own parent array and mux value table
that omit hardware input 0, so clk_set_parent() selects input 4 for vid_pll.

> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
> index b23aa413ba9ab..09850160d7a5f 100644
> --- a/drivers/clk/meson/gxbb.c
> +++ b/drivers/clk/meson/gxbb.c
> @@ -2082,11 +2082,24 @@ static struct clk_regmap gxbb_vclk_sel =3D {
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
> @@ -2096,8 +2109,8 @@ static struct clk_regmap gxbb_vclk2_sel =3D {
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
Does omitting hardware value 0 from gxbb_vclk2_parents_val_table orphan
vclk2_sel at probe when HHI_VIID_CLK_CNTL[18:16] is at its reset value of 0?

Neither gxbb_clkc_data nor gxl_clkc_data defines init_regs to migrate
HHI_VIID_CLK_CNTL[18:16] away from 0 before clock registration.  During
probe, clk_regmap_mux_get_parent() calls clk_mux_val_to_index() with 0,
which returns -EINVAL and gets truncated to a u8 larger than num_parents.

__clk_core_init() then puts vclk2_sel and its downstream subtree on
clk_orphan_list with a NULL parent and 0 Hz rate.  With
CLK_SET_RATE_NO_REPARENT set, clk_set_rate() cannot reparent it out of
orphan state, and clk_prepare_enable() will not propagate to gxbb_vid_pll.

Even after meson_venci_cvbs_clock_config() writes input 4 directly via
regmap, CLK_GET_RATE_NOCACHE recalculates against the cached NULL parent,
leaving vclk2_sel stuck orphaned at 0 Hz.  Migrating HHI_VIID_CLK_CNTL[18:1=
6]
from 0 to 4 in init_regs or a custom init callback would avoid this on boot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-aml_pll_cl=
ock-v4-0-ea35e7707803@aliel.fr?part=3D8
