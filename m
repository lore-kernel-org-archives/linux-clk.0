Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107171;
	b=PXdNbHzLruk66a1KeV5oTfVk68r2AJUB9OiPlnWV5IEfkL4NB2y1qvA8dnfRbUc/hOzV
	 qYbsI8z4eSf0nojskog4qO7jrzgwyApjEzM6/Jar7nTwu9lmsbkIT6qAjt+8KTrce+3Hy
	 E4A/FU2OHMp1i9YhfdjEmku88jOCL7LyovJF1qgVx0UccqhrdMrTsHKzai/iy2mb8vozU
	 WDwNN1Qm25e/AWCdQVNoJnKTrExIUXO7ftv+G4BnM8nE4ayty/xPxTwPnNso+/DuMmWkP
	 04IZf2wfHYsD7nBmZslAbInescEm11CuAD/e5lUlj9WcV471oEtVlSibL5VPCgbVFTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107171;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MsyKMlpjM8X6OugZ8kQ8gx8LgPcQWEn0q+adNMr9dhs=;
	b=ibMelxrxeoEjJ1wV7vHbsS01b+9qiipra+KSl6jOYoDef/2eaFV5ddP9A14dDy/JA3al
	 I9obk//yZG8amHkcmLn3KEQITLn2U37Be68xtCGs62C4I7crK0MdaaOArqLNvO3HIsxXS
	 2OwIOiTm0t9TRX2tL/dmjDUpZNQTMs7o82JZgcItEvvQSSKZzuesdHikdoCTkKR/0bHaQ
	 BqeyQO5cAc9QexMP04AMYWID9QyhOnD1KZjzDFYohmqKQoVhBBWMJpqz1hPPV7rzWS00r
	 G4UdICL55y4eSAHPImrUVQZnp88gvxc6vsJk+7CnbVTjYvm8o09rS9KGxd4zUV1FSAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RvAO8pAI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32167606A31A;
	Thu, 24 Dec 2026 10:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RvAO8pAI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D4C71F000D9;
	Thu, 24 Dec 2026 10:12:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798107170;
	bh=MsyKMlpjM8X6OugZ8kQ8gx8LgPcQWEn0q+adNMr9dhs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RvAO8pAIWoXfW48o/Lq+ZeTIx+7x1AjKxEOJmswOgvcPqu4Ss/FZLgTQZd1BTvRp8
	 PcQE4Xg1xhMT2oE7z7inGgvPP1GFm96QGwGkjA67c8urFtIju9bG2W30TAQXesfHvj
	 Xz07EQUHNaaVgYfsluxkG+Nsv422wDUDkPnLwHbPDgGfIzh8s7fS1pXGpu3BTBytX4
	 pc4dFeWYs1IZ/RUo3la08//I649qtjr8jXB3CfZvg4QYTIUkIruZdte2XnEdQNl8zD
	 jvUB110NzrIlIgyVR11LFvZnPaiaVJue0D5nwlKEgYi5qSM55B2xOeWSkwD1bQO+uK
	 fwq92k440RNug==
Message-ID: <sashiko-outbox-287179@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] clk: qcom: dispcc-sdm845: do not park the MDP clock
 the bootloader left running
Reply-To: sashiko-reviews@lists.linux.dev
To: "Petr Hodina" <petr.hodina@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261224-beryllium-dpu-v1-1-0b1ce731df8f@protonmail.com>
References: <20261224-beryllium-dpu-v1-0-0b1ce731df8f@protonmail.com>
 <20261224-beryllium-dpu-v1-1-0b1ce731df8f@protonmail.com>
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
Date: Thu, 24 Dec 2026 10:12:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: qcom: dispcc-sdm845: unparked MDP RCG across
  clk_disable_unused()
- [Low] clk: qcom: dispcc-sdm845: missing Fixes trailer for init-parking
  regression
--

commit 48226ee47b99d896de83d9ff46b971394ea523de
Author: Petr Hodina <petr.hodina@protonmail.com>

> clk: qcom: dispcc-sdm845: do not park the MDP clock the bootloader left r=
unning
>
> When the bootloader leaves the display running, the clock driver parks
> the MDP root clock on the 19.2 MHz crystal clock at registration, which
> slows down a pipeline that is still scanning out.
>
> Switch that clock to clk_rcg2_shared_no_init_park_ops, which leaves the
> frequency unchanged at registration.
>
> Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>

[Severity: Low]
This fixes the init-parking regression introduced when shared RCGs began
parking at registration.  Should this include:

  Fixes: 01a0a6cc8cfd ("clk: qcom: Park shared RCGs upon registration")

> diff --git a/drivers/clk/qcom/dispcc-sdm845.c b/drivers/clk/qcom/dispcc-s=
dm845.c
> index 6ad6c4f5d3372..e060097be413f 100644
> --- a/drivers/clk/qcom/dispcc-sdm845.c
> +++ b/drivers/clk/qcom/dispcc-sdm845.c
> @@ -265,7 +265,7 @@ static struct clk_rcg2 disp_cc_mdss_mdp_clk_src =3D {
>  		.name =3D "disp_cc_mdss_mdp_clk_src",
>  		.parent_data =3D disp_cc_parent_data_3,
>  		.num_parents =3D ARRAY_SIZE(disp_cc_parent_data_3),
> -		.ops =3D &clk_rcg2_shared_ops,
> +		.ops =3D &clk_rcg2_shared_no_init_park_ops,
>  	},
>  };

[Severity: Medium]
Can switching disp_cc_mdss_mdp_clk_src to clk_rcg2_shared_no_init_park_ops
wedge mdss_gdsc when clk_disable_unused() runs before drm/msm probes?

clk_rcg2_shared_no_init_park() only caches CFG_REG in parked_cfg without
parking hardware CFG_REG on XO or clearing CMD_ROOT_EN, and
clk_rcg2_shared_no_init_park_ops leaves .is_enabled and .disable_unused
NULL.

When clk_disable_unused() runs before drm/msm probes (such as with
CONFIG_DRM_MSM=3Dm), clk_core_is_enabled() returns 0, so
clk_disable_unused_subtree() skips disp_cc_mdss_mdp_clk_src and disables
its parent disp_cc_pll0 while genpd_power_off_unused() collapses mdss_gdsc.

When drm/msm later runtime-resumes, genpd_runtime_resume() powers on
mdss_gdsc while disp_cc_mdss_mdp_clk_src is still unparked on the disabled
disp_cc_pll0, reintroducing the GDSC wedge and black screen fixed by
commit 01a0a6cc8cfd ("clk: qcom: Park shared RCGs upon registration").

Also, if a consumer calls clk_set_rate() to switch parents before the
first clk_prepare_enable() (such as dpu_kms_init() calling
dev_pm_opp_set_rate()), __clk_rcg2_shared_set_rate() updates only
parked_cfg.

The next clk_rcg2_shared_enable() then calls clk_rcg2_set_force_enable()
while hardware CFG_REG still selects the disabled bootloader parent,
timing out with -ETIMEDOUT and leaving CMD_ROOT_EN set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-beryllium-=
dpu-v1-0-0b1ce731df8f@protonmail.com?part=3D1
