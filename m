Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515333;
	b=JNfs1vmIvrjtuvdqGrMGriTRxIVRUGvi/dxbbfqfd1LiYM9c5HsAVn1MTI0q66JORk1a
	 +sKqQJ2ipTbCY/K0ygP8g9r6doat3SG21eETTJVN47Siy3Iwfiu7b4mwbHxfCarCVvxEk
	 /99T6KNC7Z4lgjGekUhYeTwclAwhCPlxc9jLhR0IP3/3y+7XHV4yBaZ1xtOwqfgQi7jur
	 +ou0YsAbD9IQ2ju9HnOPqwFc10NCCIEnYaZJvI0HzYeM19oglARMlU3meIIHJmGFzkiLV
	 djD5Pt5frXaU/xFHHr+IF2ALNfhArUB8PbaoLohQFphv8rrq/m7RKUvQVthNR4Mi9Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515333;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cF58e1IHJBoWvx0tDb3X8p5/XR6SvV+7nbiQztl3WMw=;
	b=HlI0QhWtEfbQx2YKRtORIdvxlSeoE9Aday8JWe6/kVMFk6yZYTIociqAoLWoSmXgcbp9
	 wAdZApQDFgP1cuJsRfqeA6Fa1MoAhbIs4poefhEpXJlqtR/8h9qx96eXcAf19lErlJWDu
	 Od5XRJ3XDjg2590zC9WnEUCSmZaEI9uu+FzksDXZ+IVbwapapW3waMaSBc/joWt+er/W/
	 gdPi0lswflGPOzsJGbpF3rWhFNPT+16cg3kag7W/sfovCfPYTMnyVzaXFitmgd4czPFZG
	 gHlr8sZfzRLf12W3YVC4kHunchjZq0WhvQYeu5Uw+Ax40Rxo17dGX0KaN8wyfXamYlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=az6LrGKV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90515606A31D;
	Thu, 17 Dec 2026 13:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=az6LrGKV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04ED11F00936;
	Thu, 17 Dec 2026 13:48:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515333;
	bh=cF58e1IHJBoWvx0tDb3X8p5/XR6SvV+7nbiQztl3WMw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=az6LrGKVG5l3TGSzX1ldTPqGd1QQ1szGF1/AjYU6puQwTKOXI39fwj2Fe9ssO7P3Y
	 /0+s1FF+UoiBLdwee7TmOVrvqcLvPfyqvanH/pUH4HBNrFoY/8iY7RgnRBAhV5cU7u
	 xol0JYw4iR6b3b8ePbq0BFH/0wUh9XygIkdJ6/X/CLzbbS4969TzgcxHzRiWixGghS
	 0UJqK1O4dDlLVLf33X3wLwaetXLR5YXS9q/YG+upGhn7TBNuMFFlJRimEr0FqY5fRZ
	 eNuGvHNoW5SWiPu17qNW+qnEZGjS0EKt6T2x4hzgiveBUF2V1bPwhEy1VzLJKCprno
	 lCOxOChTKAOFg==
Message-ID: <sashiko-outbox-275410@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/7] clk: qcom: mmcc-msm8996: enable runtime PM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217-fix-8996-venus-v1-5-f84dc98cad59@oss.qualcomm.com>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
 <20261217-fix-8996-venus-v1-5-f84dc98cad59@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 13:48:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: qcom: mmcc-msm8996 commit message contradicts genpd CX
  voting behavior
- [Medium] clk: qcom: mmcc-msm8996 leaks RPM usage_count via
  CLK_IS_CRITICAL clocks
--

commit b04b5d2ff26561c26dbddd5a68c0f1d2c06a097e
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

clk: qcom: mmcc-msm8996: enable runtime PM

This commit sets use_rpm =3D true in mmcc_msm8996_desc to enable runtime PM
for the MSM8996 multimedia clock controller.

> A performance state the video codec asks for travels up from VENUS_GDSC
> through MMAGIC_VIDEO_GDSC to the power domain of the MMSS clock
> controller, but the controller does not use runtime PM, so it never
> holds that domain itself and the vote does not reach the CX rail.

[Severity: Medium]
Is this description of CX power-domain voting accurate?

When mmcc attaches to a single CX power domain, platform_probe() calls
genpd_dev_pm_attach() and powers CX on before probe.  Without use_rpm,
runtime PM stays disabled, so pm_runtime_suspended() is always false and
genpd_power_off() keeps CX on.

Independently, mmagic_video_gdsc and the other three top-level ALWAYS_ON
GDSCs keep CX powered on as subdomains.  Performance-state votes from
venus_gdsc therefore already propagate through _genpd_set_performance_state=
()
to rpmpd_set_performance() without use_rpm.

Enabling use_rpm is normally used to allow CX to power down when idle, but
that cannot happen here either: nine CLK_IS_CRITICAL clocks take permanent
runtime PM references in __clk_core_init() -> clk_core_prepare(), alongside
the four ALWAYS_ON GDSCs.

> diff --git a/drivers/clk/qcom/mmcc-msm8996.c b/drivers/clk/qcom/mmcc-msm8=
996.c
> index b8dd374df2e4a..518327123515e 100644
> --- a/drivers/clk/qcom/mmcc-msm8996.c
> +++ b/drivers/clk/qcom/mmcc-msm8996.c
> @@ -3602,6 +3602,7 @@ static const struct qcom_cc_desc mmcc_msm8996_desc =
=3D {
>  	.num_gdscs =3D ARRAY_SIZE(mmcc_msm8996_gdscs),
>  	.clk_hws =3D mmcc_msm8996_hws,
>  	.num_clk_hws =3D ARRAY_SIZE(mmcc_msm8996_hws),
> +	.use_rpm =3D true,
>  };
> =20
>  static const struct of_device_id mmcc_msm8996_match_table[] =3D {

[Severity: Medium]
Does enabling use_rpm leak dev->power.usage_count on probe failure or unbin=
d?

With use_rpm set, qcom_cc_really_probe() calls devm_pm_runtime_enable()
before registering clocks, so the nine CLK_IS_CRITICAL clocks (such as
mmss_mmagic_ahb_clk) take runtime PM references via __clk_core_init() ->
clk_core_prepare() -> clk_pm_runtime_get().

If probe later fails or the driver is unbound, devres teardown calls
clk_unregister(), which warns on non-zero prepare_count without calling
clk_pm_runtime_put().  Because pm_runtime_reinit() does not reset
dev->power.usage_count, those references stay leaked across rebinds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-fix-8996-v=
enus-v1-0-f84dc98cad59@oss.qualcomm.com?part=3D5
