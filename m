Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841226;
	b=Lltjj7jIdG0Xepntlm0eJJR4GfDFTeRaDvUXuzs6xs7BOjDYKzfKj2qAJVYOY/bB4AaR
	 SaXm94PSnUoJNAE/sXIJuJjkbizUisE4sc9Bl3H3R8do8Tg5KnKz6xYcXQhs2K+xr1pja
	 /5stmZ4uJ2+AJKpzW75e/lFyx/fiVKGGTWeEZ9RW0w6Wie6JJVicaYMy1OmwNLVLaegSB
	 GeWJF7/b46kDQWKJ4keJOibP6WB6QtWXWPWVZJpU1lcieqC3x6qNj5YLiyudWB1OmnByJ
	 mkcFfs74IpNzHYKOotviPAS7wR7dhSuFCv/HbWGNgB1OYbRRVuiVpSyDDg4smY6NaQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sJLHDNKndkUs75VX9Stq5z6wiJvPu2qurIcY5aKiIHw=;
	b=lvacU2naymEqI8YEnj6mv6TqiD6ixSh1PGdQ7cpuJi/7iNGVR836nOVRbJaEAnIWPDPJ
	 v9OOZCyvW2yQHDe+aLKRxTVJX7eeDP0sbjP44WuL9zOczGABtP1LUCjOCnq/IzbJeGFfD
	 8fgam5ANa+qZfjEaB1LUXWMOP/9ST/ibmyJ+PaXQDyO0oVsmb5CjSpocXiCresOcDWSxx
	 8pq2c8ZDkKEwsb6+VyrbU9YgOXJUdWuFjDHo3okqR7r35FG2Hj3Owi4MNBruec88FkTsm
	 4QlVEUlEUrN9GOAXBspz2HL9D2/twnfMkePtSNDm3RzoVwBsic3o/Ni20Yfe1YrlPcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AwtiQXWW;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7FE606A334
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 08:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E7FE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AwtiQXWW
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso36763525e9.1
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 00:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797841224; x=1798446024; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sJLHDNKndkUs75VX9Stq5z6wiJvPu2qurIcY5aKiIHw=;
        b=AwtiQXWWb84Yt2PElBc2CYR0aCbhi2PajFbByIQwAko0q6E70cpIMi230P8SvqpmsD
         Iw00SCInoRlhFnfaD7M/40T3E0Z0uRka1mNYPxjpu60F9dh7XEdWQ6Dor+g5nns/CUkF
         aG+HSNP7F8WH++Hxjt197cXmXe+GZK2gB8Wldmg2mtpi5auQUCZoJHTLNBagmve7r2nk
         SnNIHUhtLPg35D2TtWrOpXxUzNeWYAY/8R7MF6Ax+Qa9RY7lwsyIjY5x0aHRb4vxNBfw
         xFUHiuhKaSdMf731hS9oyzV4PYaArwCCKy0pykmBeDoO+wlULz+f9cDEFB/NhcXb2YDM
         My5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841224; x=1798446024;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sJLHDNKndkUs75VX9Stq5z6wiJvPu2qurIcY5aKiIHw=;
        b=U4wkN9hIATndeITDahA/+xedNYfizd0f5hX759yrSKTmzlyDse6iyVZgJSlaruAEg0
         qv+f7r47A71xSstawUC6ivhIsJJNvhHuzjCxvoCqVF7g8DbRar8hqgpZ7YrikkBn2qc+
         UOrKHma+gz6OvryY3E3FujnYgctbPnVcz9H8EqJR0Bpgv8cTewGQV6A26ahNsTJChR+1
         HD/6jtU4SxTcba0mQGQTPfi5knYW356Uz7yBAoXVocvIYrIzHbX2qbd0Iq/z6M43eWpd
         iv0qQ3sG0Rv8MmhpNiYMJtuo/thasVyvGtMrOtq3jerjcwX8LnEZWbUgk0hhxlIRx2Ke
         sdJg==
X-Forwarded-Encrypted: i=1; AL+hErGzvcZrkREJRnODnaY2rBeLBcjWuzGiqKjtwnJNjWE5CLuteWwZTRUGqkGotQfwKPkU4W0k+kr/EWM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkayg666lLNWFcOSM/V3n8cBipR1hjYQyw+mc41SkZPbgKsgPJ
	6sK/0LEyCQaroVth7d8aw0g3Q9MJ9ReJaW/97IGKLbBN+MEYcMSwDITnoN6Jc4kjNZ8=
X-Gm-Gg: AZFdTZc3xGlxBMDq9a/SbsNc14gIFKN/ZpIEA67elns4TKxlEbjUM9TrlizjkORf9UX
	2F7MZ0l3wmNCz/5VItMpficMm0hlDriLO4ofoo084A24SYx5x5ik12yIu0VWGD9Fkb4JQaVliiy
	0XRxWM8kFr5GH+AyROl5oLkNHv3sWctBV1EMmb3kHD/hPD/CVK7Bp7qKSMPQ0Zzvyq6v0Hwwdfs
	aeejvNiantPKUMQzhy8A+cxAn1ZEA9CfqZtukCSgayehXUmCHfDgQXofW+5ctH4MIPFUs4c0XI7
	wc2lIxFq9l0naLoDbZGy289iKQzBAU7UuSUFZ0ZpBlQtn42Sh7WrSYKEJl6X/b+B7w48r5TwfqW
	0X5ewQRlAIg1nvCtfZgwYdtJ3oHariFG409V+PBDX6JrVXNm6TkzFk4qDJWK9IE3mVbI+uSgtFp
	63cgDrVHWg4Z37mC/2HZ1WK1Ene0UHe108xb9oDSGzlmkTsAhta0M+vhV1H8otC91GUAN8i7hDX
	q0lGeaGYRLdx0rLTd1okymIVPfI9zAjbUq8vQ7NoXOgFDI3BgLqxHxs6O6tKJuQpjoaAGUy2kBa
	AmQS1i9B5Md39COb2wk+npwVfkWWQgVsi9r6SnkVaNQLzfw99skr/WwA0E6yZlX9u/fuVjVB5YW
	7KN6NlNAw6QDFdXkm/XsvnUOx3o8Wqqb5WZO1bw==
X-Received: by 2002:a05:600c:e551:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bdb2590182mr79316745e9.27.1797841223733;
        Mon, 21 Dec 2026 00:20:23 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm161615845e9.4.2026.12.21.00.20.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:20:23 -0800 (PST)
Date: Mon, 21 Dec 2026 09:20:21 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Stephen Boyd <sboyd@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Junhui Liu <junhui.liu@pigmoral.tech>, 
	Andre Przywara <andre.przywara@arm.com>, linux-sunxi@lists.linux.dev, linux-clk@vger.kernel.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] pmdomain: sunxi: Add Allwinner A733 MSI-Lite power
 domain driver
Message-ID: <ayjgGTXc-0aznhDa@monoceros>
References: <20261220222937.3460442-1-alastair@d-silva.org>
 <20261220222937.3460442-4-alastair@d-silva.org>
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
	protocol="application/pgp-signature"; boundary="vwg3urcuurkxt35l"
Content-Disposition: inline
In-Reply-To: <20261220222937.3460442-4-alastair@d-silva.org>


--vwg3urcuurkxt35l
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 3/4] pmdomain: sunxi: Add Allwinner A733 MSI-Lite power
 domain driver
MIME-Version: 1.0

Hello,

On Mon, Dec 21, 2026 at 09:29:36AM +1100, Alastair D'Silva wrote:
> +#include <linux/mod_devicetable.h>
> +[...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h> as that introduces many
definitions (and thus build dependencies) that you don't need in this
driver. <linux/platform_device.h> already provides of_device_id, so you
can just drop <linux/mod_devicetable.h>.

> [...]
> +static const struct of_device_id sun60i_msi_lite_of_match[] = {
> +	{ .compatible = "allwinner,sun60i-a733-msi-lite" },
> +	{}

Most of these structs use { } instead of {}.

> +};
> +
> +static struct platform_driver sun60i_msi_lite_driver = {
> +	.probe = sun60i_msi_lite_probe,
> +	.driver = {
> +		.name = "sun60i-msi-lite",
> +		.of_match_table = sun60i_msi_lite_of_match,
> +		/* Power domains cannot be removed if in use. */

Is that something that the subsystem should enforce without every driver
having to set this flag? Is this a good enough excuse not to have a
.remove() callback?

> +		.suppress_bind_attrs = true,
> +	},
> +};
> +builtin_platform_driver(sun60i_msi_lite_driver);

--vwg3urcuurkxt35l
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso4UEACgkQj4D7WH0S
/k4ouwf+NCNTlsNUekQJK0XNHRYgAQMR+37mQ578y3n6hcNA8pvK0iX2//dzATzY
86bD+jKlCwJ6a/oNamm1qbUiXPoFDBOSe7344T8F9Ciak0X9xSVJsbIHrxiTM99U
6mDOwYINhf2EbpLbq0fXrDT9mwmoqIsn8MmJoIP48tqHSMi6YyOT+n+Nr/VPJtaU
3s7lzoTqsBoiHMfzQdi5s8k609gRJif5EjYQd1wSltWuBnZ+h62z25OtAL0178JU
Wx2xVTKaLwfVwo7Wsbg/1nSBzzJDuvgjVzs/BbhoJVqwtZbv1iS+3K5vvUjDa7EI
KOzJnYYEE7aAGeL+bVxzfOaML7dOKw==
=3obn
-----END PGP SIGNATURE-----

--vwg3urcuurkxt35l--
