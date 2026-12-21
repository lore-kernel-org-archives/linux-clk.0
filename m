Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811753;
	b=X1lfDQLkYsQMoUfCv5PEXbHoRMZOkbPprq2lOJHeYonbB2VCcL37EX9DVkFqpcEHICxp
	 Vi4upw0x/nXGLFxj8ao+omLGqHAm5Ucj3sSA6QMw4PlSMwxQ5ZXP67nB62B1oK6ZM2TRn
	 N4Khvwi7pmU0EY6C2tynJKtM7Mi4LubC3R6aIncDdyZuloqvStJKKBOail82URrKkxLZp
	 jRJFPCSJ8Kv73azBS+YmW7N3tlDVoOczhiv+keUQtnx76+fhx6wosVKdyYD65+7HmErdd
	 4BX+dCuCf4s5mTzxfCjFNRUulYHyQqgduaXbr9akY0HW6kMj22u3mZ4jOVGO/XF8BhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811753;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UHUQFM1gbukaeW6v5wS1CRt4reCkDlw70HKv6e7fEEc=;
	b=r/BA1GYkbKlMgVbqcd6enr74mQc+XcRsuia2883RuVeqoKMvFTeMsZuTvBP3HfopnubS
	 8Q3RhZbdLO4PTdXa6Hg4LeCgVwWhaAT683R4xqxMybWH9qJgnZSZ91aqfzMZY/oMQt6ne
	 rTFOMpqeT67WSuxE4Ye+HpktKts7LJiyc17H85NweMxBN1dZa/KgDe6OjlcqIbK6dKQhT
	 Gk5KhmGgu2c8uq0a9Wre5Is+ktqjoRUz+VW5KGdhOljcib4Y1BBMnfRP38OUKlVCtrpgR
	 Y/Ds9+d4CucW5HXJvWF/i8w7YWFp5/S/tqdKRowwV/8IWo+rTs1zJLfdYqHzLwhNrSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdXTmWeX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85A9606A31A;
	Mon, 21 Dec 2026 00:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdXTmWeX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95DFA1F000D9;
	Mon, 21 Dec 2026 00:09:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797811752;
	bh=UHUQFM1gbukaeW6v5wS1CRt4reCkDlw70HKv6e7fEEc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AdXTmWeXJymPmXkiFmSRL8313jpPuvRWFM9jhivgUPDlm4oGzPBjZIm+VDgRoZHNV
	 ibO+3LJR5yfA3pgEmc0rcUOVVD94D9nvyTDMP560uTOAd4HPbv502L8pdbWkXDXl/N
	 1wq5Sm/KKOG4sVCrcwjUFUMq2JdRazBQ5fIgR8p7qbWN6S01X3pxVLpiiVUAZf+P0C
	 gBwZstB99tpREFxPv/4hdVXC9o0gdEaD5tpTltg37hFdHtqlJBlictcSY7n6oWXG8T
	 iqFtk37tEGzN/u8NDiuV7kPUFdBNO67Xflg747uRnwGzI72NCSesvQ8QuHbP/l45WN
	 NTKmwFOoZoubA==
Message-ID: <sashiko-outbox-280722@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/18] iommu/qcom: handle the SMMU global register
 space
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-10-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
 <20261219-msm8974-iommu-upstream-v2-10-12882002dc07@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 00:09:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iommu/qcom: skipping FSR clear in qcom_iommu_ctx_probe()
  risks fault IRQ storm
--

commit 2bcbca10e7476be62f1b03cb13cb4e230bdebdcc
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

iommu/qcom: handle the SMMU global register space

For instances with a per-instance configuration, this commit maps resource 0
as the SMMU global register space instead of local_base, skips the
SMMU_INTR_SEL_NS write, and skips clearing ARM_SMMU_CB_FSR during
qcom_iommu_ctx_probe().

> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/=
arm-smmu/qcom_iommu.c
> index 38a4f493d290a..61e2695c96a1d 100644
> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c

[ ... ]

> @@ -793,9 +794,10 @@ static int qcom_iommu_ctx_probe(struct platform_devi=
ce *pdev)
>  		ctx->secured_ctx =3D true;
> =20
>  	/* clear IRQs before registering fault handler, just in case the
> -	 * boot-loader left us a surprise:
> +	 * boot-loader left us a surprise.  Instances with a power domain
> +	 * may not be accessible yet; they are reset at first resume.
>  	 */
> -	if (!ctx->secured_ctx) {
> +	if (!ctx->secured_ctx && !qcom_iommu->cfg) {
>  		ret =3D pm_runtime_resume_and_get(dev->parent);
>  		if (ret)
>  			return ret;

[Severity: Medium]
Can skipping the ARM_SMMU_CB_FSR clear here cause an unhandled fault IRQ
storm when devm_request_irq() runs?

qcom_iommu_device_probe() enables runtime PM in the suspended state before
probing child context banks, while domains such as MDSS (still scanning out)
or venus0 (PWRSTS_ON) can already be powered on.  If the bootloader left a
latched fault in ARM_SMMU_CB_FSR, devm_request_irq() unmasks a level IRQ.

Because the parent device is still runtime-suspended,
pm_runtime_get_if_active() in qcom_iommu_fault() returns 0 and the handler
returns IRQ_NONE without clearing ARM_SMMU_CB_FSR.  That storms until the
IRQ core disables the shared interrupt line permanently.

Also, the comment and commit message state that context banks and FSR are
reset on first resume, but qcom_iommu_resume() does not touch them.  Even
after commit "iommu/qcom: restore context bank state after power collapse",
resume only reprograms banks with ctx->domain set, which is NULL at first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-msm8974-io=
mmu-upstream-v2-0-12882002dc07@oss.qualcomm.com?part=3D10
