Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755275;
	b=OKaXkn/AmKdQlvcoWIG/baldvXwG1ZHGXWKLkUonHk3pPj0zt90KvwBRybf0nMDBUCNy
	 qMtSq1sGgdOkBFISQuyP7esIEAfDfdyb8CuhQ4GcqoZewSXCuf1Kg4zujwRpbpCQDBMM4
	 EVQnczmwUp7kfsIGPsq7I9ieG5NU6Q7/gdDnIcE9Fo/KBZZGlzMlAwr0ek4Yd9wZwnAk8
	 hsnkrd8tQCOq2CH2cWnvUklbe6HCCUBjZetgE8qzn3vlFsuCc+xSP5hpSThWeFszP1BZR
	 ZskuruxWnqMQAIQQYMXRg169waxTVEwnPaB+25SF6RrIRT+trZO3gw6CHaYqwzWrneA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755275;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L7nKXS8dmbzSA+9pTWsSdA0rVolfD8VrnNeBv9W+110=;
	b=l5Jn2VBNgR9CP031iMDU4YogUNbkaqL390P8NWYFvRat5SCl1T5CCWwzOSwMNKxYfakq
	 MZXGQnzMpcCApXaZ5i93hDkRfDy4VahZkgQYhNw0BRxFzq8KvYU5DNnH4rvwXLgHKUHHp
	 zME9ofib1tA8JxCaRvN6vNL3PLitsPB4Cri2itp2yge/FS/PTnElWNrmYrEMOvLQPzbmU
	 gPp2KFSnKpcxFr5Ezj7VYxPmO5AHqfZWbxVvd31R7jTdFTnpaT/5c5pXIlTeTmeOu4Fyg
	 w9w2Hw8pXXsrLYA9NpdNrUw4Ak7omTol5+DrbAyXsrJN728pLI47CdPAVxkwHS3J14A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9DOQytM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B9A606A31D;
	Tue,  8 Dec 2026 18:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9DOQytM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A63E61F0092B;
	Tue,  8 Dec 2026 18:41:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755274;
	bh=L7nKXS8dmbzSA+9pTWsSdA0rVolfD8VrnNeBv9W+110=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q9DOQytMgiXVyD5qXop6tiha+VpFpcJzt4kQnX+7OuO4IfJQ4QkoEL33Lg2AMipOY
	 Zzli+v8skT+fYSt0z5EWWvPyifIK7SoyQaUuKWBMwfsziFm9BFyspyOO9mVOetw65I
	 4x0gRnWX+ah/ETRL6yXGzexhgsg4dIPV0kgxnjGvDePkmTi2LqgbB9w3kvKm00rdUr
	 oqB+mdpNmS7PKn1SKFnT0DaqEqY/kjYTRgSVXPfyeIcbqlmek6+xgQSIpBfZFNJPHm
	 YL54z3L/L7UrCtnw7xTOhBbUTvhxdexFA6Ps1KV5/Y2rySOTugQPaSHMiymcqGyXpV
	 ZC3YdPQ2YE+1g==
Message-ID: <sashiko-outbox-257265@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/6] dt-bindings: soc: Add Cortina Systems CS7542
 global controls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-cs7542-syscon-v7-2-94bc3b586968@gmail.com>
References: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
 <20261208-cs7542-syscon-v7-2-94bc3b586968@gmail.com>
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
Date: Tue, 08 Dec 2026 18:41:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: soc: cs7542: resource-less clock-controller
  child node
- [Low] dt-bindings: soc: cs7542: out-of-order required list in syscon
  schema
--

commit 3c4c00658423a29003cbfd86e856533713812b66
Author: Fil Dunsky <filipp.dunsky@gmail.com>

dt-bindings: soc: Add Cortina Systems CS7542 global controls

This commit adds Device Tree binding schemas and header constants for the
Cortina Systems CS7542 syscon, clock controller, and reset lines.

> diff --git a/Documentation/devicetree/bindings/soc/cortina/cortina,cs7542=
-syscon.yaml b/Documentation/devicetree/bindings/soc/cortina/cortina,cs7542=
-syscon.yaml
> new file mode 100644
> index 0000000000000..427c0311974a0
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/soc/cortina/cortina,cs7542-syscon=
.yaml

[ ... ]

> +  "#reset-cells":
> +    const: 1
> +
> +  clock-controller:
> +    type: object
> +    $ref: /schemas/clock/cortina,cs7542-clock.yaml#

[Severity: Medium]
Does clock-controller need to be a separate child node and schema?

cortina,cs7542-clock.yaml defines no DT resources of its own (no reg,
clocks, interrupts, or subnodes), and the parent syscon node already
exposes #reset-cells directly.
Documentation/devicetree/bindings/writing-bindings.rst says not to add
child nodes just to instantiate drivers when a single node can provide
both clocks and resets (as cortina,gemini-syscon does).

Merging this child node would lock in a redundant DT ABI that forces
consumers to reference a separate clock-controller phandle instead of
the syscon node.  Dropping cortina,cs7542-clock.yaml and exposing
#clock-cells directly on cortina,cs7542-syscon would avoid that.

> +
> +  pinctrl:
> +    type: object
> +    $ref: /schemas/pinctrl/cortina,cs7542-pinctrl.yaml#
> +
> +required:
> +  - compatible
> +  - reg
> +  - clock-controller
> +  - "#reset-cells"
> +  - pinctrl

[Severity: Low]
Should "#reset-cells" appear before clock-controller in required to match
the order in properties and examples?

Documentation/devicetree/bindings/writing-schema.rst asks for entries in
properties and required to use the same order, with standard properties
before child nodes.  Placing "#reset-cells" (and "#clock-cells" if
clock-controller is folded into the syscon node) ahead of the child nodes
would keep them aligned.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-cs7542-sys=
con-v7-0-94bc3b586968@gmail.com?part=3D2
