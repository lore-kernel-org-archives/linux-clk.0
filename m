Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760054;
	b=W8ciMvKNBBh7g9jTOJPO09CXW/qP5kaIOiPbUWzBHhIsuRx0o1VPSaIJkpLzLzZUHOOy
	 mdn5ERiL3MnytGcUCLz1mRac5snCCXUtU7I/daavexDkeF8tEFRNAxoBYWbfwyn6wuqqH
	 HohZsr6oHzPepN9O0nYV7kzRAKy4oCYJ2lx+BXi7xTD1ADdaUQ/Gfetm63M0A+BS3k664
	 ygbHhoNCUa6imHae/hCpsBMEuJJn8UB8UrWXy0cS5uaHaU5QoavpiW9kY/XAgS8HR7MgP
	 wAZ2N72uF9MZ+62NyNPFEqQcVSqduWdDS13lwpB5OgegpkYg+t1tODmu6xYnjiV8VqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760054;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1njZEVKoNdsV5pYn6+IiDHuD4QFxB1ffuYAVLrU4uKQ=;
	b=h/SQ1kJs5v1fDfL91FRJIc8rwFsLILPwD+rtHxHwd/z2iZn7Wga6h4Ke+ICWT03f31k1
	 oyYiK+JznZLGr/nCsNsQv6GdrH8ALfTFqW4gXufnN7N5eSBWBzfsRGJ65RkHYJIvLLDYp
	 fIsq0sK8yiyDMXAYd0XHxRqMJXzrHaSNjgjsw1vMkpQcFL+Q8QPitd/btmgdLUEiKgBnN
	 IlEBntV1WlIKaEm0wW03p2K6C47QNhyKljpEQnZbi6ysN5icUAGWHnjfxoupMSbYcPBNn
	 S+y93fuM5UqjCj7o5v9pMTY7/N6703hB/ZCqZXAIn4H1rRyJNqdqZp4zGrlLkeg4ZCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lC1vlFl7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 306C7606A31A
	for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 09:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lC1vlFl7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB1481F000D9;
	Sun, 20 Dec 2026 09:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797760053;
	bh=1njZEVKoNdsV5pYn6+IiDHuD4QFxB1ffuYAVLrU4uKQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lC1vlFl7tsdZ5jYYVHy+SkY7w/IcLJOPyov+n1u2sAywb9K/cten5t0cMe1PC0QLW
	 Nsv0bQK/5Qc4IL0CAMnZ+B3Sk1mpaoS0Bll1NAVc8M7J6zUIm0THBJrT101Obs3FB4
	 tsxWaiSUcD6v8Er4pDJuGrfWtAHa+QPDW1OG5akV9coxGX/Ubn1Tgza9fQpychZj1D
	 MXX7z1kwmWC2A49OUEBFdnDrP1XLbvbDXnxLNm9xc9ba7XerhTwuN91xQ7fiU5kiX0
	 U9FJhLRRN/hM7/tPLxFcLVBzUtspdY7wW6QwlfleotXnblMNPyDg/JLBf3aNei16yN
	 OCHc8VrJm73Ag==
Message-ID: <sashiko-outbox-280238@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: renesas: r9a06g032: store NULL on fixed-factor
 registration error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-clk@vger.kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261220093406.183318-1-zihengw03@163.com>
References: <20261220093406.183318-1-zihengw03@163.com>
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
Date: Sun, 20 Dec 2026 09:47:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: renesas: K_FFC NULL fallback hides errors and detaches
  child clocks
--

commit 4f358f07429dc8bb55d01229fe6fa743ed000a24
Author: Ziheng Wei <zihengw03@163.com>

clk: renesas: r9a06g032: store NULL on fixed-factor registration error

This commit converts ERR_PTR return values from clk_register_fixed_factor()
to NULL in r9a06g032_clocks_probe() before storing them in
clocks->data.clks[].

> diff --git a/drivers/clk/renesas/r9a06g032-clocks.c b/drivers/clk/renesas=
/r9a06g032-clocks.c
> index 871a915c24b8b..51abb609f5b54 100644
> --- a/drivers/clk/renesas/r9a06g032-clocks.c
> +++ b/drivers/clk/renesas/r9a06g032-clocks.c
> @@ -1364,6 +1364,8 @@ static int __init r9a06g032_clocks_probe(struct pla=
tform_device *pdev)
>  							parent_name, 0,
>  							d->ffc.mul,
>  							d->ffc.div);
> +			if (IS_ERR(clk))
> +				clk =3D NULL;

[Severity: Medium]
Does converting ERR_PTR to NULL in clocks->data.clks[] hide registration
failures from DT consumers and detach dependent child clocks?

of_clk_src_onecell_get() returns clocks->data.clks[idx] verbatim, and the
clock core treats NULL as a valid 0-Hz dummy clock rather than an error.
For childless exported clocks like CLKOUT_D16, storing ERR_PTR previously
propagated the failure to devm_clk_get() callers, so this regresses that.

For K_FFC clocks with children, later iterations pass NULL to
__clk_get_name() and register the child with init.num_parents =3D 0.  In
chains like CLK_ECAT100 -> CLK_ECAT100_D4 -> CLK_ECAT25, enabling the child
gate then skips the upstream gate while clk_prepare_enable() succeeds.

Keeping the ERR_PTR in clocks->data.clks[] and checking IS_ERR_OR_NULL() on
the parent before calling __clk_get_name() (propagating the parent error
instead of registering the child, as cpg_mssr_register_core_clk() does)
would avoid the dereference without hiding errors or detaching children.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220093406.1833=
18-1-zihengw03@163.com?part=3D1
