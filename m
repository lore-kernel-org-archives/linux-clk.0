Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750900;
	b=ZNd8tZR7pHqsavf8zxuzV+z1w/1h1DR8LhZT4wbh37QrnqAwDVZgrhAc/BmTy3ltFHR9
	 xsEemHsuHyOfGeOnMrwh7bO11pCCyvZD0mXEVsOmtpN+kQ5bzEfhJ4GU6KkUnB1gPN6dm
	 uBmsAe99N2O9V5KxJV+8YIuwxlYO+YFb1r8j8JCMr49DCiseDoyGUebD1k6Z+c+VBRq0K
	 HmweROTJ3K8kmZZyRdFAxGCTwX17stjkivsU6f/XAFwB9BY+gk7yYh3XZYngg3IrSqYO1
	 yT0kdOW92cCdTMX7mIB9MZOT77lLtR77cbQXvFzlpm8TEI6PJJGt5OuWQWzvmWd2w+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750900;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qQ0yp6+7Iqhfl7Hgbd1wrKH7yUzu02+On46LpE27qDo=;
	b=ec7yCFoBcCJRcUr3V3NY28NkN1f8V9KD0FcWPWtV995I5y5IpuRLRLEzFkjADmK9elza
	 dIyCOepGKqlg5TmSwu0R3KOZAvm+EgTKzcaMCTB+HqyV1bZiFOSUY59J6h93uwAuHi+Lu
	 wlQachfyKtRagECDBuuOSLYC20TUqygTfcLLBMjf/wwLBcA9xdedpFvMNt1iNdmvlY95V
	 6YoGSouhhD+aeFa/v5SMFr4ktlW0ozD8Wl8zJlNmdvZpz3pdMbjhF16SZaBhyb99FOvnY
	 qeW7vNjr38C7yekWbtI+Jqu0kYgQiEhBRuK3pjj5hvhg2ck4gKSFrehE9oJOFJtE3qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iUbYm0CX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05E8606A33E;
	Tue,  8 Dec 2026 17:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iUbYm0CX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D1941F00A12;
	Tue,  8 Dec 2026 17:28:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796750900;
	bh=qQ0yp6+7Iqhfl7Hgbd1wrKH7yUzu02+On46LpE27qDo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iUbYm0CXcJyfdVyyTaUW9EPBuczVDvB9po+VM8z9R3ariPEkzcWaUhBawh4TPISjO
	 Ef1j6+I49i4RgthtUD5+JcHizoWIOV1fsNiCnqF2tksJ0JoxGqSGOczwHCGkBSiVjs
	 nUA+AzpGD7b6hZCybaOjd7lDFA1Zu88lFtV1tqeSIv/97L8DmAxY2vT2vB0iBYTIZs
	 7RIbzdsmlXsHOAHsQchBWDFuymNCOwyQc8QFLxwoq6j9IxoSHGj8UMeliAdhcbK1M4
	 GAA5EF++/1JmZD5blIx2EFxaWRVZmAp57/3upFnYiu28vw4kCmRe6Gg2vHLPPP7odR
	 Ms3Zx9TqTNkwQ==
Message-ID: <sashiko-outbox-257171@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] dt-bindings: clock: Add X2600 CGU support
Reply-To: sashiko-reviews@lists.linux.dev
To: "H. Nikolaus Schaller" <hns@goldelico.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <4aec2f0d6da08dedba08a5f588607b4ec814a1e3.1796750490.git.hns@goldelico.com>
References: <cover.1796750490.git.hns@goldelico.com>
 <4aec2f0d6da08dedba08a5f588607b4ec814a1e3.1796750490.git.hns@goldelico.com>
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
Date: Tue, 08 Dec 2026 17:28:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: clock: C99 // comment on macro in
  ingenic,x2600-cgu.h
--

commit 38d5e1e3e76c6fa0dcdfc9c7d0ee977f7e9dd183
Author: H. Nikolaus Schaller <hns@goldelico.com>

dt-bindings: clock: Add X2600 CGU support

This commit adds the Ingenic X2600 CGU compatible string and clock
requirements to ingenic,cgu.yaml and introduces the X2600 clock ID
header.

> diff --git a/include/dt-bindings/clock/ingenic,x2600-cgu.h b/include/dt-b=
indings/clock/ingenic,x2600-cgu.h
> new file mode 100644
> index 0000000000000..ea9d3abe6fc51
> --- /dev/null
> +++ b/include/dt-bindings/clock/ingenic,x2600-cgu.h

[ ... ]

> +#define X2600_CLK_GATE_NFI		54
> +#define X2600_CLK_GATE_PDMA		55	// DMAC0
> +#define X2600_CLK_GATE_DMAC1		56

[Severity: Low]
Should this use /* DMAC0 */ instead of a C99 // comment?  checkpatch.pl
flags // comments in headers as an error, and in strict C89 builds the
trailing // DMAC0 becomes part of the X2600_CLK_GATE_PDMA macro expansion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796750490.gi=
t.hns@goldelico.com?part=3D3
