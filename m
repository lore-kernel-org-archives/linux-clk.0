Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183194;
	b=mD1aL5u7Hxx99bvebGB3kuA2PkLv277psuj/qdVaF8/0LG6lOQrwNqaFOCLVJZqIjeNB
	 K/otMQVjVFGPVzS5aE86fygKbuxnZfNxrxfmR7kNkdX6aNEuSVKI8Mc8n5XTeO6vV90vy
	 ZnqZ3218ep4vb+e0YxCSR+BaDOs8eO+oANgvnOuMhWBlz46qR2hmn8H/bm6t5qKF8D3At
	 uh/LKKfUxjn0I81dZV/vll4NRIQ5hswCNwzMLNXdVm45xxSBhYzer7RT6zcU978NcbAUL
	 4DmTKddw16+Qs183SRf0xl/fWqyokeV4utMamDxtycqKikMrgb0MrjOdyDPc1648IIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183194;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l1V7ZCKDM4Kbfvjunrrl7r5Mlaz7M4siM6x44pxDP1A=;
	b=J54Kce52fa9c8puUmX/A0HtL+iTEAajx9hF/ZxVPDwRbJ8sTKSEGvrsGpR/hSr+cH3hv
	 pRpiFVYn06MQ8HJb3M8mVl+OLCEQLROZ/ZR+zOF+6eW14zbH6ZGB857ioc/Se/0ALD+zw
	 yaHXPZ5++k/0eMNg112FJ1wbmzkZ+g/4n0kuagi7ZUOT5YfNsQ+lC4cKCKayyNxUq5pak
	 Sv7tVzOtdXpJlVRlfDaTBmIN3hzfx58g05nZSCHmuhjGpmpcmsjWdcKinee3dreQWwpne
	 EyxVHpz7QJ7JXl4wAMRRBvZjf2LyvK6qUhRmw/H+hOjftAQzQKfsCIwroXkXceVi2iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mRk3hEnx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D52C9606A31D
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 17:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mRk3hEnx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EE611F00936;
	Sun, 13 Dec 2026 17:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183194;
	bh=l1V7ZCKDM4Kbfvjunrrl7r5Mlaz7M4siM6x44pxDP1A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mRk3hEnxB0rOQkVJ8MBZqVXzAhqnRdhl8SVExkPcWw8bDOQcgGMaf1XQrbPVR1mTn
	 uzvq1CQAqyXDq7evOsoYT4ehoQkwZgDetUl1UCG+S9RO46ay8NdZM3+UqQR8X2N/cs
	 JDisMUNMeUltE3jO37r1S4cBVdVlX0bZmScsVfwdDBn5NmOkTLpxNsYwG/YWD3Zhpu
	 gemNx/StOIpqAOzVPcXh8+zAHU8e8I7z4b7gwjRYDxvTkpsLyOT3WOaEIMTebeewSn
	 hpmvR6kQwwcbpe6O/f44Z9ETt+bpwqNjHvLJL48ArlGg1wNCkzIy+tn75PC58hDs9p
	 430UchS7OnkuQ==
Message-ID: <sashiko-outbox-267091@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] clk: qcom: dispcc-sm8550: do not park the MDP RCG at
 probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261213171710.26080-1-zy349931@163.com>
References: <20261213171710.26080-1-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 17:33:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: qcom: dispcc-sm8550: unused sweep disables PLL0 under
  unparked MDP RCG
--

commit cc7d6edd87ec32388fa9589e9b6d7f146ec8f260
Author: Yong Zhang <zy349931@163.com>

clk: qcom: dispcc-sm8550: do not park the MDP RCG at probe

This commit switches disp_cc_mdss_mdp_clk_src from clk_rcg2_shared_ops to
clk_rcg2_shared_no_init_park_ops so the RCG is not parked onto BI_TCXO
during probe.

> diff --git a/drivers/clk/qcom/dispcc-sm8550.c b/drivers/clk/qcom/dispcc-s=
m8550.c
> index 030fc7ef1fbff..cae4643adcaa5 100644
> --- a/drivers/clk/qcom/dispcc-sm8550.c
> +++ b/drivers/clk/qcom/dispcc-sm8550.c
> @@ -622,7 +622,7 @@ static struct clk_rcg2 disp_cc_mdss_mdp_clk_src =3D {
>  		.parent_data =3D disp_cc_parent_data_8,
>  		.num_parents =3D ARRAY_SIZE(disp_cc_parent_data_8),
>  		.flags =3D CLK_SET_RATE_PARENT,
> -		.ops =3D &clk_rcg2_shared_ops,
> +		.ops =3D &clk_rcg2_shared_no_init_park_ops,
>  	},
>  };

[Severity: Medium]
Can this leave disp_cc_mdss_mdp_clk_src unparked on a disabled
disp_cc_pll0 and wedge mdss_gdsc?

When the bootloader leaves disp_cc_pll0 running with
disp_cc_mdss_mdp_clk_src sourced from it, clk_rcg2_shared_no_init_park()
only caches CFG_REG without parking the RCG or clearing CMD_ROOT_EN.

Because clk_rcg2_shared_no_init_park_ops omits .is_enabled and
.disable_unused, clk_core_is_enabled() returns 0 and
clk_disable_unused_subtree() skips disp_cc_mdss_mdp_clk_src.

If the display driver probes after late_initcall_sync (for example with
CONFIG_DRM_MSM=3Dm), clk_disable_unused_subtree() still disables and resets
parent disp_cc_pll0 via clk_alpha_pll_reset_lucid_evo_ops.

Powering on mdss_gdsc later while disp_cc_pll0 is disabled wedges
mdss_gdsc and causes display probe to fail, reintroducing the failure
fixed by 01a0a6cc8cfd ("clk: qcom: Park shared RCGs upon registration").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213171710.2608=
0-1-zy349931@163.com?part=3D1
