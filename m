Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748424;
	b=pUM5RqfQsGd7EEkl0DkmZ/V5O0UVNOdeW63m18OPzbu9KDgJRrkawjLG7x49am9aRm5q
	 GoJP4LjkEf8HtHHgdrZFnfJAJQ4zqKg0TJoHRuJmJcw9Rhb2+kAaP3ooQU/bY16kdZVL+
	 Mr01n7Kgdkmbzu2vefwdlcOSqFZlP7SBEdU6ms0FFwc1Sz+yautvvnAd9k1m0cd3Q1PyN
	 IcUk9r3oUOdVA4V76nl7I+uMP3D8sSO2nm9jP7j72RWOnGJMsuphbgNzlM1ZATN+lUryC
	 N8OFr7/35We1pPSS9us8hySCa230XslxPnGVxGCajHPg4IvwhzP1zMjbkfT/1TPkZsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748424;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X0UUk3/Yk43lM04+yafmT0QFEKnOqZkBpeaeOiCjNcc=;
	b=HIYJFwZ3KBQGbSFSbzBokFj+Y2hqNrTqTMQGeqodyZNg8NlZrm26+eZHvXCM38qJZxJ+
	 +cyZkVAmVzos0sOeXZoyBaQSyV9DspKUDkl+TGvfjPLFKCS5sGsk0QwFopubjd4fUgtd2
	 YXcipjQVgmGK0Ig7HHF2yjn+whTNoy0YAN/oplHK3qSmXMGptw6B5AoJA38wYQyJ5NS5G
	 jLyphYKjEa8aBuqoNQccuLfQpTobWSI2KpLZDa51IwjF5/QhyT6TWN/8EeFBEP7UxQwHp
	 GaKyTMj6gsa94l4eUbXTPEqTih7wok9E8jMiFJJK9OKxU7vjg0ODntWqRNc23JUJhEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrwDsI61;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9518606A68F;
	Tue,  8 Dec 2026 16:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrwDsI61
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BCD11F00A04;
	Tue,  8 Dec 2026 16:47:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748424;
	bh=X0UUk3/Yk43lM04+yafmT0QFEKnOqZkBpeaeOiCjNcc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LrwDsI61VCoQ6JofKqrktNGQ7Kj+OLNcfXI+g/IXF6W19wdk4senFYYlfELVZh2KY
	 23a3Y9U8kZvBBEFJ+5ZUIB9b+zzL6TFCC+yasy1lfds23n9sBS6cQv0CLhouKXSuKi
	 IvQa5hpWNWqJkWfgygm2KT6IznFXdS/hWmqDaHG92fVvzYfRBiQWnUvdvnRl/6Ro13
	 cmTDbcdZJr2MXq0bcBDE9O0xIXq+OUlN3sOImCmLMHo+qf+N8uxDImzttUIbNDmCRj
	 VG6J9DaWQgFyCpgyMOr5AzKJL9CRWr41E2PVUXZMMivDJxkYvBuoouSpLQQruF+CZt
	 JuKH26KCp+kzg==
Message-ID: <sashiko-outbox-257077@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT 03/19] clk: bm1880: Pass struct device * in clock
 registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org, wsa+renesas@sang-engineering.com, lee@kernel.org
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-3-c6e928b44ea4@oss.qualcomm.com>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-3-c6e928b44ea4@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 16:47:03 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] clk: bm1880: double-unregister and UAF mixing devm registration
  and err_clk
- [Medium] clk: bm1880: commit message omits partial devm clock
  registration conversion
--

commit 2847e24a76ed8d22c3fb3cb8125907f32ac69570
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

> clk: bm1880: Pass struct device * in clock registration
>
> Clock registration functions allow the clocks to be associated with
> their provider, e.g. to track their runtime PM state. Pass the nearby
> struct device ptr to enable that.
>
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

[Severity: Medium]
Does the commit message omit that PLL, divider, mux, and gate
registrations are also converted from clk_hw_register*() to
devm_clk_hw_register*()?

Switching to devm helpers changes teardown lifetime semantics while
bm1880_clk_register_composite() stays on unmanaged
clk_hw_register_composite(), leaving composite clocks registered across
probe failure or driver unbind.

If the goal is only to associate clocks with dev, passing dev to the
existing non-devm helpers avoids this partial conversion; otherwise the
commit message should describe the devm switch.

> diff --git a/drivers/clk/clk-bm1880.c b/drivers/clk/clk-bm1880.c
> index da8ff672ee0f9..128bb2673183d 100644
> --- a/drivers/clk/clk-bm1880.c
> +++ b/drivers/clk/clk-bm1880.c

[ ... ]

> @@ -514,14 +515,15 @@ static struct clk_hw *bm1880_clk_register_pll(struc=
t bm1880_pll_hw_clock *pll_cl
>  	pll_clk->base =3D sys_base;
>  	hw =3D &pll_clk->hw;
> =20
> -	err =3D clk_hw_register(NULL, hw);
> +	err =3D devm_clk_hw_register(dev, hw);
>  	if (err)
>  		return ERR_PTR(err);
> =20
>  	return hw;
>  }

[Severity: High]
Can mixing devm_clk_hw_register() with the manual err_clk rollback loop
in bm1880_clk_register_plls() cause a use-after-free and double free?

If a later registration fails, err_clk calls clk_hw_unregister() without
removing the devres entries, leaving hw->clk pointing to freed memory.
When devres later tears down dev (such as on driver unbind),
devm_clk_hw_unregister_cb() unregisters and frees the same clock again.

The same regression affects bm1880_clk_register_mux(),
bm1880_clk_register_divs(), and bm1880_clk_register_gate(), where
clk_hw_unregister_mux() and clk_hw_unregister_gate() also kfree()
struct clk_mux and struct clk_gate before the devres callbacks run.

Either keep the non-devm clk_hw_register*() helpers or drop the manual
err_clk loops and propagate errors out of bm1880_clk_probe().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-topic-clk_=
chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com?part=3D3
