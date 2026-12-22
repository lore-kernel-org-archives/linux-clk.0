Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932712;
	b=qTFvAp8lzMyh/U8PJ/fw9U9iheZjhfuSD3cAPM9y47su999tEl7XsFpA7zLgj66DcD/X
	 0BjZxPJnCB/JkeZ1Ga/mYCYwIyGX/qJrkh/MXxXRxmIR1JzBoxnVkxR2/THtrm61lKYwE
	 pUNvlMIJlx82n3pNJdYvVpIXmXDQJiyVS34IK7GLkEdsGuoOP+pF6BNthHnbt3ouMkCB4
	 5CV+ldd3ZwD0Qg3SiE4Bo5szdRPfqGdlxyyvMus6NMltC44v212uTieeqZAyDWn1tAm6C
	 9ethShaFo04cfquDD2j0BPdQ2tKc6p3MgR8lAI1vLU3HeILMgoC/PLEFI8mIljx60xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932712;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EnG+xoTTy29SRm5E7Ic7gfzwIMYA/+WYZTgkjhJi2CY=;
	b=1x+ifvsfHlDNm9kVmzQidWaK6f62J3HXK67MMK/hRaF38NSEG7m8/wGkJVL3Reb/zJlX
	 ggWiJLNhgAE7oOaIfC4lNqeJVzXfjSobdBSowjsnRPtUeOIFJB0czgPTARWKDlc8yZUd8
	 Zpjv2WlwJ2DAIXgXaxV1v2nNrSlkfXEN5dClqFsKD+HHmw3BayEc5BykMu0Dk/+NH+tR/
	 yWdTUxg0n3xqdyJs5l1kLdNFM0060mFV/daO7wA4BQxMBLiN1Qualj7Hf7ITNcyHR0L8M
	 Acnu99tmtNaYQaqV3i5ZbI5nwd6j4WWaz5R46wNlQHJ2IMcqu9vDqH3idizaG9E22yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1P9OYEg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43874606A334;
	Tue, 22 Dec 2026 09:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1P9OYEg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 948531F000DD;
	Tue, 22 Dec 2026 09:45:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797932711;
	bh=EnG+xoTTy29SRm5E7Ic7gfzwIMYA/+WYZTgkjhJi2CY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=j1P9OYEgnV+ZBeyiBmW+1PhZ0wc4m+EKQte3t4rKZmMpbRH3PsbejRVWcY1pE/kt8
	 8Wiq4EUrT0m25CwZLyRI2LBsfp1f2fEpl9BToifXGQ0s3tihqK8QkoUIEg2mnq5uHz
	 1qAfM4pmV6OJ4Y6Nq9u2JGDhFY2ZDsrTt35cHviMP4BXAX8SutCK+t+/e/UyMYysH6
	 tuqTjjPlbKx0Kuz3RNutoIpc9mL/xV5xi8ZbUGfJ7gc/+AET6Zr6ZGYMo7zSe2aw/P
	 5b7iTlct3e0eyTeof+0+T1D24gd0M9bpvXWScu1r454FRWuGHtr0TlcwOfM8GAI4ae
	 Gshws25fCzapQ==
Message-ID: <sashiko-outbox-284091@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] clk: sunxi-ng: h616: Fix the audio PLL
 sigma-delta rates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Golle" <daniel@makrotopia.org>, linux-clk@vger.kernel.org, linux-sunxi@lists.linux.dev, linux-sound@vger.kernel.org
In-Reply-To: <bda63b6bf8e81f9f91c91fac57ee481f863a1ae6.1797902264.git.daniel@makrotopia.org>
References: <cover.1797902264.git.daniel@makrotopia.org>
 <bda63b6bf8e81f9f91c91fac57ee481f863a1ae6.1797902264.git.daniel@makrotopia.org>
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
Date: Tue, 22 Dec 2026 09:45:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: sunxi-ng: h616 SDM fix breaks sun4i-codec bisect and
  stable backports
--

commit 9128fd6653c947fd82c0b561ec85688f91f11c8e
Author: Daniel Golle <daniel@makrotopia.org>

clk: sunxi-ng: h616: Fix the audio PLL sigma-delta rates

This commit doubles the rates in pll_audio_sdm_table so they reflect the
pre-post-divider frequencies before ccu_nm applies fixed_post_div of 2.

> diff --git a/drivers/clk/sunxi-ng/ccu-sun50i-h616.c b/drivers/clk/sunxi-n=
g/ccu-sun50i-h616.c
> index 8f53605eaafa6..f18a025d20275 100644
> --- a/drivers/clk/sunxi-ng/ccu-sun50i-h616.c
> +++ b/drivers/clk/sunxi-ng/ccu-sun50i-h616.c
> @@ -223,8 +223,8 @@ static struct ccu_nkmp pll_de_clk =3D {
>   * frequencies with less error.
>   */
>  static struct ccu_sdm_setting pll_audio_sdm_table[] =3D {
> -	{ .rate =3D 90316800, .pattern =3D 0xc001288d, .m =3D 3, .n =3D 22 },
> -	{ .rate =3D 98304000, .pattern =3D 0xc001eb85, .m =3D 5, .n =3D 40 },
> +	{ .rate =3D 180633600, .pattern =3D 0xc001288d, .m =3D 3, .n =3D 22 },
> +	{ .rate =3D 196608000, .pattern =3D 0xc001eb85, .m =3D 5, .n =3D 40 },
>  };

[Severity: Medium]
Does doubling pll_audio_sdm_table here break the H616 analog codec across
bisection and standalone stable backports?

At this commit, sun4i_codec_hw_params() still requests 22.5792 or 24.576 MHz
for the H616 codec.  ccu_mux_helper_determine_rate() then hits an exact
match on pll-audio-1x instead of pll-audio-2x, halving the real hardware
clock and playing analog audio at half speed.

Commit "ASoC: sunxi: sun4i-codec: Double the H616 module clock rate" fixes
this later in the series, so bisection breaks here; this patch also carries
Fixes and Cc: stable@vger.kernel.org while placing the pairing note below
the --- line where git am strips it for stable or separate clk tree merges.

Combining both changes into a single commit merged through one tree with
maintainer Acks would preserve bisection and safe stable backports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797902264.gi=
t.daniel@makrotopia.org?part=3D1
