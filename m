Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636270;
	b=ZbxySc8hb3FC/GTMPf8qq7hPbzX0UR+FeBQhIHHDFscuexbecaQHkh26NsmGYJQPpNGE
	 7ftIKqckCTM8hs/ZpxRvA1oaKTHJeEziurptabR7CHxHjx/RyhbUE1reDUsdqqUMrOvz1
	 WnGHnYJVaWlz79oSaf4ajtlHv1i1F1yeeZpjd9+4NN8xO5lDdfvpFLKkl/zaVNx0Q0/5Q
	 hvtKt6eFjwtFcD/SvGe/Sk6IHRwY42/RedqmbDZubtfzqH/SUmtUCmtqnL2WgaW0UuTPR
	 bfxSrrIKgKkwUXC/Pzsaro3MxOb044svzrFVMkgGzWIuo4V2UQf0/trtyrVlS/oEoxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636270;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4Fe79OYjYf3skWnQ1WNiF1s4MCa9fHE1wgWnTUtjZ4o=;
	b=UxIvTMEMy6d0ykNyuiHFjJZqzxl213P3IzGbDXQo3cddic9gm6c7MkUW3jrqqvseGafx
	 ofVZWhqKyVsWVu5JY7GirIxdr7rC1TDLIrCrVV3sriJYkhCQ0MopVW2JYf3m/3952jlBg
	 b8Lj/n2rZ+Uh1UIyv8NOuLC52P997cbzLzXf1Aa9FqVQOk7bc3v2QgpSeqGDvEy3jSYVy
	 z9JukZ7limDKDrKp9t0uBEw80ACiDAfdi1zL4iv53PJTuuGxcNC3JCP8xXhQ4tvNX9wa/
	 pB//wiaw6qMFG2bRaV5TkGSsh8J4/6Ai2CCjYoYOSX04GP3aGFhRUkxY72e63lxQyCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i+L1/kUW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C6F606A336;
	Fri, 18 Dec 2026 23:24:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+L1/kUW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 410C61F000D9;
	Fri, 18 Dec 2026 23:24:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636269;
	bh=4Fe79OYjYf3skWnQ1WNiF1s4MCa9fHE1wgWnTUtjZ4o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i+L1/kUWTIB6LbB5RZP0HpC0cbxTJiGjGpw40i650hdCnjmJr9lEh/88QGlEzV0Ib
	 wRdZOM3fim8nmGjESdtUfpI3P+ypcryup+UgjU9k2+y1YMhwWe2lG0HQalEtUOK6Ev
	 B6ToymOLJkVmQJVxENew+QoUBoRHYpFnxtQKFp9UOwOdBi3tVGLl47MEcQVOTa808i
	 PYTmxGoLLF7kXkHZCz70PLMNud1zzOUsBK16K4KTbjyWveOPoUFU8vN8M//lalkWft
	 T9K1oJf295SSbgFDHw9uOvY+adAhOi24R07bbFH9PP7nZMASEOZYOhiCZVbNqIrC6h
	 J6R463jssJxAQ==
Message-ID: <sashiko-outbox-278768@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 33/70] pmdomain: qcom: cprh: add SDM660 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-33-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-33-34de6f321794@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 23:24:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pmdomain: qcom: cprh: devm memory leak of cdata in
  cprh_corner_init()
- [Medium] pmdomain: qcom: cprh: unlocked read of thread->corners in
  cprh_debug_info_show()
--

commit 8ffbe6d28c1f0b1fa9598ea47944746c058dedc7
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

pmdomain: qcom: cprh: add SDM660 support

This commit adds SDM660 CPRh thread descriptions and the qcom,sdm660-cprh
compatible entry to the QCOM CPRh driver.

> diff --git a/drivers/pmdomain/qcom/cprh.c b/drivers/pmdomain/qcom/cprh.c
> index f1ec892fa8c37..7c5aa6c0fc84b 100644
> --- a/drivers/pmdomain/qcom/cprh.c
> +++ b/drivers/pmdomain/qcom/cprh.c

[ ... ]

> @@ -2097,6 +2339,7 @@ static DEFINE_SIMPLE_DEV_PM_OPS(cprh_pm_ops, cpr_su=
spend, cpr_resume);
>  static const struct of_device_id cprh_match_table[] =3D {
>  	{ .compatible =3D "qcom,msm8998-cprh", .data =3D &msm8998_cpr_desc },
>  	{ .compatible =3D "qcom,sdm630-cprh", .data =3D &sdm630_cpr_desc },
> +	{ .compatible =3D "qcom,sdm660-cprh", .data =3D &sdm660_cpr_desc },
>  	{ }
>  };
>  MODULE_DEVICE_TABLE(of, cprh_match_table);

[Severity: Medium]
Does cprh_corner_init(), introduced in commit "pmdomain: qcom: Add a driver
for CPR-Hardened", leak cdata on its error paths?

drivers/pmdomain/qcom/cprh.c:cprh_corner_init() {
	...
	cdata =3D devm_kcalloc(drv->dev, thread->num_corners + drv->extra_corners,
			     sizeof(struct corner_data), GFP_KERNEL);
	if (!cdata)
		return -ENOMEM;

	for (level =3D 1; level <=3D thread->num_corners; level++) {
		opp =3D dev_pm_opp_find_level_exact(&thread->pd.dev, level);
		if (IS_ERR(opp))
			return -EINVAL;
	...
	/* On success, free cdata manually */
	devm_kfree(drv->dev, cdata);

	return 0;
}

cprh_corner_init() is called after probe from cprh_init_corners().  If an
early error return is taken, cdata stays attached to the bound drv->dev,
and cprh_init_corners() clears thread->attached_cpu_dev so later retries
leak additional buffers.  Allocating cdata with kcalloc() and __free(kfree)
like quot_low and quot_high would avoid the leak.

[Severity: Medium]
Can cprh_debug_info_show(), also from commit "pmdomain: qcom: Add a driver
for CPR-Hardened", hit a NULL pointer dereference by reading thread->corners
before taking drv->lock?

cpr_probe() creates the debugfs entry before any consumer attaches, while
thread->corners and thread->attached_cpu_dev are still NULL.  A reader can
snapshot a NULL corner pointer before blocking on drv->lock while a consumer
attaches and initializes the thread:

CPU0                              CPU1
cprh_debug_info_show()
  corner =3D thread->corners
                                  cpr_pd_attach_dev()
                                    lock(&drv->lock)
                                    thread->num_corners =3D ret
                                    thread->corners =3D devm_kcalloc(...)
                                    unlock(&drv->lock)
                                  cprh_init_corners()
                                    lock(&drv->lock)
                                    thread->attached_cpu_dev =3D cpu_dev
                                    unlock(&drv->lock)
  lock(&drv->lock)
  if (!thread->attached_cpu_dev)
  for (i =3D 0; i < num_corners; ...)
    corner->min_uV                <-- NULL pointer dereference

Once CPU0 acquires drv->lock, thread->attached_cpu_dev is non-NULL, so the
loop dereferences the stale NULL corner pointer.  Reading thread->corners
after guard(mutex)(&thread->drv->lock) would prevent this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D33
