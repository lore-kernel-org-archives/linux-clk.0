Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384551;
	b=KIu8dm1mmGxEOK7sePBsqDGECUlX823aeDokom3JBFaHCaOUvkJHVjQhx3gcrd3J1tuf
	 5P1sEE6NKHBpJFomlN1ccNjBE255sXR7T6gZp2v4PMpe3FlkR84CAKCc6eA38b5KGMQTr
	 Geoqw07q4330ORmo0qw11aHzDtTwA9v10T3BzlHsV+/d4XA+u9YXsj/piAivIVcmEKqYV
	 l2In4yqap6nO1WURxO5G/8T7oLE3doNWM7VjVSkbgfXqfolUFaghhtb1JJYWTPU3Opcgl
	 e+HC3YjG6f7d/UcQDx5E+qm2MEf6FaJA8PiubJTz5hETL8v9KxPEEukIJ2EyFmJIp+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384551;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4kCa/gD3GeQeF83ks+yI77tpicwLyx6Hi5L6RSbRvC8=;
	b=YK7FwWEuxIlcrCLqAPi58gE1IlSF7Pv/WwOUoBR666hEMDHDhag5sTkwROlTMw4OMtIs
	 +M+04LNQa6PDP5jwgHNzj6Sw0aNBWESW+A/utiCloXO4i0Ow5QSrSolqky8k1xn/QmmOv
	 VZ6tFrp0OqPjihr6rDy3vQUCUiC62YQL7dbx5zib/BXuNpgTyDvoNdSxfIwQzE7Dq2krb
	 BtrZrewPgotE8D+RuerWzqN6MqVEQPIxObA+UrpPOUcrgY5WEGq/QudTGqCOArqw9Cugb
	 Gt2k5+MehF9S4zUnB21iO+SklD5vMnAARsKazsreD6zo4IAyVG00N2AWvBDhfzO1I/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTokTeGn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1EF2606A31D
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 01:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTokTeGn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2453A1F00936;
	Wed, 16 Dec 2026 01:29:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384551;
	bh=4kCa/gD3GeQeF83ks+yI77tpicwLyx6Hi5L6RSbRvC8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iTokTeGnqImaPLUXiSFAt29VKJf7kenTsrIY7YksC6G8h/d2ZrtSU6m6Y5Ib2RCcQ
	 fo6lSsbn8zjCWx++F0dJnW+h6UIsbItCwHtNvmw53+o0wDyZjgh6Ox5I85bA/e8HSs
	 HEW3F1iXsvZdaBcsq+tWog0QVezp0Bo6MhQ4Ax6v7WuT3qY6BYeeI+Kj0Cfm4gE0bN
	 qH4ddckw1DdzxE6o7UTZ5SlIHLYwdOy0kPjYqMjj95D3LhW5cTTe+InqW8a18F3CVm
	 tcMebsOQrcg180A/1x952FcCQGjEAHhpg6RU6iigmeRfCYsrACwTHhWoWzIc/cV/r4
	 I7AlndkCHdQ9A==
Message-ID: <sashiko-outbox-271788@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 11/20] i2c: cadence: Restore dividers only for a
 prepared clock increase
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-11-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
 <20261215-submit-clk-parent-abort-v1-v4-11-fbef37de800e@gmail.com>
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
Date: Wed, 16 Dec 2026 01:29:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] i2c: cadence: skipping PRE_RATE_CHANGE when clk_users is 0
  races with resume
- [Medium] i2c: cadence: unsigned clk_users underflow in
  cdns_i2c_runtime_suspend()
--

commit 4d689ddd5ee00c18508a9f0e6e48ffef4ba33d84
Author: James Hilliard <james.hilliard1@gmail.com>

i2c: cadence: Restore dividers only for a prepared clock increase

This commit guards Cadence I2C clock rate changes with clk_notifier_guard,
tracks active clock enables with clk_users under a raw spinlock, and
serializes divider updates with runtime suspend and resume.

> diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-ca=
dence.c
> index 0c6887da47d19..91fa3f45e2e1f 100644
> --- a/drivers/i2c/busses/i2c-cadence.c
> +++ b/drivers/i2c/busses/i2c-cadence.c

[ ... ]

> @@ -265,6 +276,10 @@ static int cdns_i2c_runtime_suspend(struct device *d=
ev)
>  {
>  	struct cdns_i2c *xi2c =3D dev_get_drvdata(dev);
> =20
> +	/* Stop notifier writes before dropping the last clock enable. */
> +	scoped_guard(raw_spinlock_irqsave, &xi2c->clk_lock)
> +		xi2c->clk_users--;
> +
>  	clk_disable(xi2c->clk);
> =20
>  	return 0;

[Severity: Medium]
Can xi2c->clk_users underflow to UINT_MAX after a failed system resume?

If the controller is RPM_ACTIVE on system suspend, cdns_i2c_suspend() calls
cdns_i2c_runtime_suspend(), dropping clk_users to 0 while runtime status
stays RPM_ACTIVE.  If clk_enable() later fails in cdns_i2c_resume(),
clk_users remains 0 with runtime status still RPM_ACTIVE.

When device_resume_early() re-enables runtime PM and device_complete() calls
pm_runtime_put(), runtime PM runs cdns_i2c_runtime_suspend() again and wraps
clk_users to UINT_MAX.  Clock notifiers then pass the id->clk_users check in
cdns_i2c_setclk() and write CDNS_I2C_CR_OFFSET while the clock is gated.

Calling pm_runtime_set_suspended() on resume failure or checking for zero
before decrementing clk_users would avoid the underflow.

[ ... ]

> @@ -1371,28 +1392,39 @@ static int cdns_i2c_clk_notifier_cb(struct notifi=
er_block *nb, unsigned long
>  		unsigned int div_a, div_b;
>  		int ret;
> =20
> -		ret =3D cdns_i2c_calc_divs(&fscl, input_clk, &div_a, &div_b);
> +		if (clk_notifier_is_prepared(&id->clk_guard, ndata))
> +			return NOTIFY_STOP;
> +
> +		scoped_guard(raw_spinlock_irqsave, &id->clk_lock) {
> +			if (!id->clk_users)
> +				return NOTIFY_OK;
> +		}
> +
> +		if (input_clk > ndata->old_rate) {
> +			if (!clk_notifier_prepare(&id->clk_guard, ndata))
> +				return NOTIFY_STOP;
> +
> +			ret =3D cdns_i2c_setclk(input_clk, id);
> +			if (ret)
> +				clk_notifier_complete(&id->clk_guard, ndata);
> +		} else {
> +			ret =3D cdns_i2c_calc_divs(&fscl, input_clk, &div_a, &div_b);
> +		}
>  		if (ret) {
>  			dev_warn(id->adap.dev.parent,
>  					"clock rate change rejected\n");
>  			return NOTIFY_STOP;
>  		}
> =20
> -		/* scale up */
> -		if (ndata->new_rate > ndata->old_rate)
> -			cdns_i2c_setclk(ndata->new_rate, id);
> -
>  		return NOTIFY_OK;
>  	}
>  	case POST_RATE_CHANGE:
> -		id->input_clk =3D ndata->new_rate;
> -		/* scale down */
> -		if (ndata->new_rate < ndata->old_rate)
> +		clk_notifier_complete(&id->clk_guard, ndata);
> +		if (!clk_notifier_is_prepared(&id->clk_guard, ndata))
>  			cdns_i2c_setclk(ndata->new_rate, id);
>  		return NOTIFY_OK;

[Severity: Medium]
Does returning early on !id->clk_users in PRE_RATE_CHANGE race with runtime
resume during a clock rate increase?

Clock rate changes hold prepare_lock across PRE_RATE_CHANGE,
clk_change_rate(), and POST_RATE_CHANGE, while cdns_i2c_runtime_resume()
only calls clk_enable(), which takes enable_lock instead:

CPU0 (clk_set_rate)               CPU1 (runtime resume)
PRE_RATE_CHANGE
  lock(&id->clk_lock)
  !id->clk_users -> return OK
  unlock(&id->clk_lock)
                                  cdns_i2c_runtime_resume()
                                    clk_enable()
                                    cdns_i2c_init()
                                      id->clk_users++
                                      writereg(old ctrl_reg)
clk_change_rate()  <-- SCL exceeds id->i2c_clk
POST_RATE_CHANGE
  cdns_i2c_setclk()
    writereg(ctrl_reg)  <-- overwrites CR mid-transfer

Because PRE_RATE_CHANGE skipped preparing the higher-rate dividers, an
active transfer briefly runs above id->i2c_clk, and POST_RATE_CHANGE then
overwrites CDNS_I2C_CR_OFFSET mid-transfer, clobbering live HOLD, direction,
or slave bits.

Skipping PRE_RATE_CHANGE when clk_users is 0 (while suspended or during
cdns_i2c_probe() before cdns_i2c_init()) also bypasses cdns_i2c_calc_divs(),
so an out-of-range rate is not vetoed and POST_RATE_CHANGE ignores the
error from cdns_i2c_setclk(), leaving id->input_clk and id->ctrl_reg stale.

Since cdns_i2c_setclk() already gates the register write on id->clk_users,
PRE_RATE_CHANGE could validate and prepare the cached dividers even when
clk_users is 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-clk=
-parent-abort-v1-v4-0-fbef37de800e@gmail.com?part=3D11
