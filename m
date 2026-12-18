Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587650;
	b=IIH+t/l4HrjQ1vN9M+TwehsNqDGVmUQm3cWSabZbb8H9joAqsXjv+f2ZBdGgkag4eGCX
	 UVhOgFvj6od+kw5zvdp8UqILE4hb0mUqf19MY1cgXaeAoBGSNLy25bvHg1+O7WjwKeUZP
	 lM6tYjlrfLoRj0/IYdaqQ2T0DF6MiBa4rkRE2moBVw4niQkHwK3lPV5in65ncczDU8kWI
	 +/B9Psk+Whk+TPg/EnN2vRYahDt9H+Pz8qps8SXwp397yyOD7P5BN9ZlfEtcP0/+USA9u
	 cY0tBdS7C2bJF0ZmP4UNd83+GTph9qWNfhSeFm8qEz349LtVMf8K9WlyHW8LmLz/fFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587650;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yfnQpqLDuYuowExeCyxgxOJ4kcZ9q8ojGEyqXXy7gSo=;
	b=lF9rQiwCWK1DroF1nF5Z1aOI0h4BM9xLAR5Kjvbye9E9+AXsUPPRNqYbmGFYqe4NYW/0
	 +LIY9gSZBbn8GqL/LapOvdue0KrE4Vtu2MYb5+p91OU/iIIuIDB2A0nXkYztGyHE64ywr
	 24O9+uXbr9R3ZBxNzDEEpuAdE/Rs1cP3RHJutnPIGBehx+ojN7eyNypWkruGCLUEsmzeg
	 WIcQjnyqxGkEi7InkQzybVtC2xEDl/Te5uCh9HIROR4k9PfF7g+DRlonRff5oNRB7OQA3
	 tzX1Amiob21qIQAuiALO5oV0/Yge4HmJhHL2IA5CHTR4uGCCFJIyE62Vzp2PbgPdUvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJxw2w7q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61BFD606A682;
	Fri, 18 Dec 2026 09:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJxw2w7q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF4E31F000DA;
	Fri, 18 Dec 2026 09:54:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587650;
	bh=yfnQpqLDuYuowExeCyxgxOJ4kcZ9q8ojGEyqXXy7gSo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UJxw2w7qtrwzFNBo1F7lAZM23VltF8vL6y5kbv8oyJWMWSLJunwROWUDd2QJj9o45
	 1+9JQ1ZZRbOW4hLMMMzbI628Enhnhyc//7cUfDlaGwGVbReazR7z4CL3vNfARM3FTk
	 vqSXke9yQqQZqRg4j3klUOkGcXwYYECqbu69NPh0gDQIJ3F05CjLBpCEA6Bye+vI/z
	 SzV/yAkGU3cx6JzTwJU9dm+TENr3cDpR8K9lJMpEU6mpWFJO/l7GUpcJ91aix/yYbX
	 Od3yN3YJyUmz2f0pZKQ+WPvkD/dy4N+DJLUO4OYINSYFyewGld9rUkV5SefocI2Y8W
	 tGu1m2bkZqaEA==
Message-ID: <sashiko-outbox-277243@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] dt-bindings: clock: add Metanoia MT2824 PLL
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVub8OudCBNb25pbg==?= <benoit.monin@bootlin.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261218-mt2824-clk-v4-1-e0b6d7f79c2f@bootlin.com>
References: <20261218-mt2824-clk-v4-0-e0b6d7f79c2f@bootlin.com>
 <20261218-mt2824-clk-v4-1-e0b6d7f79c2f@bootlin.com>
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
Date: Fri, 18 Dec 2026 09:54:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: clock: unregistered metanoia vendor prefix in
  mt2824-pll
--

commit 446240f2eb2af8adb0c2aab9e6f538ec048a2550
Author: Beno=C3=AEt Monin <benoit.monin@bootlin.com>

dt-bindings: clock: add Metanoia MT2824 PLL

This commit adds the Devicetree binding schema and clock index header for
the Metanoia MT2824 PLL clock controller.

> diff --git a/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.=
yaml b/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.yaml
> new file mode 100644
> index 0000000000000..27ad9b8fcb3b9
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.yaml
> @@ -0,0 +1,51 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: metanoia,mt2824-pll

[Severity: Medium]
Is the metanoia vendor prefix missing from
Documentation/devicetree/bindings/vendor-prefixes.yaml?

Without a "^metanoia,.*" entry in vendor-prefixes.yaml, make
dt_binding_check fails validation on this schema and its example node.
A prerequisite patch adding the metanoia prefix to vendor-prefixes.yaml
is needed before introducing this binding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-mt2824-clk=
-v4-0-e0b6d7f79c2f@bootlin.com?part=3D1
