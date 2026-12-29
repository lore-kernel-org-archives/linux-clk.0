Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507736;
	b=ESqtJTLHEteIjJAdOJyh/2mnc2yLeBIv5NsCXm2y94Xqa+4NP1kfVXGebc7S4MIAhjhs
	 W6MwL4NjAAWTjcuAD2QbO4bY7jVhvpuHFDkMUwDTdgBnNYsQG+TxDORiabTtYiFvTlHDI
	 OgtOJbvn5IqDMoGeTYLPw3AMNY9ddOVTFlv1PtSUvsrSmk1kFQzoF5k1B+0VVaDemyv7i
	 K9Lwr/SDABgUTHeqK7MHjSzTOWuN1wR5nsBjfIYq+PLyTgK/xiHZL/OuwW3v+QiBp5h0x
	 Y3JKXlReTJUISChEx1Ezg+V6zfcjvZtBBiF2OGex3dTGsXZdaWzlxqJwbB/zmErpo5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507736;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kdB1mE4W2KPxLAtESEu8uhIbrFD0nPwd8VIMfZQI2DM=;
	b=MJRcYNASD9cjEbr6W6XLqvpRp7yEHbRcjrA/xUjMRCHQxNl0UJUbHEktTM+K5GgcYIpk
	 LbOK7vDa5fv6Z1gao5iIP5rnkx7GMtt7YFDTr5JcFDsnc3PjXMovxkxKfeG3dh58EnY06
	 NEtL4WTVRmee5YPWpO+hY6++izxnJcJgaLhqZL/5UFwi1GZPz9GmuUv7so5kpgZVJ1/7C
	 L+Gkcc0L4nuIeQIP2taCNDMx2wEpjKJdLCPn3K4L+WyXlLpRG1bWjmA7RP3sj5iLwz5Lw
	 pKbcdAOR30QRz/1/jGV2Zi+bpBj5n1csnOHgbdEvYTWWCgaLqXoezR9i/mxPF9yVViw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M1wMvRIA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B8BE606A31F
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 01:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M1wMvRIA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 108CC1F000DA;
	Tue, 29 Dec 2026 01:28:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507736;
	bh=kdB1mE4W2KPxLAtESEu8uhIbrFD0nPwd8VIMfZQI2DM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M1wMvRIA42Je0xnxPg2yoqyP4t66NbCPUtn2wtsy3iOpIeQJo8pmXhgN8eosRMN9f
	 4eU+NW4jAFb+dSKg9B4OCABrZ/k4Ea91yJLDGk/rjmldalflmVyp3m0Sz5jHX/n230
	 D87xsf1Kefy+i1ntd5nlcGxwvX6sq188Fg/KCBk+fMHIcpLvCGrDt78ypwPyd5yPfw
	 QzFQSU/eeaxtf4d5M8dTFNyTeo9GTWARgEBcmNn3Pz8umw1K++E5OMv8hbCk1DXv2Z
	 M4y2rPBo/6okjQxm86+36+i0KaEn1JDUwi3oVTY7cbFn3/M+1ZmBw5GmJlDQxug9Hx
	 2oXI5EJPoDUdg==
Message-ID: <sashiko-outbox-291036@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 22/25] i2c: cadence: Keep master transfers out of
 pending clock changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-22-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
 <20261228-submit-clk-parent-abort-v1-v6-22-711ca1c55cfa@gmail.com>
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
Date: Tue, 29 Dec 2026 01:28:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] i2c: cadence: unlocked dev_mode check in
  cdns_i2c_begin_xfer()
- [Low] i2c: cadence: unmarked writes to clk_change_pending race with
  READ_ONCE
--

commit 026aeac75dac3f95dd15e6eba668c91c91384194
Author: James Hilliard <james.hilliard1@gmail.com>

i2c: cadence: Keep master transfers out of pending clock changes

This commit prevents master transfers from starting while a clock rate
change is pending by tracking the reservation with clk_change_pending
and letting sleepable transfers wait on a wait queue bounded by the
adapter timeout.

> diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-ca=
dence.c
> index a7d6b7d819591..ec06d801defe1 100644
> --- a/drivers/i2c/busses/i2c-cadence.c
> +++ b/drivers/i2c/busses/i2c-cadence.c

[ ... ]

> @@ -320,7 +326,8 @@ static int cdns_i2c_runtime_resume(struct device *dev)
> =20
>  static int cdns_i2c_begin_xfer(struct cdns_i2c *id, bool atomic)
>  {
> -	guard(raw_spinlock_irqsave)(&id->clk_lock);
> +	unsigned long deadline =3D jiffies + id->adap.timeout;
> +	unsigned long now;
> =20
>  #if IS_ENABLED(CONFIG_I2C_SLAVE)
>  	/* Switching from slave to master requires a sleepable settling delay. =
*/
> @@ -328,11 +335,31 @@ static int cdns_i2c_begin_xfer(struct cdns_i2c *id,=
 bool atomic)
>  		return -EAGAIN;
>  #endif
> =20
> -	if (id->xfer_active)
> -		return -EAGAIN;
> +	for (;;) {
> +		scoped_guard(raw_spinlock_irqsave, &id->clk_lock) {

[Severity: Medium]
Can moving the id->clk_lock acquisition below the id->dev_mode check
allow an atomic master transfer to run while the controller is in slave
mode?

With CONFIG_I2C_SLAVE enabled, an unlocked __i2c_transfer() caller such
as i2c-demux-pinctrl can enter cdns_i2c_master_xfer_atomic() during
reboot or shutdown while another CPU is finishing cdns_i2c_master_xfer()
on the parent adapter:

CPU0                                   CPU1
cdns_i2c_master_xfer_atomic()          cdns_i2c_master_xfer()
  cdns_i2c_begin_xfer(id, true)
    id->dev_mode =3D=3D CDNS_I2C_MODE_SLAVE
    /* sees MASTER, skips -EAGAIN */
                                         cdns_i2c_set_mode(SLAVE, id)
                                           lock(&id->clk_lock)
                                           id->dev_mode =3D SLAVE
                                           /* programs slave CR */
                                           unlock(&id->clk_lock)
                                         cdns_i2c_end_xfer(id)
                                           /* clears xfer_active */
    lock(&id->clk_lock)
    /* !xfer_active */
    id->xfer_active =3D true
    unlock(&id->clk_lock)
  cdns_i2c_master_common_xfer()  <-- runs master xfer in slave mode

Because slave mode already holds a clock enable (id->clk_users >=3D 1),
cdns_i2c_init() skips re-initializing master mode in CDNS_I2C_CR_OFFSET.
The atomic transfer then runs against a slave-mode controller,
corrupting slave state and timing out or triggering
cdns_i2c_master_reset().

Moving the CONFIG_I2C_SLAVE atomic dev_mode check inside the
scoped_guard(raw_spinlock_irqsave, &id->clk_lock) block would close
this window.

> +			if (id->xfer_active)
> +				return -EAGAIN;
> +			if (!id->clk_change_pending) {
> +				id->xfer_active =3D true;
> +				return 0;
> +			}
> +		}
> =20
> -	id->xfer_active =3D true;
> -	return 0;
> +		if (atomic)
> +			return -EAGAIN;
> +		now =3D jiffies;
> +		if (time_after_eq(now, deadline) ||
> +		    !wait_event_timeout(id->clk_wait,
> +					!READ_ONCE(id->clk_change_pending), deadline - now))
> +			return -ETIMEDOUT;
> +	}
> +}
> +
> +static void cdns_i2c_finish_clk_change(struct cdns_i2c *id)
> +{
> +	scoped_guard(raw_spinlock_irqsave, &id->clk_lock)
> +		id->clk_change_pending =3D false;
> +	wake_up_all(&id->clk_wait);
>  }

[Severity: Low]
Should the writes to id->clk_change_pending use WRITE_ONCE() to pair
with the lockless READ_ONCE() in wait_event_timeout()?

cdns_i2c_begin_xfer() reads id->clk_change_pending without holding
id->clk_lock while cdns_i2c_finish_clk_change() and
cdns_i2c_clk_notifier_cb() update it with plain stores, which is a data
race under KCSAN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-submit-clk=
-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com?part=3D22
