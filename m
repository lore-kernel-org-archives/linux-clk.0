Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636985;
	b=L2//sD1cWvWvwmBBbFVY5PaTR0TeLj9/sGXIQhiGVumVwfb6uO1MkeUCkyFgsiO++tzV
	 RdyK0yxPR7qd+Ug0VV8Up7/CX2+NxpbnpDMVagJfW0vSUxlGx0++i200U2CUqizwn2Jvg
	 PxGIuIf9EP5xUBqbjuqI2CrNEesfBtueAYhjDUzm6NYP84lbOowtjRWTOScFRIelBI9Ma
	 IBwG27a/FHPFovc6dTwXshVWK5CMdDmBArxW8fTF25rMzYEGePS/Ud8mcINh+ud12133B
	 e7L3Yy9R1hW+NsUrYtnxAhVQqn7z/BpZaHCbxa+6cYTit5EkZDX9522hsyjfghH4PXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636985;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=83Luwp+2C2IzS+j94jvys3LJYmlrxpgG0TdZuTYM+vA=;
	b=mQJWcn1kVG7Zow9ibg1uPuJzDuQRSwo8DcJEZypgadDNCNRbjFIeJO5NHudMEi3t68Z1
	 VJy/+FXUKnc/KkjDOOLsmhhnVyoPNaNNBwY0FMdowi0QIwEG6JirLDMF+Ol8nV/5GZc3P
	 rSifnjKKU2NCpEhwkvikFsoDY7hcrqQnHf3TPVQ3TkH3+cG3SaVmKfBZvasVihVgLYxq+
	 vm2la7T224WhocBGQdFBKsa4QnHKzVFjBK58FNntCrGvcF6+zw58SJhifyTytoA7A7cGg
	 z1RqB9uNqNiIFYF/RRb6ysDRQEeQMQZ9Ela5TreO3HfzkBJE5EyYn3tGHd1g0GaIGzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4MqSd0W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 600F4606A32D;
	Fri, 18 Dec 2026 23:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4MqSd0W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2A901F000DB;
	Fri, 18 Dec 2026 23:36:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636985;
	bh=83Luwp+2C2IzS+j94jvys3LJYmlrxpgG0TdZuTYM+vA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j4MqSd0WLOXNS+m+Wdq0BVrtHYpspzkDIVr58Obp6KuOvUuKvaBZmy+ZXI6pgwtXI
	 wUbHz+/k1SXYrAghXbMQCVJ0Spr58oSMtrFVkoX4v7bpRvbQMjMZQLMfEgRbOJow0Y
	 RG5pfLUe0U7jLfzwSE/xx8fe5o3Ph1uA4trGhuL91Ynmo5XVeEKfNk3zZ7GuaSwqBw
	 t4+QCyBrM+sdDV2WM6QDoUwEjGR/7bIEwA8XcTea/gvqmDi21rj2r0jiSMAthRwjDm
	 aFjM5TOBrZ4AalLFFnWm3O4fPPcWjbF1i+Hmzh7YnNeKXFWYIo2rKG5S56XeHOvj6U
	 TPwTFIrDmUUDw==
Message-ID: <sashiko-outbox-278812@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 45/70] pmdomain: qcom: cpr3-cpu: compensate for
 silicon aging
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-45-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-45-34de6f321794@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 23:36:24 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] pmdomain: qcom: cpr3-cpu: missing open-loop aging margin on
  NO_CPR parts
- [Medium] pmdomain: qcom: cpr3-cpu: partial binning corrupts aging
  recomputation
- [Low] pmdomain: qcom: cpr3-cpu: cpr3_cpu_corner_aging() breaks
  quotient monotonicity
--

commit 281ecc28fd9235bbd5b4154a7f16f764496b89b1
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

pmdomain: qcom: cpr3-cpu: compensate for silicon aging

This commit adds silicon aging compensation to the MSM8996 and MSM8996Pro
CPU CPR3 driver.  It carries the maximum aging margin until the aging
sensor is measured once at the 905 mV reference voltage, then recomputes
the corner table with the measured margin.

> diff --git a/drivers/pmdomain/qcom/cpr3-cpu.c b/drivers/pmdomain/qcom/cpr=
3-cpu.c
> index f27b66e925e4e..b6271b8e2e517 100644
> --- a/drivers/pmdomain/qcom/cpr3-cpu.c
> +++ b/drivers/pmdomain/qcom/cpr3-cpu.c

[ ... ]

> +static void cpr3_cpu_corner_aging(struct cpr3_cpu_domain *dom)
> +{
> +	struct cpr3_cpu_drv *drv =3D dom->drv;
> +	const struct cpr3_cpu_desc *desc =3D drv->desc;
> +	const struct cpr3_cpu_aging_desc *aging =3D &desc->aging;
> +	int margin =3D min(drv->aging_uV, aging->max_uV), oloop =3D 0;
> +	unsigned int i;
> +
> +	if (margin <=3D 0)
> +		return;
> +
> +	if (aging->oloop)
> +		oloop =3D roundup(margin, desc->vreg_step);
> +
> +	for (i =3D 0; i < dom->num_corners; i++) {
> +		struct cpr3_cpu_corner *c =3D &dom->corners[i];
> +		unsigned int fc =3D c->fuse_corner;
> +
> +		c->quot +=3D cpr_quot_adjustment(desc->ro_scale[fc][c->ro], margin);

[Severity: Low]
Can cpr3_cpu_corner_aging() break the per-RO target quotient monotonicity
enforced by cpr3_cpu_corner_quots()?

In msm8996_cpu_ro_scale[], the TURBO row has smaller scaling factors than
the NOM row for 8 of the 10 active ROs (for example RO2 is 3112 at NOM vs
2889 at TURBO, giving +46 vs +43 counts at 15 mV).  When NOM and TURBO
share the same RO and the first TURBO corner's pre-aging quotient is
clamped to or within a couple of counts of the NOM fmax corner, the
smaller TURBO bump leaves the higher-frequency TURBO corner with a lower
target quotient than the NOM corner below it.

Re-enforcing c->quot =3D max(c->quot, c[-1].quot) when consecutive corners
share the same RO would preserve the monotonicity invariant.

[ ... ]

> @@ -1066,11 +1220,10 @@ static int cpr3_cpu_corner_init(struct cpr3_cpu_d=
omain *dom)
>  		}
>  	}
> =20
> -	dom->num_corners =3D n;
> -
> -	cpr3_cpu_corner_voltages(dom, fmax, oloop_vadj);
> -	cpr3_cpu_corner_quots(dom, fmax, cloop_vadj);
> -	cpr3_cpu_partial_binning(dom, fmax);
> +	cpr3_cpu_corner_voltages(dom, dom->fmax, oloop_vadj);
> +	cpr3_cpu_corner_quots(dom, dom->fmax, cloop_vadj);
> +	cpr3_cpu_partial_binning(dom, dom->fmax);
> +	cpr3_cpu_corner_aging(dom);

[Severity: Medium]
Can calling cpr3_cpu_corner_compute() a second time from cpr3_cpu_aging()
corrupt the corner table on partially binned parts?

Each corner's fuse_corner is only initialized once in
cpr3_cpu_corner_init().  On the first pass, cpr3_cpu_partial_binning()
copies corners[fmax[fc]] over corners[0..fmax[fc] - 1] (preserving only
freq), overwriting their fuse_corner with SVS or NOM.

With partial_binning =3D=3D 12 (NOM), the second pass starts corners 0 to
fmax[MINSVS] at fuse_uV[NOM] and quot_high[NOM] with vadj[0] (-15 mV vs
-25 mV at fmax[NOM]).  The monotonicity passes propagate that +10 mV
floor_uV and quotient into fmax[NOM] and back across all lower corners.

Re-deriving corners[i].fuse_corner from dom->fmax at the start of
cpr3_cpu_corner_compute() would make recomputation idempotent.

[ ... ]

> @@ -1470,6 +1623,33 @@ static int cpr3_cpu_read_voltage_offsets(struct cp=
r3_cpu_drv *drv)
>  	return 0;
>  }
> =20
> +/*
> + * Until the aging sensor is measured, the corners carry the largest agi=
ng
> + * margin.
> + */
> +static int cpr3_cpu_aging_init(struct cpr3_cpu_drv *drv)
> +{
> +	const struct cpr3_cpu_aging_desc *aging =3D &drv->desc->aging;
> +	u32 val;
> +	int ret;
> +
> +	if (!aging->max_uV || drv->fusing_rev < aging->min_rev ||
> +	    drv->limitation =3D=3D CPR3_CPU_LIMITATION_NO_CPR)
> +		return 0;

[Severity: Medium]
On MSM8996Pro parts fused with CPR3_CPU_LIMITATION_NO_CPR, does this early
return leave drv->aging_uV at 0 instead of applying the open-loop aging
margin?

When CPR3_CPU_LIMITATION_NO_CPR is set, cpr3_cpu_probe() skips closed-loop
initialization, so the CPUs run strictly at open-loop voltages and the
aging sensor is never measured.  msm8996pro_cpu_desc sets aging.oloop =3D
true and relies on cpr3_cpu_corner_aging() to add the +15 mV margin to
open_uV, floor_uV and ceiling_uV.

Returning 0 here skips that margin, risking undervolting on aged
MSM8996Pro silicon.  Setting drv->aging_uV =3D aging->max_uV when
aging->oloop is true before returning, as cpr_gfx_aging_init() in
drivers/pmdomain/qcom/cpr3-gfx.c does, would preserve the open-loop
margin.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D45
