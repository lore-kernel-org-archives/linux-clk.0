Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417669;
	b=SlMsgPLNrvSxMRVBp07NqMeAq41sIETj4M+htS8OiW6NmjuoBmNRGa7VgIl2ToB4Oxmx
	 HNZZJSfqLMCSZtjpYSATBRK5+z/XxzLbznf9c4GPUTMt1Bm5C3xGJFaqV/wDEm6cJSM0q
	 YqQfh1LXpmayYD1TuR8LxASTDAVxfzseS4l8XkkWZqO8EkFnEKorEPl8TSi4swW+n1Bk1
	 peYqkHqCEXXdBZ/YqFxqmWFI6iSmSslJPS7LIFpm7ocaXhb0lootdairw4Qrw/tyHwWk1
	 ttO8VugIA8UU2mg9apiE+j6W+HAhQNJ5bC/HRCxoQ7sPw4ZT7h4i6La7DVHg9toZmgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417669;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CRG7oXtZM/K9RND5nJW8pu7iX9Whx0kbIUG/FTAE6Xo=;
	b=YMF/tssi2ibw0gp1OwpNQE/NnLBYp1lGAx3CK1g2IwtAIAy3MRAV3ROox/QOuUcGLm3v
	 g6jGYrFYjSeLwUUR3XjezpklSnVTAUf7DaqEpMO11xfAw2afZK6/hebl58h1dFLMkp13W
	 +UvV7wNjvNrkl+Gd3Ep16WJIW/LjqKXdSoM9YPwPiQx6DLl8ViXYFqzlOl2jd3zzaXabp
	 1+T7BfkanNW49ZNEKzqytrt7w1p3zqa752zHy1V2hAI3OG2FYrxfExraqaO6L9LMrn8XL
	 8fdMv52e7261QFQO3nxLgVZpORx8G0zDST/pMCKa3sa0bux4PneNQpqd4zR+0g8gVkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAWzBnlq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A319606A322;
	Wed, 16 Dec 2026 10:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAWzBnlq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBEC01F01562;
	Wed, 16 Dec 2026 10:41:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417669;
	bh=CRG7oXtZM/K9RND5nJW8pu7iX9Whx0kbIUG/FTAE6Xo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AAWzBnlqdnM4Hr+gmWqOmy3XASdMwU6ujsBRbe1z9KETDRKhEQHru+LvU0smqtIW7
	 mbD1DmPy/qc8WwRju4MzTmU3WhMO0HXQhRwu+bGbZG548cbSmzIIbAT2NZIz11Fvoe
	 LHFujWC7hH4OcOc2TEhQmE/dvrXIOjcCCsYi9j4OMzhBG/nUKyEjvYZAUVcMiyAB9j
	 nFl3YjBWyqFxymyGOBVq3pN5W/G0ZpcJs6qBRlHjZBvcDBxGdevPiuznZfevu3RLBz
	 +Ic6pw74H7AjtcE0okDsfUqZFWokWOuMSyO1D1xS5H+lPF0jPauZtmciJiC10J0zmP
	 bWH8M3xptWZdA==
Message-ID: <sashiko-outbox-272776@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/4] dt-bindings: clock: add Metanoia MT2824 PLL
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVub8OudCBNb25pbg==?= <benoit.monin@bootlin.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-mt2824-clk-v3-1-676473df6f0c@bootlin.com>
References: <20261216-mt2824-clk-v3-0-676473df6f0c@bootlin.com>
 <20261216-mt2824-clk-v3-1-676473df6f0c@bootlin.com>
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
Date: Wed, 16 Dec 2026 10:41:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: clock: unregistered metanoia vendor prefix in
  mt2824-pll
--

commit f2c7c2eb419399761f49c045a0c3023b598e49da
Author: Beno=C3=AEt Monin <benoit.monin@bootlin.com>

dt-bindings: clock: add Metanoia MT2824 PLL

This commit adds the devicetree binding schema and clock index header for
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

Neither this commit nor the rest of the series registers "^metanoia,.*", so
make dt_binding_check fails schema validation on this binding and its
example node.  Adding a prerequisite patch to register the metanoia prefix
in vendor-prefixes.yaml would fix this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-mt2824-clk=
-v3-0-676473df6f0c@bootlin.com?part=3D1
