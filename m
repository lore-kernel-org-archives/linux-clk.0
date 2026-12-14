Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215492;
	b=Hd9JmqSOgBYqGfoYAZgYY8Hh4bfz0/zSi6MvMrBv7E+7OMgHmxAHlwdj9+W+p8ruImoh
	 4Y/NDWw3P+itPx8PslT91Po7pnh1PP7dit4j2xOlK/7geS7x7raf4XMJM7jVEAPK6zQzv
	 aZxDTQ5yuh1alzhFkCXJ2jF3cVsKXawlT32d1t6RBkUzrQ94JEdIAfr3kIWVWsYEUvkvk
	 uCcMy3tBtMFEzIu9eMyk41NlmqtOrfeJRLd/mSE2SobMZjGHaWA6LLU/7o0u3DHy017Lf
	 foFGbWGX7JdVDVKY+GJ2HuyWDGKVm9wKoDL9V/veEFdT9p8GpsBF1MGTnURdfv3FVTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215492;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KepkMwvaZN4gphb0IKZ3oisfFIn1pMNjoVHipbOrdFg=;
	b=NHPcF8yQjftpZo0GaMlbZZWN7eNE3zVUmMtgf4SOOkuvMGBM5szcntCUSHzBhamlBit3
	 xyqixxrl4dN80NgQlml3Z0mCcLR7MqPjab+RW+QldwDSUaVuNdmBKZ9VYgQ76k+38aEFR
	 yZhmAlx6dgwM77mWF13jMm5MlhF8gpU0APIoDkaxU9v/ndW/R3lz/114RT4xGdrId07bl
	 zYeAYVtsk+FdDnsBBZuvdevYy4BCN+YxhKoxrzxqdfZDsassKERQz3Jig9SO8d+6ozGyw
	 csu3iNzySeE0aQMjSpMLfUStIvgxGXwWj5k9RDh7kRrUwf8yxS6lM110duVrO2I3yYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U2Zo0PCB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CE3606A31D
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 02:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U2Zo0PCB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A2A01F01563;
	Mon, 14 Dec 2026 02:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797215492;
	bh=KepkMwvaZN4gphb0IKZ3oisfFIn1pMNjoVHipbOrdFg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U2Zo0PCBi6elkWJ9Ziq2Kg4wIwmrcaPi5ctXW62Fbvc2tm5HgI3IIG51oEu6hR5xk
	 U6EWDl7BRDH3/bTq1x/n9BV0mX5qJ24Nzyzg+Bh3LWWuxhynyMQ0OVTsvra0cBXSGN
	 a9iHvUV75gm43hOMvnnf25jJqCdrzHzFw/NjjGWBpDqOTVC9Ey9sOm8JG+6FLV8Agk
	 +B/Aw/olwNBQstFJswspoHTPSthFVh8k1+7Y3Dvs7/Jt5ij6tjaGiQ5qEFejYdcaU1
	 JWtc7kDfzPnP6c/G08lfTztH0CGVtlDhd/ImNjBpVI3FJGoyxUhVzle9fDzHOai88r
	 +Qit1BYnJqn8w==
Message-ID: <sashiko-outbox-267654@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 11/19] i2c: cadence: Restore dividers only for a
 prepared clock increase
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-11-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
 <20261213-submit-clk-parent-abort-v1-v3-11-c1028917ac0d@gmail.com>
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
Date: Mon, 14 Dec 2026 02:31:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] i2c: cadence: lockless pm_runtime_suspended() race in
  cdns_i2c_setclk()
- [Low] i2c: cadence: PRE_RATE_CHANGE bypasses clk_guard check when
  runtime-suspended
--

commit ae33b944f094ae080c8c30e90eaf457ac1207c72
Author: James Hilliard <james.hilliard1@gmail.com>

i2c: cadence: Restore dividers only for a prepared clock increase

This commit guards clock rate increases in the Cadence I2C clock notifier
with struct clk_notifier_guard so ABORT_RATE_CHANGE only restores dividers
for a prepared increase, and defers the register write to runtime resume if
the controller suspended in between.

> diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-ca=
dence.c
> index 0c6887da47d19..36735b55c5ff7 100644
> --- a/drivers/i2c/busses/i2c-cadence.c
> +++ b/drivers/i2c/busses/i2c-cadence.c

[ ... ]

> @@ -1330,7 +1332,9 @@ static int cdns_i2c_setclk(unsigned long clk_in, st=
ruct cdns_i2c *id)
>  	ctrl_reg |=3D ((div_a << CDNS_I2C_CR_DIVA_SHIFT) |
>  			(div_b << CDNS_I2C_CR_DIVB_SHIFT));
>  	id->ctrl_reg =3D ctrl_reg;
> -	cdns_i2c_writereg(ctrl_reg, CDNS_I2C_CR_OFFSET);
> +	/* A suspend between PRE and ABORT leaves the write to runtime resume. =
*/
> +	if (!pm_runtime_suspended(id->dev))
> +		cdns_i2c_writereg(ctrl_reg, CDNS_I2C_CR_OFFSET);

[Severity: High]
Can this lockless pm_runtime_suspended() check race with runtime suspend or
resume and write CDNS_I2C_CR_OFFSET while the peripheral clock is disabled?

cdns_i2c_clk_notifier_cb() runs without a runtime PM reference or a lock
shared with cdns_i2c_runtime_suspend() and cdns_i2c_runtime_resume(), which
only gate the clock with clk_disable() and clk_enable().

CPU0                                CPU1
cdns_i2c_clk_notifier_cb()          rpm_suspend()
  cdns_i2c_setclk()                   __update_runtime_status(RPM_SUSPENDIN=
G)
    ...                               cdns_i2c_runtime_suspend()
                                        clk_disable(xi2c->clk)
    if (!pm_runtime_suspended())
      cdns_i2c_writereg(...)  <-- MMIO write with clock gated off
                                      __update_runtime_status(RPM_SUSPENDED)

Because rpm_suspend() leaves runtime_status at RPM_SUSPENDING until
cdns_i2c_runtime_suspend() returns, pm_runtime_suspended() still returns
false after clk_disable().  Writing CDNS_I2C_CR_OFFSET with the clock gated
off can trigger an asynchronous bus abort, SError, or bus hang.

The same window opens during rpm_resume(), which sets RPM_RESUMING before
clk_enable().  In addition, cdns_i2c_init() reads id->ctrl_reg without
synchronization, so a concurrent resume can overwrite the dividers restored
by ABORT_RATE_CHANGE with the stale temporary value.

[ ... ]

> @@ -1371,28 +1372,43 @@ static int cdns_i2c_clk_notifier_cb(struct notifi=
er_block *nb, unsigned long
>  		unsigned int div_a, div_b;
>  		int ret;
> =20
> -		ret =3D cdns_i2c_calc_divs(&fscl, input_clk, &div_a, &div_b);
> +		if (pm_runtime_suspended(id->dev))
> +			return NOTIFY_OK;
> +
> +		if (input_clk > ndata->old_rate) {
> +			if (!clk_notifier_prepare(&id->clk_guard, ndata))
> +				return NOTIFY_STOP;
> +
> +			ret =3D cdns_i2c_setclk(input_clk, id);
> +			if (ret)
> +				clk_notifier_complete(&id->clk_guard, ndata);
> +		} else {
> +			if (clk_notifier_is_prepared(&id->clk_guard, ndata))
> +				return NOTIFY_STOP;
> +
> +			ret =3D cdns_i2c_calc_divs(&fscl, input_clk, &div_a, &div_b);
> +		}

[Severity: Low]
Should clk_notifier_is_prepared() be checked before pm_runtime_suspended()
in PRE_RATE_CHANGE?

If the controller runtime-suspends while an outer prepared rate increase
holds id->clk_guard, a nested rate change hits this early return unvetoed.
When the outer change later aborts, ABORT_RATE_CHANGE caches its stale
old_rate dividers in id->ctrl_reg, leaving wrong SCL timing on resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-submit-clk=
-parent-abort-v1-v3-0-c1028917ac0d@gmail.com?part=3D11
