Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973206;
	b=OanfUWLK3V6exQ+J081YP1QqTV7aEhxrxzVmL0ZtVDAApAJYc9YBVdy+6f5fiUJbiYNF
	 28VMDP8l1i9GlLFgSxDmR8FRX3i18Qn3/5XtCvS17V4zk9xrrmSR49NWM0O5IukswOuAX
	 gxYG5Fp54Zr7upWRHPESyL4+2zffN3Hl7HMZRoegcmebUTs4OTiFE3jUfDV5az/LSSTxr
	 4i2jjgoyaJ0gaRgzYhcRC8BFPmKdHiNNFtb3rH252u8dzsMQNoXIS1AbHpf+0N50jxA5w
	 Xm2nBXPFyewtuvrqKalzpa19ADkwbsePMdXt3SaPuoUa3ZtJIWwvQHyt5ACTk80D4yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973206;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cvOplYppAdh2vWm3IkxlmOzdqdd4XsCO9F9QZotC3p8=;
	b=41hJW2ecGupUArGDzLIYt14FA0wlG8csQfHYOsu+493nmEht1ZRXSCDoHRKO/k5wKsE8
	 xstEwtHzouuAjrNK2EH+KRpe/dYgI8cPSx+hxU19zOu5bA6PEdgkLOKtqvnRKFFk8aFqb
	 +aJYBzWI4N46v8mxbuRn//UrJM8S0ZMVxLSGa0wP3445ztqFoBj9bSu0SPNPoFB4DxCin
	 BoqRqciyWxAIbFBXVupbCtguUKgl64eFgYySOtSFsxMqYKF1s6KnHDaL/Y4p3F6ec1HtX
	 ehr3O5uHnVxNZJXB2m5809zPp4XhgmsCWAjNk8CF/gpKaENe73sVQooBlX+/7tEkcfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Old0vbYo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B3C606A31A
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 21:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Old0vbYo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6525E1F000DE;
	Tue, 22 Dec 2026 21:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973206;
	bh=cvOplYppAdh2vWm3IkxlmOzdqdd4XsCO9F9QZotC3p8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Old0vbYodxOrltDUt+Mj8SlTkuLuhZHP4XmePVgdDO7cDH+mjMMhi42YvJ4vUSuoO
	 xBuY/8X61nk2ZgV71By62PPM5lZ4vU5CYKSsrygnsqLTXMNyzWkZJy/GZVzW6AWMAi
	 3kF0PDP384Gs1GjIYyQ0MlxtzftmkIovsorYpEi5mvCqM6J3MNm05GrOaYwbG5NqVE
	 7IAwnVmnziZtE3AcJM+EM7IHqZQdhErT9LOKlNU1qN37DSlfkCn9FPpOtTLUTPFAj7
	 7hpudAw8ssVTW5dcpbdwgHv1Ktq6V44kV9Xq2xQ3knoDOsz/M51TTtkYnUkl0fIIqL
	 4IhLJNQv27q8A==
Message-ID: <sashiko-outbox-284984@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 09/13] clk: meson: pll: add optional prepare_lock
 callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261222-aml_pll_clock-v4-9-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
 <20261222-aml_pll_clock-v4-9-ea35e7707803@aliel.fr>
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
Date: Tue, 22 Dec 2026 21:00:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: meson: pll: prepare_lock() omitted from
  meson_clk_pll_enable()
--

commit 5291c8b04a6b2ef2f3da7cba1a2156f9aace9720
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

clk: meson: pll: add optional prepare_lock callback

This commit adds an optional prepare_lock() callback to struct
meson_clk_pll_data and invokes it from __meson_clk_pll_set_rate() after
programming the multiplier and fractional divider values.

> diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
> index 0f729ac1f9da1..d233b81887a92 100644
> --- a/drivers/clk/meson/clk-pll.c
> +++ b/drivers/clk/meson/clk-pll.c
> @@ -500,6 +500,9 @@ static int __meson_clk_pll_set_rate(struct clk_hw *hw=
, unsigned long rate,
>  			meson_parm_write(clk->map, &pll->frac_mode, !!frac);
>  	}
> =20
> +	if (pll->prepare_lock)
> +		pll->prepare_lock(clk, m, frac);
> +
>  	/* If the pll is stopped, bail out now */
>  	if (!enabled)
>  		return 0;

[Severity: Medium]
Can meson_clk_pll_enable() attempt to lock the PLL without prepare_lock()
ever being called?

If meson_clk_pll_init() applies static init_regs defaults to the analog loop
registers while leaving the hardware multiplier untouched, a clk_set_rate()
for that matching rate returns early in clk_core_set_rate_nolock() and skips
ops->set_rate().

meson_clk_pll_enable() then tries to lock the PLL with mismatched analog
loop parameters, which can cause meson_clk_pll_wait_lock() to time out with
-EIO or produce an unstable clock.

Calling prepare_lock() before the !enabled check also runs it while the PLL
is stopped and out of reset.  Moving the call into meson_clk_pll_enable()
while reset is asserted, reading m and frac from hardware, would cover every
lock attempt.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-aml_pll_cl=
ock-v4-0-ea35e7707803@aliel.fr?part=3D9
