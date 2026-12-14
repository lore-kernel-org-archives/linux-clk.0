Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235370;
	b=UaFYGWPk1N7Gvp7fo0vgtGYTpKNLz4yFbND5Y4FLUzs947+cSIazJqdgzukwfhlZuizg
	 Uj19KQlal626CvDtCAsQ5heoZJ76VNJ+CEOyMJLn5YKgYDjENPFOZgA2FPOIWlD/0wcoW
	 /qhC3x28NSsVYVH8mbKhjyGYDlpdqqhhKORG9aTd3uftq/wfGzxa7EtUsa3B7rg/RSmOc
	 a8nkaFPwQV97cZzkVsC8G1X4Ufp+D7pxLNEVQF4W1e1czu6F/2u/Hh2hz2CES9wGsWK+L
	 Yp77D2EiDQTPUxjH0PMGS4WqJtpCYt5RsEbMHJqMTGcnYWCr0FZyFnl/+f00PDYdajA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=y2XhQwBvS3YZklNT/WUJZ093UVcnR1DATcP0m/lwAl0=;
	b=aOsY/LrGEYYG8ZKUua0/BYmeW5wbOa7z5DHeLfMo/Ui4wqt+yS9G7snLpSOhbq5MSnVq
	 aqgPpus96EUmzNWrU6I9vUQMbCUO5/QjsdW0TsHidEcErSSMAEXkh8fZgB4wmxVZOP8gC
	 Sz2hud2U+AunA8bUdZraR8lWpn4yU+5fbPU/HP8Ehuala9+EYD647N6Rx+MDXtOcr/MLq
	 vfL/NlMmVd3SWYDx/1CxIEqxHMRZLbufmiIhH2EOmgIOgOeRRDaK7pWHseySJZ62XeONA
	 e5O6TKTOW9HdidbaKq4KLN5CW2/fxb1jxIOHB/T9NWTBZpAiI03JRuVkLNy9k0jaAXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lsoqj6WU;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF649606A329
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 08:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF649606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lsoqj6WU
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so1746327f8f.3
        for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 00:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797235367; x=1797840167; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y2XhQwBvS3YZklNT/WUJZ093UVcnR1DATcP0m/lwAl0=;
        b=lsoqj6WUf2rwMPkJMRfz7ouRVuRvC/0+AnRITsOaPzdlc9mXJxj6mRUcP00G+H2HOu
         dSHZw6GHhQJlrFZuNg1UcIXpgug/ABShoQxnVSRvVazduY3eeMNxOudtnxxFVqoR6NL0
         uJTH2nZ4W83ZfHtrVWLdGVjlbF51ai8w7a9y7InHrvyYo9Yarl9kVIEDtebCsxsfwXrR
         yMKfbxaW1QlBwq9uyIjCsMblcwzQc7MkEfpzRvUlWGPvnEXbd3SIUSRHxeN0uPFuUth2
         aboFmcHoyxfFfPWP2kd9bmUKldbXjYrR94YOE/y1fAMJgkqX/+lWZye7TFgtWyxuXzmp
         VYTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797235367; x=1797840167;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y2XhQwBvS3YZklNT/WUJZ093UVcnR1DATcP0m/lwAl0=;
        b=IzQC0IHGN3blwpPBcpaZwUz5mOfGepnKf7pOnaYo/HpPWJF1zgZcrWxWWNMp+Db+4f
         MS4X6lbvqECPSmd1Sqmig1joVHYaROWCIu7mLqYcdUW7OfmNZTkdIziATcmE1rnR3yI4
         g/3gazAybX9Stgi9pOOmUlLxxQlDAAfOH7KegWRgsvAUMOVTJOIhXOUKy37A+ya5j+sd
         gx98LGNshWy9xWx6XIHuzXNGtkH4MK/UskEcA38y4lhQCH1b+PlP8zPPXKquVSMPBcdo
         rb+HcRhzzZEJA3ylY6PIgx1GG8xCrJb3nkJktXJGcp975qrSNdAwZfliqH92tTnVpX09
         Tr+Q==
X-Forwarded-Encrypted: i=1; AL+hErEK+MuG7n8Sj4gqa+eEunxNEJ+4dPLAPkJHaRG+Qx4SQ5uFFY3SSPeRMd5OCJdUU0cdK+jH4e1iy3M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3Bl0PmhTJeflIPFcCBCG+pVV96848i8ykovlB3uCcvmJmlmir
	8bW9bqECmIuSLzTeM68msEdEvJLWzLD3lyM+TGCLN6/dxtfFzkO59OPx6MCMTGrXmEw=
X-Gm-Gg: AZFdTZdV/OalQD6SnCobR7yXFwKc4DWkY6Z+aCnJx1zrfEBre3W2qu5jsCT6/OB7uTE
	roe0jBBTN6pHBr2Pjh70izEjb1oiWxK37yYYEea+12+It7ai1Uyc79txrAcE9VSOByHYx0Y7jiu
	zEBTq9x+ycGQNBN1s1C4A37oHCa49Rq1SHJrLvQ2pPlBo1GSumPwBMr8pBrR71pZPTBIXr6lFZP
	YSEZfDIQIh9xGS7KIKwWvqU/7xsxREqwFAYEQAEC/kZh3qcyOk9k3Q0byjlbZ6MJvxWRrKpmwDq
	0kgn9w2DI7VC2vi4nzn3/7KhNsgWcGVXsgzOlxIOu673L4z+F2hrRgpIbi8MJ41+ZG4SoJYvwW8
	74FBlhzmjPEInO2Ss7KB/Dk87BFO/NpotGgKCbLwa5gyqG1bSVez/vVU51ENL0iVJFIQXyWzKrk
	rqSoWCVz16ZEkrO5gRn0SOVfpGwEioQvcxZ3mPillse8dToQWX4gMnevTBv3MLXBPFnWP7w9O6E
	4axrAQZg0DnJaSAIIVPznhf+HiLAf2PoMxaOzz8RiGcaq6SiCS4JVY6V2Lx/wuP569oAfyIM82I
	1zcv0x1Jyr1ZcAqfJCICjzbR1DM1y0aeD1t1g8VluSb0SFy1fJN82Ni5rLjZ9ae63WXm4SDtxje
	mIAYa/LzxAzYrjIQRc2NefVI6LQVl8urVqzmTt6G+f6qX5mKJgfB0zAko3ka7
X-Received: by 2002:a05:600c:3e1b:b0:4bd:46dd:e65a with SMTP id 5b1f17b1804b1-4bd46dde71fmr57152335e9.26.1797235367230;
        Mon, 14 Dec 2026 00:02:47 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7824d4sm224379535e9.7.2026.12.14.00.02.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:02:46 -0800 (PST)
Date: Mon, 14 Dec 2026 09:02:45 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Daniel Palmer <daniel@thingy.jp>, Romain Perier <romain.perier@gmail.com>, 
	linux-clk@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] clk: mstar: Add SigmaStar SSD20xD CLKGEN driver
Message-ID: <ax-gSPRxs7ciTZ1M@monoceros>
References: <20261211153336.1657776-1-angelo.compagnucci@gmail.com>
 <20261211153336.1657776-2-angelo.compagnucci@gmail.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="cc6cfdivsyxy7bhp"
Content-Disposition: inline
In-Reply-To: <20261211153336.1657776-2-angelo.compagnucci@gmail.com>


--cc6cfdivsyxy7bhp
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 2/2] clk: mstar: Add SigmaStar SSD20xD CLKGEN driver
MIME-Version: 1.0

Hello,

On Fri, Dec 11, 2026 at 04:33:36PM +0100, Angelo Compagnucci wrote:
> Add a driver for the clock generator (CLKGEN) of the SigmaStar SSD201
> and SSD202D. The register layout comes from the SigmaStar vendor kernel.
>=20
> - Each clock is a gate and a mux in a 16-bit register. Register it as a
>   composite of the generic mux and gate.
> - The gate bit is set to stop the clock.
> - Some mux inputs are MPLL outputs divided by a fixed factor inside the
>   block. Register them as fixed factor clocks.
> - Two or three clocks share each register, so one lock covers all of
>   them.
>=20
> The CPU, bus and memory clocks of the block are not registered. The
> boot loader sets them up, and gating them would hang the SoC.
>=20
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
>  drivers/clk/mstar/Kconfig              |   8 ++
>  drivers/clk/mstar/Makefile             |   1 +
>  drivers/clk/mstar/clk-ssd20xd-clkgen.c | 192 +++++++++++++++++++++++++
>  3 files changed, 201 insertions(+)
>  create mode 100644 drivers/clk/mstar/clk-ssd20xd-clkgen.c
>=20
> diff --git a/drivers/clk/mstar/Kconfig b/drivers/clk/mstar/Kconfig
> index b9bcb5e028141..b9e9194263559 100644
> --- a/drivers/clk/mstar/Kconfig
> +++ b/drivers/clk/mstar/Kconfig
> @@ -14,3 +14,11 @@ config MSTAR_MSC313_MPLL
>  	help
>  	  Support for the MPLL PLL and dividers block present on
>  	  MStar/Sigmastar SoCs.
> +
> +config SSTAR_SSD20XD_CLKGEN
> +	bool "SigmaStar SSD20xD CLKGEN driver"

This cannot be tristate?

> +	depends on ARCH_MSTARV7 || COMPILE_TEST
> +	default ARCH_MSTARV7
> +	help
> +	  Support for the clock generator of the SigmaStar SSD201 and
> +	  SSD202D. It makes the clocks of most peripherals.

s/makes/provides/ ?

> [...]
> diff --git a/drivers/clk/mstar/clk-ssd20xd-clkgen.c b/drivers/clk/mstar/c=
lk-ssd20xd-clkgen.c
> new file mode 100644
> index 0000000000000..d857861601c40
> --- /dev/null
> +++ b/drivers/clk/mstar/clk-ssd20xd-clkgen.c
> @@ -0,0 +1,192 @@
> [...]
> +#include <linux/array_size.h>
> +#include <linux/bits.h>
> +#include <linux/clk-provider.h>
> +#include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/io.h>
> +#include <linux/mod_devicetable.h>
> +#include <linux/overflow.h>
> +#include <linux/platform_device.h>
> +#include <linux/spinlock.h>

Please don't include <linux/mod_devicetable.h>,
<linux/platform_device.h> already gives you of_device_id with less
unused build dependencies.

> +#include <dt-bindings/clock/sstar,ssd20xd-clkgen.h>
> +
> +/* Input clocks, in the order of the binding */
> +enum {
> +	IN_XTAL,
> +	IN_MPLL_432,
> +	IN_MPLL_288,
> +	IN_MPLL_216,
> +	IN_MPLL_172,
> +	IN_MPLL_144,
> +	IN_MPLL_123,
> +	IN_MPLL_86,
> +};
> +
> +/* Fixed dividers of the block */
> +enum {
> +	DIV_MPLL_288_2,
> +	DIV_MPLL_288_4,
> +	DIV_MPLL_216_2,
> +	DIV_MPLL_216_4,
> +	DIV_NUM
> +};

For my gusto these names are too generic.
drivers/spi/spi-amlogic-spisg.c also has a DIV_NUM, so looking at a line

	struct clk_hw *div_hws[DIV_NUM];

makes me wonder if DIV_NUM is a global constant and jumping to its
definition might also confuse your (or my) editor and pick up the spi
one. If you ask me, add a driver specific prefix to all these names.
Also applies to P_IN, UART_PARENTS et al below.

> +struct ssd20xd_div {
> +	const char *name;
> +	u8 parent;
> +	u8 div;
> +};
> [...]
> +static struct platform_driver ssd20xd_clkgen_driver =3D {
> +	.driver =3D {
> +		.name =3D "ssd20xd-clkgen",
> +		.of_match_table =3D ssd20xd_clkgen_of_match,
> +		.suppress_bind_attrs =3D true,

IMHO setting .suppress_bind_attrs =3D true should always have a comment
about why this is set. None of the few reasons I'm aware applies here.

> +	},
> +	.probe =3D ssd20xd_clkgen_probe,
> +};
> +builtin_platform_driver(ssd20xd_clkgen_driver);

Best regards
Uwe

--cc6cfdivsyxy7bhp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfoqEACgkQj4D7WH0S
/k6ypgf/b5ZmKxDkI6WuH7z1+pmXS728JFp5BL8plVf0EA1nHohYp/5c+TIi0uZU
GsQEUmGg3Q+9Pm/sxcDIWXZmNNM9evd3Ze/d1sTMvthHe8ATrI1AihHMN/Dd/62f
PDpkvAVRDfZL7mdsloNGwi8Z5H+uy6YFM+g3q1tH8oTID8ysr9dl0FigIcp5eSk1
Frn5I0J6thOiRvZh4mK6uKj8xYDpq2IE0lYPz2MekaxkBBIjJ89ILBwXUqxmPsv7
BEBwpjNIuVGQd2IH8gICqnspEXxaeHCHSpWCWliJ0AUdLax93SNhLc1yn2bMyJC1
ak0Eu1x67py6NtjXeiDQSaPJArymxA==
=khLs
-----END PGP SIGNATURE-----

--cc6cfdivsyxy7bhp--
