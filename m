Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797806344;
	b=HHyyP7XcNK6A3YXtknkHh3JgpQwlqujJqWaUyNv9q+4v4nR0Ily9x3mqRhJ9RkL6a2kF
	 DgUJxywW2Afj9Yc8FwXj/TQwEIRUk0C5ZA6y4HRGcGyJ5grSVZ8rVf0dMkFQRNdfvJA9D
	 TiVgC7Y3sRDvEsLnL8HFxB60nAvjOKpvKARnPhJzdnCWUnLH+zVU/lhb+9TQx8mD9VakN
	 To9oiZwVbP4hwLppqaP1fIUboT+Bzn00Q2LpFwWoG59oKLURvxWM0VvdnBnHccRmOj7yL
	 8bg28abcKkrJuk7E9n80v1a3bF8lZADJ4alJI82ozapzhu9goDlMquEyDIGJhxgAPew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806344;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=97xnmVme3VdwCrNTRMMhJ9yEpGpL9oS4hVsFu1Vj1Co=;
	b=iPpwcCD2oeIkHXB0Mp8YQIaii+h+fP1pjGKgPj/Z5vdQpIfJodwfst4wyZ27qhwMmPsl
	 HCYWMo9YNyt9MtWIgn/nR18qi1lfNb2y8ognShQo3AuZjiZOCafygceI8v1ZsECFtU9Qt
	 KbRtQR7fCpOTKOWyB0h6KnGbYJ3mU7kzfEH2R7COiw3QqoKHBqhVhXrFl07x0fLuUrUqm
	 BbuH+foC9STslegpbytfhh+qgL6GdfA0zGRzgHEAILbHDVjPl952FdUkVQWoEW9SLG40W
	 PqGKNF1REdgf0tKnlnziigXpajpTCTDbN+crvzKgSj1Nf06IpQvRJCfjjsvbsff/rkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8MHaYDj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BEF606A6A1;
	Sun, 20 Dec 2026 22:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8MHaYDj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2BB31F000D9;
	Sun, 20 Dec 2026 22:39:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797806344;
	bh=97xnmVme3VdwCrNTRMMhJ9yEpGpL9oS4hVsFu1Vj1Co=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l8MHaYDjQRRkQA3+UY12ryNwvA3q/Kpi3bE6qNdawNd14P/dYAnBena/895JhuuS/
	 mnHfTMesJ6yJ8dvRmkcmJzB4l/aThk0C0idY+LcYlh54bN1mkDB6nE4xnctaw/qhrb
	 Ed/JHLqfToqUq+EyQhxUB5BalFdDQBhVGFhIFiozNRn3Gb45bh2/wJM9Zpxc84+IfI
	 WjYdW8stgzYQx6si8WFYVNtCPm1TZrlLIqLFFyV86FEykGwg+LVVSA+ElGMRMEW1xm
	 4Cn7+ISzT5YjMfSonkFowotI8xKUI+GSuJgnhvgKTfAqstPCy95erUv1w4h7aEUq/J
	 ctqv1DhA3y4Qw==
Message-ID: <sashiko-outbox-280693@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] dt-bindings: power: Add Allwinner A733 MSI-Lite
 MBUS bridge
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QWxhc3RhaXIgRCdTaWx2YQ==?= <alastair@d-silva.org>
Cc: linux-sunxi@lists.linux.dev, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261220222937.3460442-3-alastair@d-silva.org>
References: <20261220222937.3460442-1-alastair@d-silva.org>
 <20261220222937.3460442-3-alastair@d-silva.org>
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
Date: Sun, 20 Dec 2026 22:39:03 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: power: MSI-Lite MBUS bridge modeled as power
  domain controller
- [Medium] dt-bindings: power: MSI-Lite schema forbids parent
  power-domains property
--

commit 9d344a2699dfa453504d91190823e7481facc7ea
Author: Alastair D'Silva <alastair@d-silva.org>

dt-bindings: power: Add Allwinner A733 MSI-Lite MBUS bridge

This commit adds the devicetree binding schema for the Allwinner A733
MSI-Lite MBUS bridges, exposing each bridge as a power domain controller
with AHB and MBUS clocks and resets.

> diff --git a/Documentation/devicetree/bindings/power/allwinner,sun60i-a73=
3-msi-lite.yaml b/Documentation/devicetree/bindings/power/allwinner,sun60i-=
a733-msi-lite.yaml
> new file mode 100644
> index 0000000000000..e65b3ff4e404e
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/power/allwinner,sun60i-a733-msi-l=
ite.yaml
> @@ -0,0 +1,75 @@

[ ... ]

> +  '#power-domain-cells':
> +    const: 0

[Severity: Medium]
Should the MSI-Lite MBUS bridges be modeled as power-domain providers?

Hardware power gating on the A733 is already handled by pck600, which
defines a switchable PD_USB2 domain.  Modeling MSI-Lite as another power
domain conflicts with generic-ehci.yaml and generic-ohci.yaml, which cap
power-domains at maxItems: 1 so USB 2.0 cannot reference both.

Other intended consumer bindings such as allwinner,sun4i-a10-mmc.yaml,
allwinner,sun50i-a64-dma.yaml, and allwinner,sun8i-a83t-emac.yaml do not
allow attaching an MSI-Lite power-domains entry, so wiring them up fails
dtbs_check.

Could these MBUS DMA paths be described via interconnects or the CCU clock
hierarchy instead?

[ ... ]

> +additionalProperties: false

[Severity: Medium]
If MSI-Lite remains a power-domain provider, does omitting power-domains
with additionalProperties: false prevent MSI-Lite2 from chaining under its
parent hardware power domain?

MSI-Lite2 serves the USB 2.0 subsystem behind ahb-usb-sys and the switchable
PD_USB2 domain in pck600.  Because generic-ehci.yaml and generic-ohci.yaml
limit power-domains to a single entry, USB 2.0 nodes cannot reference both
PD_USB2 and MSI-Lite2 directly.

Per power-domain.yaml, a nested provider declares its parent via
power-domains so it becomes a subdomain, which dtbs_check rejects here.
Adding an optional power-domains property (or referencing power-domain.yaml#
with unevaluatedProperties: false) would allow declaring the parent domain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220222937.3460=
442-1-alastair@d-silva.org?part=3D2
