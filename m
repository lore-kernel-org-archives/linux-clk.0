Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721386;
	b=U+NhPdFcr/2eYxHH9/+G1lfwEmBR4i5d4z1PHvKjICMzWhQKwqgJQQ97YkFU/ZV63Bb2
	 lQ5FoW/vn3nLOByRy/12rDFAzsmwQ7YZM11Gs+upUzHzPaJtoCjAoolMELvJiWbSGvx6o
	 gx8K0emmBO0DIcPb/oO3B6GLtzWnrO/qy9w+CQZ1qDgr0Zp9wp59A7gVwhJ3vwfpndjwr
	 67f77DbRQSzvh/AtV+y0XGG72NHxyniHE3zoQwSb1T7Z8xUvT3HvAZeAlPVfMwPIA69Iu
	 tm4IgYny1pxCrxKzA8KBBq4zbhscSxNm8jIMIUzlOXQqMy8spPUGZ634xMFqb1XmjKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721386;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H3Bmx9RXlvND0m8o9epNyxJABuiT/PrKjXfClp9KA6U=;
	b=jbvEwD0eAMS38kg9qL56ZGe/qRB7gS/had99VJbpQDTz8ME24ZXK7WBwUXj2Bd/Uhdd+
	 oV/KdB70VFvfiapCVuHivOIEnwBPUch4UnRKaH8R6Mjlzc2/6V79u9lplu2T37WhBbuwT
	 moXo3IaYm4qhWfzhtxZI+p6zoLuBTPmeJDMJAGv/5j0gx2pDNR7EwbQHZrIOK/GNru8/8
	 aRVQwJRpQVg1XssjYrIrp4jq5ogCgTafYD8Cq9qisn01If2FPHfcwvz83oghlRznnYCEc
	 zn2g96KPyTq/qyFC72lsGdCGm2jdV5WKwdjaAPr3HV39yoy4KrFNxgMaBv6asYL5Rpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8W6OjML;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BB5606A32F
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 23:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8W6OjML
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 469E21F000D9;
	Sat, 19 Dec 2026 23:03:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797721386;
	bh=H3Bmx9RXlvND0m8o9epNyxJABuiT/PrKjXfClp9KA6U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V8W6OjMLCXyJ7mGrzo3VrSReGFy9XNpN7wIsJVpONqnY7AztsO3ApA/nWlMJc1glI
	 n0F2sZMZoqgac0AazGHIwnMoAcrxPtsSsB8aV1Ca3QGc2COpDM+9NqaGCuWsYS9sX9
	 NEgS0JrVZqZSU0/nFZZInCiBDJILU/PA08dwLBNZVUrHPEReOdku/o3M3fpfTBMOoa
	 qEoKq2S2tqN2pauTxiMobK2kOcsEW3OUhvg7sZL4lalmNwvznHmHsGIyeiJK+Ohmjs
	 A8PcrqI1vJ9sdrJIQ3Ks5/yr35pLfDDVi4ejFnDpmrbcTmaQBW1aouCHnajNJLWDOs
	 rSfWZjj5IXz5A==
Message-ID: <sashiko-outbox-279913@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 22/25] i2c: cadence: Keep master transfers out of
 pending clock changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-22-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
 <20261219-submit-clk-parent-abort-v1-v5-22-7134c0b13e45@gmail.com>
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
Date: Sat, 19 Dec 2026 23:03:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] i2c: cadence: immediate -EAGAIN in cdns_i2c_begin_xfer()
  exhausts retries
- [Medium] i2c: cadence: cdns_i2c_master_xfer_atomic() clobbers CR
  before rejecting xfer
--

commit b04de876865e6f00b861a9a13521db96cbbc0798
Author: James Hilliard <james.hilliard1@gmail.com>

i2c: cadence: Keep master transfers out of pending clock changes

This commit tracks pending clock rate changes with a clk_change_pending flag
and makes cdns_i2c_begin_xfer() return -EAGAIN while a clock change is in
progress.

> diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-ca=
dence.c
> index 1751b1ec4bdb3..a44e0f8cf82d6 100644
> --- a/drivers/i2c/busses/i2c-cadence.c
> +++ b/drivers/i2c/busses/i2c-cadence.c

[ ... ]

> @@ -317,7 +319,7 @@ static int cdns_i2c_begin_xfer(struct cdns_i2c *id)
>  {
>  	guard(raw_spinlock_irqsave)(&id->clk_lock);
> =20
> -	if (id->xfer_active)
> +	if (id->clk_change_pending || id->xfer_active)
>  		return -EAGAIN;
> =20
>  	id->xfer_active =3D true;

[Severity: Medium]
Can returning -EAGAIN immediately here exhaust the I2C core's retries before
the clock change finishes?

__i2c_transfer() retries -EAGAIN in a tight loop with no delay or yield, and
cdns_i2c_probe() sets id->adap.retries =3D 3.  All four attempts finish in
microseconds while the clock change runs in sleepable context, so concurrent
master transfers fail with -EAGAIN back to client drivers.

Both cdns_i2c_master_xfer() and cdns_i2c_master_xfer_atomic() also resume
the controller before calling cdns_i2c_begin_xfer(), so each rejected retry
wakes the device or cycles clk_enable(), cdns_i2c_init(), and clk_disable().

Waiting with a timeout in cdns_i2c_master_xfer() until clk_change_pending
clears, before resuming the controller, would avoid both the retry
exhaustion and the resume churn.

[Severity: Medium]
Does rejecting a transfer here from cdns_i2c_master_xfer_atomic() clobber
CDNS_I2C_CR_OFFSET?

drivers/i2c/busses/i2c-cadence.c:cdns_i2c_master_xfer_atomic() {
    ...
	ret =3D cdns_i2c_runtime_resume(id->dev);
	if (ret)
		return ret;

	ret =3D cdns_i2c_begin_xfer(id);
	if (ret)
		goto out_suspend;
    ...
}

cdns_i2c_runtime_resume() calls cdns_i2c_init(), which unconditionally
writes master-mode id->ctrl_reg to CDNS_I2C_CR_OFFSET even when
id->clk_users is already non-zero.

With an I2C slave registered (id->clk_users =3D=3D 1, id->xfer_active =3D=
=3D false),
PRE_RATE_CHANGE sets clk_change_pending =3D true.  An atomic transfer then
overwrites CDNS_I2C_CR_OFFSET, gets -EAGAIN, and jumps to out_suspend,
leaving the hardware in master mode while id->dev_mode stays slave.

Similarly, an atomic transfer arriving while id->xfer_active is true
overwrites the active transfer's control register bits before returning
-EAGAIN.

Calling cdns_i2c_begin_xfer() before cdns_i2c_runtime_resume(), and only
programming registers in cdns_i2c_init() on the 0-to-1 clk_users transition,
would keep rejected atomic transfers from modifying live hardware state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-submit-clk=
-parent-abort-v1-v5-0-7134c0b13e45@gmail.com?part=3D22
