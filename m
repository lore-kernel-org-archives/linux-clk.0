Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891734;
	b=dCj4Zq06Grw4Pyil5crGiTRFZ6gKBczamxeprJDnip38LoaX3pgvKHGG9PZEBXOZO5l+
	 o0Qx57VOVqYdfjdkufvIIBK00qVr4eCiHcRpDiDEIXfwngwo+z1Mrl+RnfQSEsZDTS5K7
	 JWobFa0ZZNWKkdQ5OvY20Jj7uAJUafJubNG4FHaCSFKBK5DzamWf6VgdESq0mL2RlPCnU
	 VHmSljdbMyvU1nJU7XKVw4m1uaMEKTteLUf7zHesRYGTMt0X5XxWTPytW5ryI03EdW9SE
	 X4/Uc0p9TbJb214IvTDYsl1hDncL6+Ia/IG5JUXyrjLjYwru3OpgWnfDGaNTfIWa4tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891734;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z4Z9Rv8pkZrImoF8zppD8Qh4uJvwV98noi6x0Js57Og=;
	b=fuAcNPMliogctWx7QwxwhTRtlRXVna1fl1FVMrWQQHRqyVQJQI9y/n3zJM57R+z5n80R
	 FDjUkZG8BDjb6Vx86aqd/YFzbziyYRt+53oSyC8qruB5rQ9WCPi3IV3LlCALInSlmdqXU
	 5w38k3W5N27tYUHVC8JMpvbBIwJXjEPujVgTanhxNmNDzRjAly+AwSShCtifWCsGSK8ZD
	 bii68pLeD+Obaq8RTqU63PdfNp556rr7UYKvxQKn773f1phgdwKsXmLcL9EGRDKUsc3/T
	 DmXUriGpx0gTZvhoEkyPaBDjwW5a3DPlNQnI/BF3MqzNkvd6WSZeidaKoI0gHqKtnDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bjE1uBvn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C639606A31A;
	Thu, 10 Dec 2026 08:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bjE1uBvn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19BF91F00936;
	Thu, 10 Dec 2026 08:35:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891734;
	bh=Z4Z9Rv8pkZrImoF8zppD8Qh4uJvwV98noi6x0Js57Og=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bjE1uBvnJQeA44t61rLvmURMfjdnqY7NqXidg7ajIQO3g2cdl9cbZdJjGDTsRmd5L
	 vwAEKuYoMZF1ADkT702YXQBvvSi0tfv099dEWmHJd4VE6Yc1+NXUpA6lBR+iz/x5AZ
	 Jyo5vDUg8Ko/odp9nnpAfC4c3d4FRPN03Hz3sIKwcJuaysc9f7b1frQ2cjTtwXsRUM
	 ojPzChwdguya/bDCU1jJIYN1yvjDXYKcFdfPdlFJcAW+mSNUfwMIasyt/nvKx105NO
	 nLM4tVTOU68fnzfoOLznJzZ4Di6mCJOK2GLODSi1myCCad8Q49lDUUzY++M93O2qIl
	 3jO9lcOvSAg1w==
Message-ID: <sashiko-outbox-260538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: clock: add the MStar M7642 eMMC PLL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210082710.7-2-emfox@debian.org>
References: <20261210082710.7-1-emfox@debian.org>
 <20261210082710.7-2-emfox@debian.org>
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
Date: Thu, 10 Dec 2026 08:35:33 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dt-bindings: clock: carving CLKGEN0 gate register into eMMC
  PLL reg ABI
- [Low] dt-bindings: clock: binding description references OS driver
  policy
- [Low] dt-bindings: clock: example includes unrelated fixed-clock
  provider node
- [Low] dt-bindings: clock: non-generic node name emmc-pll used in
  example
--

commit a305783976fddd03d8e10b2ddc58169879210a20
Author: Emfox Zhou <emfox@debian.org>

dt-bindings: clock: add the MStar M7642 eMMC PLL

This commit adds a Devicetree binding schema for the MStar M7642 eMMC PLL
clock provider and registers it in MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/clock/mstar,m7642-emmc-pll=
.yaml b/Documentation/devicetree/bindings/clock/mstar,m7642-emmc-pll.yaml
> new file mode 100644
> index 0000000000000..03da95b40ba74
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/mstar,m7642-emmc-pll.yaml

[ ... ]

> +description: |
> +  The eMMC PLL on the MStar M7642 (sold by MediaTek as the MT9652).
> +
> +  The block has no continuous frequency control: it is programmed from a
> +  table of enumerated settings, each an integer part, a 16-bit fractional
> +  part and a post divider.  Only the rates present in that table are
> +  accepted by the driver.

[Severity: Low]
Should this drop the reference to what the driver accepts?
Documentation/devicetree/bindings/writing-bindings.rst asks bindings to
describe only the hardware rather than OS or driver behavior.

[ ... ]

> +  reg:
> +    items:
> +      - description: eMMC PLL programming registers
> +      - description: clock gate for the eMMC PLL in CLKGEN0
> +
> +  reg-names:
> +    items:
> +      - const: pll
> +      - const: gate

[Severity: Medium]
Does carving the 4-byte CLKGEN0 gate register (0x1f201790 size 0x4 in the
example) directly into this node's reg property create an overlapping MMIO
binding ABI?

Once CLKGEN0 is added as its own Devicetree node, its register bank will
overlap that window, causing resource and ioremap collisions (-EBUSY) at
probe time and unsynchronized read-modify-write races with other CLKGEN0
clock controls.

Model CLKGEN0 as its own clock-controller node with the eMMC PLL as a
parent clock, or expose it as a syscon referenced via a phandle so CLKGEN0
retains ownership of its MMIO range and serializes register accesses.

[ ... ]

> +examples:
> +  - |
> +    xtal: oscillator {
> +        compatible =3D "fixed-clock";
> +        #clock-cells =3D <0>;
> +        clock-frequency =3D <12000000>;
> +    };

[Severity: Low]
Can this fixed-clock node be dropped from the example?  Examples should
only illustrate this binding and leave phandles like <&xtal> unresolved
per writing-schema.rst, and "oscillator" is also deprecated under
fixed-clock.yaml.

> +
> +    emmc-pll@1f247e00 {

[Severity: Low]
Would a generic device-class node name such as clock-controller@1f247e00
(or clock@1f247e00) fit writing-bindings.rst better than emmc-pll?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210082710.7-1-=
emfox@debian.org?part=3D1
