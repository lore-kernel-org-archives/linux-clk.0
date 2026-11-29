Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981009;
	b=lpf4+MjllDFaDAh37gnskt/FQKfjzl397hUoXXh6T1Q6CkC8S3hIq1nCMvH+3R2vQFz2
	 27o52vvwoW6XN8VI//tprGXaXmo8nC44yJkprl4494pEdWQu8DNZ33E1AU6vLhisIdy/s
	 49pI033IX66Bufs8FOj0GEC6NVPi/YS0bOG6ulkIfbKkq9RYXiixJ1Pkctm24OXEuDKt4
	 mQScEJN6yOSUi+wNssJpsiv3D2kb2pEwJNDbdaxysrmq7auygJ+rk3MJeKEaBzWWbcAhT
	 i1LAxwletqa1XfzzY3xjcYMgY+lOD/v6QUWIG4DpPJQER+M8IkOxv+wCRUxL0BclRVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981009;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=cdtkvn2DRETxj3h1zKsl+lyvqbCqtOZdTK8qUuGEH1Q=;
	b=kT37xH0ugTk0XBUGxg4h6fOmxaGtLM9SkhhE0gyxyyykk9EdkMVNAzcgDMD6dhpWimSP
	 3clts9V89qC9Axz4ZQKj2EDl3sTTLMA0MmMX9RFg9cQ/3EUr1agDlK+1K5B10PUoz5Tdq
	 Jrv7RkwT7tf4ktZji7WwCvmSQjxQ/ppWF67TlaXN+T6xw48EZeFzlsLNLTGWgJ85LvKBB
	 iUX2aIxhnQZuTLRK3+m1Vgz3F5qdX0uUybtOYYRftO3JXBFUY7S4jlL5/0X9wBkSwGSsn
	 5DcI6kq7v1m3wrk+thBqx+dnEoW1O7MzU0+tAzW/zL4FL9xYkLXh4JSyJm8kkT4CMug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SUcbcRGO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3792606A31C
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 19:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SUcbcRGO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED0651F000C1;
	Sun, 29 Nov 2026 19:36:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795981009;
	bh=cdtkvn2DRETxj3h1zKsl+lyvqbCqtOZdTK8qUuGEH1Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SUcbcRGOcwe4naDlbCCluZTdEqM1f+kraVJx98GhXuR/YCTFUkqAhLQrqf5zI+axE
	 NGRNHEeSBBohE7yBXMT4Tkyz5vV9Dk6ru9u2tfnuUxtZB/b9kUs+JAl8LuXdGOSnQ7
	 Wv7qkkdAcZImopITxV0mF3XncpqUsMAX3qGsrV9YS9bGN6q+NzL2XSykuU7wuaU7XZ
	 g0PdbtkrWmahQmE4s4J8+ghZmtETZQAbdAoRoG92nDjD8fK7aMbFuPp1pcJqrDtsql
	 uUksK3i4GEmippEItRBtyVdmn/18DZksbjsJRO9n72ehygs4MVZI+oKT3sdHLYs93J
	 VUKAR5teGhilQ==
Message-ID: <sashiko-outbox-239965@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: zynq: Check CPU_2X gate registration before
 enabling it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <179598033627.2.16472253499057832801.pattern-ext-064.6@gmail.com>
References: <179598033627.2.16472253499057832801.pattern-ext-064.6@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 19:36:48 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: zynq: unguarded clk_prepare_enable() calls in
  zynq_clk_setup()
--

commit b6817b1aedc3306a75bfd961fb6e5fec6834a8dd
Author: Jiawen Liu <liu1298662399@gmail.com>

clk: zynq: Check CPU_2X gate registration before enabling it

This commit guards the clk_prepare_enable() call on clks[cpu_2x] in
zynq_clk_setup() with an !IS_ERR() check in case clk_register_gate()
returns an error pointer.

> diff --git a/drivers/clk/zynq/clkc.c b/drivers/clk/zynq/clkc.c
> index 777187744f4e5..2464abb2dc831 100644
> --- a/drivers/clk/zynq/clkc.c
> +++ b/drivers/clk/zynq/clkc.c
> @@ -305,7 +305,8 @@ static void __init zynq_clk_setup(struct device_node =
*np)
>  	clks[cpu_2x] =3D clk_register_gate(NULL, clk_output_name[cpu_2x],
>  			"cpu_2x_div", CLK_IGNORE_UNUSED, SLCR_ARM_CLK_CTRL,
>  			26, 0, &armclk_lock);
> -	clk_prepare_enable(clks[cpu_2x]);
> +	if (!IS_ERR(clks[cpu_2x]))
> +		clk_prepare_enable(clks[cpu_2x]);
> =20
>  	clk_register_fixed_factor(NULL, "cpu_1x_div", "cpu_div", 0, 1,
>  			4 + 2 * tmp);

[Severity: Medium]
Should the subsequent clk_prepare_enable() calls in zynq_clk_setup() and
zynq_clk_register_fclk() also check for IS_ERR() before enabling their
gates?

When clks[cpu_2x] registration fails due to memory exhaustion,
zynq_clk_setup() continues executing toward the registration check loop at
the end of the function, passing clks[ddr2x], clks[ddr3x], clks[dci],
clks[fclk], clks[dbg_trc] and clks[dbg_apb] directly from
clk_register_gate() to clk_prepare_enable() without !IS_ERR() checks:

drivers/clk/zynq/clkc.c:zynq_clk_setup() {
    ...
	clks[ddr2x] =3D clk_register_gate(NULL, clk_output_name[ddr2x],
			"ddr2x_div", 0, SLCR_DDR_CLK_CTRL, 1, 0, &ddrclk_lock);
	clk_prepare_enable(clks[ddr2x]);
    ...
}

If any of those gate registrations also returns an error pointer,
clk_prepare() dereferences clk->core before reaching the final check loop.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179598033627.2.1647=
2253499057832801.pattern-ext-064.6@gmail.com?part=3D1
