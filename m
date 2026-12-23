Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986231;
	b=MixR3iBloGPLWivV8PhFNkAjkMP1Huo9FlhjZ6wCVnNyyKIAXO2IlCD7qfRWct9sWs7o
	 t2yID9eVERNzDDVTLlgNYVWOb8vH6srg7nXer3GLdO0XzlS5lANJzsOw8Jiuz+72TmWaz
	 jQG/bhFPtv0SdicKwKsuVfmrD7eK6Kv6pVv8xqsWS0e2nqwwcLy7oIX0Z9n5l/4ibkzEr
	 ogkNVfBaV2hqV1fzmzHCmoAzwjkbpognJmzlqDf1G4uRmaJhCMHAANOGMC7HS1KL+4/bP
	 hjRjmx97vy+oqMKruZk9UO9Orq142REuVvQOvROGVylLE+7oGo6v+H184Se8cMk4R+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986231;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4Ptr2XWXWNR34qdvSSULoNzyuCXu37n3EtJHE1vlCAE=;
	b=MWWEpF5j3f2Vk9ZMGuChPbhhzi7q0yN4sRLMfF1cpc1FB4zjkoQWLxnUSg0fDQbid9aj
	 F2GJPsSrhzMEwI9+lD1lhoeoKJyODWSNPUoZjs4tiYd/KnHwHsuSdLYgwftlGlYfJzMwQ
	 q3NhulSUDp0WQsxoBazo4nCZloD2IvJM17Bz/uoU9K+FPi4YVE1bM6fcDiIRSeWvRBrb6
	 rHu5ni5I4B0DYf1p3818R56JTj+gjJ8UmNEv+F88RvqPKioS94AmwqquXcV0EYjv0GX2P
	 nsNwxgfzEdH5lnti5rwP/Jfa9vPUfnBkk86aCpEPXZm8mXS234b1jIPjyuYmhxndM9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVY5COK4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C40F606A31A;
	Wed, 23 Dec 2026 00:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVY5COK4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADE111F000D9;
	Wed, 23 Dec 2026 00:37:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986231;
	bh=4Ptr2XWXWNR34qdvSSULoNzyuCXu37n3EtJHE1vlCAE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gVY5COK4R2ZSh/cqFYOPXMo2FAR9ys2Bo301ynt6SezYyRSBoOT0K4SZ7uEiJ+XuG
	 svgcuPKnOXbtkNKwv9NEHxGDi7nvjVr13VBgILLyfsd9WcCJwfsmnOPB0HHcyFVXQW
	 nW8+zdIiSRzftlaJ5poDODyAzOUBwa5CYwLibNwuMM5qeI8kDxv1elvCr9gP18K9+e
	 UcTOaeL98EjroqHdcWGf9OrPCDDPCtvsRocC9Eb4cX6coFv4nYB9uhGlXBn+IS6wKc
	 d1SpULb4GSIz5eM3rmBJTQn5tbIs3z+WOnWUyflfN7HD1tquHOZ26FJJjiDUKHUbok
	 emXdTFwREb4ng==
Message-ID: <sashiko-outbox-285207@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 18/19] clk: qcom: mmcc-msm8974: power cycle the Oxili
 GX GDSC at probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-18-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
 <20261223-msm8974-iommu-upstream-v3-18-4a3c5e71e61f@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 00:37:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: qcom: mmcc-msm8974: GDSC_SW_COLLAPSE left set on poll
  timeout
--

commit 7fd251df3aff2903c91b8584103fc6267ee3afc2
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

clk: qcom: mmcc-msm8974: power cycle the Oxili GX GDSC at probe

This commit adds a probe-time helper to power-collapse the Oxili CX and GX
GDSCs on MSM8974 before registering the clock controller and its power
domains.

> diff --git a/drivers/clk/qcom/mmcc-msm8974.c b/drivers/clk/qcom/mmcc-msm8=
974.c
> index f2e802cf6afc5..8dc2d5ab75643 100644
> --- a/drivers/clk/qcom/mmcc-msm8974.c
> +++ b/drivers/clk/qcom/mmcc-msm8974.c
> @@ -2747,6 +2747,28 @@ static void msm8226_clock_override(void)
>  	cpp_clk_src.freq_tbl =3D ftbl_camss_vfe_cpp_clk_msm8226;
>  }
> =20
> +#define GDSC_PWR_ON		BIT(31)
> +#define GDSC_SW_OVERRIDE	BIT(2)
> +#define GDSC_HW_CONTROL		BIT(1)
> +#define GDSC_SW_COLLAPSE	BIT(0)
> +
> +static int mmcc_msm8974_collapse_gdsc(struct device *dev, struct regmap =
*regmap,
> +				      struct gdsc *sc)
> +{
> +	u32 val;
> +	int ret;
> +
> +	regmap_update_bits(regmap, sc->gdscr,
> +			   GDSC_SW_OVERRIDE | GDSC_HW_CONTROL | GDSC_SW_COLLAPSE,
> +			   GDSC_SW_COLLAPSE);
> +	ret =3D regmap_read_poll_timeout(regmap, sc->gdscr, val,
> +				       !(val & GDSC_PWR_ON), 1, 2000);
> +	if (ret)
> +		dev_warn(dev, "%s GDSC failed to power off\n", sc->pd.name);
> +
> +	return ret;
> +}

[Severity: Medium]
Should GDSC_SW_COLLAPSE be cleared when regmap_read_poll_timeout() times ou=
t?

mmcc_msm8974_probe() treats a timeout as non-fatal and continues into
qcom_cc_really_probe() -> gdsc_init().  Because GDSC_PWR_ON is still set and
neither oxilicx_gdsc nor oxili_gdsc has VOTABLE set, gdsc_init() registers
the domain as powered on without clearing GDSC_SW_COLLAPSE.

If the hardware finishes collapsing afterwards, the domain powers down behi=
nd
genpd's back, leaving subsequent GPU or IOMMU accesses to hit an unpowered
domain without genpd calling gdsc_enable().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-msm8974-io=
mmu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com?part=3D18
