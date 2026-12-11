Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956797;
	b=yH7F8LaMfZm4inuBKq+4I7aR6nbWKNx5MV+EXsKIatknb3pQqN77cI3tTdqqH5+Hys27
	 wvNLe00vRDM28f7aRVE0ky1qiaD7P8vK9kpr3AOj1R68iB0ypGfan3Ph8S2noR+aSitxk
	 SuatnKhiLsK2FJqhYUoDxOZAH63lG6dMtd1rxYLC0UYr8nsw8LR8r4KRgxgxlidg+wtrh
	 J4E/bKtkuEKy74yrs+1IJ2DKG625nwaUNOut/6Mt3QCR4ZJyCS9mJFN9ZqPgHFFpDiU0O
	 zR/UNMImohjUB3hsAiVS35y7tzl95ZPudHOIPI2XWjDrC1zlxI0aveUzxCk3yrcwWxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956797;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wEQaM+YIjCekBAkSZXi7vp76LkUGoy/2204AIzdOKyo=;
	b=PUE4TlwYOPmgwQccBxD9Z9i++mcN/arfYM6tkBpp/iY9r1iF2dJ0M9sE4KivxD7fxHmN
	 mrcLnvl/QoThehzCHzsPvssfA4yM3FGblqX7uYNkX++zmQUD3xalQIYPDVVhxh+hDsE6q
	 t2KqKbBAFAnCVrroyS2Eglzs1pWyv7WSMPQ3yka8QmXwTjBBKvu8Bokcc4lvcOEL+UUHl
	 F8pk4UtFy2B0idVg+QnkBXntk10iKlrQCoQ/v9RMXt/KudnpgdPerZu0U8d7i9O5NM/bn
	 6TF0UJc7i6gZzCqpbZM7U4clJ+dnZKJCFrcTKzHg4HibxqIqcEar8C+qNoetQ+3Il6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0glU84h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F544606A31A
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 02:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0glU84h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C64E1F0093B;
	Fri, 11 Dec 2026 02:39:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796956797;
	bh=wEQaM+YIjCekBAkSZXi7vp76LkUGoy/2204AIzdOKyo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K0glU84hnRiChKurqnhp4NUO8fzfotxDM7jsg6m9Z7AFnYMH7MR/HCq4T3E7o5MYk
	 Wv5a1Xs4gbWv9It2sKK+asozhpgT/I34W0EOimdUrxZVJuY59jcAZu+2+nCvqXI0jE
	 /u27+IZ9qyfzOVMros636r+BRpVDTmnE9ri0Au8XS8EBl1kz03I5ggbeoK5sTHyE/J
	 1XWWoCSiMdxtTJQbCV0lk+JvrFiXSB3l9HOlpOtHpyjlBi5geCW46xCD2xS7NIoCt5
	 /Dm8ZfDkH9aBOandE6UJDi35rzD0Zjiu+pMO6/S/bTyr3wxS5YeZbnBUb1xBjj849j
	 R1wAN+9YUlVzw==
Message-ID: <sashiko-outbox-262391@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] clk: renesas: r9a06g032: Fix OF node reference
 leaks in attach_dev
Reply-To: sashiko-reviews@lists.linux.dev
To: "XueBing Chen" <chenxb_99091@126.com>
Cc: linux-clk@vger.kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261211022903.188410-2-chenxb_99091@126.com>
References: <20261211022903.188410-1-chenxb_99091@126.com>
 <20261211022903.188410-2-chenxb_99091@126.com>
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
Date: Fri, 11 Dec 2026 02:39:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: renesas: r9a06g032: missing Fixes trailer for OF node leak
  fix
--

commit f494ef8bae1da756893b14bc79924a6e421ec9ac
Author: XueBing Chen <chenxb_99091@126.com>

> clk: renesas: r9a06g032: Fix OF node reference leaks in attach_dev
>
> Each successful of_parse_phandle_with_args() call takes a reference to
> the clock provider node. r9a06g032_attach_dev() drops the reference
> after trying to add a managed clock, but leaks it when the clock
> belongs to a different provider or is not managed by this domain.
> The RZN1D-DB RTC, for example, also references an external clock.
>
> Drop the provider node reference on every iteration, including when
> adding a managed clock fails.
>
> Signed-off-by: XueBing Chen <chenxb_99091@126.com>

[Severity: Low]
This fixes device node reference leaks in r9a06g032_attach_dev().  Should
this include:

  Fixes: aad03a66f902 ("clk: renesas: r9a06g032: Add clock domain support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211022903.1884=
10-1-chenxb_99091@126.com?part=3D1
