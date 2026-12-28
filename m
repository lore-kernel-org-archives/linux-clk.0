Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798433139;
	b=ZXe7mUGfK3Tpq1dljuGVGTo6uniK7g20p7c6nRL9uu1WsJY9UTxpSKGvjNZ2PfmnR4EK
	 hyzMUaddvzh66SLgsRcyXLrl6zQL/KE1x4hzSy61e1Bbj8lIcSvMX5sBM563ctFzBpc1M
	 7K+RtAvMXa3k5QwaP7bbtoNU+i0HnlasT1I/wHXd5AWou0hnJYh8/pdwWi1+gRZthmPve
	 /uX4ZoE1wEQHRX/LV08TeD6lQcE893QLpQ9FlyLtkOmplqv74qOFGV0/VzcoSQMUpxPpx
	 m+aOrs3ggJxOHX5AvKeLameWvZDhBbvF9040WDOZmX32kdbsD6l0VeXRudQvdBT9Jtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798433139;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RTvMVa5UcpTO2AL8B3NQh9MzAca5u9Pxf4qFKhKBCDM=;
	b=d+m8aCJ0dolSnqH3ZvPYrxjwHagzA4lSH+GLQuLCDfofY6g1/4vSDeU0fuYe+kgYfLFS
	 38WGSBORKNcpO6MnlgkxczjDPTb3o9LNgnBss29pgg/e8+UPHpg+gCa6S9kYSYnYaoNxD
	 ipRbfipRbUKaczwgb28y2d55f7bCj3GB97JgPaIbvcwfiYB0R78+jo4GN3XyKB2Qcgzrv
	 XYqZHeV0bJdQLRS6CxOR/46cVrf/EJsvOCoCNGsC+V++H41Im0Du7FFVHrlQFnH/Lv7jN
	 QiZnOh7sOwDbO67dDKK1Q8OPeznMhzpN1EKAmLWszXwevwBws3+Q5DcINpNYPDRT/CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X34fz0ru;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A77E606A31F;
	Mon, 28 Dec 2026 04:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X34fz0ru
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8E891F000D9;
	Mon, 28 Dec 2026 04:45:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798433139;
	bh=RTvMVa5UcpTO2AL8B3NQh9MzAca5u9Pxf4qFKhKBCDM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X34fz0ru9HvD5CFBhTTaSnA/SyTkiUzeLz99Sxejor7JM5KKyixODtaDPcy/ScGM7
	 6tme/AesMusSQ83LPlyjKPPSk/cJsSS512MgnY4upJHTqYiegff00sM9xUEyYUg38d
	 eFjs8OLyjG59hJicLc3qUE0Ms0vPQLrYKlSVkCHMMOieocKsZM1x6yXi73ZV+VyApH
	 aXHy9ri+aWg5hKz1qZDknc7BXRH06cxBfOfgVjqJmKkvpdoHjLNroep1yNGKpjzX7r
	 YOvIdKfzhowNQuWWszSBJIeOv5Vxnb3hF7fEeexfRBr1nTolPuT5PTRj2358mXR7xT
	 nmtCmgfoRMsSQ==
Message-ID: <sashiko-outbox-289978@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/6] clk: pxa: add determine_rate to muxes that have
 set_parent
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xingjian Du" <xingjian.du97@gmail.com>
Cc: linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
In-Reply-To: <20261227-b4-series-1-pxa27x-fixes-v1-1-a63c1416be8d@gmail.com>
References: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
 <20261227-b4-series-1-pxa27x-fixes-v1-1-a63c1416be8d@gmail.com>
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
Date: Mon, 28 Dec 2026 04:45:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: pxa: wrong determine_rate and dummy set_parent in
  MUX_RO_RATE_RO_OPS
- [Low] clk: pxa: missing Fixes trailer for commit 326cc42f9fdc
--

commit 6e4cfa991f3636711eb801d038217d23af5973a9
Author: Xingjian Du <xingjian.du97@gmail.com>

> clk: pxa: add determine_rate to muxes that have set_parent
>
> Clocks declared with MUX_RO_RATE_RO_OPS (such as the PXA27x system_bus,
> memory, and lcd_base clocks) set .set_parent =3D dummy_clk_set_parent
> without providing .determine_rate.
>
> In __clk_core_init(), the common clock framework rejects any clock that
> implements .set_parent without .determine_rate and returns -EINVAL. As a
> result, these core clocks fail to register during boot.
>
> Wire up clk_hw_determine_rate_no_reparent in MUX_RO_RATE_RO_OPS so the
> clocks register cleanly while keeping their existing non-reparenting
> behavior.
>
> Signed-off-by: Xingjian Du <xingjian.du97@gmail.com>

[Severity: Low]
This fixes a boot-time clock registration regression.  Should it include:

  Fixes: 326cc42f9fdc ("clk: Forbid to register a mux without determine_rat=
e")

> diff --git a/drivers/clk/pxa/clk-pxa.h b/drivers/clk/pxa/clk-pxa.h
> index 7ec2d2821d8f4..695d02f224e00 100644
> --- a/drivers/clk/pxa/clk-pxa.h
> +++ b/drivers/clk/pxa/clk-pxa.h
> @@ -22,6 +22,7 @@
>  	static const struct clk_ops name ## _mux_ops =3D {	\
>  		.get_parent =3D name ## _get_parent,		\
>  		.set_parent =3D dummy_clk_set_parent,		\
> +		.determine_rate =3D clk_hw_determine_rate_no_reparent, \
>  	};							\
>  	static const struct clk_ops name ## _rate_ops =3D {	\
>  		.recalc_rate =3D name ## _get_rate,		\

[Severity: Medium]
Will wiring clk_hw_determine_rate_no_reparent into MUX_RO_RATE_RO_OPS cause
clk_round_rate() to return the undivided parent rate?

In clk_composite_determine_rate(), because rate_ops->determine_rate is NULL,
the composite clock delegates directly to mux_ops->determine_rate.  Without
CLK_SET_RATE_PARENT, clk_core_determine_rate_no_reparent() sets req->rate to
the parent rate and ignores rate_ops->recalc_rate.

For divided clocks such as clk_pxa27x_lcd_base, clk_round_rate() then retur=
ns
the undivided parent rate instead of the divided rate.  In
clk_core_set_rate_nolock(), that mismatch bypasses the no-op check and can
emit PRE_RATE_CHANGE without a matching POST_RATE_CHANGE.

Keeping .set_parent =3D dummy_clk_set_parent also lets clk_set_parent() suc=
ceed
and desynchronize the software parent from hardware instead of returning
-EPERM.  Dropping .set_parent =3D dummy_clk_set_parent instead of adding
.determine_rate satisfies __clk_core_init() and avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-series-=
1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com?part=3D1
