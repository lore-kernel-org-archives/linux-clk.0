Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833070;
	b=XZZhMbPtgq4IihjxKq724clDZXVtLcZiTPYnkQ7vlHmibgHDL9w/u418d+Tcy92v+Tak
	 PtRGuSMyg1cHFYuM3ciRBd4Ziqam6ckKZWFKyZCK3ZU3bvKJ8P9E/fjVoenMZ5381gRKW
	 WK43sR6O0taoEB4AKEi2Cl2asfGf1td3c4/Aac++znA+jwc8NfeCWF18WXuFQrZtshNfK
	 CfxGkqQ2bY7D1fJ9pv6Nj3EwNpyE3X57tlqR/YdyFOhEALj/eMdmbKQuJFxdkAiLRR2X1
	 lG3iYhznMctMPa5adfd4d7O4Ltig/7PpDqfv+Sj/fFEbXR9iMAb/M43wz1PrCwggghg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ecNl8ydUh/LQ8c+c88VvZhvSDsXdcS6+lPjnLDp/uKA=;
	b=Sl1NbcAsMILkXV23VQ3emGjh45oSVCHlJbvedLTESoqycJjBGxCwXXuzGjxHygH29qzy
	 WvZQeLR1DgWPgNv+jK0GxSEKJ9JxyWiVR5xCeOhkRtxVoFmPiVQm+QLBHe5UUqabBsFLM
	 VuFPik7zXigka4ggbVrHPmoDBoAGtyXr1ui39Wg6K9hcHLrqSnvRTMTuuf7ED1tasWC9z
	 M8DbhEyunTDSLxL9jNvBmXay1tB7LKe1YiCI8jZ9ZFNG4OWhBTf63PccXkBWFQrxrRnTj
	 lN2ZM5Rkyvy8sTZa7hANd/DpZYlJF4NJkLgXOhsa3qmr5tfT6Opslr6ksYpL3Sv2Xgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=m4UqgEzI;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50009606A330
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 16:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50009606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=m4UqgEzI
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-498f5fa5103so628036f8f.2
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 08:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796833068; x=1797437868; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ecNl8ydUh/LQ8c+c88VvZhvSDsXdcS6+lPjnLDp/uKA=;
        b=m4UqgEzIcXtSJ1yyJRw4T3xsPoUtl583Z+kPjMAHwNcbY+VwoSxfYF+9W9wjSAftlA
         d/Z/KcVtbeeyarQ4h20TZEobGlB9er0TklYITfGtb6Hz7RD6To4/i0x90d7Sito0kDla
         +CbqR2XKX2oxejdxgSEnODKvcTHG/TZ8r/MRiZEo0TVHzNWIkWWC2yHX5NoZZXY7l7HQ
         z5k6QOEoh+6eQkhnfuxBcuK8er477Vq4lGL4e4dN8Jly5kGB5owi+s5qGXxA9vwT72v6
         10+Qd7eEMvVOTQSNwhQshl48mr8YjTEt8+0mRVAMxpIfeiBcIFy++zn7QZd3iHd35Irs
         l+uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833068; x=1797437868;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ecNl8ydUh/LQ8c+c88VvZhvSDsXdcS6+lPjnLDp/uKA=;
        b=brf9UUi3DNUx8JtzCKeefo7XIylGXRmkkgUaeOiZ8Q6rWJiwuY3uVY02VTNNSwxD17
         obqlSVihWq0knQnLx88ii1LHamLMF2L+p3WlxEY/u7d5/wocSwvZmR4ttu8fqal7jKPf
         MkP0B7mwpXe+W/kzV2GOYc6Iu7jhuEf3qZn0ZJF5YfA7JlXeB2wRUrDRZ+bSFPrS6NCq
         oIKKF/0eMG1RuylknfQpV60d4Jwv8pfqLYMEnEArs8yZhkA1eGiu+rreRCT824Tu3ErY
         nNydQMVU7fJDymEX5z5xCCZF5kZ2idYJDn2yUu+VkqYefK41n4cPhT3DnY2aFYTrXX8l
         +ykw==
X-Forwarded-Encrypted: i=1; AL+hErEfBPuwdq+rlua4lbnOTZCm/S0w48IH5ob6RlMiOo/6Q/kvbRijr2Fuf5+YoMnMMEQBLkd6skyScu0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqCpDoUZ1e02JJneqc9SgYdAbHtlZcU/dEdPLQJud4oMhKjHHZ
	qrRxkkoXL3q0udee47ERDcHbXQ1qLud/eU2xum6SAllwrb6puUMYRRuKCHZlCak4qds=
X-Gm-Gg: AZFdTZfcWGu0/VMoG3V1iS4hgZJZkVNAx8nw83cIK6bPO8O/qicdzilMWAXvfhE2NkD
	a0rV9WjqWrDmAOHKQzBKu8rSiLTpgocmjnNc8AMbbYGcFAUUh230YlcY5MWKFeXDoOSGVRiBwmW
	KGiZQzQ515nDI9qrOzJ2Q2B8p3JZlmUXuKhs4eqbyiTpXSfXeHl7Ckzm1FJkNTYxZjBAbbY3tn1
	SGZ5CazE1kj1tWIIhNSAFqM6yBXPj/OYgQwE4nDObctC+vyAfOdsuZcapq/iOKxDPZsZ8jr8s9d
	qBUoItPlS2IrVGtPMck/2aPSTYy/smw/eGEH+yLRcXxRFKSH+oJ8E0sLxCsgQ9E3gi4NEGSAeUl
	qUyavRgPt5xGzTw0wQSP2wo1kZeyqrU9lPo7vC5ingDVl0rQwmTItnS4ztnT3PrRp6KNuEp/0zK
	OpMFXSsPxlv1dLF8J+0DH823EWU2CxLpAXRBPQ+9tJW5w/6iyAP04DtVhLbGCGoCV67ZNwsfFnv
	oVePY6uwoM4WQAH2NKaXfNWw5As/NClnwGbEZJ5E0LoKuoumT1jVUByM2woXf4W5tUDVBr1/PxP
	leBDGxkT5i2NuCO5LCt1vrOz9317NuoPvi/g/vKQGVZsqy6R9qmcLGRwHzaHhMHVSqdYFOMDGUH
	q02IVtN4gcull/ujQmdEqsETpMjwZpkRYDWnD
X-Received: by 2002:a05:6000:dcf:b0:4bf:2f91:dc71 with SMTP id ffacd0b85a97d-4e048f4228bmr4482161f8f.42.1796833067679;
        Wed, 09 Dec 2026 08:17:47 -0800 (PST)
Received: from localhost (p200300f65f125a08f083d174e4a0da1d.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:f083:d174:e4a0:da1d])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e02885b26bsm6988523f8f.28.2026.12.09.08.17.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:17:46 -0800 (PST)
Date: Wed, 9 Dec 2026 17:17:45 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	"Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>, Frank Li <Frank.li@oss.nxp.com>, 
	Kieran Bingham <kieran.bingham@ideasonboard.com>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>, 
	Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Herve Codina <herve.codina@bootlin.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Geert Uytterhoeven <geert@linux-m68k.org>, Leonardo Costa <leonardo.costa@toradex.com>, 
	Frieder Schrempf <frieder.schrempf@kontron.de>, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, stable@vger.kernel.org
Subject: Re: [PATCH v4 1/8] of: base: Fix stack overflow in
 of_parse_phandle_with_args_map()
Message-ID: <axl-59moaRErEDiw@monoceros>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
 <20261209-fw-devlink-nexus-ready-v4-1-f3b591e01f1e@toradex.com>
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
	protocol="application/pgp-signature"; boundary="gr2cxohxegmsud2c"
Content-Disposition: inline
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-1-f3b591e01f1e@toradex.com>


--gr2cxohxegmsud2c
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 1/8] of: base: Fix stack overflow in
 of_parse_phandle_with_args_map()
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 11:24:16AM +0100, Ernest Van Hoecke wrote:
> From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
>=20
> of_parse_phandle_with_args_map() reads the #<stem>-cells property of the
> provider referenced by the consumer into list_size. It then copies that
> many cells of the consumer's specifier from out_args->args[] into the
> on-stack initial_match_array[]. Both arrays hold MAX_PHANDLE_ARGS cells,
> but list_size is never checked against that limit. A malformed
> Devicetree with a larger cell count therefore makes the copy read past
> out_args->args[] and write past initial_match_array[].
>=20
> Reject a cell count larger than initial_match_array[], as is already
> done for each provider selected by a <stem>-map entry.
>=20
> A plain reference to such a provider, without a map, now also fails.
> Previously it succeeded with the specifier truncated to MAX_PHANDLE_ARGS
> cells by __of_parse_phandle_with_args().
>=20
> Fixes: bd6f2fd5a1d5 ("of: Support parsing phandle argument lists through =
a nexus node")
> Suggested-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>
> Link: https://lore.kernel.org/all/aq1CSswlo57jZpMH@monoceros/
> Cc: stable@vger.kernel.org
> Reviewed-by: Saravana Kannan <saravanak@kernel.org>
> Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

That was a great suggestion :-)

Reviewed-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>

Best regards
Uwe

--gr2cxohxegmsud2c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsZfycACgkQj4D7WH0S
/k4zIwgAsKIQljVcqjw1OLN+TqEc6O3eTyWR7+rsEdAho+4Kt1NU2FEIbiph5Hrk
To2rD9/ETrKavHnfcn7ajmocT+cyAgc1zta3MYV5V0NVvRkDPp/rgyqaRMqbHpiP
whY414V+RHCAWxg7+l0i+gzPN1stUm1pRPkdfDusvjyM5JdqAS/5Arunoq0o2Oii
nzf1Aqg+N90qDa/9hTxycvTFyy3hyLHQPol+AUrUO0Dg0Wt3mv8D9vxId1xxHhde
EIKboVI0cc7CAhIR477C1SkpZuxMw0rGgrKo6bxyN+WQMeJpXzrS39LJMZjl7VH9
6a+TtpBFC5yIZLbGGNDhfFPFECbdrg==
=f9Za
-----END PGP SIGNATURE-----

--gr2cxohxegmsud2c--
