Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515906;
	b=zKPea8CeTCbh/Gix+/1Gv2JXt7FROUsyoZ1e3ak4HxxWvMEekyKGhA1uyXQvXo7GUuaz
	 36WGj1wqpZ5HY3AcmLuKt1Gu34CucCc0oNbLkowrPYf0iVwSMiwMNaWqDVImqSAS+7/1A
	 Q2nFqlS7Z1KdnZo2YCkNE0q5zhgUGVv4/P1eXezD0r4IXZ1iEfk3YEPOI3T5nVG0mliKH
	 E1KHDFw7Qdt5FsUlUjZymhkUpqC4yt3yDSmGUaksSY0jh6pvX5IdypCL2mLmqW1MLJxar
	 afa5RVE4d6CyY0Y8+TBbwwdZgc0RDOnJxIheJo7eh+88XTqxidsXBz1kmm8OicoI2gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515906;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zFaoCCtMslPAcwrcrWIFUJv8lGijFR5KeXPLSPJgEFE=;
	b=IkGgUokcMRMgWNu2FyagJmUUG1xk1PMOjX2xqYFck/XJ7DQW2eBvOp9lmlHI1dyWMX3m
	 J3o5wNeA1O8UlRGexCvN00UasUI5+8HWOI2AVETI0uyZxliw7UlMy7yGuIRhcj14hZ7QQ
	 aofGW3LZhynlpbMkbkgeE11M8de392XpIK1HAJNTCXe028xly/hZ4ZbDSwNMvu4UA7XQI
	 meM94SBe+igbeqVKAnr1tGyEV1pPp1WGFurXjemoPtVoONGjUgWSvZ5HCVxJiDqagdGJW
	 17POR7VGzj4s+T5tlAMCkbkgn44hVcDROy05Qcl3t3O1o2d5pnLdFGsc2twI61T/fqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ivcCXTwR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01190606A32F;
	Thu, 17 Dec 2026 13:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ivcCXTwR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84A1F1F01564;
	Thu, 17 Dec 2026 13:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515905;
	bh=zFaoCCtMslPAcwrcrWIFUJv8lGijFR5KeXPLSPJgEFE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ivcCXTwR3NoDrZf3wdkfUweBFobkA4ped9evu5ckpz3JAes8dqQac4l4OTyAILca3
	 lErS6KH7Y7u/imOzHOvgYdNcXwLZCUIaN5bNQ6i3jqyuLvwva4ueVimb7GbPbRSMLG
	 VyQgHkycSg0yHGmk1Fm0jtXeTiLZ8R5Ij/Jg9sjY/eavVCtUoCdjhGN3tls+r6LGP2
	 JUi78USiCVCZdbg87Ca3FYWKpdLmWgvAvqgOAbAO9x3fz2P8wP3KmuBIYVIO7RznH8
	 BQDjCLMNq5DvUu0DWyKKQbn2nkfEMdHJ/MDFPqmHa11ur+8pGwo1Yl1tufMsVa7g9t
	 oQm3g+OC0PBAA==
Message-ID: <sashiko-outbox-275426@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/7] arm64: dts: qcom: msm8996: add CX voting for the
 video codec
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217-fix-8996-venus-v1-6-f84dc98cad59@oss.qualcomm.com>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
 <20261217-fix-8996-venus-v1-6-f84dc98cad59@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 13:58:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: msm8996: VDDCX dropped before subcore clocks
  on scale-down
- [Medium] arm64: dts: qcom: msm8996: leaked CX corner vote on venus
  unbind
--

commit e675975b042187dfbfad55731eb2918a2a1f1415
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: msm8996: add CX voting for the video codec

This commit wires the MSM8996 MMCC node to the MSM8996_VDDCX power domain
and adds an operating-points-v2 table mapping Venus core clock rates to
RPM CX corners.

> diff --git a/arch/arm64/boot/dts/qcom/msm8996.dtsi b/arch/arm64/boot/dts/=
qcom/msm8996.dtsi
> index a75347a2d4f81..f1050d5289570 100644
> --- a/arch/arm64/boot/dts/qcom/msm8996.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8996.dtsi

[ ... ]

> @@ -2425,8 +2429,33 @@ venus: video-codec@c00000 {
>  				 <&venus_smmu 0x2d>,
>  				 <&venus_smmu 0x31>;
>  			memory-region =3D <&venus_mem>;
> +			operating-points-v2 =3D <&venus_opp_table>;

[Severity: Medium]
Does enabling OPP-based CX voting here leak the voted MSM8996_VDDCX
corner if the venus driver is unbound without runtime-suspending?

MSM8996 uses pm_ops_v3, where core_power_v1() does not call
dev_pm_opp_set_rate(core->dev, 0) on POWER_OFF (unlike core_power_v4())
and core_put_v1() is a no-op.  In venus_remove(), pm_runtime_get_sync()
restores the cached performance state, and if pm_runtime_put_sync() does
not suspend the device (for example when userspace sets power/control to
on), devm_pm_opp_of_table_release() and genpd_dev_pm_detach() leave that
per-OPP vote intact because genpd_dev_pm_detach() only drops
default_pstate.

This leaves VENUS_GDSC, MMAGIC_VIDEO_GDSC, and MSM8996_VDDCX pinned at
the last voted corner, preventing CX voltage reduction during idle and
system suspend.

>  			status =3D "disabled";
> =20
> +			venus_opp_table: opp-table {
> +				compatible =3D "operating-points-v2";
> +
> +				opp-75000000 {
> +					opp-hz =3D /bits/ 64 <75000000>;
> +					required-opps =3D <&rpmpd_opp3>;
> +				};
> +
> +				opp-150000000 {
> +					opp-hz =3D /bits/ 64 <150000000>;
> +					required-opps =3D <&rpmpd_opp3>;
> +				};
> +
> +				opp-346666667 {
> +					opp-hz =3D /bits/ 64 <346666667>;
> +					required-opps =3D <&rpmpd_opp4>;
> +				};
> +
> +				opp-520000000 {
> +					opp-hz =3D /bits/ 64 <520000000>;
> +					required-opps =3D <&rpmpd_opp6>;
> +				};
> +			};

[Severity: High]
Can this drop the MSM8996_VDDCX voltage corner while VIDEO_SUBCORE0_CLK
and VIDEO_SUBCORE1_CLK are still running at the higher frequency?

On MSM8996, VIDEO_CORE_CLK, VIDEO_SUBCORE0_CLK, and VIDEO_SUBCORE1_CLK
have independent RCGs in mmcc-msm8996.c, and core_get_v1() registers only
VIDEO_CORE_CLK with the OPP table.  On scale-down, core_clks_set_rate()
calls dev_pm_opp_set_rate() before reducing the subcore clocks:

drivers/media/platform/qcom/venus/pm_helpers.c:core_clks_set_rate() {
    ...
	ret =3D dev_pm_opp_set_rate(core->dev, freq);
	if (ret)
		return ret;
    ...
set_rates:
	ret =3D clk_set_rate(core->vcodec0_clks[0], freq);
	if (ret)
		return ret;

	ret =3D clk_set_rate(core->vcodec1_clks[0], freq);
    ...
}

Inside dev_pm_opp_set_rate(), _set_opp() lowers VIDEO_CORE_CLK and
immediately drops the CX corner via _set_required_opps() before returning.
On every session teardown (for instance vdec_session_release() calls
venus_pm_load_scale() before vdec_pm_put() disables VIDEO_SUBCORE0_CLK),
the active subcore clocks remain at up to 520 MHz after CX has already
dropped to rpmpd_opp3, risking timing violations, corrupted frames, or
Venus hangs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-fix-8996-v=
enus-v1-0-f84dc98cad59@oss.qualcomm.com?part=3D6
