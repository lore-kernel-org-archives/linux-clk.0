Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962534;
	b=qdQinOSXTu38KmJWGEvZkFEKx9kZWJB8DIIkPHoGkKLi7RBy811G/pOi1iob9DllGULJ
	 16YCDjJxuFM3abacgyEw7TVUOjhblgeZa6dzZuiC6P00QjSC90e2pSZgdJaRFmwcGolmO
	 JQqI+E/RS+8IWkHef7us5JE/NX7XW79KB+T+1miRfhAMXKVL8Q8+L6mZMh7752iEfpVIF
	 AYSwvYRiMILo2bwLXIi7slokiNiUb/IJ/zvfxMrlA9AR0mPKyGpQL+Lie8CuTE/41NwQr
	 xy5QjnFRKsDBeGSrHmUit9fX4/fn9vjCCC/IENx9OuCcAfT1SgBgqC3H5T7Fo5nCpkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962534;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Mq40AMy6gE88BQ3e73AUXwgISK7oyr7cbeqRyu6V8CU=;
	b=qBvtrmYMDO0L8j0ThJVZTyCiRW2mE6SERtyUCK4jU3FS/eKKbkoTFsTxmW3luwOVyjWD
	 ZBXUWcZlHVAeTXivOAX1NlIZ/6z8L/3wNiEeaB8uxT93grLuJjqnPtCigkT4Rbj+fxSgV
	 exkOe44mICHoxoGOa26Ss1EypafxlOReXOXQ2SixCdU/TD65uB0u6gv2PcGvIRgKsl4Z6
	 vGO21OHnoWlgq5veM1mxIdpwjm5Br4hSLLK0j9JJUVDNlSrUqexwJOMP3FbIBzUg18jf0
	 RBsHucInDgT1xdzWkMayg3Hn7SplA8KvLXAI9OcfVBgRLrcCw1Z4Vj4GoOImFyJ+shA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i8yNz7e3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FA9606A31A;
	Fri, 11 Dec 2026 04:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i8yNz7e3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04FA71F0093B;
	Fri, 11 Dec 2026 04:15:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962534;
	bh=Mq40AMy6gE88BQ3e73AUXwgISK7oyr7cbeqRyu6V8CU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i8yNz7e31oU0KD6MF1deW52bSnZUhgQLjNvBkNWFSvgN4lDoERebYY5QsT2bWgkdo
	 E7HmhHvnqqJFNrC4C20sOMRrgczdlRr13BMSze6i1fNOaM8wkUnaA5XT5qbso4EhrF
	 WPQwDkcCPCLyEKENs4Ia+zUbycRh4lcN5TKPDHHM6cNCyWX7EhtyELgTSjYA+trmcB
	 aG8Y/L4Xkrphm3JefTSRaxa90KzNgRti1LSgjGQewuFog/BMtRMqstL3ocg1wauo5X
	 VfVAn9kkfDyB3LHMn7aBuElEjcJpMBxm8llUlNKZcXAEUUjYtb4UZNYERZ5Q4lo6Uu
	 iY3mZIP8w+s2Q==
Message-ID: <sashiko-outbox-262563@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/6] clk: siflower: Add SF19A2890 clock manager
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-sf19a2890-sysm-v7-3-5a360dda8091@telaak.dev>
References: <20261210-sf19a2890-sysm-v7-0-5a360dda8091@telaak.dev>
 <20261210-sf19a2890-sysm-v7-3-5a360dda8091@telaak.dev>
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
Date: Fri, 11 Dec 2026 04:15:33 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] clk: siflower: muxdiv_cpu omits CLK_IS_CRITICAL allowing CPU
  clock gating
- [Medium] clk: siflower: sf19a28_muxdiv_determine_rate() ignores rate
  range bounds
- [Medium] clk: siflower: dangling hw->core UAF on sf19a2890_clk_probe()
  unwind
--

commit 8e24baff7d83a8761f8d8bb4bed93a83ccb2d969
Author: Joseph Telaak <joseph@telaak.dev>

clk: siflower: Add SF19A2890 clock manager driver

This commit adds the clock manager driver for the Siflower SF19A2890 SoC,
registering the PLLs and CPU clock early via CLK_OF_DECLARE_DRIVER and the
remaining mux/divider clocks from a platform driver.

Link: https://github.com/981213/linux/commit/0466d6303c25

> diff --git a/drivers/clk/siflower/clk-sf19a2890.c b/drivers/clk/siflower/=
clk-sf19a2890.c
> new file mode 100644
> index 0000000000000..18b4fbc9aba45
> --- /dev/null
> +++ b/drivers/clk/siflower/clk-sf19a2890.c

[ ... ]

> +static int sf19a28_muxdiv_determine_rate(struct clk_hw *hw,
> +					 struct clk_rate_request *req)
> +{
> +	unsigned int div;
> +
> +	if (!req->rate)
> +		div =3D MUXDIV_RATIO_MAX + 1;
> +	else
> +		div =3D DIV_ROUND_CLOSEST(req->best_parent_rate, req->rate);
> +
> +	if (!div)
> +		div =3D 1;
> +	else if (div > MUXDIV_RATIO_MAX + 1)
> +		div =3D MUXDIV_RATIO_MAX + 1;
> +
> +	req->rate =3D req->best_parent_rate / div;
> +
> +	return 0;
> +}

[Severity: Medium]
Should sf19a28_muxdiv_determine_rate() honor req->min_rate and req->max_rat=
e?

clk_calc_new_rates() rejects any rate outside [min_rate, max_rate] with
-EINVAL.  With a 1000 MHz parent and clk_set_max_rate() set to 450 MHz,
DIV_ROUND_CLOSEST() picks div =3D 2 (500 MHz) and fails even though div =3D=
 3
(333 MHz) is in range.

Rounding the reciprocal divisor also misses the closest frequency when the
divider is small (for a 1200 MHz parent and 850 MHz target, div =3D 1 gives
1200 MHz instead of 600 MHz from div =3D 2).  Comparing the candidate output
rates within [req->min_rate, req->max_rate], like clk-divider.c, fixes both.

[ ... ]

> +static SF19A28_MUXDIV(muxdiv_bus3, 0x40, CLK_IS_CRITICAL);
> +static SF19A28_MUXDIV(muxdiv_cpu, 0x100, 0);
> +static SF19A28_MUXDIV(muxdiv_pbus, 0x120, CLK_IS_CRITICAL);

[Severity: Medium]
Does muxdiv_cpu need CLK_IS_CRITICAL so clk_disable_unused() cannot gate the
CPU clock?

Because sf19a28_muxdiv_disable() writes 0 to REG_MUXDIV_EN, any configurati=
on
where the MIPS GIC timer does not claim CLK_MUXDIV_CPU (for example a DT us=
ing
clock-frequency in gic_clocksource_of_init()) leaves muxdiv_cpu with an ena=
ble
count of zero, causing clk_disable_unused() to gate it and hang the SoC.

[ ... ]

> +		hw_to_sf_clk_common(hw)->base =3D sf19a2890_clk_base;
> +		/* Published first, so its orphans find it as it registers */
> +		WRITE_ONCE(data->hws[i], hw);
> +		ret =3D devm_clk_hw_register(dev, hw);
> +		if (ret) {
> +			WRITE_ONCE(data->hws[i], ERR_PTR(-EPROBE_DEFER));
> +			return dev_err_probe(dev, ret, "failed to register clock %u\n", i);
> +		}
> +
> +		ret =3D devm_add_action_or_reset(dev, sf19a2890_clk_unpublish, &data->=
hws[i]);
> +		if (ret)
> +			return ret;

[Severity: Medium]
Can a probe failure unwind cause a use-after-free on hw->core for concurrent
clock consumers?

Because sf19a2890_clk_early_init() already registered the OF provider, anot=
her
CPU can look up a newly published clock while sf19a2890_clk_probe() is still
running.  If a later clock fails, devres runs sf19a2890_clk_unpublish() and
clk_unregister(), which frees struct clk_core without clearing hw->core:

CPU0                                 CPU1
sf19a2890_clk_probe()
  WRITE_ONCE(data->hws[j], hw)
  devm_clk_hw_register(dev, hw)
                                     __of_clk_get()
                                       of_clk_get_hw()
  /* later clock fails; unwind */
  sf19a2890_clk_unpublish(...)
  clk_unregister(hw->clk)
    kref_put(..., __clk_release)
      kfree(core)
                                       clk_hw_create_clk(hw, ...)
                                         core =3D hw->core
                                         kref_get(&core->ref)
                                           <-- use-after-free

of_clk_get_hw() drops of_clk_mutex before clk_hw_create_clk() takes
clk_prepare_lock(), so CPU1 dereferences the dangling hw->core.  Clearing
clk->core->hw->core under clk_prepare_lock() in clk_unregister(), or only
publishing late clocks after all registrations succeed, would prevent this.

In addition, the first five late clocks carry CLK_IS_CRITICAL, so
unregistering them during probe unwind triggers clk_unregister()'s
prepared-clock warning and leaves their parent PLL prepare and enable counts
elevated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-sf19a2890-=
sysm-v7-0-5a360dda8091@telaak.dev?part=3D3
