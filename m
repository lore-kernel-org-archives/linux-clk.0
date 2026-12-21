Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811988;
	b=atRn+W0SPDvSTEoZxYVQUSOyTCy0lbr/lSZJ+M7UFyyGSpXX09eoXzqRYDvdseK3CA+z
	 P3Cuh6ypNoXp+HMGks60AZXZWam//gjn+ZslAfZ5LvIQQUoTF9zguFJH99e3/SCtKuRrw
	 m72BM1lf5PgJh/3RWAxKrjo1fatcvBfxDPRkSE9r8GZxA8j0nj/t9jz/g804D2CY/ZCSj
	 L2aqJYVqv6/tMfGzoRaehInhF/K2p4up05d/QxH8/FI6vSOHoGMAK5N0GjAlg9BR4TvuF
	 qhxl+YxtqtYn27Ie0NGSPIUcU33w15BeD86hKrkdQUHmG4rurKC+H68ULS3aW0FQv4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811988;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iHLnrBuUldsqAjCb9ZFxTUsoGEmAxvOzGmq11ulKD6I=;
	b=t4KHx+eieI5ev3VHwmkIlMca1DRx2w+1qa3J5ltSCkpSahds88eAFBuuVFSyy4e6ICjv
	 xccq7gWa1pYEOYnYXwVwKk5zQEb0o1DhbxpF2QCUHtyMUas6g/dMowXTDUqACALITVoDx
	 h1shQHObFCul8vwvHUryg4ukEbCUXSOWzefsoW1arKC1vRhIH5y3Am6He26OwyfdJd3mH
	 W/ceG5+mPmooNzJeNTH5MIjS3G/m3sXJw+gZn0zS8LxgIkJm5/zqivXB1RAigT2tl3XAF
	 eZIg15kvTSUVQkQJat69cssEYevNHvnM27v1mG8V48jTzU81q8GvRaHhPPj+MSByHTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtmS7lfg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0586B606A31A;
	Mon, 21 Dec 2026 00:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtmS7lfg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52A9E1F000D9;
	Mon, 21 Dec 2026 00:13:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797811987;
	bh=iHLnrBuUldsqAjCb9ZFxTUsoGEmAxvOzGmq11ulKD6I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZtmS7lfgRn3STyKoJ7HF3fnO6NoNk5EYXTyjZxywwgxQ57M0GxSk6jRbr/1ZUgiWm
	 MyNKtfYHKLxLPbT2RVCrmUP2ZXQ3VTI3V0pEEAoKA/DX3V5vZSQDIOOT0wq9yyUg2J
	 LD/Xg4y0lLHiRKj6ISo0ga2i2iUZlkeWNOaH4QNxB38s+72+mmy4V3L4GqNMcX8//2
	 k7hCBossLp9cn87GnoHinruJRGGv8tWsv2vIamCNpTQn4cNr3f41ChnB+/Z1IXhurg
	 dDLbFC40iv3ogvBr1wDh34f1XYF2VKrGNYEC5ltN35SRPT7Ce6zELAIFVzoayhxqwH
	 d8NIPTtZcsnKA==
Message-ID: <sashiko-outbox-280733@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/18] iommu/qcom: support the short-descriptor
 pagetable format
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-8-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
 <20261219-msm8974-iommu-upstream-v2-8-12882002dc07@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 00:13:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iommu/qcom: wrong TTBR width and TCR order in
  qcom_iommu_program_ctx()
--

commit 1a374d67f056e778beb06ac9639f8b81a89b7568
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

iommu/qcom: support the short-descriptor pagetable format

This commit adds per-instance configuration support to qcom_iommu to
select the ARM_V7S short-descriptor pagetable format, programming
CONTEXTIDR for the ASID, PRRR/NMRR at the MAIR offsets, and a 32-bit
OAS.

> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/=
arm-smmu/qcom_iommu.c
> index 2baca66ffc203..799a2c712d9d0 100644
> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c

[ ... ]

> @@ -245,8 +257,11 @@ static void qcom_iommu_program_ctx(struct qcom_iommu=
_dev *qcom_iommu,
>  	iommu_writeq(ctx, ARM_SMMU_CB_TTBR0, ctx->ttbr0);
>  	iommu_writeq(ctx, ARM_SMMU_CB_TTBR1, 0);
> =20
> -	/* TCR */
> -	iommu_writel(ctx, ARM_SMMU_CB_TCR2, ctx->tcr[1]);
> +	/* TCR; the v7s ASID lives in CONTEXTIDR instead of TTBR0 */
> +	if (qcom_iommu_pgtbl_fmt(qcom_iommu) =3D=3D ARM_V7S)
> +		iommu_writel(ctx, ARM_SMMU_CB_CONTEXTIDR, ctx->contextidr);
> +	else
> +		iommu_writel(ctx, ARM_SMMU_CB_TCR2, ctx->tcr[1]);
>  	iommu_writel(ctx, ARM_SMMU_CB_TCR, ctx->tcr[0]);
> =20
>  	/* MAIRs (stage-1 only) */

[Severity: Medium]
Should ARM_SMMU_CB_TCR be programmed before CONTEXTIDR/TTBR0/TTBR1, and
should TTBR0/TTBR1 use 32-bit iommu_writel() in ARM_V7S mode?

In ARM SMMUv1/v2 short-descriptor mode (TTBCR.EAE =3D=3D 0), SMMU_CBn_TTBR0
and SMMU_CBn_TTBR1 are 32-bit registers with reserved upper 32-bit
offsets, so unconditional iommu_writeq() writes to reserved offsets (or
issues a 64-bit MMIO store on 64-bit kernels).

Writing TTBR0, TTBR1, and CONTEXTIDR before ARM_SMMU_CB_TCR also uses
the prior TTBCR.EAE setting, which can misconfigure the context bank if
firmware left EAE set.  Compare arm_smmu_write_context_bank(), which
writes TCR first and uses 32-bit TTBR writes for AArch32-S.

Separately, qcom_iommu_init_domain() sets ctx->tcr[1] =3D 0 for ARM_V7S,
which is unused since qcom_iommu_program_ctx() skips ARM_SMMU_CB_TCR2
for that format.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-msm8974-io=
mmu-upstream-v2-0-12882002dc07@oss.qualcomm.com?part=3D8
