Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418060;
	b=Nbz4M7LKbGlIXMnsJg/lWQe0gmRlz2vic8f9jQ6MrwBkVoKqR6qkivo00krdLDRVKdSx
	 6c5aQfzv3pSHq4+MWFEKERH6l1WPtyq+RvQ2eK9zOVxY8SRrcgxj6mFT54364AGNTBbvt
	 ZlUJ/QwZPdZgf5RsyeSoxf4xk8kELHSlR4eo2wuF9/1cbO3M0MiO91GqPnCcTlKjUeirR
	 /fodUjbLfJ7PNcKrY3mJE028QDssAlIYilpe12YpO9SVYNIk10eGpZxleCFQ+vL6F+Mxq
	 T2o71YbrJj8BrtT3ax5S99t0g8yW79IQ1HyspRQkXPN4qkGKLVdjZ94lhMduot5wcTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418060;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jYqkgfMbSi0Agz3s7yxbTXB5qZtRx4lgnlhWPr28J0U=;
	b=CRUDzfQpOWCaue7PUXQtDuJSyg8A0VaEQ+vN9r0B4d90dudUFZKNLPKWbNL4qFysReCU
	 WKfK4UX7VNrE3rdLqHNBdVnCmhasjCDgf1ppukgJCY31vHTmaHO6cbDhv/cMoi4ajkmpv
	 O8n0Uapyy94QkVu3gVgTaDYMReeNd4/SZq1YhDeVipRFduODxPJuv9KxsTlN1hUlIWo4L
	 W8mk29FEDU/AwpPnFmFsHV4RFSqLtgCpxW0AUxI7vD0fpnOPl7qGf4/qwoAIwS3JqK1PU
	 sMcg+RgJj5ILvcbWUYaDsUdmcOdxfrtrFTPSEp5SHje90OpyCg0+sXffSuezReOIM5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Remzub33;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C370D606A324;
	Wed, 16 Dec 2026 10:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Remzub33
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F4631F01562;
	Wed, 16 Dec 2026 10:47:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418060;
	bh=jYqkgfMbSi0Agz3s7yxbTXB5qZtRx4lgnlhWPr28J0U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Remzub33fWfUZ7RU4sFDxMpeYFTEh7vxh9AUr7KATnx3yGmejXNeN5vv+sAED1ffV
	 pTYyL5Z6v5j2g/tLTRvs2CiBnSxLf7znZxQ2YFwP0vVxiL7TKJfBOyAp7yWLqmKOyo
	 lwpY60UG+Tg2se1r3Et2p7hlZsOg3oOqxmdgSnnbG0Q4yJoW9yh0HkPK9IfDtBLUmB
	 5RSzcavHvYH5pbWz7t0BxMSbZQFVPcHdJe6wl31PmwJimsdRSQCGRzfkI1CiorMY+O
	 tzh8VKAquuPMfouofBSCvmjPSV6b78zMSwblHvHXW2A8nxY4c7mz7pWLrl8oLwJafV
	 3U8LupsWlnOUw==
Message-ID: <sashiko-outbox-272789@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/4] dt-bindings: clock: add Metanoia MT2824 CFG
 system controller
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVub8OudCBNb25pbg==?= <benoit.monin@bootlin.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-mt2824-clk-v3-2-676473df6f0c@bootlin.com>
References: <20261216-mt2824-clk-v3-0-676473df6f0c@bootlin.com>
 <20261216-mt2824-clk-v3-2-676473df6f0c@bootlin.com>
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
Date: Wed, 16 Dec 2026 10:47:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: clock: unregistered metanoia vendor prefix in
  mt2824-cfg.yaml
--

commit 81443da356ca6609bc7a3ba80047ea00ad5c076c
Author: Beno=C3=AEt Monin <benoit.monin@bootlin.com>

dt-bindings: clock: add Metanoia MT2824 CFG system controller

This commit adds the devicetree binding schema and clock ID header for the
Metanoia MT2824 CFG system controller and its peripheral clock gates.

> diff --git a/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg.=
yaml b/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg.yaml
> new file mode 100644
> index 0000000000000..e77da5460de87
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg.yaml
> @@ -0,0 +1,62 @@

[ ... ]

> +properties:
> +  compatible:
> +    items:
> +      - const: metanoia,mt2824-cfg
> +      - const: syscon

[Severity: Medium]
Is the metanoia vendor prefix missing from
Documentation/devicetree/bindings/vendor-prefixes.yaml?

Without a ^metanoia,.* entry in vendor-prefixes.yaml, make dt_binding_check
fails vendor-prefix validation on this schema and scripts/checkpatch.pl
warns on any DTS or driver referencing metanoia,mt2824-cfg.  Adding the
vendor prefix in a prerequisite patch would resolve this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-mt2824-clk=
-v3-0-676473df6f0c@bootlin.com?part=3D2
