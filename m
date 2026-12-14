Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233088;
	b=Jr3sQ/0wM8G/qkt7ymTSPFKxiFTb3pbgRTDXdOt3LXWiUvqqn5Hg9SNersn4jU68QJJB
	 NkgFJaKsIxoGXqBs28ac9DHQe6qwQ9juqpRy2laAY84MrOIdaH305XwIePlLwMGXy0Ki0
	 WF2G5iAuJGbwfa/U5rgxPxCIRFI/EkfdZoH9cITm8FJeu707XibK5I5AXtD1B9MUthiJ9
	 4fV6srKJZooYY98A4O/yu0WyBrk6wXM+eCguDbdjRvnt5X0QMdKgLvGk2s8Y8h0nfA2la
	 bfuVmwlCNcc2l+g6E3axD7FFlvAwLwkLDvZtkpzSqzBGFwfDe5rl+xSRfPuIQHeVvpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233088;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1kcw6fH1n/4btRIH2WQMAv0UbsSRUpxD2dmOBRj5bpw=;
	b=v9nywchFfLf6s7l6qweICxefC53jucgcNBQSzcacN8ujxmGOiL5HcWLAQTF5IDru6VGI
	 uhQoEN2Ea9Fh2qUxlBX4XLni4ngP1zP3YO0wsFTENDpRpzsbFsrGVZP3JCwSAJLWnx3Dw
	 JYquO61Xy+HNKh18+T8LqatFtkwEuPfc0a/Jfdeg7FMRBiG6Hi0ReGvgw5rljvQ+nYj13
	 gHprHSUwp6btawEqBISf06Wb8pT9241QavJQSuLmrbyN8uKuc7mbQt0lN1e0jv33U2dYs
	 rp4b6Ac/FN7ICdrjjBHhwo3OUj+ORdHU4dzaqXWopqOO1BoUcCsuwa+ZrPzRTBfkHYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4BroJYP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E2D6606A31D;
	Mon, 14 Dec 2026 07:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4BroJYP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81D3D1F01563;
	Mon, 14 Dec 2026 07:24:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233087;
	bh=1kcw6fH1n/4btRIH2WQMAv0UbsSRUpxD2dmOBRj5bpw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I4BroJYPWNx/5LsVQSAXDlTbm2kli6xu6xwlOKZ+6xLkjQzTGE81b+3zxzb0AFgja
	 Zz0BAydi20o9sV31WrgepRpkZwPA3g30tRN9EFSf1enGWxW3/w+nDvLWgfQuqDZ0V6
	 5HStFTYj256tg0n3sv9HkkS6b1XvjCU5Ftofhh/TMm7NrcSK9NQ8kEHvHZvivz9hdr
	 6t1p6n+2JF+g+eIge5Dv7bYQsmLbM71fyXu/AJ0HuQi5GELVDilC9o+GN651iFqimA
	 JrMkBUeki7jMAyzD6Bi2s2TYGZjqqZmoQWorHTM6vuYLeavvp3MF2dwJfZvNuA/phH
	 zN2o8bfvWU2KA==
Message-ID: <sashiko-outbox-267974@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] dt-bindings: clock: qcom: document the Camano
 Global Clock Controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aditya Choudhury" <mail@inferno0230.in>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-camano-clk-v1-1-46819cc1f5fb@inferno0230.in>
References: <20261214-camano-clk-v1-0-46819cc1f5fb@inferno0230.in>
 <20261214-camano-clk-v1-1-46819cc1f5fb@inferno0230.in>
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
Date: Mon, 14 Dec 2026 07:24:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: clock: qcom: duplicate schema of
  qcom,sm8550-gcc.yaml
--

commit bf1a99fb13fa0a40471cc8097edf67782e696fd3
Author: Aditya Choudhury <mail@inferno0230.in>

dt-bindings: clock: qcom: document the Camano Global Clock Controller

This commit adds the devicetree binding schema and clock, reset, and
power-domain ID header for the Qualcomm Camano Global Clock Controller.

> diff --git a/Documentation/devicetree/bindings/clock/qcom,camano-gcc.yaml=
 b/Documentation/devicetree/bindings/clock/qcom,camano-gcc.yaml
> new file mode 100644
> index 0000000000000..c5f76735c1179
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/qcom,camano-gcc.yaml

[ ... ]

> +properties:
> +  compatible:
> +    const: qcom,camano-gcc
> +
> +  clocks:
> +    items:
> +      - description: Board XO source
> +      - description: Sleep clock source
> +      - description: PCIE 0 Pipe clock source
> +      - description: PCIE 1 Pipe clock source
> +      - description: PCIE 1 Phy Auxiliary clock source
> +      - description: UFS Phy Rx symbol 0 clock source
> +      - description: UFS Phy Rx symbol 1 clock source
> +      - description: UFS Phy Tx symbol 0 clock source
> +      - description: USB3 Phy wrapper pipe clock source
> +
> +  power-domains:
> +    items:
> +      - description: CX power domain
> +
> +required:
> +  - compatible
> +  - clocks
> +  - power-domains
> +  - '#power-domain-cells'
> +
> +allOf:
> +  - $ref: qcom,gcc.yaml#
> +
> +unevaluatedProperties: false

[Severity: Low]
Can qcom,camano-gcc be added to
Documentation/devicetree/bindings/clock/qcom,sm8550-gcc.yaml instead of
adding a new schema file?

The clocks, power-domains, required list, and qcom,gcc.yaml reference are
identical to qcom,sm8550-gcc.yaml, so adding it to a compatible enum there
needs no conditionals and avoids a duplicate schema, as in 0e094dd19e04
("dt-bindings: clock: qcom,sm6375-gcc: Merge SM7150 into SM6375").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-camano-clk=
-v1-0-46819cc1f5fb@inferno0230.in?part=3D1
