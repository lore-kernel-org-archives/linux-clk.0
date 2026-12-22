Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931231;
	b=SgCX72rWiw6qJeD5T1DV2+rpWlfBMW3szNAULwG1HyJAOumCmvpBQ7kZX/1AXnAN5ofr
	 14aaAVgCW9EuYEf+xcS3dqnMTUW1E7E3h17tIBCqEO5gS7DSgNSAqsVpiMw/CqsNDYqbm
	 GIsbsELhdhMEMeuvus6sCQspHIgS9wyidSDQMrExGJz48AJZ5MX83nU4+cqxlgb7qqZlB
	 lFzT8j2JNp7tfiNosXZncVg0JXH/Ce7btTHCXGIFLDPF2K89Ft25fM+ZuiKFMkp5CkUYy
	 WLF2oBJJ3qtuEpn4mUthvknDKpHjySMPLq/VpX24TMWCS/WW3C+kMQWy5KmjC8X3hAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931231;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x50zcirjzXk/cbi6In5QJfA+f6eSymVIaOuW3k6nDQk=;
	b=Q+ak2FbaxqjTDTuz4aRc/vwqLjgOjYdOpRQwNzYPEqu++FvkkUo/GLNrXVhcXOOiORHO
	 ZgZrLAw/LevYps6bLDSvnw/joJebz6DB7Gn8b9JolDAUsBV0lijEUw/y9C0dj7Q/CLpbg
	 O6fzU8kKlkJqfBQdyrgJS2FZOlD/Tic1+f8GFyfjwUUrB/Pc0dDLCRok6qtnmLFQZKTEi
	 YN7OPwvE9n2yqREgZiYRMdrDcTWVu2CyFCTOA19qy9XDATJ5n5xkRnHQgEM7zR1DMpIgc
	 bUCz+p+W/vb5J6Nb7Yhpvw1pEScT7+sXBMvG613o8HxRH1QErNUJCjO+OPMdEmvmh2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uaw5fmmr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10615606A31A;
	Tue, 22 Dec 2026 09:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uaw5fmmr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 564131F000D9;
	Tue, 22 Dec 2026 09:20:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797931230;
	bh=x50zcirjzXk/cbi6In5QJfA+f6eSymVIaOuW3k6nDQk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Uaw5fmmrpWkWsJdOX1fGRvFrstjJIIvelxFC7Mt8Gy3ZWYCgAN0pigT723FNp+fTl
	 LVDXQs37nkQsPVOxbNDf/fvj9mxWXXea0SmWa9T+FRWE3JYqpmT5Lpl0JGBuTKtAQ7
	 1xg7xozrIrAwo+LuyHgSW1CnUc+3iSBdvoSwuy0j7iR40QAXk9xhykcqrDgtDHmHus
	 YNNdVqQ8v+EgPKmXe+Vr6wdXsxpDI/qDqqh2syFk1Fz+tO3uNICLm0gCOPVIdnOcE/
	 +nOZ+QxgGOR4zksgwcH42i0XAZXSG2feadQSnXZrx2JjIkh/4YDFfeYCXk4p6jzSY/
	 JIFeytXw+C8kA==
Message-ID: <sashiko-outbox-284066@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] clk: meson: s4: Add SC2 peripheral controller
 data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mayank Raut" <msingh2127@gmail.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261222-sc2-clk-v2-4-028b71d9e1a6@gmail.com>
References: <20261222-sc2-clk-v2-0-028b71d9e1a6@gmail.com>
 <20261222-sc2-clk-v2-4-028b71d9e1a6@gmail.com>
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
Date: Tue, 22 Dec 2026 09:20:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: meson: absent SC2 clock IDs return NULL dummy clock in
  meson_clk_hw_get()
--

commit bf86fa8c55f36d5db2cfcd3c6c6f1432d5a02f60
Author: Mayank Raut <msingh2127@gmail.com>

clk: meson: s4: Add SC2 peripheral controller data

This commit splits the S4-only demodulator and external ADC clocks into
a separate table and adds match data for the SC2 peripherals clock
controller sharing the remaining clock definitions.

Link: https://lore.kernel.org/r/e6eac847-05cb-4488-af21-0c9c62e297bf@amlogi=
c.com
Link: https://lore.kernel.org/r/25249fa0-cb0c-4102-be2c-9e37f225ef1b@amlogi=
c.com

> diff --git a/drivers/clk/meson/s4-peripherals.c b/drivers/clk/meson/s4-pe=
ripherals.c
> index 0d275628e78f0..5742b8fec18ae 100644
> --- a/drivers/clk/meson/s4-peripherals.c
> +++ b/drivers/clk/meson/s4-peripherals.c

[ ... ]

> @@ -3239,6 +3242,14 @@ static struct clk_hw *s4_peripherals_hw_clks[] =3D=
 {
>  };
> =20
>  static const struct meson_clkc_data s4_peripherals_clkc_data =3D {
> +	.hw_clks =3D {
> +		.hws =3D s4_peripherals_hw_clks,
> +		.num =3D ARRAY_SIZE(s4_peripherals_hw_clks),
> +		.soc_hws =3D s4_peripherals_soc_clks,
> +	},
> +};
> +
> +static const struct meson_clkc_data sc2_peripherals_clkc_data =3D {
>  	.hw_clks =3D {
>  		.hws =3D s4_peripherals_hw_clks,
>  		.num =3D ARRAY_SIZE(s4_peripherals_hw_clks),

[Severity: Medium]
Can looking up an S4-only clock ID on SC2 silently succeed with a NULL
dummy clock?

sc2_peripherals_clkc_data exposes the full s4_peripherals_hw_clks range
with soc_hws left NULL, leaving CLKID_DEMOD and the trailing
CLKID_DEMOD_CORE_SEL..CLKID_ADC_EXTCLK_IN slots as in-bounds NULL
entries.

When a consumer calls clk_get() for one of those IDs, meson_clk_hw_get()
returns NULL directly from meson_clk_hw_at(), which clk_hw_create_clk()
propagates as a non-error NULL clock.  As a result, clk_prepare_enable()
and clk_set_rate() become silent no-ops and clk_get_rate() returns 0.

meson_clk_hw_get() should return ERR_PTR(-ENOENT) when meson_clk_hw_at()
returns NULL, and sc2_peripherals_clkc_data.hw_clks.num does not need to
cover the trailing S4-only IDs past CLKID_CDAC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-sc2-clk-v2=
-0-028b71d9e1a6@gmail.com?part=3D4
