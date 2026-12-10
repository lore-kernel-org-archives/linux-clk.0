Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900970;
	b=KqItzVK7XWD//Ua2X/87Hzyxjd9cSxusyaSeQdD1Ij2pR5ZTc3K+1sZM3edHMbbGOrQl
	 sZ1gZ9r4SCDxX+Oz4SkpONVvm9KBlp8VrGAEXOQhutDmT46VuKsCHw7XXTau16v3Xd24C
	 EsYpzk3hbB8nQv0oNamDGgyE0uqFcf/4GjMQ9DgEqypE0EL1PYJaSlrFCkPMWZBan9z87
	 KppwrR0ofT2RBiQ9FeZ1V3WUrjNujuWsX2rC5SjLrH4d4P3ys+U0jR/sUwUWLzpR4nn61
	 EoccyCCUqkvvgy5/ifxNRZQDk6plUVKRxjGOLuxZytFmJ9Zb6mtPniBfnrpbhbrU4VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900970;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aT25N8E+yIKiNz6uwinCpfgplw6jY6otFFlqCJOjSr8=;
	b=JztOiWMDgXAz/v1shLxu1ay7gXidwOaEcaxG6W8qLo73MJv43zQHIXX9++9iWdq2FiF3
	 EhwObyji8BqlnQfL8EiGHtdyZWgU/52LC+y+w9bQ1uzXyUPzPnT+o1MLsxh6436U1XZHi
	 Pfw0lGsBWmFGtx6lQVDGYDJs+evZMoMCatUYotphx2GPFbT9JumYvSOnDvBR5z81t5Z1+
	 MsxLddA/mO8aaHnQu7zA3MkkcDl46Yg26DNM6TuHxaEaJy9EgIqI868yC2Id2t/Pk9yAy
	 5donsUzZKSMYBGgPYtueG0ArzbwYT0ApRl4V6bjR8ejQ5dNHR9WJ84Pcq48s3V26tBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E03CQ9KX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDBB3606A33B;
	Thu, 10 Dec 2026 11:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E03CQ9KX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86C311F0092B;
	Thu, 10 Dec 2026 11:09:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796900969;
	bh=aT25N8E+yIKiNz6uwinCpfgplw6jY6otFFlqCJOjSr8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E03CQ9KXAI0BrEc3X85WfDwuj6Oqe74d8nrDGi1BUWzukiperYV95tX7g/95C8t2h
	 RCxz3KTpL1iPWzPLh1x9fHcV3u3kM75e9OFf/KGn/usEtv4XEAfl5Fpsp89V6qcqa9
	 lnsLMV+ftpOCW4vkP89zyz90qwmaL6IqzFcMNJKsJ/Vn61zKSlSTvsF/W4s5xYVYZY
	 pTYxP45/d3AwxsXJeMgRTW2MB8pCx/+zI3DX71e4lZgMg4PPfTj1aSgAdRzG/5jCaK
	 kV/u1TpoWPLaHFF018ujx89GGHrm51ZaDFX27UpY04xnAVoSTMM69/ZKGiDDReX9q4
	 Jt2wW12AH2fyQ==
Message-ID: <sashiko-outbox-260882@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] dt-bindings: clock: add Metanoia MT2824 CFG gate
 clocks
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVub8OudCBNb25pbg==?= <benoit.monin@bootlin.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-mt2824-clk-v1-2-3b9858947189@bootlin.com>
References: <20261210-mt2824-clk-v1-0-3b9858947189@bootlin.com>
 <20261210-mt2824-clk-v1-2-3b9858947189@bootlin.com>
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
Date: Thu, 10 Dec 2026 11:09:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: clock: unregistered metanoia vendor prefix in
  mt2824-cfg-clk
- [Low] dt-bindings: clock: MT2824_CLK_NR_CLKS count exported in DT ABI
  header
--

commit 457c47680030e820dc110a22285c268610b17da3
Author: Beno=C3=AEt Monin <benoit.monin@bootlin.com>

dt-bindings: clock: add Metanoia MT2824 CFG gate clocks

This commit adds the Devicetree binding schema and clock index header for
the Metanoia MT2824 CFG clock gate provider.

> diff --git a/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg-=
clk.yaml b/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg-clk.=
yaml
> new file mode 100644
> index 0000000000000..dc6f49c75a348
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg-clk.yaml

[ ... ]

> +properties:
> +  compatible:
> +    const: metanoia,mt2824-cfg-clk

[Severity: Medium]
Does the metanoia vendor prefix exist in
Documentation/devicetree/bindings/vendor-prefixes.yaml?

There is no "^metanoia,.*" entry in vendor-prefixes.yaml, which causes
make dt_binding_check to fail validation on this schema and checkpatch.pl
to warn on consumers.  A prerequisite patch registering the vendor prefix
should precede this binding.

[ ... ]

> diff --git a/include/dt-bindings/clock/metanoia,mt2824-cfg-clk.h b/includ=
e/dt-bindings/clock/metanoia,mt2824-cfg-clk.h
> new file mode 100644
> index 0000000000000..5557373b0c0ee
> --- /dev/null
> +++ b/include/dt-bindings/clock/metanoia,mt2824-cfg-clk.h

[ ... ]

> +#define MT2824_CLK_OTG		23
> +#define MT2824_CLK_MSHC		24
> +
> +#define MT2824_CLK_NR_CLKS	25

[Severity: Low]
Should MT2824_CLK_NR_CLKS be dropped from this binding header?

It is a driver-internal clock count rather than a valid clock index,
contradicting the #clock-cells description, and exporting it as part of
the stable DT ABI creates a conflict if new clocks are added later.  The
driver can derive the count privately from its gate table instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-mt2824-clk=
-v1-0-3b9858947189@bootlin.com?part=3D2
