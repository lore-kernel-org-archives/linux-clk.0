Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621477;
	b=gnJawnSFaUzS9p3hm1YEVDj4azHgwvtohO7/dxK8S3klSSMc7skam+O3cQeA9mVj1V2h
	 YdWFk6kfMkmTjnTVqOiYOc9w1hsOMlMee0VjQSbudR/VPMTBKs50E+SHvOsXAu6vpIv6t
	 IfN6EsxXWIhRYGMdET6zDGhCQhxH6nzFuTNOMfJt9ngpr9PRm5ZvTYAyPFbcXwcUkHULl
	 fwjEEqLfAmGyg75YtpJKlHGQYzMftEPdmoyWmOpPl3EV4Qxt4Vk/V+WkaXavLPIkN6YAC
	 Dz2ULWutbQxBrwrY+U1FtXy8QwEMl7l2YpWrt/+0hKdPfn/noP43RrGc8zXCXJFPHKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621477;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NQ+AH2QXFYG17dsqRtDCPnb5a5b2oSAcF9UjQJx1wiU=;
	b=KE4NFenXlGmuShA5lZ4LcspvBVRJpx6YxVll32R3aWuacYN341jbeuaJ4H7sdUxA1imN
	 egTe3yUEyWHGbZ1iBX09mh/v0/W9up3fmggToCfT/3TBj6Bo43R+4gOBlIwPmUfy8RJiQ
	 wl4XZqZg0nIRB9L1DBk/wGRCx5WDCHxSOKZLWmZVBaTgT96CIxDMrGW88CGqBagqvRrvB
	 nVMRTyh75fQ6g++PV4BK61uVpDviDvPt7yAQIxGty+UKNuoVEA8R7E/FpTrprZnVgyGPS
	 wZNoM85eHDto+AgNA9bpf15VD8BWGtVwh0tPENTW0HTGEOg3cjLEMUghg/1IlA06k2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jc7VelzX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9933606A32D
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 19:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jc7VelzX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7007E1F000D9;
	Fri, 18 Dec 2026 19:17:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621476;
	bh=NQ+AH2QXFYG17dsqRtDCPnb5a5b2oSAcF9UjQJx1wiU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Jc7VelzXs/gYtWb30I4XnLunBghZ2PxxkVkqH1d+UaQQllGbkoz5ZWo072vaKPpZq
	 TkwFdt+PVy41ogjggUuxJf0JnjwnXj+ojc9TPeShynbIm4s4CoLqLdbXtm+ykrv72G
	 IcC9cflEWOPY6h6HPYYXfqO825wPrdNQ/YM55NSBsvi3OuMG2B1vSjjD6W/CHSQ7r4
	 iRuvPnG4znMNhOETvaRZnrAWy9RPEnfrHx8gjEJehHHmkqGD7TwuusHFJVzYTgSsMK
	 WvDMXsdVrWRV8ELK43RLjnLgkMZQFRdgTXlw/i6f1V0zxVDQ5l6qzQIAn3kyGystYF
	 pCEZnPsVHQfdw==
Message-ID: <sashiko-outbox-278494@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/9] clk: rockchip: cpu: add determine_rate() to the cpu
 clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jerome Brunet" <jbrunet@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-7-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-7-3c515a04a7f4@baylibre.com>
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
Date: Fri, 18 Dec 2026 19:17:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: rockchip: unpaired PRE_RATE_CHANGE on armclk when
  clksel0 is non-zero
--

commit 69ce96f3a336894f4d5093ef7d1ee6754a3ba3f1
Author: Jerome Brunet <jbrunet@baylibre.com>

clk: rockchip: cpu: add determine_rate() to the cpu clock

This commit sets clk_hw_determine_rate_no_reparent() as the determine_rate
callback on rockchip_cpuclk_ops.

> diff --git a/drivers/clk/rockchip/clk-cpu.c b/drivers/clk/rockchip/clk-cp=
u.c
> index 8abefb17e8539..1ae1a129ed6c5 100644
> --- a/drivers/clk/rockchip/clk-cpu.c
> +++ b/drivers/clk/rockchip/clk-cpu.c
> @@ -91,8 +91,14 @@ static unsigned long rockchip_cpuclk_recalc_rate(struc=
t clk_hw *hw,
>  	return parent_rate / (clksel0 + 1);
>  }
> =20
> +/*
> + * The core divider only slows the clock down while it runs from the alt=
ernate
> + * parent: a rate change leaves it at 1, so the rate to ask of the paren=
t is
> + * the rate asked of this clock.
> + */
>  static const struct clk_ops rockchip_cpuclk_ops =3D {
>  	.recalc_rate =3D rockchip_cpuclk_recalc_rate,
> +	.determine_rate =3D clk_hw_determine_rate_no_reparent,
>  };

[Severity: Medium]
Can adding determine_rate without a set_rate callback cause clk_set_rate()
on armclk to send unpaired PRE_RATE_CHANGE notifications when clksel0 is
non-zero?

If clksel0 is non-zero (for example after bootloader handoff) and
clk_set_rate() rounds on the parent PLL to its current rate,
rockchip_cpuclk_recalc_rate() reports a lower rate than
clk_hw_determine_rate_no_reparent() returns.

Because clk_core_can_round() is now true and best_parent_rate equals
parent->rate, clk_calc_new_rates_req() stops at armclk instead of
recursing to the parent.  clk_propagate_rate_change() then sends scale-up
PRE_RATE_CHANGE notifications to armclk and its children.

In clk_change_rate(), rockchip_cpuclk_ops has no set_rate callback and the
parent's rate notifier never runs, so clksel0 stays non-zero.
clk_recalc() recomputes the unchanged old_rate, so clk_change_rate()
skips POST_RATE_CHANGE and never sends ABORT_RATE_CHANGE.

On RK3066, pclk_i2c0 and pclk_i2c1 sit under armclk, and
rk3x_i2c_clk_notifier_cb() reprograms the I2C divider on scale-up
PRE_RATE_CHANGE while relying on ABORT_RATE_CHANGE to roll back.  With
neither follow-up event, the I2C divider stays misprogrammed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-clk-ccf-ra=
nge-fixups-v1-0-3c515a04a7f4@baylibre.com?part=3D7
