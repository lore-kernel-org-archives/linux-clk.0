Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721149;
	b=1/TGpiJTQx/RiTuAwqZtYBcIbGruXZ92NSmg58BunXOGT5rHp778jwOocumsrGCxSpOw
	 6b4MDGoZwP3U76/bTpzpxtUFuM3+LSlVXDhik3//r18/8v2IHRy8sFf4yvy7rE3WH1qCT
	 hu3jkj96gWZQEkP/qFK4Wc6kjCg1A0FIcjj1Z1zRiTyW29YK3iI6Hf1hhMbINo0BIc8VM
	 NMiyOiH74bBocQuPUgc7JcjJw08uQyo6119pJGPDzCKy2GHFZK9jCk5P2cdu2NO/tDPHP
	 LnIMZ03NwWjEtFMZX5RKe7Pn1OomJPATpC1sMoPZuF7mCaT7S9gBsq37d9B/5C6exQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721149;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QRBOwem77fZBFVy4W0Gs3zJ97ZrdHdqfUXNf4kylpC8=;
	b=ChzWJOa2kIM8b3A6PZZHjuNE/xgn/luT9PXK6nWMgvy45smJu4Zh/Dc3w5yakrV8W/Qn
	 aqg6vNGEIwuroDM3k6aOnRQizRstYfU9jK1GSva4pC4fq7rSVFwnp1rCpKJTDzi21gp7k
	 7sB7HQ+sS6ohUJhU8z5nHwqtJZ71PXGMTlCu5Y68DDEv0d7Pt11jyV2fCNwTEDSA+5vfw
	 DHGWC/89E4yqbNeZeCfogVEsS2Jipq0xD4QGMaFCHMrcHJCaNjt6wKd7a+wKpOQVFMtoB
	 TxD264M2/qDKNrjAdC00lgkmlajrfxRxxIgc3DcSksCG69AcfPRG4MKP9ZntGXm4k9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ik19qvkV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98ACB606A32F
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 22:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ik19qvkV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AFFB1F000D9;
	Sat, 19 Dec 2026 22:59:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797721149;
	bh=QRBOwem77fZBFVy4W0Gs3zJ97ZrdHdqfUXNf4kylpC8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ik19qvkVzG/orbM3CNiYwJRNI6p3XBHwYoBtfHwhC1HoHP1gZuBAP8WRMIo76FOsA
	 2AR3i/oswYuF+yuPzryJW+Si6tBXejLEZ5GolUY46Y/J+26Rxrj2gz09cd4VGqn1jH
	 I1TmhRfkPP2nCqta/pdJK/bLBgyyGRmlCO2VaD2tlm2qo0wkTXAp7xc/JtNy1c9HyG
	 fYHI7rLgCvomyqL1YpTcbJ2J9ka78YCQA5IBVT4njQ1nmx+jpJjZn0aQyNgkkYJ6+j
	 kttUJSS1Kac5oymLWOw5t3OwID9levdfsKAOVUpC8MLREm8579wEPbcE1HlJI8XsEE
	 IYNlUMzeUg3dQ==
Message-ID: <sashiko-outbox-279896@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 13/25] i2c: cadence: Restore dividers only for a
 prepared clock increase
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-13-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
 <20261219-submit-clk-parent-abort-v1-v5-13-7134c0b13e45@gmail.com>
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
Date: Sat, 19 Dec 2026 22:59:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] i2c: cadence: standalone POST_RATE_CHANGE races with master
  CR updates
- [Medium] i2c: cadence: cdns_i2c_master_xfer_atomic() overwrites CR
  before begin_xfer()
--

commit b25c6ef0e49fd54ea585555c1f422a456f5082ea
Author: James Hilliard <james.hilliard1@gmail.com>

i2c: cadence: Restore dividers only for a prepared clock increase

This patch serializes Cadence I2C clock divider updates with runtime PM
and slave-mode register writes using clk_lock, vetoes clock rate changes
during active master transfers, and tracks prepared clock changes so
ABORT_RATE_CHANGE only restores dividers for a prepared increase.

> diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-ca=
dence.c
> index eb690aa16d17a..1751b1ec4bdb3 100644
> --- a/drivers/i2c/busses/i2c-cadence.c
> +++ b/drivers/i2c/busses/i2c-cadence.c

[ ... ]

> @@ -1156,14 +1206,19 @@ static int cdns_i2c_master_xfer_atomic(struct i2c=
_adapter *adap, struct i2c_msg
>  	if (ret)
>  		return ret;
> =20
> +	ret =3D cdns_i2c_begin_xfer(id);
> +	if (ret)
> +		goto out_suspend;

[Severity: Medium]
Can cdns_i2c_master_xfer_atomic() clobber live CDNS_I2C_CR_OFFSET bits
before cdns_i2c_begin_xfer() rejects the transfer?

cdns_i2c_runtime_resume() runs just above this check and calls
cdns_i2c_init(), which increments id->clk_users and unconditionally writes
the cached master-mode id->ctrl_reg to CDNS_I2C_CR_OFFSET even when
id->clk_users was already non-zero.

If an atomic transfer arrives while another transfer is active (or while a
slave client holds a runtime PM reference), cdns_i2c_init() overwrites
live control bits such as HOLD, RW, or slave-mode configuration before
cdns_i2c_begin_xfer() returns -EAGAIN.

Calling cdns_i2c_begin_xfer() before cdns_i2c_runtime_resume(), and
restoring registers in cdns_i2c_init() only when id->clk_users transitions
from 0 to 1, would avoid clobbering active controller state.

[ ... ]

>  	case POST_RATE_CHANGE:
> -		id->input_clk =3D ndata->new_rate;
> -		/* scale down */
> -		if (ndata->new_rate < ndata->old_rate)
> +		if (clk_notifier_complete(&id->clk_guard, ndata) ||
> +		    !clk_notifier_is_prepared(&id->clk_guard, ndata))
>  			cdns_i2c_setclk(ndata->new_rate, id);
>  		return NOTIFY_OK;

[Severity: Medium]
Does the standalone POST_RATE_CHANGE path race with unlocked
CDNS_I2C_CR_OFFSET updates during an active master transfer?

PRE_RATE_CHANGE checks id->xfer_active, but POST_RATE_CHANGE also calls
cdns_i2c_setclk() when !clk_notifier_is_prepared() holds.  That happens
for standalone notifications without a preceding PRE_RATE_CHANGE, such as
from clk_core_reparent().

cdns_i2c_setclk() then does a read-modify-write of CDNS_I2C_CR_OFFSET
under id->clk_lock while master helpers like cdns_i2c_mrecv() update the
same register without locking:

CPU0                            CPU1
cdns_i2c_master_xfer()
  cdns_i2c_begin_xfer()
  ...
  cdns_i2c_mrecv()
    reg =3D readl(CR)
                                clk_core_reparent()
                                  ...
                                  cdns_i2c_clk_notifier_cb(POST)
                                    cdns_i2c_setclk()
                                      id->input_clk =3D new_rate
                                      live =3D readl(CR)
                                      writel(live | new_divs, CR)
    writel(reg | RW, CR)  <-- restores stale dividers

CPU0's writeback restores stale DIVA/DIVB dividers while id->input_clk
already holds new_rate, leaving SCL overclocked until the next suspend or
rate change.  In the reverse order, cdns_i2c_setclk() clobbers live
transfer bits such as HOLD or RW.

Serializing master-path CDNS_I2C_CR_OFFSET updates with id->clk_lock, or
deferring the register write while id->xfer_active is set, would prevent
this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-submit-clk=
-parent-abort-v1-v5-0-7134c0b13e45@gmail.com?part=3D13
