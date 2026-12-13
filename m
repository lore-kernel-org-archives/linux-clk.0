Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177367;
	b=0V6ODgI8bpeoeEKTmEXU+OZP7qWLGH8to60Q7VEqoEfmbI0URDWnZ1JOoVm7yr8xTFe7
	 lf0n/muxdfeFnmc1vSVJMZTxflTbnomVF5BlwXpJQT+tYWiiO+/VHaWx0Noy7ZNF5xckM
	 pkLpGReG8QvNU2+j9KIijldu+GGECJD60g/qdxF7Zun8mrzlF2o9lQ3lZUQQbehmhJ/7R
	 kKvYA2vzgLrxYAe8mVQFxyOD67vhfNSpyzSeTVirKRoHoAO2pQYiX/z1Xa6IUoG8uXIGN
	 you0Cvzy4D1008LWfDQjeSZP+8iC6j8Avs3f2RD7eMdIT0CGW64FIO3yolCUyQJ54BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177367;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4AVjBNoWWZ9r6H674F46HhLu3gFR+B/31po3VrXBgxM=;
	b=Rk/aJCE+ed0MdPOfx2I/5yyUozzxagr1s/PHLubIxyMX60HSKSJec6JNgoHO/xCOp0T3
	 j8MOAAQILUl+Eqgil2sOYxBPwM7NkJGirPzZIewERSWbjwUJBMq6HShwFg13r8gA2zwQV
	 Qr7p/VVG/2o5rIoAUBaIAQY9GCWIdf8YmLCWlRKn8qceDObVJiDkFBpIR2KixS/9TiKBt
	 db7o0giWj/StU3S1FUMUDRYrSBzV2VIpA23r5ASCHsl73NXe0yYHDoSuIlXKSSgl4jyep
	 HtUe6WHoqjiIu3Q6bfKExOvqj+kDATUPbekXnM/JKg9SojiEa34DhsAkHq6tGKBR2GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6rwmMJQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F936606A31D
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 15:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6rwmMJQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 355381F00936;
	Sun, 13 Dec 2026 15:56:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177367;
	bh=4AVjBNoWWZ9r6H674F46HhLu3gFR+B/31po3VrXBgxM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m6rwmMJQk6Z1DHS85Kc064qNgoQlMuH9SsfvShBU9gSAtfAXKxexThJvduYEaU5ls
	 I/nc4o03YQzgHYw+7C77Ng4j+u9VxMNpy6QKheGKG2GK80Gb0lwAOp0NyzTCjY9Gbc
	 SINa2yNaXIopxblLrwsTs14q6xDK/JR5I+qC4djr8ZAG9lOExg6msYrYe5vkjA53Bk
	 jAQYJzyLHYCVY9ZUHC8Drf48DKSLQ8cuvAUYLH3sLaEq/VLjvZCLU1pB5rvqH36lJd
	 rCouH7Hp4RUZsA5EEe1xEWvPxAOqATODySH3HfdlEwQOkCeky7MBuiWjvu7C/KKzcV
	 F5I6HDu3TZI6Q==
Message-ID: <sashiko-outbox-266916@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] clk: tegra114: add 564.48 MHz and 552.96 MHz PLL_A
 table entries
Reply-To: sashiko-reviews@lists.linux.dev
To: "Siddharth Chintamaneni" <sidchintamaneni@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261213154414.98684-2-sidchintamaneni@gmail.com>
References: <20261213154414.98684-1-sidchintamaneni@gmail.com>
 <20261213154414.98684-2-sidchintamaneni@gmail.com>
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
Date: Sun, 13 Dec 2026 15:56:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] clk: tegra114: duplicate Fixes trailer after Signed-off-by in
  commit message
- [Low] clk: tegra114: commit message misstates clk_pll_set_rate()
  fallback behavior
--

commit 84cc52277ebe89b0b97fb6786673b3e296400a51
Author: Siddharth Chintamaneni <sidchintamaneni@gmail.com>

> clk: tegra114: add 564.48 MHz and 552.96 MHz PLL_A table entries
>
> The Tegra114 clock init table programs PLL_A to 564480000 Hz, but
> pll_a_freq_table has no entry for that rate. clk_set_rate() fails,
> tegra_init_from_table() WARNs, PLL_A is never configured, and audio on
> Tegra114 boards fails to come up. On a Microsoft Surface 2 this shows up
> as:
>
>   clk_pll_wait_for_lock: Timed out waiting for pll pll_a lock

[Severity: Low]
Is this description of the failure path accurate?

When _get_table_rate() finds no entry, clk_pll_set_rate() falls back to
_calc_rate().  For a 9.6 MHz parent and 564480000 Hz target, _calc_rate()
succeeds and programs pll_a with out-of-table dividers (m=3D9, n=3D529, p=
=3D0,
cpcon=3D8) instead of failing clk_set_rate() and leaving pll_a unconfigured.

> PLL_A on Tegra114 is the same PLL as on Tegra30, whose table already has
> the 9.6 MHz-input entries for 564.48 MHz and 552.96 MHz (the 44.1 kHz
> and 48 kHz audio families). Add the same entries to Tegra114's
> pll_a_freq_table; both stay within the PLL's VCO and comparison
> frequency limits.
>
> Tested on a Microsoft Surface 2 (Tegra114): PLL_A locks at 564.48 MHz
> and the sound card probes (along with the pll_p_out1 init change that
> follows).
>
> Fixes: 2cb5efefd6f7 ("clk: tegra: Implement clocks for Tegra114")
> Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
>
> Fixes: 2cb5efefd6f7 ("clk: tegra: Implement clocks for Tegra114")

[Severity: Low]
There is a duplicate Fixes: tag after Signed-off-by separated by a blank
line, which breaks the commit trailer block and can be removed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213154414.9868=
4-1-sidchintamaneni@gmail.com?part=3D1
