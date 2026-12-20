Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808738;
	b=0Cat+9ySGudsQU2KI9wyHg4WeLG24z5yET99JCRc4uWV0TQA0guPXzdF3ZRm66nHnVgS
	 nBEZOTv05q+eNgU9A0cyCqsBG9jVdEmAvzDwH1SqbvspUctjVSZAviIXM6v9JLhoQpLM2
	 Mb1eEzbndxremOpPTWxIWketjV3ziZIAuv7IgLXeUWx/tq6Zuj13pJQCq6Ig6dF6uFFdg
	 H2NMcKhSRllSVRbdsoAiiW2oVEG8M9l16Iw2t6TyPrYq4oQ0bKsDglEiI2+Ra4Cf/07mo
	 Ol2Z71vz73kUnXzh4Ke62w5Xhz188B++FudbkaCmMleGO6W7JglTexLb3U1JCCU1+Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808738;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ReWtsYEaSI74yZ1ezu3HdX/SrFq33tRWgSF0msoNvH4=;
	b=aTUx5j1TkAENwd7GWXdQAcHKjbi8gmZbSLqdnFAf1XDTZPe5AnIZ11iNu8MDvhpgZfej
	 MK2CcC7bntVexcWe7NRlpEuG/o9oPB5XiR0adrboHhFUs/kCxowOFxJeZH4Pq3zww6Nby
	 xcKdutoymZ/Jop0nD+keEvHhUVr+sY6wKHrZCxZD8fOktiixJIGf70EH5jLTsaHzIcEB5
	 ppWl/PV6Q2H5X+XL8nXDCLUkyasjsWQJpseEBsQkN8hGmAloRtUF8C6D2g60OUZ6rYt6h
	 +yN2ybqJuFSKnrRBFiXNA2QeVJUNtuR9k51wt1YJ+Pm2eIV6d8HnRl7lqiaqfJ35kYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9ssuFPK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1D7B606A332
	for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 23:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9ssuFPK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FD6A1F000D9;
	Sun, 20 Dec 2026 23:18:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797808738;
	bh=ReWtsYEaSI74yZ1ezu3HdX/SrFq33tRWgSF0msoNvH4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m9ssuFPKeZn+q6mOZNUhDkWpdCd+YB4wzJ2vkJeDgGV+5AuarGkMuWGZ9Xg74e2Tr
	 HQgMjmWqKKDwX6WAfgfdiuDUrgf1z0MLMauxiJTwpWljJHmgpghQs/KqlMzJil3kXh
	 C4sNOywnD04Go9aurS7TKtnHskQ0q3dOPMa5I7dzkw9IgObP1e7ZGCV83maV/6HeNy
	 VX9V8eEqAdC29EU2kW+1DLJmfSPEDdRHX10kHXXAmPxuWk7VbTyk6uRkj2tCBr8x/x
	 u7lzvOEf4A1DtAm2DP0Y7/7hq9OE0Qi8g7ljumXrUBVUjTn+9MrD25t69kZBY5ymzb
	 jZ9QpR+Hr6q7A==
Message-ID: <sashiko-outbox-280708@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] clk: mvebu: don't divide by a zero ratio in
 recalc_rate
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261220225839.275525-5-rosenp@gmail.com>
References: <20261220225839.275525-1-rosenp@gmail.com>
 <20261220225839.275525-5-rosenp@gmail.com>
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
Date: Sun, 20 Dec 2026 23:18:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] clk: mvebu: clk_corediv_recalc_rate() 2 GHz fallback divides by
  zero in NAND
- [Low] clk: mvebu: missing Fixes trailers for clk-corediv.c and
  clk-cpu.c bug fix
--

commit 614a4eb65447d83fe33407f1dfdc4799168c04ff
Author: Rosen Penev <rosenp@gmail.com>

> clk: mvebu: don't divide by a zero ratio in recalc_rate
>
> The core divider and CPU clock .recalc_rate() callbacks divide the
> parent rate by a ratio field read straight from the hardware. A zero
> field, which is not a valid ratio, would oops on a division by zero.
>
> Report the parent rate instead. Returning 0 would only move the
> problem: the NAND controller driver divides by the rate of its core
> divider clock, and a rate that is too high errs on the side of slower
> NAND timings.
>
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

[Severity: Low]
This fixes division-by-zero bugs in clk_corediv_recalc_rate() and
clk_cpu_recalc_rate().  Should it include:

  Fixes: a2473b6c8279 ("clk: mvebu: Add Core Divider clock")
  Fixes: ab8ba01b3fe5 ("clk: mvebu: add armada-370-xp CPU specific clocks")

> diff --git a/drivers/clk/mvebu/clk-corediv.c b/drivers/clk/mvebu/clk-core=
div.c
> index e26ada3c29aeb..7d66498a25cef 100644
> --- a/drivers/clk/mvebu/clk-corediv.c
> +++ b/drivers/clk/mvebu/clk-corediv.c
> @@ -132,6 +132,11 @@ static unsigned long clk_corediv_recalc_rate(struct =
clk_hw *hwclk,
> =20
>  	reg =3D readl(corediv->reg + soc_desc->ratio_offset);
>  	div =3D (reg >> desc->offset) & desc->mask;
> +
> +	/* 0 is not a valid ratio: report the undivided rate, don't divide */
> +	if (!div)
> +		return parent_rate;
> +
>  	return parent_rate / div;
>  }

[Severity: High]
Can returning parent_rate here still trigger a division by zero in
marvell_nfc_setup_interface()?

On Armada 370/XP, mainpll runs at 2 GHz and feeds coredivclk for the NAND
controller.  With a 2 GHz rate, marvell_nfc_setup_interface() truncates
period_ns to 0:

drivers/mtd/nand/raw/marvell_nand.c:marvell_nfc_setup_interface() {
    ...
	unsigned int period_ns =3D 1000000000 / clk_get_rate(nfc->core_clk) * 2;
    ...
	nfc_tmg.tRP =3D TO_CYCLES(DIV_ROUND_UP(sdr->tRC_min, 2), period_ns) - 1;
    ...
}

TO_CYCLES() expands to DIV_ROUND_UP(ps / 1000, period_ns), which divides
by zero and oopses during NAND initialization.

Since clk_corediv_determine_rate() lists 1:4 as the smallest valid ratio,
returning parent_rate / 4 keeps the rate below 1 GHz and period_ns
non-zero.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220225839.2755=
25-1-rosenp@gmail.com?part=3D4
