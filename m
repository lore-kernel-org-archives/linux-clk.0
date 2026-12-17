Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532799;
	b=1dYWPrwox9hVoVQAzQPhdI4tIWypsLg6R5OwWbtQAkmODUvxC3CJX5CMPbXJIiDooX8A
	 dKZBjP2N0MRm9rKnO0fRFXRksQIbcErOVlYnP+yaET54IKMGfeaozn88qWCmpktI3Ixz7
	 k1HgdV9zsVyEseIQRWbr0BlugUhEXmXqpq9YWLl08WZfaeaH2WFjl97be46SRFPrYSpPo
	 zkGYl3UWCubchyWGsFNQ+ZwmuU27lDkoqPcBO66YmBud6FHeEIEV+tgfuwGVwF3hfhTe7
	 lPZRE639oj8OZpJP/0FWam+xT3Sm6I9dwVqMqOndKMr/OQTontPSnW5IXLK4aWDxJPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532799;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RYfuyXiqzXTm7tbeLWmGcZM+S9fFXAKJfNLH0Rn9s6M=;
	b=FgzCro8FxJwY9cDe51UUXQa9yQqnnLgn3RC7QtcL/Q6ljNqIuGQMB8ErXxU7eY+Zthf3
	 AVaSHn9jr/FUutEoX63wr0h8cq8DkaSPk8CTsX7H5dmDIiMYDzW3JvKSFfFCTgpe4sf1A
	 dxs9SzrVxsM4mMWercm5xNWfHJeqtuIx1PafCAQ5pi0GCuyVrE3pLjtblKwtBQ75rM1KT
	 xcvxPe1icRlRJewZ8UE23/u2CI3/Bb3/tHcOr2XxTW8BRD1+KFlB0vBivKhovjb18fKG6
	 xi4acPnuGTFFaq9VvK+NPZLMalKU8vP1uO64YBunVANTDjA6O5AecYlZMGvXYe4jSnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpAPOYMC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0D4606A31D
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 18:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpAPOYMC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA4841F000D9;
	Thu, 17 Dec 2026 18:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532798;
	bh=RYfuyXiqzXTm7tbeLWmGcZM+S9fFXAKJfNLH0Rn9s6M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UpAPOYMCTdfUtx1eEJEF/O6UzDBTuiwcNTYqlnkMe2VEPP/SefZK5t2e0of3SJxUT
	 ct8CY5P61yJDY7646XK4Ot2YtCcXWIj2ByPV8mWllmouFn/z6Yv7FLRCURFvy0a6d8
	 sjiwqLdBtJLXlynBiuY9xsYH1vCnEXP9CP1t9T8F0eamC9pfrT9GJ0Ajjoc+RAwOS3
	 B7QXIakMTtng+fyUZCQqOIRjkmXyHDUpirb5kE/fQ9enC6S5O5G3eQo83nrtGQzJAh
	 9VhgDTtveAmFWVAZIiB33E0ikBI/Rxj/Y0ZJZ+kAjz0Vm3imq0Q65xhRiAJQHncFmI
	 2e1pvGhwJGRNw==
Message-ID: <sashiko-outbox-275937@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v3 06/11] clk: meson: gxbb: enable rate setting for
 vid_pll_div
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261217-aml_pll_clock-v3-6-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
 <20261217-aml_pll_clock-v3-6-a4a73d5a8d9a@aliel.fr>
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
Date: Thu, 17 Dec 2026 18:39:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] clk: meson: gxbb: CLK_OPS_PARENT_ENABLE breaks hdmi_pll_dco at
  boot
- [Medium] clk: meson: gxbb: unsynchronized HHI MMIO RMW race with
  meson_drm
--

commit 0b4dba60ed5d1d743d9ca1bccf0a980876cda3da
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

clk: meson: gxbb: enable rate setting for vid_pll_div

This commit switches gxbb_vid_pll_div from read-only to read-write clock
operations, adds its preset bitfield, drops CLK_SET_RATE_PARENT, and adds
CLK_OPS_PARENT_ENABLE and CLK_SET_RATE_GATE.

> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
> index 10ffcbb72b2b1..cd3bc460e042c 100644
> --- a/drivers/clk/meson/gxbb.c
> +++ b/drivers/clk/meson/gxbb.c

[ ... ]

> @@ -1977,7 +1982,7 @@ static struct clk_regmap gxbb_vid_pll_div =3D {
>  	},
>  	.hw.init =3D &(struct clk_init_data) {
>  		.name =3D "vid_pll_div",
> -		.ops =3D &meson_vid_pll_div_ro_ops,
> +		.ops =3D &meson_vid_pll_div_ops,

[ ... ]

> @@ -1990,7 +1995,8 @@ static struct clk_regmap gxbb_vid_pll_div =3D {
>  			.index =3D -1,
>  		},
>  		.num_parents =3D 1,
> -		.flags =3D CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
> +		.flags =3D CLK_GET_RATE_NOCACHE | CLK_OPS_PARENT_ENABLE |
> +			 CLK_SET_RATE_GATE,
>  	},
>  };

[Severity: High]
Does adding CLK_OPS_PARENT_ENABLE here break hdmi_pll_dco during
clk_disable_unused()?

At late_initcall_sync, clk_disable_unused_subtree() visits
gxbb_vid_pll_div and unconditionally calls
clk_core_prepare_enable(core->parent) followed by
clk_core_disable_unprepare(core->parent), even though
meson_vid_pll_div_ops has no disable ops.

When a bootloader or meson_drm display is active, gxbb_hdmi_pll_dco and
gxl_hdmi_pll_dco rely on CLK_IGNORE_UNUSED with enable_count =3D=3D 0.
Cycling enable_count through 1 back to 0 makes clk_core_disable() call
meson_clk_pll_disable(), resetting the PLL and killing the display.

On a headless boot with an unconfigured hdmi_pll_dco,
meson_clk_pll_enable() spins up to 100 ms in meson_clk_pll_wait_lock()
under enable_lock with interrupts off before returning -EIO.  Ignoring
that error then causes unbalanced WARN() splats on disable_unprepare.

[Severity: Medium]
Can this cause unsynchronized HHI register updates to race with meson_drm?

gxbb-clkc uses the syscon regmap for HHI, while meson_drv_bind_master()
maps the same range into a separate priv->hhi regmap with its own lock.
With CLK_OPS_PARENT_ENABLE, clk_disable_unused_subtree() can race with
meson_hdmi_pll_set_params() on HHI_HDMI_PLL_CNTL:

CPU0                                CPU1
clk_disable_unused_subtree()        meson_hdmi_pll_set_params()
  clk_core_prepare_enable(...)        regmap_update_bits(priv->hhi,
                                        HHI_HDMI_PLL_CNTL, ...)
  clk_core_disable_unprepare(...)
    meson_clk_pll_disable()
                                      regmap_read_poll_timeout(...,
                                        HDMI_PLL_LOCK, 10, 0)
                                        <-- spins forever

Because meson_hdmi_pll_set_params() polls HDMI_PLL_LOCK with a zero
timeout, disabling the PLL mid-setup hangs display initialization
indefinitely.

Switching to meson_vid_pll_div_ops also lets meson_vid_pll_div_set_rate()
interleave multi-step HHI_VID_PLL_CLK_DIV updates across usleep_range()
delays with meson_vid_pll_set() if a consumer calls clk_set_rate().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-aml_pll_cl=
ock-v3-0-a4a73d5a8d9a@aliel.fr?part=3D6
