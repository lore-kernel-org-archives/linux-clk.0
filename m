Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109305;
	b=XRM2wpwNNo+9rb6tsf3TQl5hf+gI1a4Hb8/0dxoOLGrOfLg6V9nchCMX7/1nk0LB0MDO
	 A7QSgFSFEmOx6g/S9Hh0Pfr6/18Uw2Ba06kJbP68TxIS8/GVdR8e2mpG1Zg5EqJ4ftYY/
	 4vb0FKS08Xo1apYOT5+vsWJJ4wFPOzmqB4seEUC8Qe8mOExjECQ3vtHJWvbHbSWLJJHz2
	 KK4abcIYHRjURbwTyo47FaJT5LNOxU5lr85xlhF7G+hyYsoHN2HRn4w3gX3D3Cock71UE
	 8es++uJ0dFj+/q6VhgFTgY42fjs5M4XxzAi3k0i/dVjuHxQ9fRUaYWRwPhMEGZI83Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109305;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OB+MOVrPMSrFCqX6uMrqR2vvaWCTWSRKpQiitb0gQKM=;
	b=1DqrpLgPBHSuneW+WIxAazyNhoDpz4YiwSB/S4yzl7iue/FOxwGNZZJZTZ0XBhzJpaQP
	 ehZGDSmpqhXORqhP+03Lp+fYKtQeLmTiKTZBT1uAPafqdf1furso3Q2J1o0QaTZ1I3IrE
	 I06FSMwIHTNR88Uh3O/g5c+3JF55zZetkJBmWEQNlw/aoCiNRPEw+5AaSSWtNkCEmq3Jh
	 O37zTL0SXi8c57TQxgil9AZN+e2ZpRR4bMAlzNMdpq7H6JtKD9fB43+Oo07DXk6pDaH19
	 NMHIkgHNOFqrguMZMSAI/mX7hTIvbo67c0wXdzS+LoLpeC8UVK//UghTbmZM2MHPUow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXX8HKB1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A7D1606A31A;
	Sat, 12 Dec 2026 21:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXX8HKB1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A0C81F01562;
	Sat, 12 Dec 2026 21:01:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797109305;
	bh=OB+MOVrPMSrFCqX6uMrqR2vvaWCTWSRKpQiitb0gQKM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gXX8HKB1A9Sjqpn9OdFBhnOwJwVPGwcYOQaXBAM4pSQxr23kE5NQNvp57si9ccDth
	 wEHKqByZ0Kvn2Bf6/aw7+nIf4r0y5ZhsCW68QJJbaycRs5EYlbu5KIKOGrEPqjEyQN
	 umJepvoncbdoWJhidb6jY6B/kt4O/4aOriazE7DUZKyP8gwwRMovtmRvIGSn96QVWE
	 U/RyjvOMbAsY0FyRwy9kcu8jOmaXQ0pZBNTJdRksey3v5VdjsyGdQC8fp7fjmYCXMM
	 2ToAwNlcW6fltjqwyQT6c9KBaeLemDg0A8+HM8nUdePoHUkbTuZ2usgiHLKr+EbTM8
	 bYvFsw22doSTw==
Message-ID: <sashiko-outbox-266014@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC/RFT v2 14/18] drm/meson: add legacy clkc provider
 lookup for old DTs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261212-aml_pll_clock-v2-14-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-14-e23b60e8a3d8@aliel.fr>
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
Date: Sat, 12 Dec 2026 21:01:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/meson: legacy clkc lookup fails with -ENODEV on G12B and
  SM1
- [Medium] drm/meson: legacy clock lookup ordered after CCF conversion
  breaks bisect
--

commit 49b6f1d1f06c20a4fec3827b8eed5dc642b5b89f
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

drm/meson: add legacy clkc provider lookup for old DTs

This commit adds a fallback path in meson_drm_get_clks() that looks up
video clocks directly from the clock controller node using per-SoC clock
ID tables when the VPU DT node lacks clock-names.

> diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/me=
son_drv.c
> index 909b6f18a1a82..5cdebde0f924d 100644
> --- a/drivers/gpu/drm/meson/meson_drv.c
> +++ b/drivers/gpu/drm/meson/meson_drv.c

[ ... ]

> @@ -216,7 +263,10 @@ static int meson_drm_get_clks(struct device *dev, st=
ruct meson_drm *priv)
>  	if (of_property_present(dev->of_node, "clock-names"))
>  		return devm_clk_bulk_get(dev, MESON_CLK_COUNT, priv->clks);
> =20
> -	return 0;
> +	/* DT legacy (downstream, U-Boot) */
> +	dev_warn_once(dev, "no clocks in DT, using legacy clkc provider lookup\=
n");
> +	return meson_drm_get_provider_clks(dev, match->clkc_compat,
> +					   match->clk_ids, priv);
>  }

[Severity: Medium]
Does adding this fallback after commit "drm/meson: vclk: convert to CCF"
break git bisectability on all Meson boards?

At commit "drm/meson: vclk: convert to CCF", meson_vclk.c already drives
the video clocks through CCF using priv->clks[], while no in-tree Amlogic
DTS defines clock-names on the VPU node yet.  With meson_drm_get_clks()
returning 0 and leaving priv->clks[].clk NULL, video output breaks.

Since this commit only depends on commit "drm/meson: add clock enum and
name table", ordering it before commit "drm/meson: vclk: convert to CCF"
would keep the series bisectable.

[ ... ]

> @@ -568,20 +618,28 @@ static void meson_drv_remove(struct platform_device=
 *pdev)

[ ... ]

>  static struct meson_drm_match_data meson_drm_g12a_data =3D {
>  	.compat =3D VPU_COMPATIBLE_G12A,
>  	.afbcd_ops =3D &meson_afbcd_g12a_ops,
> +	.clk_ids =3D &g12a_hdmi_clk_ids,
> +	.clkc_compat =3D "amlogic,g12a-clkc",
>  };

[Severity: High]
Will the legacy clkc lookup fail with -ENODEV on G12B and SM1 boards?

G12A, G12B, and SM1 all share compatible =3D "amlogic,meson-g12a-vpu" from
meson-g12-common.dtsi and match meson_drm_g12a_data.  However,
meson-g12b.dtsi and meson-sm1.dtsi override the clock controller
compatible to "amlogic,g12b-clkc" and "amlogic,sm1-clkc" respectively.

Because meson_drm_get_clk() passes only clkc_compat to
of_find_compatible_node(), it returns ERR_PTR(-ENODEV) on G12B and SM1
when clock-names is absent, aborting probe in meson_drv_bind_master().
Matching a list of compatibles via of_find_matching_node() would fix this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-aml_pll_cl=
ock-v2-0-e23b60e8a3d8@aliel.fr?part=3D14
