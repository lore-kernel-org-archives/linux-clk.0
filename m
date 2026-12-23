Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986215;
	b=yXYNLDRpl12p24Ti8+j84NS3GjIrIX5n501jm8hbXBvifDdQMBW0T2AF1gh38o9qiEko
	 AnVGA/GyeUdOVurqMezOXWvVh3f/9gaoaf/o/RdMz34T059mbT1D8q1Bj6nM8ksRPghKp
	 Gh8t1Saoe/MyExS4s7uXz/aZR6fwTQ0nPChHrCZZNY6DtqZRUJqiLw6uNtW2KdKNJ8XY+
	 CcNATg7isdqOQZFbXp8zmM1LM5EbpI4tEFDHnT3mfSbp0QUKO96+jaYLnF6tPBxSp/sFF
	 GjXRUgQjCvIXxhSIsSjIV4NlXua5kFEoRrAUb1HQC+FQFYajruD4WLL6wxaqK7DwKow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986215;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YUx14qc2lqS+du3AQkq1QtqMoESQ6J8wQkUCcLdm+yM=;
	b=yDZkfb0STXIPo1+v3vefePnw17yLhWfMwe8ey5OgxHtgDEcfP0kf8prolU0kwGGUZmYW
	 KdFsiqPk0XVlySSijz3gevMkAMJE96BVwC3jhq42AzIFiIuMCk9bgy0BbpFG1oavb2gl/
	 V/HZWLUgEwD3a2Unf9SdB5LSlYZpUJGqfPSW8twMW+qTTUGfab6jci8+LjtRg9t+94QHG
	 zJbbDWMjwcRi15l3Raj4L0XlfaRHd/qArfRBFk5O01jF7kdtnPvqTGQ7JVzZYnNMeeXVQ
	 qqhCCoot4MjGe1gJ/AipG0mum8de/hjFUDOWZ8jsqmreFjfH8uoRvQWW0EzBrUC0xDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mu6hvFN0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B68606A31A;
	Wed, 23 Dec 2026 00:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mu6hvFN0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FE641F000DA;
	Wed, 23 Dec 2026 00:36:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986214;
	bh=YUx14qc2lqS+du3AQkq1QtqMoESQ6J8wQkUCcLdm+yM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mu6hvFN0E3HMTeDHklP4kBbcrcweNaI4WdDRUaStYf/qTIZBuQaHfl2Bo6U5XjXRs
	 kAoPSfKmb4uVIk1BygxDy1JYMox8lKF7j57FpaN+A7yVWhntx3lg/IIfbmNjLUYdeC
	 9+FLBwwKElaLepq81GxbPkD/LfVJa/7Vil6afsyLFjTXC5hN++mqifFPKe6lcarVtl
	 BFvhXELwqU19W9H/pC8Am3r8w68Lw4pkNFDVElKoP6u+GNPBFrIU6VUh4iJi+KeBaZ
	 yPrw4DFbfhMAwEwO1CKzBdTQmMgLybGtKJ4q2ir8V89uCTW48l+C5skc3lISombW2r
	 nyT7YWBr7WnRg==
Message-ID: <sashiko-outbox-285204@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 13/19] iommu/qcom: halt the micro-MMU while
 programming context banks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-13-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
 <20261223-msm8974-iommu-upstream-v3-13-4a3c5e71e61f@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 00:36:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iommu/qcom: missing MMIO barriers around qcom_iommu_unhalt()
- [Medium] iommu/qcom: per-CB halt/unhalt unhalts shared micro-MMU
  mid-restore
--

commit 837c74677db6cf4714699628cb9734f64d1e43e9
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

iommu/qcom: halt the micro-MMU while programming context banks

This commit adds a per-instance micro-MMU halt/unhalt handshake via
QCOM_IOMMU_MICRO_MMU_CTRL around context bank programming in
qcom_iommu_program_ctx() and context bank disable in
qcom_iommu_identity_attach().

> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/=
arm-smmu/qcom_iommu.c
> index 2bcb5fb8839ef..af4159ff0d99b 100644
> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c

[ ... ]

> +static void qcom_iommu_unhalt(struct qcom_iommu_dev *qcom_iommu)
> +{
> +	void __iomem *reg;
> +
> +	if (!qcom_iommu->cfg || !qcom_iommu->cfg->halt)
> +		return;
> +
> +	reg =3D qcom_iommu->global_base + QCOM_IOMMU_MICRO_MMU_CTRL;
> +
> +	writel_relaxed(readl_relaxed(reg) & ~MICRO_MMU_CTRL_HALT_REQ, reg);
> +}
> +
>  static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
>  				   struct qcom_iommu_ctx *ctx)
>  {
>  	lockdep_assert_held(&qcom_iommu->cb_lock);
> =20
> +	qcom_iommu_halt(qcom_iommu);
> +
>  	/* Disable context bank before programming */
>  	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
> =20
> @@ -304,6 +352,8 @@ static void qcom_iommu_program_ctx(struct qcom_iommu_=
dev *qcom_iommu,
>  	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, ctx->sctlr);
>  	/* Translation has to be enabled before the master resumes */
>  	mb();
> +
> +	qcom_iommu_unhalt(qcom_iommu);
>  }

[Severity: Medium]
Should the micro-MMU halt/unhalt wrap the multi-context-bank loops instead
of sitting inside qcom_iommu_program_ctx()?

QCOM_IOMMU_MICRO_MMU_CTRL is shared by all context banks of the instance,
and qcom_iommu_resume() already holds cb_lock across the loop restoring
all active context banks after power collapse:

drivers/iommu/arm/arm-smmu/qcom_iommu.c:qcom_iommu_resume() {
    ...
	mutex_lock(&qcom_iommu->cb_lock);
	for (i =3D 0; i <=3D qcom_iommu->max_asid; i++) {
		struct qcom_iommu_ctx *ctx =3D qcom_iommu->ctxs[i];

		if (ctx && ctx->domain && !ctx->secured_ctx)
			qcom_iommu_program_ctx(qcom_iommu, ctx);
	}
	mutex_unlock(&qcom_iommu->cb_lock);
    ...
}

Unhalting after each bank re-enables the shared front-end while remaining
active banks still hold lost post-power-collapse state.  It also repeats
the global halt, drain, and up to 100 ms poll timeout once per bank in
qcom_iommu_resume(), qcom_iommu_init_domain(), and detach.

[ ... ]

> @@ -510,7 +560,9 @@ static int qcom_iommu_identity_attach(struct iommu_do=
main *identity_domain,
> =20
>  		/* Disable the context bank: */
>  		mutex_lock(&qcom_iommu->cb_lock);
> +		qcom_iommu_halt(qcom_iommu);
>  		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
> +		qcom_iommu_unhalt(qcom_iommu);
>  		WRITE_ONCE(ctx->domain, NULL);
>  		mutex_unlock(&qcom_iommu->cb_lock);

[Severity: Medium]
Can the relaxed unhalt write here reorder ahead of clearing
ARM_SMMU_CB_SCTLR?

ctx->base and qcom_iommu->global_base + QCOM_IOMMU_MICRO_MMU_CTRL are in
separate 4KB pages more than 1KB apart, so on 32-bit ARM writel_relaxed()
and readl_relaxed() are not ordered without an explicit mb().

Without a barrier before qcom_iommu_unhalt(), the micro-MMU can resume
client transactions against a still-enabled context bank during detach.

Similarly, qcom_iommu_program_ctx() calls qcom_iommu_unhalt() after its
final mb(), leaving the relaxed unhalt write unordered before callers
resume masters.  Adding mb() before and after the write in
qcom_iommu_unhalt() would cover both callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-msm8974-io=
mmu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com?part=3D13
