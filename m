Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986115;
	b=CfpuH9HZAwa6wIm9om8Ia3T07GhNsuo2NvQS2+Deg4tTDqr/H80Jhm65VUOhNW4YS7PG
	 LuhIMqA3RCbKaMX+c0Fd7dwz2GlwshjVx1a/+a7ujy2vidCDmT3frtSBveNkOuUQiBQfg
	 dW3DtirRqc7IhPpKxiGSEu90Y3r3zTK7xy7mCeuOA+IVuMfyFWJlqUqTsnmyoEaUBjBch
	 EvNPJkW99pJaWYEPabcSd02HrT1OcjTz3KUSsO1qV1lU2e813sk78NvuGGyUmNlYsnH5R
	 r2fR30DnJdwElmhPC4CYa5HlJzwJi/HnSKfxWfBG9X+yewHL42Nslo0zaSW1QRaTyRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986115;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PwmzISb+xzU19HJqpc3FW1wibmyYl3+PfyYCAnTIjcM=;
	b=iBDs0cGXKHr28WIKz3ydoCG1GLvX3AASdW+f3/JDJJGfyRizdZIU7OFIwNpszn5E+6CY
	 kEXxCybNyCj9eRZK9vyQW3RoSiAz+JJQrJt1awvWa+AExdZUcES4Wg1WWk0jIegNSMSeC
	 drffJa892Yg1WepCQ13sq1/K2YJ1e+yOg2DV+54hzbkOR5j4jFemxcRILLQfswUgwWuPa
	 FRsoLtoVmZ6oxmeHH5PpK7gaEgI48ork93FwTMVSNdS6dm2GRmemY94f8N2btFmOc27Rz
	 yPvwh5S9OxDwBJonQAPj/Vxmo1Lt87LiUHFxPlgjmVuBlIn2lpD3XLyke00yYy3AiiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2NCl5Uk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC40606A31A;
	Wed, 23 Dec 2026 00:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2NCl5Uk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1025B1F000D9;
	Wed, 23 Dec 2026 00:35:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986115;
	bh=PwmzISb+xzU19HJqpc3FW1wibmyYl3+PfyYCAnTIjcM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P2NCl5UkEVGl5Vh9wix6jYEdzEo8gLGYuo96Zfhul1Ig8j4DlpRJNLr3lstmHgPhZ
	 caB/5Rqyv7ayQihbFVglt4rxubty4L8P0fRJ9oUWesHlIacvchQX+U4IRkgPAH/VE/
	 M3CWDhrE9YrM3pru5/YvijeZIgKzHJDGuN0+ymjpQvHVBaPpApSu6+wuWti4dNJQq3
	 chZxV9ZNo+AEt7blx/1zTD/o/rXd5jKB3aHIm87bvgHbd483uE0oJI71WqmVEnSFP5
	 34a8PAZwseGY8XYjVsqnRAztIIT298WiLZ+UDh4TLkkjdDqvzI03vUjn2QzF9nWb0F
	 vXX2dlZEY+BjA==
Message-ID: <sashiko-outbox-285200@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 15/19] iommu/qcom: program BFP (prefetch) settings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-15-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
 <20261223-msm8974-iommu-upstream-v3-15-4a3c5e71e61f@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 00:35:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iommu/qcom: missing MMIO barrier after BFB writes in
  qcom_iommu_bfb_setup()
--

commit f1894376c0a97f7c61d055df8b99b24de3d8b436
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

iommu/qcom: program BFP (prefetch) settings

This patch adds support for programming per-instance BFB prefetch
registers in the implementation-defined space during IOMMU resume.

> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/=
arm-smmu/qcom_iommu.c
> index 011d9ce408aac..09742d3e3afc1 100644
> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c

[ ... ]

> @@ -274,6 +281,25 @@ static irqreturn_t qcom_iommu_fault(int irq, void *d=
ev)
>  	return ret;
>  }
> =20
> +static void qcom_iommu_bfb_setup(struct qcom_iommu_dev *qcom_iommu)
> +{
> +	const struct qcom_iommu_cfg *cfg =3D qcom_iommu->cfg;
> +	unsigned int i;
> +
> +	if (!cfg)
> +		return;
> +
> +	/* The BFB registers sit in the implementation-defined space */
> +	for (i =3D 0; i < cfg->num_bfb; i++) {
> +		if (WARN_ON_ONCE(cfg->bfb[i].offset >=3D SZ_4K))
> +			continue;
> +
> +		writel_relaxed(cfg->bfb[i].value,
> +			       qcom_iommu->global_base + QCOM_IOMMU_IMPL_DEF +
> +			       cfg->bfb[i].offset);
> +	}
> +}

[Severity: Medium]
Should qcom_iommu_bfb_setup() issue a memory barrier after the
writel_relaxed() loop?

In qcom_iommu_resume(), if cfg->ctx_restore is false or no non-secured
context is active, qcom_iommu_program_ctx() is skipped and resume
returns after spin_unlock_irq().  On ARMv7 SMP, that unlock only emits
inner-shareable barriers and does not order relaxed Device MMIO writes.

Even when qcom_iommu_program_ctx() does run, it accesses registers more
than 1K away before its own mb().  Without a trailing mb() or wmb() when
cfg->num_bfb is non-zero, a resuming client master can start DMA before
the BFB prefetch settings have taken effect.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-msm8974-io=
mmu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com?part=3D15
