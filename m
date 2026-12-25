Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216701;
	b=GQ0ecfr8M5/Cb6M3hr8aZptNPu1LHfNq2csf9O/prj2M8Lp988zEmRXJRS7DEsRop/XS
	 R83FIGrbWCu3ZlDQQwpiusR8TiL5boXU1F5wuz5cb++y1MHiQNG4kWaGI8fwLkiD3VpY9
	 mo9echXVkK8H10fx+SE1pRPfA6YtLDIFzMgO2zo3LTaKl+WsWjXbXhnA2waGwNDp+PdIr
	 gvVidAwLn0bq8FpwWUEdb4wN41LPydMsxoAVyAjgbMGHRZUBZ6apYeKcRVd9TQ1wD8OSN
	 n1tLs1yqNuw7apDr5UD4p+kIjHozBJVT3ydQ8aCvSHs1XOEqyKzWte3zEp6tyzB8H3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216701;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9+RqIF3X3gjZ36m9SubSgyUUoGVXnnfJyCVWFeXL3LM=;
	b=SJXvv9I0HkX5nSbo+C6e1lFlCbhJzzzt9zhCiuE8K8bn/9Hy+kBgdqTTh9/8dCpJxk4v
	 qlEfzDyV8ZNisk7OZvYDaO/XGbxg90VXz6vJZy+s/5XIv8d6oHBT/atB5fXmp0vu+kNNb
	 dEAoFyuUDuyFX0UgZcz6nCu9B9Ib7tEn2wbnstPW2a/OFNXFunHh3qfAGeUJE0wsCJKL2
	 sJ23GOcYxyc83jUfN0hrhnFSXFSYKSChY335ZACHytXi0SXe7i7/nIm6kj+6VTi21EoN5
	 CENVtN3WkhuMjt9V7YMojDIj3t/SVAxLodbzjoy6c+jqnFPEbhWqjTIN3juyRQ5GBIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9FvihKl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F958606A31A;
	Fri, 25 Dec 2026 16:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9FvihKl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB7BD1F000D9;
	Fri, 25 Dec 2026 16:38:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798216701;
	bh=9+RqIF3X3gjZ36m9SubSgyUUoGVXnnfJyCVWFeXL3LM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q9FvihKliEycZwjB2J58Nfhn5oomyuXchX3DKO2fGwkr1MCqJxeGJkHdI3znZ6RKI
	 biYG65yECxSN1W/imgIMwiOEpzsjpKuzZ3EFwWrnmF+Ob1tDM7UIlLSV5dXmdQdl1k
	 2RElVpYjr8UPKPS2TaKud+3fXkfVSKXb1rmpmbfpRwGl8S46XN4Ad7WvN2yMrsKmLu
	 n6Y29RUgFLyuRMNOGEZoqneKqnPGOVEXUWWbILwkAlyh5TR42PRZ0dTjAdKXBHTam9
	 k4Uh/zJZpzL0CKaMf3YyUUwgPLLCtdZ6Wx8+0jd24xPWHLoJuKV3iEq/ml+zk8dm++
	 e8cwN+Ly4I24Q==
Message-ID: <sashiko-outbox-288340@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/11] clk: qcom: clk-alpha-pll: Add support to skip
 PLL configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-6-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
 <20261225-cesta-sm870-dispcc-v2-6-236c24399aea@oss.qualcomm.com>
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
Date: Fri, 25 Dec 2026 16:38:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: qcom: clk_lucid_evo_pll_configure() skips setup on any
  non-zero L_VAL
- [Low] clk: qcom: unchecked regmap_read() leaves regval uninitialized
--

commit faf9d017a985fa80a5a435444fef05fa27eb91bf
Author: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

clk: qcom: clk-alpha-pll: Add support to skip PLL configuration

This commit updates clk_lucid_evo_pll_configure() to read PLL_L_VAL and
return early without reconfiguring the PLL if its L value is non-zero.

> diff --git a/drivers/clk/qcom/clk-alpha-pll.c b/drivers/clk/qcom/clk-alph=
a-pll.c
> index 4843855ca66d7..0c6896884cdee 100644
> --- a/drivers/clk/qcom/clk-alpha-pll.c
> +++ b/drivers/clk/qcom/clk-alpha-pll.c
> @@ -2348,7 +2348,7 @@ EXPORT_SYMBOL_GPL(clk_alpha_pll_zonda_ops);
>  void clk_lucid_evo_pll_configure(struct clk_alpha_pll *pll, struct regma=
p *regmap,
>  				 const struct alpha_pll_config *config)
>  {
> -	u32 lval =3D config->l;
> +	u32 lval =3D config->l, regval;
> =20
>  	/*
>  	 * If the bootloader left the PLL enabled it's likely that there are
> @@ -2359,6 +2359,12 @@ void clk_lucid_evo_pll_configure(struct clk_alpha_=
pll *pll, struct regmap *regma
>  		return;
>  	}
> =20
> +	/* Return early if PLL is already configured */
> +	regmap_read(regmap, PLL_L_VAL(pll), &regval);

[Severity: Low]
Can this branch on an uninitialized regval if regmap_read() fails?  If
regmap_read() returns an error without writing regval, the check below
reads uninitialized stack memory, unlike clk_pongo_elu_pll_configure()
which returns early when regmap_read() fails.

> +	regval &=3D LUCID_EVO_PLL_L_VAL_MASK;
> +	if (regval)
> +		return;

[Severity: Medium]
Can skipping configuration on any non-zero PLL_L_VAL break disabled
non-CRM Lucid Evo and Taycan PLLs?

clk_lucid_evo_pll_configure() is shared across non-CRM Lucid Evo and
Taycan PLLs.  If a disabled PLL retains a non-zero PLL_L_VAL (after kexec,
rebind, or firmware), this skips programming CAL_L, ALPHA_VAL, and CTL
registers, plus PLL_OUTCTRL, PLL_STANDBY, and PLL_RESET_N setup.

For reset-mode PLLs (such as disp_cc_pll0 in dispcc-sm8450.c),
_alpha_pll_lucid_evo_disable() clears PLL_RESET_N while leaving PLL_L_VAL
non-zero, so a later probe leaves the PLL in reset and clk_set_rate() can
fail to latch with -EINVAL.

Fixed-rate PLLs (clk_alpha_pll_fixed_lucid_evo_ops) have no .set_rate
callback, so a stale PLL_L_VAL leaves them permanently misconfigured.
Conversely, a CRM-managed PLL at performance level 0 (PLL_L_VAL =3D=3D 0) is
still overwritten.  Should this skip be scoped explicitly to CRM PLLs?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-cesta-sm87=
0-dispcc-v2-0-236c24399aea@oss.qualcomm.com?part=3D6
