Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903450;
	b=OebVo2uR1wjiGwkG7fmZrNg9VMyTc1xZzb3fS2wCgzZnAPhXTyz1Ks88slD2YvJ27Cik
	 aPzUIt2UOfTb0bcy5Lj57RAGNniU3P6Z78746WBRz9tDA0NFXY68AUm7wOwTy1uxGOvie
	 gvdqaoQvchpFveYlMKwR8N/muos4nLkOkI14YBC7Rsmjk7Ut3dN70xvfqYfqk5Qu25J+A
	 ALIsNzPo8QAuYlWueGGPhpjdlNBa/HNq2Hfta9h/4TX52qRPLvZ310EvzI+mNUjUBuB1W
	 8lPEvWsuJ5OU1fTaZ76KBMpiU/KdIVEq9RBzD5ylO/5hATlZ/jh0REPMFViHnqezvqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903450;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u8t3rN9yVRr64rp5912w57N6AafSjeNHQjGiJRcF+VI=;
	b=ctZBoKPQ5D8RaCXlkZr7M1TGRo5NV1+1x/n4aerhlzSzXIxY3pmbplaUmgRX2ZC2h9jK
	 eGhX6gAuWfKh2tcDwGPCC/tTl3YT/8Oxt56pzC2qQSq/DBSa2x+KxAJ7EVglJHXUwdccS
	 +GR56uD3oKh75TJrj2F8ThjiqNV4q+qzmj8ESPznbdpoIUxEObRc7X52L+eJKHUiAPgb4
	 7Cj75pg8T3VIpc02BC8iUPQcDyuIDMq7QjKzKu8mhUfl88Q1GyGZee61MBXOdJrGzcUsY
	 Q7+x7jiA51b+5/IbcEvDQj4zBRkSZfmRZrnwD93neYX1+annNKeF9FdFyiRZBz9DrJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPt0b50w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E59E8606A31A;
	Thu, 10 Dec 2026 11:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPt0b50w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 664CF1F0092B;
	Thu, 10 Dec 2026 11:50:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903449;
	bh=u8t3rN9yVRr64rp5912w57N6AafSjeNHQjGiJRcF+VI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CPt0b50wrb4qr/BIR0krfDmYPAAHIh6rEmuQGPxIAKD38sVn/KZPDzx/GVcKO+VXP
	 1Cb/QcdGO/cYfhwhkJBi83WrdGSnUO4hzT4nf9Kh3syQ8qBiKGvJQWBgnN/4m9oZp/
	 mk/8ZtgpFLxFW5woVTVMP/KSiM0/HylgHd4tQGXBZwB0aFZoMUmkpUsk9I1rD/S57g
	 ubYr56R1MfqQu+Jnxp4JzMBge6Ix4fqNtVb+JmL6VC7cfuopCcyQ8T8JFmCKrKAgaU
	 egf7fjq4X7azOy/g4CA2k4oQtBpVWKLcOnhI7FsAfaUj0IBx1OoT3wkTJ4Mbnd3Ii9
	 gaHbh/HXLQOtw==
Message-ID: <sashiko-outbox-260948@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 02/14] clk: divider: Add CLK_DIVIDER_INVALID_ZERO
 flag
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261210-meson_refactor_n-v4-2-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-2-c9c808b4a7ad@amlogic.com>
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
Date: Thu, 10 Dec 2026 11:50:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] clk: divider: divide-by-zero in divider_get_val() on zero
  recalc_rate
--

commit 24f67a187b3a43bff680836b43f4d947d5b64bf8
Author: Jian Hu <jian.hu@amlogic.com>

clk: divider: Add CLK_DIVIDER_INVALID_ZERO flag

This commit adds the CLK_DIVIDER_INVALID_ZERO flag so divider clocks where
a zero divisor is invalid return 0 from divider_recalc_rate() and -EINVAL
from divider_ro_determine_rate().

> diff --git a/drivers/clk/clk-divider.c b/drivers/clk/clk-divider.c
> index 731eb00f7bede..cc9f5cc67d4d3 100644
> --- a/drivers/clk/clk-divider.c
> +++ b/drivers/clk/clk-divider.c
> @@ -152,6 +152,9 @@ unsigned long divider_recalc_rate(struct clk_hw *hw, =
unsigned long parent_rate,
> =20
>  	div =3D _get_div(table, val, flags, width);
>  	if (!div) {
> +		if (flags & CLK_DIVIDER_INVALID_ZERO)
> +			return 0;
> +
>  		WARN(1, "%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set\n",
>  		     clk_hw_get_name(hw));
>  		return parent_rate;

[Severity: High]
Can returning 0 from divider_recalc_rate() trigger a divide-by-zero in
divider_get_val()?

When clk_set_rate() updates an ancestor while a writable divider with
CLK_DIVIDER_INVALID_ZERO (or a writable divider beneath it) has a zero
divisor, clk_calc_subtree() stores 0 in child->new_rate and
clk_change_rate() then calls core->ops->set_rate() with rate =3D=3D 0.

clk_divider_set_rate() passes that 0 directly to divider_get_val(), which
does not guard against a zero rate:

drivers/clk/clk-divider.c:divider_get_val() {
    ...
	div =3D DIV_ROUND_UP_ULL((u64)parent_rate, rate);

	if (!_is_valid_div(table, div, flags))
		return -EINVAL;
    ...
}

On architectures that trap on integer division by zero (or with
CONFIG_UBSAN_DIV_ZERO), this causes a kernel oops.  On arm64 without UBSAN
trapping, div evaluates to 0 and _is_valid_div() accepts it when table is
NULL and CLK_DIVIDER_POWER_OF_TWO is unset, corrupting the divider.

Returning -EINVAL from divider_get_val() when !rate (or !div) avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-meson_refa=
ctor_n-v4-0-c9c808b4a7ad@amlogic.com?part=3D2
