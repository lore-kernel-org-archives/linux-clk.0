Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797557540;
	b=XL7zBAdAKUndMk5AiViX8aQdDbc6gcO6Q6B/xev1LRqaun2oDM+sl1VIAQp9dqIXthn6
	 F/713hU6eGN912uTib2w88Sa051jGRhUi0w4AtXv132BiefUI7AG0MIpbbS3jmk1S/w+C
	 VW9FNFBLSxjJg2hQvrUvDbl+ZjoT3cjvrydQOMLHo7sg7kNJz2phydrjknlqpmy+pZU2e
	 rz6HCLkRAZYin2+852KQgf5pTTVOFBuKQ4v82EkEJ9I2n35/NL1YjNU5WjQDTePz++mfv
	 W/sXPfqAhLzpw1XCEZRv8MP1GzjF2JC+StyNuAQrQqwlqzvxb09xy6YNRfW9+MeDI8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797557540;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=30z78MIi0mccC1vyeMXy8gDo6JWeiIT0yFevUx4+gAU=;
	b=Afnty+uBh1HFyKws/mI7GTSD1is2WaDI2tGqanl45imNEjuUdoG0imGF7wfkhI684rpH
	 KFdcP+gtw7bwleTdNuUt2NY5MTInBjW5lbjrE8ihnHgf+B0Hss/satWmqQLEX2Lkli0Yp
	 xNluh0GYWM2yPy7WUl8ANeiW3p9X4uQ3133O6mQBESs9khB4dbNmro4iqkj0e+JXwozXw
	 IMAEJPzJWGcx8JHcsJiH1QJkscD/RWW7tNh4JXhLhQBkfNVu5seVTIhPYC5ENseNnqZ7N
	 0cUaoSo3Z0fR/2pa2EAywoqr6VyT21cai/ZRnMH1AjZkOJRiCirulVwsaXYlC/LqoBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UyiGXqyn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21508606A31D;
	Fri, 18 Dec 2026 01:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UyiGXqyn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF4521F000D9;
	Fri, 18 Dec 2026 01:32:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797557540;
	bh=30z78MIi0mccC1vyeMXy8gDo6JWeiIT0yFevUx4+gAU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UyiGXqynWMpNmGwNpwSwSNKtt7IxeqPU1KHv0KuDwn4xGD2zNDud/inmeJNunlW07
	 LZ6pct4g5MYuUI7kVlN1ZQnXVzsXWsYOdm7pm6+D+Sh5u8+EvoLsv5u2Um1ER6auOH
	 3P46KAJ40ryR7MCdjS0tVYXtk97XXuHxYLuqRrePeiTHndqDWsHBkF9vCDV/j5WlFZ
	 6SvXVLZrCwcQIFn8y+w/uMpBo0XNVxMByu4aYcXqWIjLNUKpD8gjWG9p/A0JOKGOBn
	 VJ8V/vZYgrhxwI5vON8Oav3oBXn2DSToPjRe9tG0JY3M3hAOP8cVspq6yRJeqjOZHf
	 XFUjgmwActHAg==
Message-ID: <sashiko-outbox-276521@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v2 2/2] clk: rk808: Select the clock function of
 CLK32KOUT2 on the RK818
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rudraksha Gupta" <guptarud@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261217-ppp_connectivity-v2-2-4bcfd79647b2@gmail.com>
References: <20261217-ppp_connectivity-v2-0-4bcfd79647b2@gmail.com>
 <20261217-ppp_connectivity-v2-2-4bcfd79647b2@gmail.com>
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
Date: Fri, 18 Dec 2026 01:32:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: rk808: rk818_clkout2_enable() clears pin func bit on
  unprepare
- [Low] clk: rk808: missing Fixes trailer for RK818 clkout2 fix
--

commit 9e24d4740f2eeca09fe504a258883a0fe3c0e315
Author: Martijn Braam <martijn@brixit.nl>

> clk: rk808: Select the clock function of CLK32KOUT2 on the RK818
>
> On the RK818 the CLK32KOUT2 pin is shared between the 32.768 kHz clock
> output and a recovery function, selected by bit 1 of RK808_CLK32OUT_REG.
> CLK32KOUT2_EN only takes effect on the clock function, so the output can
> be enabled and still be silent. The datasheet resets the register to
> zero, but that cannot be relied on: on the Pine64 PinePhone Pro it reads
> 0x03 once Linux is up, leaving the wifi and bluetooth without their
> 32.768 kHz reference.
>
> Select the clock function when the output is prepared, so that it can
> also be given back, and report the output as prepared only when it is
> enabled and on the clock function. The bit is not defined on the other
> variants, so give the RK818 its own clk_ops. Boards that never take the
> clock are unaffected.
>
> Based on an out-of-tree patch by Martijn Braam & Kamil Trzci=C5=84ski,
> carried by Ondrej Jirman.
>
> Signed-off-by: Martijn Braam <martijn@brixit.nl>
> Signed-off-by: Rudraksha Gupta <guptarud@gmail.com>

[Severity: Low]
This looks like a bug fix for RK818 clkout2 support.  Should this
include:

  Fixes: 2eedcbfc0612 ("mfd: rk808: Add RK818 support")

> diff --git a/drivers/clk/clk-rk808.c b/drivers/clk/clk-rk808.c
> index 5a75b5c915551..4aabe0234769f 100644
> --- a/drivers/clk/clk-rk808.c
> +++ b/drivers/clk/clk-rk808.c
> @@ -71,6 +71,49 @@ static const struct clk_ops rk808_clkout2_ops =3D {
>  	.recalc_rate =3D rk808_clkout_recalc_rate,
>  };
> =20
> +static int rk818_clkout2_enable(struct clk_hw *hw, bool enable)
> +{
> +	struct rk808_clkout *rk808_clkout =3D container_of(hw,
> +							 struct rk808_clkout,
> +							 clkout2_hw);
> +
> +	return regmap_update_bits(rk808_clkout->regmap, RK808_CLK32OUT_REG,
> +				  RK818_CLK32KOUT2_FUNC_MASK | CLK32KOUT2_EN,
> +				  enable ? CLK32KOUT2_EN : 0);
> +}
> +
> +static int rk818_clkout2_prepare(struct clk_hw *hw)
> +{
> +	return rk818_clkout2_enable(hw, true);
> +}
> +
> +static void rk818_clkout2_unprepare(struct clk_hw *hw)
> +{
> +	rk818_clkout2_enable(hw, false);
> +}

[Severity: Medium]
Does rk818_clkout2_unprepare() fail to give the pin function back?

When enable is false, rk818_clkout2_enable() still masks
RK818_CLK32KOUT2_FUNC_MASK with value 0, keeping bit 1 forced to the
clock function on unprepare instead of restoring the prior state (such
as recovery mode on the PinePhone Pro), contradicting the commit message.

Either restore the prior function bit on unprepare, or if keeping the
pin in clock mode is intended, only clear CLK32KOUT2_EN when disabling
and update the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-ppp_connec=
tivity-v2-0-4bcfd79647b2@gmail.com?part=3D2
