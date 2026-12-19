Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679816;
	b=5ZQOAxdvbOx7csODsHbIwctaVVZdD+QMoFj10dNq+oVa+gTUfsvSiTYui+tsJRohMtk2
	 PdzJOQt+v3IRb8/T30RDXX5thMgqhW8jzW+XtvgVNEbKRFxhwKdA+1F+UBaSXs7VZefuZ
	 N4GagkR8V2nm4osvugeD490zqOlMVhhShD0+yVf+n3xJFGcZ3M7BZZtPEdNK9UYP4GNGw
	 lrMokh9eCj7QGLOa9JKe3+pSnqEIu6l1aVA2XTM/NUOJn8FQlhkgCPhz8l/KyfdxQ7C1a
	 ysERVoK7Eg1m3I5T3MFWj//U+vb2H6tW2Pke7zXNzfEecyKNe9wYWU6OeinNKgYafbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679816;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4WWeUV7V7RawfGfZxg00Cp/E3Rb7B9N9Mc/s1/OKLCg=;
	b=0RFZ3ES39l1B3KmsZdKvRM9/zkcVVYAEPIQT4Y2Ne3T6aO6EDzG1KqSD69gi8l97ZMiW
	 eTl5pu5xBqa7lJ4q7OcaxpkCUEIiK15TSm+6H91nsWlbYzYugS+Uohn4TGr3+FGp4ZRsM
	 gTTuRFbDuc55JidyYffWCM6a1L7ypqtxbmP5sU16ylhatykZuyW5okv07+jVApASsUz3g
	 2MLI4TvcaCpZUaQiksATS9k4/v09n8lPzBrQx6UMVoY5dYQ733YpHmJNFm0CPVc0C5xTL
	 I9xCg8kf9RTWZqH5MkPK3NV+p6DMuHVoACyQNAKLcS2R0tlQfDn2nZOP52datdqIkcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZzo3vIx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90CA4606A32F;
	Sat, 19 Dec 2026 11:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZzo3vIx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EBFD1F000DA;
	Sat, 19 Dec 2026 11:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797679816;
	bh=4WWeUV7V7RawfGfZxg00Cp/E3Rb7B9N9Mc/s1/OKLCg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DZzo3vIxhGy09UFK2gaACbdROq8H3XQCvJ3yzphvuDVg2rABDmSTxjk3bXf3kIh9h
	 3HCX5k4LT9dGbS8cFw8kqu9TGRDQaU4i44aUlGDkVpE/1ewNa/f27Eg5r45KW+x6n4
	 8W1Ykxrm5D89XJLEUYN7C4kAve8AX/9WJ6J7HP9HP/xIlaHMb3R0pY+JGWiH8r51h5
	 6Zt/dwynyLpH7ElDXFIpM/VR5ev9wu+FdGeQpCKZOdOdZ1sra+cKrT+tR7szaoI6hz
	 H2kdNkaGzohZcRB26vMdh2+uvsaxkA5ALiNMjrvo7L4Gt04uw/WFsj35Bbk1yR3F+9
	 uzVjJFn8oDY0g==
Message-ID: <sashiko-outbox-279396@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH DNM v2 9/9] arm64: dts: qcom: msm8996: drop the assigned
 PLL rates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261219-fix-8996-venus-v2-9-ad8a4f82ac14@oss.qualcomm.com>
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
 <20261219-fix-8996-venus-v2-9-ad8a4f82ac14@oss.qualcomm.com>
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
Date: Sat, 19 Dec 2026 11:30:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: dropping mmcc assigned PLL rates breaks older
  kernels
- [Medium] arm64: dts: qcom: dropping mmcc PLL rates leaves
  post-div/locked PLLs wrong
--

commit 138262b88f33ff7bdc885db8b5636170a3df2f58
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: msm8996: drop the assigned PLL rates

This patch removes the assigned-clocks and assigned-clock-rates properties
from the mmcc node in msm8996.dtsi, relying on the MMCC driver and
bootloader to configure the PLLs instead.

> diff --git a/arch/arm64/boot/dts/qcom/msm8996.dtsi b/arch/arm64/boot/dts/=
qcom/msm8996.dtsi
> index 46c60f6151e6c..40015c4894b03 100644
> --- a/arch/arm64/boot/dts/qcom/msm8996.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8996.dtsi
> @@ -954,16 +954,6 @@ mmcc: clock-controller@8c0000 {
>  				      "dsi1pll",
>  				      "dsi1pllbyte",
>  				      "hdmipll";
> -			assigned-clocks =3D <&mmcc MMPLL9_PLL>,
> -					  <&mmcc MMPLL1_PLL>,
> -					  <&mmcc MMPLL3_PLL>,
> -					  <&mmcc MMPLL4_PLL>,
> -					  <&mmcc MMPLL5_PLL>;
> -			assigned-clock-rates =3D <624000000>,
> -					       <810000000>,
> -					       <1040000000>,
> -					       <960000000>,
> -					       <825000000>;
>  		};

[Severity: High]
Does dropping these properties break Devicetree backwards compatibility with
older kernels?

On boards like APQ8096 DB820c, the bootloader leaves MMPLL3/4/5/9 with
L =3D 0.  On kernels without commit "clk: qcom: mmcc-msm8996: configure the
PLLs at probe", the first consumer (such as MDSS using MMPLL5) hits a lock
timeout in clk_alpha_pll_enable() and triggers an immediate SoC reset.

Because DTS and clk changes merge through separate trees, carrying this
patch in the series also risks breaking git bisect or independent DTS
merges, and the "Not to be merged together with this series" note belongs
below the --- separator rather than in the commit log.

[Severity: Medium]
Even with the MMCC driver change, can removing assigned-clock-rates leave
the PLL post-dividers or pre-locked PLL rates misconfigured?

Previously, of_clk_set_defaults() called clk_set_rate() on MMPLL3/4/5/9_PLL,
which ran clk_alpha_pll_postdiv_set_rate() to clear the PLL_USER_CTL
post-divider bits to divide-by-1 and programmed the parent PLL regardless of
lock state.

In drivers/clk/qcom/mmcc-msm8996.c, mmpll{3,4,5,9}_config omit
post_div_mask, so clk_alpha_pll_configure() leaves the PLL_USER_CTL
post-divider bits untouched.

In addition, mmcc_msm8996_pll_configure() returns early when
MMPLL_MODE_LOCK_DET is already set, leaving any PLL pre-locked by firmware
or a prior kexec boot at its previous rate (for example, MMPLL3 at 980 MHz
instead of 1040 MHz).

Because the consumer RCGs do not set CLK_SET_RATE_PARENT and
clk_gfx3d_determine_rate() treats mmpll9 as fixed-rate, any non-zero
post-divider or mismatched pre-locked rate persists for the entire boot,
misclocking video, camera, display, or GPU.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-fix-8996-v=
enus-v2-0-ad8a4f82ac14@oss.qualcomm.com?part=3D9
