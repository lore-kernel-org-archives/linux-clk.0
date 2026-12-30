Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633881;
	b=l7as+vZHXomzamIuwt13ehzNWQEl5TaCNAZ2grYvCkjeV1oXWpqKjWQRKuB63qTPdsX6
	 CqjFyBTQ2KZUsba/WeT8lMJrhDNcQP8gXbaShjoW5qzXoFxKJt9hZ/HF9iqlAFPsqEWao
	 fgPLMX4WaBqspGai9YkCWuQwtsJRZGTBDB8ezcDgNjlzHDTe8DuHA2ySJpqZXT8NKE4Sn
	 mffDTJY222kceaLvHFEPB+NbUQZsWpcygspvE/ldv7LjN4ZodKxh17B/TmBaU0/KVzVpe
	 jjxaBIgNFYYmILY0RlrllnMFlkbxEKs/VSrU68IqO8wppkYcWhrxGCPWvs/dfpGvDAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633881;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VuaaYi8Lz5GBwwKBqqACLYKOT3aMSomn3w7+WmOipOM=;
	b=IA4SjmDcpTzdc9fP8gWDgHVP9XE+ah19pRJImukN2iuzv7voq9k8r/9e21tPoLWIUKnQ
	 tc6gX6NvvbmQ2PMMA6wWJavcjg0hN0XN7MGG5CERYMg8xDthkiL4/ha7QgTbaegQ801vn
	 rqOo3mwKHYZ7LDwPnwlgOIDiPcpbWO90GrrIblW2Kq3C7leTWS0porLD5TQjsXnFIYkq2
	 4jZg2b/09/DxHF1Cl0fx39tl0yfHUjyzZPEuXV/VkcvpTu1D9M5c7RklLjTkCPVGCZktf
	 hObltbDtAWfVW7sz7tcpQEkWMB09ieMWtF5IZe1zigj3MQihLdvUlRtNBjY8jTUAZwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1F6KuHE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7498A606A31F;
	Wed, 30 Dec 2026 12:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1F6KuHE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B873B1F000D9;
	Wed, 30 Dec 2026 12:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798633881;
	bh=VuaaYi8Lz5GBwwKBqqACLYKOT3aMSomn3w7+WmOipOM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K1F6KuHEBhBS0K/gO/FwBz8ZIM39T5erzMdi4Bt4/qwX45UTMKRzlXG81bQDQc8k+
	 Q33evbRbG5A8aSrSmCFVBdiZzrfrmszUMi586HSpfbUmjkA6dEbLkLv/y7TP5vdjKE
	 8TKXl6dUjn+S16P6Er9FgCsOcpxT8LsxAegZhCtP7vJKu8YJG/Q4eBMV4aGLQZMR6R
	 igcerhuE4N9WKxkZtjwvNP3QIGGxrRD0yjeHBE2jhZn3Z4iub/wXMiw8WAEKJKNcgq
	 6KCn1tzWGLdr1/w0E99cU8bqQgHHe8tXORAe1TbbARtE2c6jfZtSc+aVKeXrBTaonN
	 iNUuMK9CnTuUg==
Message-ID: <sashiko-outbox-292795@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v5 02/16] clk: divider: Reject a zero rate in
 divider_get_val()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261230-meson_refactor_n-v5-2-d2400c9284d9@amlogic.com>
References: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
 <20261230-meson_refactor_n-v5-2-d2400c9284d9@amlogic.com>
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
Date: Wed, 30 Dec 2026 12:31:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: divider: unchecked divider_get_val() callers corrupt
  MMIO registers
--

commit 375bd85f4ddea0a81cf2a67ec1d5a5ce560b8c2d
Author: Jian Hu <jian.hu@amlogic.com>

clk: divider: Reject a zero rate in divider_get_val()

This commit makes divider_get_val() return -EINVAL when rate is zero,
avoiding a division by zero in DIV_ROUND_UP_ULL().

Link: https://lore.kernel.org/all/sashiko-outbox-260948@kernel.org/

> diff --git a/drivers/clk/clk-divider.c b/drivers/clk/clk-divider.c
> index 731eb00f7bede..a7b752934935b 100644
> --- a/drivers/clk/clk-divider.c
> +++ b/drivers/clk/clk-divider.c
> @@ -436,6 +436,9 @@ int divider_get_val(unsigned long rate, unsigned long=
 parent_rate,
>  {
>  	unsigned int div, value;
> =20
> +	if (!rate)
> +		return -EINVAL;
> +
>  	div =3D DIV_ROUND_UP_ULL((u64)parent_rate, rate);
> =20
>  	if (!_is_valid_div(table, div, flags))

[Severity: Medium]
Can returning -EINVAL here corrupt clock registers in callers that do not
check divider_get_val() for negative errors?

Previously, when table is NULL and CLK_DIVIDER_POWER_OF_TWO is unset,
_is_valid_div() always returned true and the result was masked to width
bits.  Now a zero rate from clk_change_rate() returns -EINVAL (0xffffffea
as u32) to callers that store it unsigned and write it unmasked:

drivers/clk/sprd/div.c:sprd_div_helper_set_rate() {
    ...
	val =3D divider_get_val(rate, parent_rate, NULL,
			      div->width, 0);

	regmap_read(common->regmap, common->reg + div->offset, &reg);
	reg &=3D ~GENMASK(div->width + div->shift - 1, div->shift);

	regmap_write(common->regmap, common->reg + div->offset,
			  reg | (val << div->shift));
    ...
}

Writing an unmasked -EINVAL << shift into shared clock registers clobbers
adjacent gates, mux selectors, or sibling dividers.  Several other drivers
(including dsi_pll_14nm_postdiv_set_rate(), sg2042_clk_divider_set_rate(),
rzg3s_div_clk_set_rate(), and ccu_div_set_rate()) have the same issue.

Callers of divider_get_val() should store the result in a signed int and
return early on negative values before modifying hardware registers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-meson_refa=
ctor_n-v5-0-d2400c9284d9@amlogic.com?part=3D2
