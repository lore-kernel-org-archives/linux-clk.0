Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812457;
	b=g88WPVtacAOz7/ai2hweOoAUi0wv1Bz980cVVTAdv7YecTIO2OX67i3Q+xj14acWEIE2
	 dlD9XGulwxS6OHJ0MSsqyM6AhEqer83BnlNJSH1z8dS+0AZGwRSng3+DLXrbTgCM82OF/
	 WLAMp+RYlhcYWv3R0XT05HXAeru99KR4b+SDIXIQqYIWqoe2yrPgKh6R5ID75EYBUqJbn
	 LBr3UioMY61PqnXSUTi5cFEl0X6w0FvCwSTkaYTtL2ZkYA0hKIE/uNoOMmCRkjOFbPWdM
	 vqXcTJPYcCcgtuMQu92Pu/sUeAGE07BxcwpWnMWbkC4GjOE5vNpqI3WvrEJ5H5JJUjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812457;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dYfDPWe8OEga7ct8UVykLRbOvNvkhNFVbrGyrbuZs68=;
	b=g8olTiIBxU80MyvYDYoMBCdkoPjS0JOqcuqa4HoVj8XhyoFvZI6WZHtGdZ77ueSRxxGD
	 1MKR2mtdVlgmofgX4sLyFTAXCGP+5AdukuJc5k2A7jDd4jOntpk6niljBbZqVCIufBNFT
	 8SpF1M+mrST5IHU1n2RngLorllvMBXdz3uI1I+kGYNYECrx0EH/PrVh8smmtPtxRKuta0
	 WVuOfbtYQH8ejdgRHDItU5pt3ponrRYrcjTvRifc+NdzYr0J6QWlBe+fpzZ015cgdzbxg
	 UH6rj+DKXrZduaeJUsmMd0Y9MMOSe2MLeoejcacjZfGv5CwRFbXYGSsvyG8wizpIXWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NtLLHN2t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D922A606A31A;
	Mon, 21 Dec 2026 00:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NtLLHN2t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C4E91F000D9;
	Mon, 21 Dec 2026 00:20:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797812457;
	bh=dYfDPWe8OEga7ct8UVykLRbOvNvkhNFVbrGyrbuZs68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NtLLHN2tXSXYIGxH95XXNLzUUF9rXTNo5HODS+YVPm6seUY3Vp6iV0pN8ONPmd/Uf
	 /gFnqomjX+UlQioxlLmB/HMFKcz3XIEgKKZ/RHe+1mvF0DAsmW+Mib1xUMQ7zLzC76
	 OY2RLRDMzWtZJdh4pl3NOdIG+5bLu/6W8kcYmmP8/rDyO7QTYDVb4f+Tw6MfzUKg7M
	 5mk2Q1BVNdEShZflCqfGXNtSEdQ/wj4kNtScyOskBPw0un4C4aNAdiVfr6BrK9q0OH
	 plI/Z3bW7OjQ4ZfeKJDzJi2ECGAZ+xIVMmHPtMwMUoXSgT4rqUT5r0158JMMUzFRy0
	 QNd2JzQBLG8UA==
Message-ID: <sashiko-outbox-280739@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 12/18] iommu/qcom: halt the micro-MMU while
 programming context banks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-12-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
 <20261219-msm8974-iommu-upstream-v2-12-12882002dc07@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 00:20:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iommu/qcom: CB disable paths bypass micro-MMU halt and
  halt_lock
- [Low] iommu/qcom: NULL pointer arithmetic in
  qcom_iommu_halt()/unhalt()
--

commit b16d88e0d39068665b5c3c3e3ad8e03d6c1e29b1
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

iommu/qcom: halt the micro-MMU while programming context banks

This commit adds a per-instance micro-MMU halt handshake serialized by
qcom_iommu->halt_lock around context bank register programming in
qcom_iommu_program_ctx().

> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/=
arm-smmu/qcom_iommu.c
> index 2e4c48028c74c..2b0c53d73d8bd 100644
> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c

[ ... ]

> @@ -248,9 +260,44 @@ static irqreturn_t qcom_iommu_fault(int irq, void *d=
ev)
>  	return ret;
>  }
> =20
> +/*
> + * Halting the micro-MMU quiesces the translation front-end: it stops new
> + * client transactions being accepted and waits for the outstanding ones=
 to
> + * retire, so that the context bank registers can be reprogrammed without
> + * in-flight traffic racing the change.
> + */
> +static void qcom_iommu_halt(struct qcom_iommu_dev *qcom_iommu)
> +{
> +	void __iomem *reg =3D qcom_iommu->global_base + QCOM_IOMMU_MICRO_MMU_CT=
RL;
> +	u32 val;
> +
> +	if (!qcom_iommu->cfg || !qcom_iommu->cfg->halt)
> +		return;
> +
> +	lockdep_assert_held(&qcom_iommu->halt_lock);
> +
> +	writel_relaxed(readl_relaxed(reg) | MICRO_MMU_CTRL_HALT_REQ, reg);
> +
> +	if (readl_poll_timeout(reg, val, val & MICRO_MMU_CTRL_IDLE, 10, 100000))
> +		dev_err(qcom_iommu->dev, "timeout waiting for micro-MMU halt\n");
> +}
> +
> +static void qcom_iommu_unhalt(struct qcom_iommu_dev *qcom_iommu)
> +{
> +	void __iomem *reg =3D qcom_iommu->global_base + QCOM_IOMMU_MICRO_MMU_CT=
RL;
> +
> +	if (!qcom_iommu->cfg || !qcom_iommu->cfg->halt)
> +		return;
> +
> +	writel_relaxed(readl_relaxed(reg) & ~MICRO_MMU_CTRL_HALT_REQ, reg);
> +}

[Severity: Low]
Can computing reg before the cfg check perform NULL pointer arithmetic in
both qcom_iommu_halt() and qcom_iommu_unhalt()?

When qcom_iommu->cfg is NULL (as on qcom,msm-iommu-v1 and qcom,msm-iommu-v2=
),
qcom_iommu_device_probe() leaves qcom_iommu->global_base as NULL.  Adding
QCOM_IOMMU_MICRO_MMU_CTRL to NULL triggers undefined behavior and UBSAN
pointer-overflow warnings on every qcom_iommu_program_ctx() call.

Computing reg after the early-return check avoids this.

>  static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
>  				   struct qcom_iommu_ctx *ctx)
>  {
> +	mutex_lock(&qcom_iommu->halt_lock);
> +	qcom_iommu_halt(qcom_iommu);
> +
>  	/* Disable context bank before programming */
>  	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
> =20
> @@ -275,6 +322,9 @@ static void qcom_iommu_program_ctx(struct qcom_iommu_=
dev *qcom_iommu,
> =20
>  	/* SCTLR */
>  	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, ctx->sctlr);
> +
> +	qcom_iommu_unhalt(qcom_iommu);
> +	mutex_unlock(&qcom_iommu->halt_lock);
>  }

[Severity: Medium]
Should the context bank disable paths in qcom_iommu_identity_attach() and
the out_disable_ctx rollback in qcom_iommu_init_domain() also take
qcom_iommu->halt_lock and halt the micro-MMU around clearing
ARM_SMMU_CB_SCTLR?

Both paths write ARM_SMMU_CB_SCTLR =3D 0 directly.  On instances with
cfg->halt enabled, doing so without halting lets live DMA transactions race
with disabling stage-1 translation, and skipping halt_lock lets the write
run concurrently with qcom_iommu_program_ctx() on another context bank.

Both callers run in sleepable context with a runtime PM reference already
held on qcom_iommu->dev, so they can serialize on halt_lock and bracket the
SCTLR write with qcom_iommu_halt() and qcom_iommu_unhalt().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-msm8974-io=
mmu-upstream-v2-0-12882002dc07@oss.qualcomm.com?part=3D12
