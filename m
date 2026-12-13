Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202056;
	b=G4ApvPo9oOwFhLBecS1rNLxFFttqim1aIGjwjxj1ZkfVBFKtQjK2umUXrseNOOYijhEs
	 9VkHfdlE+GCsv4VWZS4aB1W0i3RRNCITb0xIS4xM4M925jo14dWkp5TDTucxCve+yGrdC
	 1g0gSvfrfV15ZTT8T8b9LblLiyXOJd5YzrYfPMfx2/Sp3g5AIhACjT96r2JdDHDRrcLCn
	 ioSyV5JWLdtcKVz+sJyrJTrwuuLGGs3NSFt0Cr4sWAVga+cZ652dsyJgPvkmrYuMqMQgl
	 W+EgIva6KkSEof48iQJUOpPwqSFCddLEdZnjQQaucb1wSfQUQEqvVwtb9pOmTuT+pQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202056;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gjwx199eX1dPUh8WPYEJdMbSMxrUNwybLMbXE+VhnUE=;
	b=h39aXvrbgWyDhC1Xru6OZzKAiUGu5df4jvU3jKrfrDLrdBOmxlkCq1QE0VETj8kyVQrJ
	 wMuaekZJNWimGlDRCurvNlIm5dYapkc8AcVPUmChzaMd10ochSUV9oGTvGre3VXhTfKAd
	 NqVMk8+p7FclRgaQzeBl4utwiMTmWjFwKMI9KAtF+wNB6lrvA8hiXikQoxXCDB4B0W8fv
	 EpuIOmvh5Zv74DI8WAlaMIomZH2sC9Dwxapqi6rEFnGorfcUUuakc92IAWmhDgAa4jPbO
	 qxRMGjT0BEtM1BO7qUANos9eXK9jcYu/WXqaZldqZAAKuAng/FOUWYtggFw+hNkkO+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwgqb352;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B603606A31D;
	Sun, 13 Dec 2026 22:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwgqb352
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 343741F00936;
	Sun, 13 Dec 2026 22:47:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202055;
	bh=gjwx199eX1dPUh8WPYEJdMbSMxrUNwybLMbXE+VhnUE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kwgqb352vQ9+aTBnQKxV7xuQ8K1oh4vVHcQCRe0YkmdtIS1i6sGg6jncDPFCs27qe
	 LXf1XKNgUnqgORKce8W4ZQDzT2NkLTSQuUA/qRA7icSMvG1U7Qu+/UVIeFya7bkk2o
	 pxhFrcbul14VL65Qwxyr4qJ0oQX60NwIfy/zGcxffZtp4ukxMtxFdAMs+8NOgD8qm0
	 IpBJRU3i8HqfxKAa9RIPMTv1VVpoAKuulQOWhG8yhujyfM8h8i3V9DDJ1iODo9nT/J
	 kJ98vPOD6B4yGYB6LG/TGE8gf5qoKPUE1bFvTpsSQkENLYbEh8rEmnlLZV2feB5RrO
	 XFVqe3j+Ef+Dg==
Message-ID: <sashiko-outbox-267374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] clk: qcom: dispcc-sm8550: enable byte/pixel RCG
 parents
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213223643.15250-4-zy349931@163.com>
References: <20261213223643.15250-1-zy349931@163.com>
 <20261213223643.15250-4-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 22:47:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: qcom: CLK_IGNORE_UNUSED on SM8550 byte/pixel RCGs fails
  to protect PLLs
- [Medium] clk: qcom: CLK_OPS_PARENT_ENABLE triggers refcount underflow
  when PHY is off
--

commit 56c872ecd5649a1874ce00a5840b5a1c479daf71
Author: Yong Zhang <zy349931@163.com>

clk: qcom: dispcc-sm8550: enable byte/pixel RCG parents

This commit adds CLK_OPS_PARENT_ENABLE and CLK_IGNORE_UNUSED to the four
SM8550 DISPCC byte and pixel RCGs (disp_cc_mdss_byte0_clk_src,
disp_cc_mdss_byte1_clk_src, disp_cc_mdss_pclk0_clk_src, and
disp_cc_mdss_pclk1_clk_src).

> diff --git a/drivers/clk/qcom/dispcc-sm8550.c b/drivers/clk/qcom/dispcc-s=
m8550.c
> index 030fc7ef1fbff..cc668097aa3a3 100644
> --- a/drivers/clk/qcom/dispcc-sm8550.c
> +++ b/drivers/clk/qcom/dispcc-sm8550.c
> @@ -308,7 +308,8 @@ static struct clk_rcg2 disp_cc_mdss_byte0_clk_src =3D=
 {
>  		.name =3D "disp_cc_mdss_byte0_clk_src",
>  		.parent_data =3D disp_cc_parent_data_2,
>  		.num_parents =3D ARRAY_SIZE(disp_cc_parent_data_2),
> -		.flags =3D CLK_SET_RATE_PARENT,
> +		.flags =3D CLK_SET_RATE_PARENT | CLK_OPS_PARENT_ENABLE |
> +			 CLK_IGNORE_UNUSED,
>  		.ops =3D &clk_byte2_ops,
>  	},
>  };

[Severity: Medium]
Does CLK_IGNORE_UNUSED on these four byte and pixel RCGs actually protect
their parent DSI PHY PLLs during clk_disable_unused()?

Neither clk_byte2_ops nor clk_pixel_ops implements disable or unprepare
callbacks, so CLK_IGNORE_UNUSED has nothing to suppress on the RCGs
themselves.  More importantly, clk_disable_unused_subtree() still enables
and disables the parent when CLK_OPS_PARENT_ENABLE is set:

drivers/clk/clk.c:clk_disable_unused_subtree() {
    ...
	if (core->flags & CLK_OPS_PARENT_ENABLE)
		clk_core_prepare_enable(core->parent);

	flags =3D clk_enable_lock();

	if (core->enable_count)
		goto unlock_out;

	if (core->flags & CLK_IGNORE_UNUSED)
		goto unlock_out;
    ...
unlock_out:
	clk_enable_unlock(flags);
	if (core->flags & CLK_OPS_PARENT_ENABLE)
		clk_core_disable_unprepare(core->parent);
}

When the bootloader leaves a DSI PHY PLL active before DRM probes, this
bumps the parent's prepare_count to 1 (pulsing PHY digital reset in
dsi_pll_7nm_vco_prepare()) and drops it back to 0, running
dsi_pll_7nm_vco_unprepare() and powering down the active PLL.

If the parent DSI PHY is unpowered instead, dsi_pll_7nm_lock_status()
busy-waits atomically for 5 ms per RCG under prepare_lock.  Avoiding
parent toggling in clk_disable_unused() would need a fix in
clk_disable_unused_subtree() rather than adding CLK_IGNORE_UNUSED here.

[Severity: Medium]
Can setting CLK_OPS_PARENT_ENABLE on these four RCGs trigger clock
refcount underflow warnings when the DSI PHY is unpowered?

With an older DTB that still sets assigned-clock-parents on the DSI nodes
(prior to commit "arm64: dts: qcom: reparent the DSI link clocks at
runtime"), of_clk_set_defaults() calls clk_set_parent() during probe
before msm_dsi_phy_enable() powers the PHY.

In __clk_set_parent_before(), clk_core_prepare_enable(parent) ignores its
return value, so when dsi_pll_7nm_vco_prepare() fails with -ETIMEDOUT,
prepare_count and enable_count stay 0.  __clk_set_parent_after() then
calls clk_core_disable_unprepare(parent) unconditionally.

That hits the zero-refcount WARN()s in clk_core_disable() and
clk_core_unprepare().  The same unchecked prepare_enable/disable pair also
runs in clk_change_rate() and clk_disable_unused_subtree().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213223643.1525=
0-1-zy349931@163.com?part=3D3
