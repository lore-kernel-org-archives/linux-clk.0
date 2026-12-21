Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812574;
	b=cr/Q3jCtDriG0Sk7l/as+FW3OiIs8Gov236Mf8wvnXyQHSIcFz6ue2YYLSudetku2xok
	 LKnT0hQnSsrzWkxTFr2gMuHfSnN5vp6+uqt+DB5SySOzR+Qnvyv6Ay8Y6ZV/XxAEOoP61
	 tLWBoMwOVcSWVlq2DKfeXDrD7aE/nyB6SjsivbKAP5lhqX1EQmvE++3JNJgF9tqYq1Frd
	 MCpyb6enoJ5BtUFoR12oiGU7TerzeQyvXwJx+mpx10XAedwTZEnbuH5ldPkip4QtemCR2
	 8L5SDp4rkNbmghEE8k9DN18Ut9I3UwbyudnqNXJyKOTWEyCM3vV3ehag6UDIoI5wjvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812574;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2ZpW+/HPvvnJ/bXDJxVYYjkJK77+MabWFDaGCOGscDQ=;
	b=LEWXdbol3Wh90y6jB2Hp26xm02dkiQ6qCejUl0QAvLssU3LqEADSlAOHGYZvJAAsi9wq
	 Lvb3pv0S7jgMCyfrJxTJc3vaq9WJlVOe3PuKVnLMcRviBasBAwvhApBr4fhXwp9GpafqM
	 fCrfIpHeWIPMkq8sYQSXkrcrsm1BUU6UzjsnAuwiClBEqlSTZN0HahJo8CSGmVlcAke79
	 0u/XQkjL+h4f8OfQJ0IAjkkLwG59kxPHiuv/bzLnFNKj+y7UMhdZdfJ887piY63thk07b
	 KDOyzTKcRKuyj7yrtP1mGkKlCIDwQETXc5WN9vxwMbbbVOs5bVgHueMerB16ZHksiXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+MUHqIA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137A8606A31A;
	Mon, 21 Dec 2026 00:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+MUHqIA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1B041F000D9;
	Mon, 21 Dec 2026 00:22:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797812573;
	bh=2ZpW+/HPvvnJ/bXDJxVYYjkJK77+MabWFDaGCOGscDQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K+MUHqIA0hrq2N4S1fooIOuos7/tEZJj0HumvNIYiEEob3I853YyABRwzPLl4PLJW
	 9XClnXXrhILyBnow73OEQMC8oVnGGFbeN3PV3hxwmv2foap6lcjPZtTSLjKeqSSoM0
	 xC2TseG5sbBKvB7JC21/yvmr1peX8aEJMi4jDhpogFnpo2yED5zBxUGEiBESJFNxFO
	 UQhPy0LuuLdL2c+nn+yj+EQlEFDcGyNbIcuc6zkUxOdTrF/p7m/3VMMMJmV3XPcboa
	 S5CeZXAkixFHeFvXgXrqtTtruHJOV3YssTXEGof4I655OVMZtGq+IlnQmahy9nFtlw
	 ltWwqnHaa6eng==
Message-ID: <sashiko-outbox-280746@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 18/18] ARM: dts: qcom: msm8974: add the IOMMUs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-18-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
 <20261219-msm8974-iommu-upstream-v2-18-12882002dc07@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 00:22:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iommu/arm-smmu: missing ARMv7s Kconfig select and format
  check for QSMMU v1
--

commit 12a5ba662fc48bb04f03d67b7d497f72a401a3fe
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

ARM: dts: qcom: msm8974: add the IOMMUs

This commit adds the display, GPU, and Venus IOMMU nodes to the MSM8974
devicetree and wires the MDP and GPU nodes to their respective IOMMUs.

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

[Severity: Medium]
Can gpu_iommu silently fall back to LPAE page tables when
CONFIG_IOMMU_IO_PGTABLE_ARMV7S is disabled?

In arm_smmu_init_domain_context(), cfg->fmt is only switched to
ARM_SMMU_CTX_FMT_AARCH32_S when CONFIG_IOMMU_IO_PGTABLE_ARMV7S is enabled;
otherwise it stays on ARM_SMMU_CTX_FMT_AARCH32_L.  Neither ARM_SMMU nor
ARM_SMMU_QCOM in drivers/iommu/arm/Kconfig selects IOMMU_IO_PGTABLE_ARMV7S.

Because qsmmu_v1_init_context() does not check smmu_domain->cfg.fmt, an
ARM32 build without MSM_IOMMU or QCOM_IOMMU silently configures LPAE page
tables and triggers access-flag translation faults on GPU accesses (as
noted in commit "iommu/arm-smmu: add support for the MSM8974 GPU SMMU").

Selecting IOMMU_IO_PGTABLE_ARMV7S if ARM in ARM_SMMU_QCOM and rejecting
formats other than ARM_SMMU_CTX_FMT_AARCH32_S in qsmmu_v1_init_context()
would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-msm8974-io=
mmu-upstream-v2-0-12882002dc07@oss.qualcomm.com?part=3D18
