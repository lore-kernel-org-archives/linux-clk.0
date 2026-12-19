Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679833;
	b=TkmCjc3Br75QPfHBoXW/j5HZjNNqUy98duzbSpj+MIbIOLpLDgkxW24QDzQZI2OVvI4g
	 7dLTg7zlWdy8+rBVRYFllIJju3VZS2vBTk2DIBApNdx65ePwB4AnFlfLqK81ZEY+EGVgR
	 Bczj0kDBuFTfSNWlyxcAUQmhf7B43v7+/GWqK1NF4tDv1Fu04/RYDcKA0cBLi+dGIZ9P0
	 BhUc8PKnYIrUPp09Gkb0UhHcuQ0kfdPyd+1ZkTuoEpZ2N9qXUHUe1+r7w7W2RC5vr/toH
	 PMErg0Rph0iBuTyqoSTDsklnUlAMxYHaGwJeOMYKSMGL+rRRpANDx2so5bf4hXoLG0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679833;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7h9ktw00rMzqB4/qdHmObx7rqdwvskOlWtfovFEAqQY=;
	b=AT+Uwnm3+IxuMAeWsJQ96zuTvnjgBorSCQvdWlyyqjWCmShuWJ85ap61gjEoLLaRXc08
	 ryFtLBxjOEf7NsNtHstnnHc3/W+UWTfbJ32B9IONFCsBdyAC3ILnglKlMvXbr1zCa3O+B
	 aL69Mh/N65Gb9U1DmdqtKvYC7Lcck5Rwqi0r0vLFvVEdmSVP9VEwPUKzKRF2DSH4yqGn7
	 XBh52JPt6oA+0LGoPHDi0Phul0C+fIWBXcIkeYu/2bMPv9bR54l2R8/XIrztoVcR9MyEb
	 Jj59/gm2Swq72PWg56yDqtQt/n2aBpfsHRWtopXKCKtmf0jZvJbyGJ8Zwxa+p3FLtCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJZL4KKJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF20606A33D;
	Sat, 19 Dec 2026 11:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJZL4KKJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A5A51F00AE8;
	Sat, 19 Dec 2026 11:30:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797679833;
	bh=7h9ktw00rMzqB4/qdHmObx7rqdwvskOlWtfovFEAqQY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oJZL4KKJZR5pK+yMDxhfHpwuymD1AlxC/HzRVlU0VQAkyyuAgTQG6Xe/xHYjDbTll
	 ERQOh2mIafNfVVMBkoM4KrGRT3TWhT0qWOfJGlXAlfk9KJUBPtpRCQEanKw4QRxKex
	 frB3deinw5unc5KK9fS5IMX3XpbfiYysQj6jrVM5e6Eotqn5evyC0GWe81Jo/HJ6uf
	 CHyPwPHUtj3C6UDVbRl+8j/FpJ/CLa9tUT2NzkCRVdK22OLTC9zWrI1F/fNjttmcYM
	 tvDONJjRrBP0wIBeTofvdMHmzCs6EMdLRGyiyXy42937297vL9JCJB/tDEeKv/iFXC
	 FBszA6vtctfVg==
Message-ID: <sashiko-outbox-279397@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/9] arm64: dts: qcom: msm8996: add CX voting for the
 video codec
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261219-fix-8996-venus-v2-7-ad8a4f82ac14@oss.qualcomm.com>
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
 <20261219-fix-8996-venus-v2-7-ad8a4f82ac14@oss.qualcomm.com>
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
Date: Sat, 19 Dec 2026 11:30:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: msm8996: leaked CX corner vote on venus
  unbind
--

commit 09b024f6dd9cc9dd7c277876e9f07a7d98acd232
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: msm8996: add CX voting for the video codec

This commit connects the MSM8996 MMSS clock controller to the VDDCX power
domain and adds an operating-points-v2 table with required RPM corners to
the venus video codec node.

> diff --git a/arch/arm64/boot/dts/qcom/msm8996.dtsi b/arch/arm64/boot/dts/=
qcom/msm8996.dtsi
> index a75347a2d4f81..2f5d6980c3164 100644
> --- a/arch/arm64/boot/dts/qcom/msm8996.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8996.dtsi

[ ... ]

> @@ -2425,8 +2428,33 @@ venus: video-codec@c00000 {
>  				 <&venus_smmu 0x2d>,
>  				 <&venus_smmu 0x31>;
>  			memory-region =3D <&venus_mem>;
> +			operating-points-v2 =3D <&venus_opp_table>;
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

[Severity: Medium]
Can enabling OPP-based CX voting here leak the VDDCX performance-state vote
when the venus driver is unbound?

MSM8996 uses pm_ops_v3, whose core_power_v1() and core_put_v1() callbacks in
drivers/media/platform/qcom/venus/pm_helpers.c never call
dev_pm_opp_set_rate(core->dev, 0) on power-off or teardown, unlike
core_power_v4().

During venus_remove(), pm_runtime_get_sync() restores the cached performance
state.  If pm_runtime_put_sync() does not runtime-suspend the device (for
example when power/control is set to "on"), core_put_v1() is a no-op and
genpd_dev_pm_detach() unlinks the device without dropping the genpd state.

That leaves VENUS_GDSC, MMAGIC_VIDEO_GDSC, and MSM8996_VDDCX pinned at the
last voted CX corner, blocking CX voltage scaling during idle and suspend
until rebind or reboot.

Calling dev_pm_opp_set_rate(core->dev, 0) in core_power_v1() on power-off
or in core_put_v1() would release the corner vote on unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-fix-8996-v=
enus-v2-0-ad8a4f82ac14@oss.qualcomm.com?part=3D7
