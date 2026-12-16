Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431919;
	b=EZUG6LxD7VaTwGT240WAVLxf4xeuDx2lafWW42fXYQ/YDB/1JzGkGEM1xgGDKCgjjBcM
	 /T3SdBu55lOK+YmgsiT1OzAtTgcMAtTpUzOw8CuKM7iV6wt5B73ck0KiYWcAcmr9FVq6K
	 LjeRA+C77D+RJ40zNfId86YmqdMYDKEH2aZCd869NCnyIW/E9VnsVuM1ArtkOAmLfTIzE
	 2vrxaIUVSWwd8qRalPPKb3tTj2Fa4A+KIgYwDsrT2+1QqU+EoepA76OH/juA4Lweof2Sk
	 41kApg+XZsTAxz4GDm3W9IMLx+F4mYkyRb4XxHG/cNWoTREHG5dI+2tNCuK34LKOa9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431919;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Yb7AftlGY7WiY2Rqdc6mZ51u4WwhSiw9TxF5wFNfGWM=;
	b=h0a11q9eDLP1dUHlpEfWuDB/kF5MZslgWvqGd91YoVnQOUcOa9d55rjftDcPTuyPNs0Q
	 TfXqoPxmNn68MzPXKUoV3WV/ZdJmyMYYdEul1hM3rEt5rKkeenRwD0L1T3gYJWUlSpIRi
	 ShRnzsEAThb7TWcLbWVlja0Q7iO9zBjk0IaqI5J4jlyELKGWYVaUXTNNlkz8BYucDj42e
	 3oabGHtBZr/sWBGkfhqESUBwIvObor8GAyyctvZjIxwhB1ubf39+G7TfxqDYc58iVHWYP
	 igLUIhxVf201i6/zgrlSAlpVEnEzHWf80ZN5X1M+gQuDDKG3nwpqbqY5kKJCpujoCUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZ1aWgal;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E122A606A31D;
	Wed, 16 Dec 2026 14:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZ1aWgal
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D7C91F00936;
	Wed, 16 Dec 2026 14:38:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797431918;
	bh=Yb7AftlGY7WiY2Rqdc6mZ51u4WwhSiw9TxF5wFNfGWM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aZ1aWgalEOzRRxMdml//BRyCqgXsl0EPxY66MHeah/Besv7i3yJqRwLbANePt9RFT
	 zITridW5D+jJw1khEJq5Ot1iml3lWHFLszZlmm9wuWi4XbmNGXC0LBH+bwcBYgKc1S
	 L4nSLjAZpTa1HltnP3xa1me6C5WNVhKH8FoYSFF+o2xBcPclc7DjqkPNU/G0LUwUV3
	 q5LF2km7+WTMWpYBEYdcZpRx1tSiO6fqPq/SvCGOeeCGbmDPHUwjTfXq1LD7E6EhNz
	 JF6YbzUyzGSbX2bM19laLs4XVlFY8V38IlMT+bLR8NbGZFHSSDQBiOcL90+vVLZ+3S
	 /R6NiV69ayuxw==
Message-ID: <sashiko-outbox-273233@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] arm64: dts: renesas: r9a08g046: Add MTU3a node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ramesh Shanmugasundaram" <ramesh.shanmugasundaram.vt@renesas.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261216143034.135345-4-ramesh.shanmugasundaram.vt@renesas.com>
References: <20261216143034.135345-1-ramesh.shanmugasundaram.vt@renesas.com>
 <20261216143034.135345-4-ramesh.shanmugasundaram.vt@renesas.com>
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
Date: Wed, 16 Dec 2026 14:38:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: renesas: r9a08g046: mtu3 bypasses ICU interrupt
  mux
--

commit 903497c026cd1b9cc46c4d0b86b6ec226568be5e
Author: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>

arm64: dts: renesas: r9a08g046: Add MTU3a node

This commit adds the MTU3a timer node to the RZ/G3L SoC devicetree,
declaring 43 direct GIC SPI interrupts and leaving the node disabled by
default.

> diff --git a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi b/arch/arm64/boot=
/dts/renesas/r9a08g046.dtsi
> index 16c84a717b5fc..8454e728a3f66 100644
> --- a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
> +++ b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
> @@ -277,6 +277,75 @@ soc: soc {
>  		#size-cells =3D <2>;
>  		ranges;
> =20
> +		mtu3: timer@10001200 {
> +			compatible =3D "renesas,r9a08g046-mtu3",
> +				     "renesas,rz-mtu3";
> +			reg =3D <0 0x10001200 0 0xb00>;
> +			interrupts =3D <GIC_SPI 205 IRQ_TYPE_EDGE_RISING>,

[Severity: Medium]
Should the mtu3 node route its interrupts through &icu instead of inheriting
interrupt-parent =3D <&gic> from the root node?

All 43 MTU3a interrupts pass through ICU INTPMSEL{0,1}, none reach the GIC =
at
reset, and 29 are shared with GPT.  Wiring them directly as 3-cell GIC SPIs
leaves those interrupts non-functional and unarbitrated for any
interrupt-driven MTU3a user (such as input capture) or another OS.

The icu node (renesas,r9a08g046-irqc) uses #interrupt-cells =3D <2> and alr=
eady
arbitrates shared GIC SPIs via rzg2l_irqc_shared_irq_alloc() in
drivers/irqchip/irq-renesas-rzg2l.c.  Reparenting mtu3 to <&icu> with 2-cell
specifiers later will break DT ABI compatibility with existing DTBs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216143034.1353=
45-1-ramesh.shanmugasundaram.vt@renesas.com?part=3D3
