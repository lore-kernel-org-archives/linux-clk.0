Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657734;
	b=rxfRrqv2Pt06vLH9gzoAL4W6iFtCLOYpayFOyneLNz2jZErBeSBtxLNY7ONJXvG3WhDd
	 2MgE90Ht3CRQTQGePpSxZypsA/FlUvuwtwoqhGlV3m7vwdeKH7g2+AukauDbqCfX5LxeD
	 AYFt/cw92jmZ03U/ZPbaU9Jjaw2uiXhjri8nqWT+nGEdhKP+0qPKpfI7uwT6wIHzEFwsf
	 FGlY8HR9qz7HdDT2XXoLC0wDAx4gq3bziVpth24yWmzSYL9SPyoyalo4cLD5idO+3nG07
	 515xbkA/I4A/bNVnvlN5MtQ9vxN1Ggb8YgfLSb4qnAKHF1d8c3nFUuGyt0FvuZ/wu1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657734;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Jj1tYd3bNr3a8fU5D1j/BojXDQhBoZPFV5KzvIOqLMA=;
	b=E3BBhrrqJhTVG8C9Cn6rBOY62N1YIArOzBn6GLQWWP1/acDr4YhRzhbdCI1SVO5QZBfj
	 7ix0jgUarRajXjzG3+eYr8GIYN+6bsFSsOsm+YZkESWK6bCDGZSmjo7rQ6Nizh5wBEL+L
	 GDgpOqSkbkEAE0O2lw9dekUEtwdgf35flvl3/P1HIXUzjlMhteh4egg2FGqVX4LzFZ+pj
	 baT7Retvh/RF4ljHPLCWws3zFuY3pncZFfGjnLBASfAwgRwEAelaLfUT06h7gxUlMknnn
	 CtXuLfcR2l+mpRoRPczsaLro65x2hX8A8umkdX0GtOxLqAt031HGLuFTu9EA0vQ12aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHsds9VD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F27606A33B;
	Mon,  7 Dec 2026 15:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHsds9VD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEC7C1F00936;
	Mon,  7 Dec 2026 15:35:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657733;
	bh=Jj1tYd3bNr3a8fU5D1j/BojXDQhBoZPFV5KzvIOqLMA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SHsds9VDbXSW3iE4WTf+Q855EJAOhktmWuugde93iNciqQ+dJsmJnKxOtGFMMYWi0
	 MqwD6UYp37yG5xrREejnZqKZ/aECLjZbkIwqdwf1rfUFO9JaG8jkRyMqzMTfZxFk35
	 xG/7RguQ8UnbMFel/wKnRWvp0mJKWBrvqcB9IOUOJRhhYLCrxd+TY0Va4Hk02q7d8M
	 RIN/UEq6xHELJEB0lQUfpILumsCjeVWYbnslQCKNVE+3fMEVE4RDBdQA3vkTgzw/Vb
	 cxXKfIEtYF7rP5Xjg86IHuaaMbaZEJUQuMThxliOHSxDD0V45Kc9an9nkBhSMEcEvM
	 KZQhDFnPOMu9w==
Message-ID: <sashiko-outbox-254364@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 16/16] dt-bindings: clock: at91: Remove old PMC
 definitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Dahl" <ada@thorsis.com>
Cc: =?utf-8?b?b3BlbiBsaXN0OkNPTU1PTiBDTEsgRlJBTUVXT1JL?= <linux-clk@vger.kernel.org>,
 =?utf-8?b?b3BlbiBsaXN0Ok9QRU4gRklSTVdBUkUgQU5EIEZMQVRURU5FRCBERVZJQ0Ug?=
 =?utf-8?b?VFJFRSBCSU5ESU5HUw==?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207091603.37152-17-ada@thorsis.com>
References: <20261207091603.37152-1-ada@thorsis.com>
 <20261207091603.37152-17-ada@thorsis.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:35:33 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: clock: at91: macro removal depends on both clk
  and soc/dt trees
- [Low] dt-bindings: clock: at91: stale at91.h core clock reference in
  PMC binding
--

commit 1c0325ea27dab50bedddbfb627b3cf10fa02103f
Author: Alexander Dahl <ada@thorsis.com>

dt-bindings: clock: at91: Remove old PMC definitions

This commit removes the shared PMC_* core clock identifier macros from
include/dt-bindings/clock/at91.h now that they have been split into
per-SoC headers.

> diff --git a/include/dt-bindings/clock/at91.h b/include/dt-bindings/clock=
/at91.h
> index f2a7b7d39c0d0..ebc41cb4edb92 100644
> --- a/include/dt-bindings/clock/at91.h
> +++ b/include/dt-bindings/clock/at91.h
> @@ -14,38 +14,6 @@
>  #define PMC_TYPE_GCK		3
>  #define PMC_TYPE_PROGRAMMABLE	4
> =20
> -#define PMC_SLOW		0
> -#define PMC_MCK			1
> -#define PMC_UTMI		2
> -#define PMC_MAIN		3
> -#define PMC_MCK2		4
> -#define PMC_I2S0_MUX		5
> -#define PMC_I2S1_MUX		6
> -#define PMC_PLLACK		7
> -#define PMC_PLLBCK		8
> -#define PMC_AUDIOPLLCK		9
> -#define PMC_AUDIOPINCK		10
> -
> -/* SAMA7G5 */
> -#define PMC_CPUPLL		(PMC_MAIN + 1)
> -#define PMC_SYSPLL		(PMC_MAIN + 2)
> -#define PMC_DDRPLL		(PMC_MAIN + 3)
> -#define PMC_IMGPLL		(PMC_MAIN + 4)
> -#define PMC_BAUDPLL		(PMC_MAIN + 5)
> -#define PMC_AUDIOPMCPLL		(PMC_MAIN + 6)
> -#define PMC_AUDIOIOPLL		(PMC_MAIN + 7)
> -#define PMC_ETHPLL		(PMC_MAIN + 8)
> -#define PMC_CPU			(PMC_MAIN + 9)
> -#define PMC_MCK1		(PMC_MAIN + 10)
> -
> -/* SAM9X7 */
> -#define PMC_PLLADIV2		(PMC_MAIN + 11)
> -#define PMC_LVDSPLL		(PMC_MAIN + 12)
> -
> -/* SAMA7D65 */
> -#define PMC_MCK3		(PMC_MAIN + 13)
> -#define PMC_MCK5		(PMC_MAIN + 14)

[Severity: Medium]
Does removing these PMC_* macros in the same series create a cross-tree
build dependency between the clk and SoC/DT trees?

The deletion depends on commit "clk: at91: Use new per SoC PMC clock index
definitions" (clk tree) and commit "ARM: dts: microchip: Use new per SoC
PMC bindings" (SoC/DT tree).

Applying this patch to the clk tree breaks make dtbs for
arch/arm/boot/dts/microchip/, while applying it to SoC/DT breaks
drivers/clk/at91/.

Because the deletion depends on both downstream branches, it cannot be
shared via a common immutable branch in the same cycle.  Dropping it from
this series and submitting it in a later release cycle after both
conversions are merged avoids the dependency.

[Severity: Low]
Should Documentation/devicetree/bindings/clock/atmel,at91rm9200-pmc.yaml
also be updated to match this removal?

Its #clock-cells description still refers to dt-bindings/clock/at91.h for
core clock identifiers, which now live in the per-SoC headers instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207091603.3715=
2-1-ada@thorsis.com?part=3D16
