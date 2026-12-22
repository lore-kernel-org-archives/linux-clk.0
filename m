Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973689;
	b=R5A7pqu0NrMPEXA4HQtGA6vK6BCLtVwSIG1Zfk+rdOKg2qOoS1pl6eWWQs8vD41pPH+G
	 SNurNfXcC8Tbc47/FbVA7QAszlmehgnU7OkVyJ/wGi4KLY88/H7S0OZ88btQZcygf2+YY
	 JF1VmRwa0y8G/i04QFtk5oy7uiHE5/qkzIIKk5t5DTeFsyUaPwBXQ/7P48cI1td7AJTzV
	 nTOeDiGJSrDiwbR4IdlqqmVzQ8aY1TNWhgD5YcV/aO47VGFrXMZLLKLBBpiBtK+50F0x0
	 zHp1/vbUSZsYon3TklnsLscF6zWIwRPV+lHfUo/3eIa4hbnoSet7PgfRDRObA3kaeqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973689;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1R+eQMMDOX5lSn8VVSrO9Y7w8trplkVS/F2I+GXMCRY=;
	b=QyHH5IPFbKUwrj/+43tD/36jWIyDs+Gikbkiru521DImlKVk2UwRIeQnzzOMsXZOdqzw
	 ipGcHUdR2zev2otWDWjg1Vif25Gbrvcj3KSz9f8ixRwzM8HwX4i2SM85+hbbUbiuyy7pq
	 4yVOsbxCjJI+FqOBOqJ4V1GQXCObu/KOGRNsBJJmW/G6aTu/8+69nM+bhm0q6k8uWocCv
	 ZhxwUC35X3DQ3LvMpVolXykiy+e74ZfDwYTo+nYjBnkzLEX01L41mJnJ64qnhdUEEGx74
	 M+aQGfBVKUKlts/2qmT9kCF2sOdr+S9Cb1ARAr9hQUVdtJlEDOkeqXfF3ZbDJKpTGxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bp8L6Jqp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA204606A31A
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 21:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bp8L6Jqp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C3DF1F000D9;
	Tue, 22 Dec 2026 21:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973689;
	bh=1R+eQMMDOX5lSn8VVSrO9Y7w8trplkVS/F2I+GXMCRY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bp8L6JqpTNFxRNp4OjGeYGtGa0ltyksvd+QQsHFRxyL9DBCV500O22ofWt31tAa8E
	 Zp4QbQs6AVjrPN2UsQNPoDQ21DjVUWeIwPo4klIF7OQdPgtqgYldnRBGYWaxYWj6Ps
	 z17dL51a62jyG3wy+qL5twAebHZmVyOpzLzv/Z8Mzw5Ls4rWtae8RknASLh+qvEuwR
	 GH50plhujpRjruIidE42plvAh2kEDUVOP4INpCwnDXyhVKQF2nvTyzhtd2AVGYhfFc
	 zL4YXHg+MTH4Fq88IKy5yobSjaN+quQOxaS6w3lFq5UduSC5AYJAh2IG2ymS9rB6JJ
	 mXR+KDQxkBM4A==
Message-ID: <sashiko-outbox-285007@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 06/13] clk: meson: gxbb: enable rate setting for
 vid_pll_div
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261222-aml_pll_clock-v4-6-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
 <20261222-aml_pll_clock-v4-6-ea35e7707803@aliel.fr>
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
Date: Tue, 22 Dec 2026 21:08:09 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] clk: meson: gxbb: live reparenting of vid_pll_sel without
  CLK_SET_PARENT_GATE
- [Medium] clk: meson: gxbb_vid_pll_div may pulse preset with hdmi_pll
  disabled
- [Low] clk: meson: gxbb: commit message contradicts diff on vid_pll
  flags
--

commit 76a42dd84aa0fb07c7789d0e0bd4362438bd46b3
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

clk: meson: gxbb: enable rate setting for vid_pll_div

This commit switches gxbb_vid_pll_div to meson_vid_pll_div_ops, defines its
preset bitfield, and updates the clock flags on gxbb_vid_pll_div and
gxbb_vid_pll_sel.

> Add CLK_OPS_PARENT_ENABLE and CLK_SET_RATE_GATE to make sure vid_pll is
> disabled and its "hdmi_pll" parent is enabled.

[Severity: Low]
Does the commit message match the diff?  The code sets
CLK_GET_RATE_NOCACHE | CLK_SET_RATE_GATE on gxbb_vid_pll_div without
CLK_OPS_PARENT_ENABLE, and also adds CLK_MUX_ROUND_CLOSEST and drops
CLK_SET_RATE_NO_REPARENT on gxbb_vid_pll_sel without mentioning those
changes.

> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
> index 4d692c28f452c..b23aa413ba9ab 100644
> --- a/drivers/clk/meson/gxbb.c
> +++ b/drivers/clk/meson/gxbb.c

[ ... ]

> @@ -1995,7 +2000,7 @@ static struct clk_regmap gxbb_vid_pll_div =3D {
>  			.index =3D -1,
>  		},
>  		.num_parents =3D 1,
> -		.flags =3D CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
> +		.flags =3D CLK_GET_RATE_NOCACHE | CLK_SET_RATE_GATE,
>  	},
>  };

[Severity: Medium]
As reported by Chuan Liu on RFC v2 [1], can meson_vid_pll_div_set_rate()
pulse preset while hdmi_pll is disabled?

CLK_SET_RATE_GATE forces callers to unprepare gxbb_vid_pll_div (disabling
hdmi_pll) before clk_set_rate().  Without CLK_OPS_PARENT_ENABLE,
clk_change_rate() leaves hdmi_pll stopped during set_rate(), and
meson_vid_pll_div_ops has no enable callback to re-latch preset later.

Pulsing preset while hdmi_pll is stopped can prevent the cyclic shift
register from latching the new divider, leaving vid_pll_div stuck low or at
a stale rate.

Simply adding CLK_OPS_PARENT_ENABLE would cause clk_disable_unused_subtree()
to toggle hdmi_pll and defeat CLK_IGNORE_UNUSED on gxbb_hdmi_pll_dco and
gxl_hdmi_pll_dco; latching preset in an enable callback after hdmi_pll is
running would avoid this.

[ ... ]

> @@ -2026,7 +2032,7 @@ static struct clk_regmap gxbb_vid_pll_sel =3D {
>  		 */
>  		.parent_data =3D gxbb_vid_pll_parents,
>  		.num_parents =3D ARRAY_SIZE(gxbb_vid_pll_parents),
> -		.flags =3D CLK_SET_RATE_NO_REPARENT | CLK_GET_RATE_NOCACHE,
> +		.flags =3D CLK_GET_RATE_NOCACHE,
>  	},
>  };

[Severity: Medium]
Can dropping CLK_SET_RATE_NO_REPARENT without adding CLK_SET_PARENT_GATE
allow live reparenting of gxbb_vid_pll_sel while vid_pll is enabled?

CLK_SET_RATE_GATE on gxbb_vid_pll_div only propagates rate protection upward
via clk_core_rate_protect() to hdmi_pll, not downward to gxbb_vid_pll_sel.
Calling clk_set_rate() on vid_pll while it is enabled can then switch
VID_PLL_BYPASS while VID_PLL_EN is asserted, glitching the video PLL output.

Separately, because gxbb_vid_pll carries CLK_IGNORE_UNUSED, CLK_SET_RATE_GA=
TE
on gate-less gxbb_vid_pll_div only checks software prepare_count and does n=
ot
ensure hardware VID_PLL_EN is disabled before meson_vid_pll_div_set_rate()
runs.

[1] https://lore.kernel.org/r/bb4e217b-4c82-4eec-807b-696f7c1a88bb@amlogic.=
com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-aml_pll_cl=
ock-v4-0-ea35e7707803@aliel.fr?part=3D6
