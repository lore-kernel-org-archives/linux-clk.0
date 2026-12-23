Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986731;
	b=FLevm4ite2HvNKIWUFaFuaii6cCndOLKov8ciKQuV7MgaEYdJTwAP3XSVx7C7HvCuYP2
	 YUHVWEYZJ2NfeOYOUOb3nhituOWNRdD1/X+3Co7hdvE64YOxT0aMOTRvid11fAatAqNEq
	 Bnn7W2DxESOyrBTj2Ajh5VjKFZI+dBlZp7xpmAD3hF76U3Xtnt1npHwNFf1YxJzHBe9kr
	 Pm6IiR/KIEffJAQbLecfaCWwNzsjd2m9OiU//aoWGrwwDo69EQWdqWrAcQseqkCrmqUtS
	 L7HuNt+OCxLQKf4tHlPSEqmt7GmMbSbGib0ySi8ww+BVGZolV6O9GgDOMyd0ERuC0IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986731;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/7YJPmmdH4nfkYtpJenguR/WaawFn4tZj/rFwpsTjAo=;
	b=h0KTlQSamUYWxB/JgYY3Q3MSJxxb9/grJuVTum+1+NxKV94Ufzmp0eI7IsmCxtRoV+OS
	 93kxvhy/FuFHA5yMw0dw/cBNxzxhZWOalbGkNx2hCGVRNs6o/AI67gXqmDuPXw/VS67Vc
	 djBJkyS+uaayJ0rZ1TjuNobSVv+sf/3xgNg/ClqcOxhJadZVSSiL2DU0RvTIyHq+OBjv0
	 Pco3gVNcvuaIP0EkaIsEmuAAgKHgGALJc10aCI3GkSZJb39RLV9ip+Sw1Of2tKApQ7n3R
	 qDAnOCuyRa69w1p0hsaC3784BJgXYQFNBVNI6Ye5fiTyEw2sNwU+ku0QPOjKbLNMeCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cnc0YDsK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A969606A31A;
	Wed, 23 Dec 2026 00:45:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cnc0YDsK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E07F31F000D9;
	Wed, 23 Dec 2026 00:45:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986731;
	bh=/7YJPmmdH4nfkYtpJenguR/WaawFn4tZj/rFwpsTjAo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cnc0YDsKeqBzAcS6lIqp5arpDqOJ3JHAfCH4wPFuWpbFIareB9kM5L9DXJXjHZ/Iu
	 puzs3yV7xL6LtYvbZbpPacdxvvyaT0kXkVlwfhHdEaz/oLpN0L2OQ8/+r8R/cbeiFD
	 aO+xj24AM1MlljPsDOVYP4uDDylh4BZ7qYbKwNyIw5FR7dRuYWD8CGxqAJb1ie1xoK
	 W3FzDjMODhDgrMiXt8J7A1NUiQELkgYg3kmEkgiIgC4zkVBwFJClIvLDCV16MtZp1u
	 Mt8tpGHCjkAE1Y98OKzuP80gr0MbxvFXQbLC6UWiTa8bRjHvGZZfBFAgnjLq7EXFvj
	 YgnAgzBQx/gXw==
Message-ID: <sashiko-outbox-285215@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 19/19] ARM: dts: qcom: msm8974: add the IOMMUs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-19-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
 <20261223-msm8974-iommu-upstream-v3-19-4a3c5e71e61f@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 00:45:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ARM: dts: qcom: gpu_iommu pins OXILI_GFX3D_CLK prepared
  across runtime idle
- [Medium] ARM: dts: qcom: msm8974: gpu_iommu pins RPM GFX3D clock
  prepared at idle
--

commit 0ad6a812e5f7ee35bdacdc02f27710953df42291
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

ARM: dts: qcom: msm8974: add the IOMMUs

This commit adds the MDP, GPU, and Venus IOMMU nodes to qcom-msm8974.dtsi
and wires the MDP and GPU nodes to their respective IOMMUs.

> diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts=
/qcom/qcom-msm8974.dtsi
> index e405cf754c57a..6b50782b22d60 100644
> --- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> +++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi

[ ... ]

> @@ -2212,6 +2236,54 @@ opp-27000000 {
>  			};
>  		};
> =20
> +		gpu_iommu: iommu@fdb10000 {
> +			compatible =3D "qcom,msm8974-gpu-smmu", "arm,smmu-v1";
> +			reg =3D <0xfdb10000 0x10000>;
> +			#iommu-cells =3D <1>;
> +			#global-interrupts =3D <2>;
> +			/* context faults are signalled on context interrupt 1 only */
> +			interrupts =3D <GIC_SPI 229 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>;
> +
> +			clocks =3D <&mmcc OXILICX_AHB_CLK>,
> +				 <&mmcc OXILICX_AXI_CLK>,
> +				 <&mmcc OXILI_GFX3D_CLK>;
> +			clock-names =3D "iface", "bus", "tbu";

[Severity: Medium]
Does listing OXILI_GFX3D_CLK on gpu_iommu pin RPM_SMD_GFX3D_CLK_SRC
prepared across GPU runtime idle?

oxili_gfx3d_clk has CLK_SET_RATE_PARENT and is parented by gfx3d_clk_src
(RPM_SMD_GFX3D_CLK_SRC), whose clk_smd_rpm_ops only submit and release
active and sleep RPM votes in .prepare and .unprepare.

arm_smmu_device_probe() calls clk_bulk_prepare_enable(), whereas
arm_smmu_runtime_suspend() only calls clk_bulk_disable().  When
msm_gpu_pm_suspend() -> disable_clk() runs, prepare_count stays non-zero
and dev_pm_opp_set_rate() votes 27 MHz in active and sleep sets while idle.

> +			power-domains =3D <&mmcc OXILICX_GDSC>;
> +		};

[Severity: Medium]
Should gpu_iommu be disabled by default like gpu, or avoid pinning the
RPM GFX3D clock vote when the GPU is unused?

Without status =3D "disabled", gpu_iommu probes at boot even on boards where
gpu is disabled, leaving RPM_SMD_GFX3D_CLK_SRC prepared at INT_MAX in both
active and sleep sets across runtime idle.  arm_smmu_pm_resume() also
calls clk_bulk_prepare() even when runtime-suspended, re-voting INT_MAX.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-msm8974-io=
mmu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com?part=3D19
