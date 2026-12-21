Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812044;
	b=JHJTIe2Dk9yLNTT4eNJSEpYCxHOYyapt2f3yw1nZfrplmypNzNkRfCXQfC/d1EWFC6cb
	 D+y8X3VZhYm9ZiC+0bsS9BDmjmJ3QDormDdnwz/+FRFiBPEZ/4frFP1ewWJ+Qp/jhd53k
	 il5C8zoOJWXbEZXMQWgwk+lJebVfyIFa6AJQriXPVMR9FhfDntHJIocML+uwL/lRrFKXY
	 rQkcUr1yDQlaQTr+3kuRD4PO7lXk6OcYc+PPyzBdagGW/Qm3EfN4IVCtCxGFN7yJpeMtL
	 ovHJUEX2GALg3TzEJ8gzp97MLrlf7PbRefgBHRpMHEGV5LyJLNo50bhdg503oXNje4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812044;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yF5Qc7p8gowgxZZr8yDHb69H2XVGrnuPyY679C/yC9Q=;
	b=vRTZfQOeoEi5TTc0HMwa36aiAT4Z/yC/5YF/NG6/hEOX9I+t6/+01zDHfROxawiLwgZu
	 tql0nYTQxDMev8Y7RS/9OhjzHrKgwsHcr7qLRGEcTJrb0LhU3je3ywcyWXdauqPIssWvv
	 MTvloI7fwRuzJjwAUBLD5+sei1bQ+PIyIpvYE8I+VROaDncj9uFAjXG/DV/lO7IN5xinb
	 aF8uiPX9a5/hXq38PaTcy/QhfjdzfMn1YgdITdcTMSdy7DmOouSM/nGSf10xmsoZfsjQa
	 wkGs65CeTvdp5X2vgDzI338sM7dwIpqxYrTozJilo+Xkct7o9FxIyQ6i/o4Hc+gt2Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVoYtjsh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE95606A31A;
	Mon, 21 Dec 2026 00:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVoYtjsh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8A841F000D9;
	Mon, 21 Dec 2026 00:14:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797812044;
	bh=yF5Qc7p8gowgxZZr8yDHb69H2XVGrnuPyY679C/yC9Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dVoYtjshZT1nrfWj47Y4hj9MOCKh/2moE2r3yGloE38alIUpF+xAQ7U+8AIiA0ARW
	 OpAaz1ozE6iOOQl16QCPZZH3qJ2pwSaz3JlIEqkurRvdg6k+WZ5HuYph/sZhKILqAZ
	 GcZaGUC5FBMbWfwNUD8m1JC1/uNhwYG2Bx9Hm/JmfnWnjkv3UZTHoDnxpf/7y3Xuk6
	 j/vcAr3KHZzmyzwt10Rc5GsDRNB+MKBlTAq3VyDc9b75IGRirjGRmTS/iZcIZuMP21
	 NZSwbVjqNzwnCvTAE6LBJtvII79DwXIiABhpVl/wXcQu1vflA+851T+4k3YBmT8qM3
	 LBIDaRdp5wogQ==
Message-ID: <sashiko-outbox-280735@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/18] iommu/qcom: disable the programmed context
 banks if domain init fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-3-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
 <20261219-msm8974-iommu-upstream-v2-3-12882002dc07@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 00:14:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iommu/qcom: unsynchronized ctx->domain teardown in
  qcom_iommu_init_domain()
--

commit f2769789b7c584c23d7504084605b1ae2e921e4c
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

iommu/qcom: disable the programmed context banks if domain init fails

This commit disables already programmed context banks and clears their
ctx->domain pointers when qcom_scm_restore_sec_cfg() fails midway through
qcom_iommu_init_domain().

> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/=
arm-smmu/qcom_iommu.c
> index 7ecbf659c6260..8e602732d9f12 100644
> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> @@ -258,7 +258,7 @@ static int qcom_iommu_init_domain(struct iommu_domain=
 *domain,
>  			ret =3D qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, ctx->asid);
>  			if (ret) {
>  				dev_err(qcom_iommu->dev, "secure init failed: %d\n", ret);
> -				goto out_clear_iommu;
> +				goto out_disable_ctx;
>  			}
>  			ctx->secure_init =3D true;
>  		}
> @@ -314,6 +314,14 @@ static int qcom_iommu_init_domain(struct iommu_domai=
n *domain,
>  	mutex_unlock(&qcom_domain->init_mutex);
> =20
>  	return 0;
> +out_disable_ctx:
> +	while (i--) {
> +		struct qcom_iommu_ctx *ctx =3D to_ctx(qcom_domain, fwspec->ids[i]);
> +
> +		if (!ctx->secured_ctx)
> +			iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
> +		ctx->domain =3D NULL;
> +	}
>  out_clear_iommu:
>  	free_io_pgtable_ops(pgtbl_ops);
>  	qcom_domain->iommu =3D NULL;

[Severity: Medium]
Can this rollback race with qcom_iommu_fault() and cause a use-after-free on
domain?

CPU0                              CPU1
qcom_iommu_init_domain()
  ctx->domain =3D domain
  qcom_scm_restore_sec_cfg() fails
                                  qcom_iommu_fault()
                                    read ctx->domain
  out_disable_ctx:
    iommu_writel(..., SCTLR, 0)
    ctx->domain =3D NULL
  return ret
iommu_domain_free()
  kfree(qcom_domain)
                                    report_iommu_fault(domain, ...)
                                      domain->cookie_type <-- use-after-free

out_disable_ctx clears ctx->domain without a barrier, ARM_SMMU_CB_FSR clear,
ARM_SMMU_CB_RESUME write, or synchronize_irq(), and skips SCTLR for secured
contexts.  Since qcom_iommu_fault() reads ctx->domain locklessly in hardirq,
the core can free the domain while report_iommu_fault() is still using it.

At this commit, qcom_iommu_fault() also passes ctx->domain straight to
report_iommu_fault() without a NULL check, so a fault already latched in
ARM_SMMU_CB_FSR after ctx->domain =3D NULL triggers a NULL pointer derefere=
nce.

Later commit "iommu/qcom: don't report faults on context banks without a
domain" adds a NULL check, but still reads ctx->domain without synchronizat=
ion
and leaves the use-after-free unfixed.

Running qcom_scm_restore_sec_cfg() for all fwspec->ids[] in a preliminary
loop before alloc_io_pgtable_ops() and context bank programming would avoid
enabling any context bank or publishing ctx->domain on this error path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-msm8974-io=
mmu-upstream-v2-0-12882002dc07@oss.qualcomm.com?part=3D3
