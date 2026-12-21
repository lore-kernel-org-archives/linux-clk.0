Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811965;
	b=dTKFJrTKNFmVTEHWb3YpHZ5HreNl6Fm6h6rLqyuMeruLGyJg93HMHVxxOf6EQoRLQ5nw
	 amp/RbOMG+erofqUNn4c0P+g13wztDpxK6EI+vfKGYK2E256pm9nARURZ45nzfTle2qKq
	 R/HsF3gYvpkuR/aF7y507cWNjO75nBPBPiJ9jYY4gHL1e8+cVywsv/TEp4GmAvvTBITE+
	 1/yQpaA6vcK9NxdwioA2B3HwHz+gnADX3kVb+Mor6AE85SGe8JqbSaToWMtPJ6TD51OHc
	 1W2RenDM+aF56lw3FwKHiYh1maVUMVJRBs1n3MXTipeC39XneR6tfFNyHVV8nMdIEWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811965;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KX2z1AWfvOQpuDKLBhCKQ3ov/3ctHG30YM3nvhH7kaQ=;
	b=Nl9cqeyR558EVE2DuzTT29p8NGw7UA0u5PsPUCz4vG0OMZoqx380/ZONI49ujLaf6m1C
	 0z8BkFjNiyrvwzIc58Mgk25S3nlMXo/498dNRbyK89a0BA12y57oUqwkDJVqwuIrdyOey
	 CtNXNuri5CcYef1xLIVoY7WOd2ZayZq2BPPlXPPtSikpTFO2FF94XEWdJUEaI7C/Iejbp
	 8TNx3E5T3bW7GaRacS3MCXaWAi3EOC1j2yncjLZ2mwMABlBUZZ5PlMrPgwvAU0cuIjMRm
	 FbfjcPlRVgucjeogYgn3OGISsrY4V9ybMPuRdWjNO5wIXe+Io3Vhpdj4F6XLHdakoZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ffQlh4WB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91248606A31A;
	Mon, 21 Dec 2026 00:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ffQlh4WB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D9A71F000D9;
	Mon, 21 Dec 2026 00:12:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797811965;
	bh=KX2z1AWfvOQpuDKLBhCKQ3ov/3ctHG30YM3nvhH7kaQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ffQlh4WBVT9uDHk7FWvMF9bW2dachNyfz+aJcFPW2TYyhzsCuJN9zSrtq34zMHPba
	 NzxZJ13p6G+rjUmTZeX4nlL8xcATFwxWRl2213ECxM6++wDA+9H8cxLhRGj5iA/esM
	 /n3m5EI4KvW+UMHxxnJIlyETaPvlWEDdwcu7i6/nqkdSgixZh3gTPDSwfZs5N0QrPN
	 HJB6yMYePugh5A8KEA9wsR4/fp2Lq2UZ1+eaDY0blPW0F1EkMHjLwyjg0eYEN33MKy
	 Sc3HfwCPXaKfrURUeyB++AwME4u4ZoG/SC2PIyZMPPbntOOz3bzgXDkUxnPzKBv+kw
	 WJj99kSEmHb2Q==
Message-ID: <sashiko-outbox-280732@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/18] iommu/qcom: don't report faults on context
 banks without a domain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-4-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
 <20261219-msm8974-iommu-upstream-v2-4-12882002dc07@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 00:12:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iommu/qcom: TOCTOU double-read of ctx->domain in
  qcom_iommu_fault()
--

commit 2e66893a555ed2a90f57c5388211427b501f5cc0
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

iommu/qcom: don't report faults on context banks without a domain

This commit adds a NULL check for ctx->domain in qcom_iommu_fault() before
calling report_iommu_fault(), logging an unhandled context fault instead
when no domain is attached.

> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/=
arm-smmu/qcom_iommu.c
> index 8e602732d9f12..a54765620d23c 100644
> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> @@ -202,7 +202,8 @@ static irqreturn_t qcom_iommu_fault(int irq, void *de=
v)
>  	fsynr =3D iommu_readl(ctx, ARM_SMMU_CB_FSYNR0);
>  	iova =3D iommu_readq(ctx, ARM_SMMU_CB_FAR);
> =20
> -	if (report_iommu_fault(ctx->domain, ctx->dev, iova, 0)) {
> +	if (!ctx->domain ||
> +	    report_iommu_fault(ctx->domain, ctx->dev, iova, 0)) {

[Severity: Medium]
Can qcom_iommu_fault() still pass a NULL ctx->domain to
report_iommu_fault() if the compiler reloads ctx->domain?

Nothing serializes qcom_iommu_fault() against qcom_iommu_identity_attach()
clearing ctx->domain to NULL, so two plain loads can race:

CPU0                              CPU1
qcom_iommu_fault()
  if (!ctx->domain) -> false
                                  qcom_iommu_identity_attach()
                                    ctx->domain =3D NULL;
  report_iommu_fault(ctx->domain, ...)
    domain->cookie_type  <-- NULL pointer dereference

Because report_iommu_fault() dereferences domain->cookie_type
unconditionally, observing NULL on the second load causes a NULL pointer
dereference in hardirq context.

Reading ctx->domain once into a local variable with READ_ONCE() (paired
with WRITE_ONCE() on updates) avoids the double-read.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-msm8974-io=
mmu-upstream-v2-0-12882002dc07@oss.qualcomm.com?part=3D4
