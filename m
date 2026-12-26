Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308795;
	b=11hc9Hxh6CZGA7JNzPK2Hz0V4eeKXlpKXSvdLW19LUnvS3O0OD8yXoXoiHIMAqW50DFn
	 CNUkWfv8Ii7HVSucQfPoTuyIqShDYQwaT31aW6efXDUUaX/znqxQ6ishBTV7zN3RA2f7Y
	 B63YXL016TPUWVTXuRp7fTleQ5HLY2XjEd4dtumwN8MGhLYO1yj/lWPfRd2GPJUy5qSun
	 Cx7dGOS3fNAaVfjSNCYka7OhKz1q+3hcTDF5qT38e6BvAr/cAnS4A656+XKjM450hsUB7
	 tl+NuTDjldiZlPwhjX8hDmbmoBELy/s3JcJ/yvi0MEl1N2QZ3OOndiw512AJz94FvSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308795;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d+UzyDOuEVat3EX8Po+R38tVfnZ6Alpc49iwypXQ0t8=;
	b=ZubSiJBjMGKCYhcm1E2Iq99mNqlojuaUuZLP2CyHa87XYjxjTYteOIYqxe8UUIqyZcuM
	 b4h1CHDlnfF2ClR9sIRmBduD1lgQ+S8o6n7nMQuJYiuJTe4pOPUoJ3mr/RMiy1mPhVvG0
	 XVWkzD1rfwDGRL8/loFUw4WQRvuzHahYvTBRB65gFfpJl58LPzonRbj2pk3mGgSE3BVGU
	 6NEXQEXfaW0kXemowgKPC1PvF3w0ylfXETwY76sC9gBApuFp0Mf1yqLVfklZMp3XG+T0X
	 RsQU6lSNGmKRnA9Ncf4BADBcWaJWinbNctPdWq1Cu4qx6ckUP0hcNAeuyn+hSwpUEww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awgcRWcV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16758606A31A;
	Sat, 26 Dec 2026 18:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awgcRWcV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DEFD1F000D9;
	Sat, 26 Dec 2026 18:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798308794;
	bh=d+UzyDOuEVat3EX8Po+R38tVfnZ6Alpc49iwypXQ0t8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=awgcRWcV6zD+376dt300SvBjM3ZXwXkJqolTxMRa0PDd9uij3GPBfF3wIUhl2Ulpp
	 E9KPLY4WydxxfupBWGkUcFhYGVoSdk5vkq8ED3eGOtmnWjiqtgosBaZkDQVi9tWz8u
	 t3cEn/MWWbi+18YaLDLKKHjl/rFZ5eJa3KXnilhJn37iPOU36lHoatjq/ZwOfHcd9U
	 nP8r3He8H26cpRoDW8sM4JRJlWFYXjWI2bjlfVWuM+nk9MyeIt+P2M8D7/QaAxUx42
	 Gu9kLBQ/RXaKp+fQEyT3MaB1lFVR/ZDwFYQnAtP/bBIsGHJ7RlzjN2N8f5gjBnOO6F
	 dRvfew86GlC8A==
Message-ID: <sashiko-outbox-289146@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] clk: qcom: clk-rcg: Round up divider in clk_rcg_esc
 ops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Kong" <0x200kb@gmail.com>
Cc: linux-clk@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261227-lumia-03-clk-rcg-dsi-v1-2-92ddf380ee8b@gmail.com>
References: <20261227-lumia-03-clk-rcg-dsi-v1-0-92ddf380ee8b@gmail.com>
 <20261227-lumia-03-clk-rcg-dsi-v1-2-92ddf380ee8b@gmail.com>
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
Date: Sat, 26 Dec 2026 18:13:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] clk: qcom: clk_rcg_esc_set_rate() inflates div and silently
  fails at max
- [High] clk: qcom: clk_rcg_esc_determine_rate() rejects
  dsi_calc_clk_rate_v2() rates
--

commit 6c04ec01201c1fb64dd762eaa232ec998bd463e4
Author: Bin Kong <0x200kb@gmail.com>

clk: qcom: clk-rcg: Round up divider in clk_rcg_esc ops

This commit switches clk_rcg_esc_determine_rate() and
clk_rcg_esc_set_rate() from truncating division to DIV_ROUND_UP() when
computing the pre-divider.

> diff --git a/drivers/clk/qcom/clk-rcg.c b/drivers/clk/qcom/clk-rcg.c
> index 4c47e8b85dfd1..97d9c0077e684 100644
> --- a/drivers/clk/qcom/clk-rcg.c
> +++ b/drivers/clk/qcom/clk-rcg.c
> @@ -691,7 +691,7 @@ static int clk_rcg_esc_determine_rate(struct clk_hw *=
hw,
>
>  	src_rate =3D clk_hw_get_rate(req->best_parent_hw);
>
> -	div =3D src_rate / req->rate;
> +	div =3D DIV_ROUND_UP(src_rate, req->rate);
>
>  	if (div >=3D 1 && div <=3D pre_div_max) {
>  		req->best_parent_rate =3D src_rate;

[Severity: High]
Can this break DSI link setup for dsi_calc_clk_rate_v2()?

The only in-tree users of clk_rcg_esc_ops are dsi1_esc_src and dsi2_esc_src
(pre_div_max =3D 16).  In drivers/gpu/drm/msm/dsi/dsi_host.c,
dsi_calc_clk_rate_v2() computes esc_clk_rate =3D byte_clk_rate / esc_div wi=
th
truncating division and passes that rate to clk_set_rate().

When byte_clk_rate is not divisible by esc_div, DIV_ROUND_UP() rounds up to
esc_div + 1.  At esc_div =3D=3D 16 this returns -EINVAL and regresses DSI l=
ink
bring-up; for smaller esc_div it programs a slower clock than the rate
passed to msm_dsi_dphy_timing_calc().

dsi_calc_clk_rate_v2() would also need to stop passing a floor-truncated
rate (for example, using DIV_ROUND_UP(byte_clk_rate, esc_div)).

> @@ -728,7 +728,7 @@ static int clk_rcg_esc_set_rate(struct clk_hw *hw, un=
signed long rate,
>  		}
>  	}
>
> -	div =3D parent_rate / rate;
> +	div =3D DIV_ROUND_UP(parent_rate, rate);
>
>  	if (div >=3D 1 && div <=3D pre_div_max) {
>  		f.pre_div =3D div;

[Severity: High]
Will clk_rcg_esc_set_rate() inflate div and silently fail at pre_div_max?

clk_rcg_esc_determine_rate() still computes req->rate =3D src_rate / div wi=
th
truncating division.  When src_rate % div !=3D 0, DIV_ROUND_UP(parent_rate,
rate) here computes at least div + 1 instead of recovering div.

When div =3D=3D pre_div_max (16 on MSM8960) with a remainder, this computes=
 17
and returns -EINVAL without updating ns_reg.  Because clk_change_rate()
ignores the return value of ops->set_rate(), clk_set_rate() silently
succeeds while leaving the hardware divider stale.

For smaller dividers, this programs a lower rate than determine_rate()
reported, breaking PRE_RATE_CHANGE/POST_RATE_CHANGE notifier symmetry on
repeated calls.  Rounding req->rate up with DIV_ROUND_UP_ULL() (as in
divider_determine_rate()) would let set_rate() recover the same divider.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-lumia-03-c=
lk-rcg-dsi-v1-0-92ddf380ee8b@gmail.com?part=3D2
