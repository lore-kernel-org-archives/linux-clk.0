Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587759;
	b=JPh2LtQ3BiLVEKU4lJqeWPAEhsVWbNOHbRc10piOHcNoFmNlgwnwI3y5pk2MpdZj304c
	 L37/v0TDN0dS8pq0bpGj6yH6tbBQnlhPEbvthXM9S+YZ1JdpnUJXHaNh6sWYkCyhjHYUW
	 2iKuxVcuYEl70/PrZlMmeX2m0KPjNA4iSBoJ09fKGNOBp2hgsDDzRACmqbdaFdaFmrgcQ
	 +go0Q+RGDT6SK0rQ4Xwjj4dxZL2UIP8Rc0NPXkwaZaAd+rZWKgt+gt4jFXUVdB/7UiO22
	 xLyenxK6YukrAygBcWXIOao2KVI41gj6pmPq+Kje/Tjr4CS1FIqzSsYmzQK6VH9lOqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587759;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sbgXapslybC/G3eo/o/6jxQz7KdksQZ/khCAHwFyNhA=;
	b=vUpsxTzIKW9HItroqrS85NqVrW9S9aPt+SCMJDKmxkOHWFiWwrsDxjT6w3F3vLRj8cj2
	 zWstHD1fqvXjrp5fkXRoxOklYJxDJ9F/sdDUEyB+2j9AvuqFzEjoP7jyv9ZCF+9FOVceC
	 cCRDyVP+v5x2ZQdoL8A8AfygLcGJ8OgsXRlF4HYTPPrTMflksWmvFBW0lcWHBPHSdxesj
	 4whLqncP9sUXYpySn6Ulmt5y+4ZIoPxJOwCS8ArAJ3RzcxaoWCfqAh9sQB/HYpXwLnBMM
	 9PMuvp77g5SRu6M9MYhfJJpbY2L7a39BhTTT03POFC5LB1HaK3C+aha5Qjd/+1geTYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHWnVw9y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A9CE606A333;
	Fri, 18 Dec 2026 09:55:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHWnVw9y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61E471F000D9;
	Fri, 18 Dec 2026 09:55:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587758;
	bh=sbgXapslybC/G3eo/o/6jxQz7KdksQZ/khCAHwFyNhA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iHWnVw9yogQTvuTYfkB3+05Sqlap0eB/WUjyXHSpEedA/5UB+p5zKFgQXrbY6oDMU
	 Ztxr0HDoYa72J+F0Z+uIrgoVGcpXH55jIrmGsPDxLOqmYeb+BlXZoztCoq3KNzATYu
	 qxXMeniuyFVLXuL2aheHQAoXtDo7OIDOeVNHNfTvowdq+zNjvtBYuTyXcHgH4xTosN
	 m4kdepeKnFkF+ktF02YT+B6qbP+Mi8fkLxSujm9tlwT/U9pvKydAJ3xzZeM6oJk4wJ
	 it9AKNf6cYNshoY7cWJdeoJk8JSUqUUzNl/VGkbARHODCKg7I2vlmS+uzcyzR0wQ77
	 dwlDBDYfStJAw==
Message-ID: <sashiko-outbox-277246@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] dt-bindings: mfd: add Metanoia MT2824 CFG system
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVub8OudCBNb25pbg==?= <benoit.monin@bootlin.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261218-mt2824-clk-v4-2-e0b6d7f79c2f@bootlin.com>
References: <20261218-mt2824-clk-v4-0-e0b6d7f79c2f@bootlin.com>
 <20261218-mt2824-clk-v4-2-e0b6d7f79c2f@bootlin.com>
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
Date: Fri, 18 Dec 2026 09:55:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: mfd: metanoia vendor prefix missing from
  vendor-prefixes.yaml
--

commit bff1a7fb9212ab739700ddcaea4759e1fe826dc3
Author: Beno=C3=AEt Monin <benoit.monin@bootlin.com>

dt-bindings: mfd: add Metanoia MT2824 CFG system controller

This commit adds the devicetree binding and clock ID header for the
Metanoia MT2824 CFG system controller.

> diff --git a/Documentation/devicetree/bindings/mfd/metanoia,mt2824-cfg.ya=
ml b/Documentation/devicetree/bindings/mfd/metanoia,mt2824-cfg.yaml
> new file mode 100644
> index 0000000000000..3289040537e93
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mfd/metanoia,mt2824-cfg.yaml

[ ... ]

> +properties:
> +  compatible:
> +    items:
> +      - const: metanoia,mt2824-cfg
> +      - const: syscon

[Severity: Medium]
Is the metanoia vendor prefix missing from
Documentation/devicetree/bindings/vendor-prefixes.yaml?

Without a "^metanoia,.*" entry registered in vendor-prefixes.yaml,
make dt_binding_check fails validation on this binding and
scripts/checkpatch.pl warns about an undocumented DT vendor prefix.
Adding the vendor prefix in a prerequisite patch would fix this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-mt2824-clk=
-v4-0-e0b6d7f79c2f@bootlin.com?part=3D2
