Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533229;
	b=vUbCMgSEkxs+OBfxoaqLboJ/JIlmxrq23JiaaoHYblbsxVEwBlZljqUfIJ7vOcbsjjpy
	 uNPkyOhJzQMBVPZVXJGc8TszC04gM1loTo0CFzowmJL0IEtPFDXGnOyg8M7feX5vpZQIC
	 QQVPWWV012kB47duvwNpzDc9BCHRqCKdLlOvUgOdOIORI3T++3qErHbfyU8z9KKrqH/3Y
	 t/SKT46RWpCk+5ndG5bGLhWojsc+0lnIbcTTUnfR2tX13V9/yC7Jo9xE5yRHQmNOrxDJO
	 dj5T+jQhMb62vvaI7nAez+W5fCRPpHrzA1HIzQzzfXaOz9k9ChVio4cMAQbKMxXFRQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533229;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q8w1cdCa7dobMqW720nMWIJhRmvN0nXz/AzwSaVwi3o=;
	b=FnqglbYZQnMa6YnW9bdNY403CfCI0kjPzexcXmQyYPEdig4eYE11kc299XfztQT1wofo
	 WGh7jcCLrXR11eEAmzt15bQ1h3+OyfHWZY65D5uyOyuHyozheYZImQ1jfuvS7IkS0LemQ
	 2FnwfXeHKYYvmj7Cf12Wdmos2qbEOtUjXY7rOs4pyAsZKJdoGcoW9GYxp9esu7Q0dy4ad
	 2B06WInMC+4/ucESj3Kcz+T9fnKqVYmvqNx+1hMKpNozda2m7AfDxVbWb+lFoxK96b2Y1
	 CF6W6tD7AVnulX+rgn/bA49852Yg4Vys0Yuj4je9XPntYsI/l4SE+QAs5uiDEWsIkNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9WTqYaF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 028C7606A31D
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 18:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9WTqYaF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C2B01F000DA;
	Thu, 17 Dec 2026 18:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533228;
	bh=Q8w1cdCa7dobMqW720nMWIJhRmvN0nXz/AzwSaVwi3o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n9WTqYaF7xWHIEqksRysOfJNWCt9QNRbGjx8EgvAYocNReuRYnsax4buq+KPiSX8k
	 KVGzAqdUb9TWoQaYHahWiZ1EH00CdxqB0iYmLfxW7bEpgiQ5zgkW5YJZScJz2eVZ76
	 +z6L87ml9eJygoxVIWJ6ZdcM13KUWpetB0tAkG/qxYKG3AwJBnZt/6zrQq+Q25x+8P
	 GY4x7KC6WGBz7VlPRSJaU1DpqW0MNstW4djtZKu+8+ffIVPZ+S570AlhkSe94SJrZN
	 5JNoYVKRvuyAqxRU3keADDASzSD1SwC0Qzg+nyfmF4milkGLPZgn1hr0xIVl6ZGMzP
	 W7GBdsbteMjWw==
Message-ID: <sashiko-outbox-275949@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v3 11/11] clk: meson: g12a: enable rate setting for
 vid_pll_div
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261217-aml_pll_clock-v3-11-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
 <20261217-aml_pll_clock-v3-11-a4a73d5a8d9a@aliel.fr>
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
Date: Thu, 17 Dec 2026 18:47:08 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] clk: meson: CLK_OPS_PARENT_ENABLE disables active HDMI PLL at
  boot
- [Medium] clk: meson: unconfigured HDMI PLL causes 100ms stall and WARN
  splats
- [Medium] clk: meson: unsynchronized HHI regmap races with meson-drm
  hang modeset
- [Low] clk: meson: commit message references gxbb_vid_pll_div instead
  of g12a
--

commit 5d922062066290eae0f14db3db799fae0e247137
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

clk: meson: g12a: enable rate setting for vid_pll_div

This commit switches g12a_vid_pll_div to writable meson_vid_pll_div_ops,
adds its preset bitfield definition, drops CLK_SET_RATE_PARENT, and sets
CLK_OPS_PARENT_ENABLE and CLK_SET_RATE_GATE.

> Now that `meson_vid_pll_div_ops` supports rate configuration, switch
> `gxbb_vid_pll_div` from read-only to read-write clock operations.

[Severity: Low]
This commit modifies g12a_vid_pll_div rather than gxbb_vid_pll_div.

> diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
> index 9eb1fdb35b65e..841199981acdc 100644
> --- a/drivers/clk/meson/g12a.c
> +++ b/drivers/clk/meson/g12a.c
[ ... ]
> @@ -2914,10 +2919,11 @@ static struct clk_regmap g12a_vid_pll_div =3D {
>  	},
>  	.hw.init =3D &(struct clk_init_data) {
>  		.name =3D "vid_pll_div",
> -		.ops =3D &meson_vid_pll_div_ro_ops,
> +		.ops =3D &meson_vid_pll_div_ops,
>  		.parent_hws =3D (const struct clk_hw *[]) { &g12a_hdmi_pll.hw },
>  		.num_parents =3D 1,
> -		.flags =3D CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
> +		.flags =3D CLK_GET_RATE_NOCACHE | CLK_OPS_PARENT_ENABLE |
> +			 CLK_SET_RATE_GATE,
>  	},
>  };

[Severity: High]
Can adding CLK_OPS_PARENT_ENABLE to g12a_vid_pll_div shut off an active
HDMI PLL at late boot despite CLK_IGNORE_UNUSED on g12a_hdmi_pll_dco?

When clk_disable_unused() walks g12a_vid_pll_div,
clk_disable_unused_subtree() checks CLK_OPS_PARENT_ENABLE before checking
for a disable callback or CLK_IGNORE_UNUSED, so it calls
clk_core_prepare_enable() and then clk_core_disable_unprepare() on the
g12a_hdmi_pll parent chain.

If HDMI is already active from the bootloader or programmed directly by
meson_vclk.c, g12a_hdmi_pll_dco has enable_count =3D=3D 0 in CCF.  The
temporary 0 -> 1 -> 0 transition causes clk_core_disable() to invoke
meson_clk_pll_disable() without checking CLK_IGNORE_UNUSED, putting the
HDMI PLL into reset and killing the display.

[Severity: Medium]
On headless or non-HDMI boots where g12a_hdmi_pll_dco is disabled and
unconfigured, does CLK_OPS_PARENT_ENABLE cause a 100 ms IRQ-disabled stall
and WARN splats during clk_disable_unused()?

Because neither g12a_init_regs nor g12a_hdmi_pll_init_regs initializes
HHI_HDMI_PLL_CNTL0, clk_disable_unused_subtree() ->
clk_core_prepare_enable() runs meson_clk_pll_enable() under enable_lock
with local IRQs disabled.  meson_clk_pll_wait_lock() then busy-waits up to
100 ms before returning -EIO without clearing en or re-asserting reset,
leaving the unlocked PLL powered on in hardware.

clk_core_prepare_enable() rolls prepare_count back to 0 on failure, but
clk_disable_unused_subtree() ignores the return value and still calls
clk_core_disable_unprepare(), firing already disabled and already
unprepared WARN splats.  clk_change_rate() also ignores the failure and
proceeds to run meson_vid_pll_div_set_rate() against the unlocked PLL.

[Severity: Medium]
Can clk_disable_unused_subtree() racing with meson-drm on
HHI_HDMI_PLL_CNTL0 hang modesetting forever?

g12a-clkc accesses HHI through the syscon regmap, while
meson_drv_bind_master() maps the same physical HHI region into a separate
MMIO regmap (priv->hhi) with its own spinlock, so there is no mutual
exclusion between them:

CPU0                            CPU1
clk_disable_unused_subtree()    meson_vclk_setup()
  ...                             meson_hdmi_pll_set_params()
                                    /* sets en (bit 28) and rst */
                                    regmap_update_bits(priv->hhi, ...)
  meson_clk_pll_disable()
    /* clears en (bit 28) */
    meson_parm_write(..., 0)
                                    do {
                                      toggle HDMI_PLL_RESET_G12A
                                      poll HDMI_PLL_LOCK_G12A
                                    } while (1)  <-- spins forever

Because meson_hdmi_pll_set_params() only sets bit 28 once before the
unbounded lock-poll loop, clearing it from meson_clk_pll_disable()
prevents the PLL from ever locking and wedges the DRM modeset thread.

Similarly, meson_vid_pll_div_set_rate() performs unsynchronized
read-modify-write updates on HHI_VID_PLL_CLK_DIV via the syscon regmap
across usleep_range() delays, which can race with meson_vid_pll_set() via
priv->hhi and lose register updates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-aml_pll_cl=
ock-v3-0-a4a73d5a8d9a@aliel.fr?part=3D11
