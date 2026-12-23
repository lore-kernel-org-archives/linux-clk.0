Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985770;
	b=ipb6xO7zp4l4CU4YqgfE2lyTpbFDZRU94y8QgB8vjr5PcfRL8JeVDam7Tw3N6P455/+p
	 y5kkh3tRUJTB7+trqiRhvgwhDg9HKwO7pcWRsPO5koWDiF+Z2sCpuMRebXmRrjKdA01UJ
	 r2a1m8ODHz8NUUf9l4OhNiYIvXDFKF8CkjXzdvob/78kX8Mqx6tCXMrKRjqwKp1QdViOu
	 zbkGvmor1QW14pySYeF5JwPU4pJzdhyWwwKlAna9zknN6h3+OT3Gg+97boXLEIlt+K3BQ
	 MgHpJ5FjGFLZgWKE7sUL1Ql2DO5kPr3NDAFJ49kppSmpcI4Yoj3Xaj9x6/JaWwXGlXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985770;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OA2PDb/GiwXABHw5cdDpb2Zc/e+D8TZJLrSXjjDRv6o=;
	b=2hVa9856/0sNNzHUfSq+mycMATWaCmSW47pcCk0Nf4zWslSozMRAY7gxkzR6nYqk8ieJ
	 XTkESekhXxwjdiecmNAMpIesE+S9Qu22i2QZuvb37hFUwL1cvS/AfeYMfb6e4PBRa8saX
	 fA0BFOrSSXfgMe5+0TaTBBttR5zyX8CGBXtP38TtQop3QH9Ur91o9MzduBz+btcAAOVzK
	 KhCLRXWdchTpeOZuvJCcO+WLz7e/Z960Pq1ugLgiCx/G3rdQrwOGfj4KQTNUuHHuepPro
	 fuT72iyPxbUMezPCXA9uzA7snm4pdUJDufWTOI07nKCFQJ1h7JSYPgLKyM6SBWEau/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bro+Pkc/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A51606A31A;
	Wed, 23 Dec 2026 00:29:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bro+Pkc/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5065C1F000D9;
	Wed, 23 Dec 2026 00:29:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985769;
	bh=OA2PDb/GiwXABHw5cdDpb2Zc/e+D8TZJLrSXjjDRv6o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bro+Pkc/C75T3MzowH3RW5jV32ThzjmMnCfaWSXcGsONkI/6SkD6fDRtGRe9WvfYe
	 u4puAx4TkXiA1HNC28mbm+Q+kaDFQ90LV4Unj+uu8RERATwq2k8joYXJLtgrTwr6m1
	 jmZ3hdJpzGmA3mcSyvJaUBdjbbVPhT2dI0way8NS+/Kxg69iDWXyvIgT/jAjvDrikm
	 wq8YCShuYsw4y5h54YI5bJT0YiQnPjtIrsiCjE5nvNHBxcpoKc4c65cPSTs2LNdoCk
	 jnoYZ6/9f5WRKvuJ9FgRCF98DHLw3WpoKYMLYffLdwjSmDppPzYJKWxlc3IoBdICVG
	 iwG+SRhL++/AA==
Message-ID: <sashiko-outbox-285184@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 03/19] iommu/qcom: do the secure init before enabling
 any context bank
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-3-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
 <20261223-msm8974-iommu-upstream-v3-3-4a3c5e71e61f@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 00:29:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] iommu/qcom: dead free_io_pgtable_ops() call in
  qcom_iommu_init_domain()
--

commit 71af814bd36bf547cbf3a684764395a2cbfbb5cd
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

iommu/qcom: do the secure init before enabling any context bank

This commit moves the qcom_scm_restore_sec_cfg() loop in
qcom_iommu_init_domain() ahead of page table allocation and context bank
programming so a secure init failure does not leave earlier context banks
enabled.

> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/=
arm-smmu/qcom_iommu.c
> index 7ecbf659c6260..8e2fb0fd22ffa 100644
> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c

[ ... ]

> @@ -254,15 +268,6 @@ static int qcom_iommu_init_domain(struct iommu_domai=
n *domain,
>  	for (i =3D 0; i < fwspec->num_ids; i++) {
>  		struct qcom_iommu_ctx *ctx =3D to_ctx(qcom_domain, fwspec->ids[i]);
> =20
> -		if (!ctx->secure_init) {
> -			ret =3D qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, ctx->asid);
> -			if (ret) {
> -				dev_err(qcom_iommu->dev, "secure init failed: %d\n", ret);
> -				goto out_clear_iommu;
> -			}
> -			ctx->secure_init =3D true;
> -		}

[Severity: Low]
Can out_clear_iommu and its free_io_pgtable_ops() call be removed now?

With the qcom_scm_restore_sec_cfg() loop moved earlier, the only remaining
jump to out_clear_iommu is when alloc_io_pgtable_ops() returns NULL, so
free_io_pgtable_ops(pgtbl_ops) is now dead code.  That error path also
leaves qcom_domain->fwspec set while clearing qcom_domain->iommu.

Moving the qcom_domain->iommu and qcom_domain->fwspec assignments after
alloc_io_pgtable_ops() succeeds would let the failure path jump directly to
out_unlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-msm8974-io=
mmu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com?part=3D3
