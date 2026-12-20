Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797772586;
	b=Az+HRFxDol7JMEPSCxHvNTcoYLuxE2rMiIGCqpnRuG+oeuoVl71EB04vidd3fnQkgFeP
	 PwGJYXmUNYSpk/LERJRkZVtj6HhhhPaMwM1TKeUTcDJIp1dx2kwFps8JZ1CQ4MPVs01IN
	 DhEMl8xRllbhS/xc+ZwC1+MV+vjoBIasWd/SaSPLHHndQacN6wzXS8i+5hKZrHhY7Q3Qa
	 MMnLbmwA6bdIWk9GFYHSPzejnV/u7+oQik7MbaAWd+VSaeYYAhfmoi3JUGTInP64TtqpC
	 +JyXUP9Yv9m9/KPchz4AdllzNiZrNtUYi16Vd8FJ/k3ySHEEMRnR7D87a1NEnQPGbRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772586;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4rFLJX914m7FzcHQdz2BHJ9DWCNZY/cx40FEro4fB74=;
	b=EtcEEL5r72LIjVFmNxbHqaE9sz52LxgK6HSeg8SKUm+4oYQ36bRFrO7kEL16W0nPUvA0
	 kVb1/fTGsQBSUlyw95hOcn240KOv9eDtEubB5GtY9jlR4Eq+0cKqEC87jjU93CK9TWBKY
	 k6qvXVq2r1a2uw8smTFEmfjRIG8fabBuRwZ2xmncJnKsjR0h9EwBKyV58F0HpUFjdlEcN
	 o+vkabn/UMOLPuiLds7w2ha544MDTZf98i6KU3f5tqDbQJnunR7o+SdiW0D/FWAj3qnT0
	 jtk5mPHgBXiZIC95WRnJEH0XkCu/uJ7Cjjrt3LYQawjeAU5VAjWAp2UJ7UskY4ww74w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f/9wPWXM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A83606A31A
	for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 13:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f/9wPWXM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 347391F000D9;
	Sun, 20 Dec 2026 13:16:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797772586;
	bh=4rFLJX914m7FzcHQdz2BHJ9DWCNZY/cx40FEro4fB74=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f/9wPWXM6koE2hf4Mz0TJ8PGFxqWg+GWZgtR7sXoHAqxtr0hhE5AIe24VK6AdMcNb
	 qRwCJ9kfw3N3eaBnh5c5uyQZco+QU77u9uwpZjyRWRM9G1W97D4LmQxxCm/fNd1enr
	 ZdYdCXmmpK0vximqDPUab+dy5UnEq6PjrAry+Yne6bQ4TOyUGAusbJ6LmZD+si/PV8
	 TCw34G5Za68DJsym1seRsDEpeo8chl7OIM1pyNaGRrP/6kqtlOVX/i46wsJUlWta05
	 PCoZu0ngAGICjIERSPlwQ24j4CGgvB8CUPYgBr8UaGOR2zsdmblarg6UCtjBJm7f2i
	 cmTaWVrZj8U8g==
Message-ID: <sashiko-outbox-280364@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] clk: renesas: r9a06g032: check parent clock before
 registering children
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-clk@vger.kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261220130446.209560-1-zihengw03@163.com>
References: <20261220093406.183318-1-zihengw03@163.com>
 <20261220130446.209560-1-zihengw03@163.com>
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
Date: Sun, 20 Dec 2026 13:16:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: r9a06g032_clocks_probe() propagates NULL parents as
  dummy clocks
--

commit e3e0f58f28b8f40efa071161b86b9f0dfb7bae65
Author: Ziheng Wei <zihengw03@163.com>

clk: renesas: r9a06g032: check parent clock before registering children

This commit checks whether a child clock's parent in clocks->data.clks[]
is NULL or an ERR_PTR before passing it to __clk_get_name(), propagating
the parent value and skipping child registration when it is.

> diff --git a/drivers/clk/renesas/r9a06g032-clocks.c b/drivers/clk/renesas=
/r9a06g032-clocks.c
> index 871a915c24b8b..f0f2524307024 100644
> --- a/drivers/clk/renesas/r9a06g032-clocks.c
> +++ b/drivers/clk/renesas/r9a06g032-clocks.c
> @@ -1353,11 +1353,21 @@ static int __init r9a06g032_clocks_probe(struct p=
latform_device *pdev)
> =20
>  	for (i =3D 0; i < ARRAY_SIZE(r9a06g032_clocks); ++i) {
>  		const struct r9a06g032_clkdesc *d =3D &r9a06g032_clocks[i];
> -		const char *parent_name =3D d->source ?
> -			__clk_get_name(clocks->data.clks[d->source - 1]) :
> -			__clk_get_name(mclk);
> +		const char *parent_name;
>  		struct clk *clk =3D NULL;
> =20
> +		if (d->source) {
> +			struct clk *parent =3D clocks->data.clks[d->source - 1];
> +
> +			if (IS_ERR_OR_NULL(parent)) {
> +				clocks->data.clks[d->index] =3D parent;
> +				continue;
> +			}

[Severity: Medium]
When parent is NULL, does propagating it verbatim into clocks->data.clks[]
silently expose skipped descendant clocks as 0-Hz dummy clocks?

The four helpers r9a06g032_register_{gate,div,bitsel,dualgate}() return
NULL rather than an ERR_PTR on failure, and parents such as DIV_REF_SYNC
use K_DIV.  If one fails, this branch skips registering all descendant
gates and fills their slots in clocks->data.clks[] with NULL.

of_clk_src_onecell_get() returns that NULL verbatim and clk_hw_create_clk()
preserves it, so DT consumers checking IS_ERR() treat those descendants as
valid 0-Hz dummy clocks.

In create_add_module_clock(), IS_ERR(clk) is also false for NULL, so
pm_clk_add_clk(dev, NULL) causes pm_clk_acquire() to fall back to
clk_get(dev, NULL).  That binds DT clock index 0 while leaving the actual
module gate, reset, and FlexWAY SLVRDY unconfigured.

Propagating IS_ERR(parent) ? parent : ERR_PTR(-ENOENT), or returning an
ERR_PTR from the four r9a06g032_register_*() helpers, would preserve error
reporting across all clock types.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220130446.2095=
60-1-zihengw03@163.com?part=3D1
