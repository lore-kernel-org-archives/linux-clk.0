Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516474;
	b=yMCyuYe4khW4FI9mAZ/vCd/tfu+GqloE2mQffpOna0hK75AemAdZdenvUXEZn3Btutdy
	 IplcRNsees5VvOsgn0hf4CwXEDkZUz8OnA5YIm6qPZQcHjS2TJRlwYyKD+JpDeshWFw8q
	 dNU+2hUlRrk5LguDeYPSNCEEXgoo98GeuT8fRSC1wIiuLUCroMJplSW1GERMzN5LpKaeg
	 6n9rEvXDU3h3d5nnz8WIVGcA6i3SJXsZTDL/pVFGiVLRTm448PP3UTaZUwGYC50w1HHV3
	 53IzxL7p1SzMA9lK6xlt5XwHLsLPpHLWQ/v+mV16m22fVDA5MGhQeUywAirw0xqpcJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516474;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NOBoFXb6zx2/kbch3ZX/w9gUmGKWGMeoUIW6d76tbko=;
	b=UmDtH+lAcLDTHQt+GAYyVBULsYm9Cwvt/wa9PHRP8VrbZeQx7WjipmRGHJevwQJk1Br0
	 wUSJuk112en3TCbSnOgcYCI131ezOU+971dFcSNd2mNSPsgnr9X+0t1gGx4EomkGHf6jr
	 DtwNMUCLN0aHiONjI6BDrb9JtUBa2iN16xVkPhfr5NMmuOZn+GIOS1ABgxkauUGq64ntt
	 h+8IJYjYVAI6l08ImghfJnFgK6uxy07nhQ8ucSs6RwxRCi5Vr48eEzHkfF1B4yS44wDN/
	 i9j6j5rr1K9Ts3PucrKFSXeCFXDMeCEYjeymrERBsrIPprMG3tLzEqsWZ3jAUY/q71g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1eu3u5b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69000606A31D;
	Thu, 17 Dec 2026 14:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1eu3u5b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02C811F00936;
	Thu, 17 Dec 2026 14:07:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516474;
	bh=NOBoFXb6zx2/kbch3ZX/w9gUmGKWGMeoUIW6d76tbko=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E1eu3u5bYEO1TwfykLV1Ng0ZTAlz2j2QFJAW9OhkIVMgUnwPYwQ7bYSeOsO2Hsi+R
	 ZQqjmhw2DOSLbuBK/EQb35pOPjTyiUcHl03LHEeTLFvn5tKmd4dfgLIBjmNjUtnFuD
	 6ZMoEggqs0mH/aTjHI341ln4R1I850isKNIc34k8Kd1+hymAbO2M44f5TPZxwmCS7u
	 uD8WvryYEQ3UyMg4K7+wc1Kpp7lgsd3n59M6AJUk4MgxVDqoaTElS80z+S9naC17Ap
	 Fg9MkRnQHCYJmtO+5VqtIj0tzMhjFcbCC++KcW7SLRhXKQnmNSdj2MpGqfvTGSume0
	 FsKEA0k2dotyA==
Message-ID: <sashiko-outbox-275444@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: clock: hisilicon: Add Hi3516CV610
 CRG
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liu Yufei" <lyf98405@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-b4-hi3516cv610-clk-v2-1-f51053c3d8b1@gmail.com>
References: <20261217-b4-hi3516cv610-clk-v2-0-f51053c3d8b1@gmail.com>
 <20261217-b4-hi3516cv610-clk-v2-1-f51053c3d8b1@gmail.com>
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
Date: Thu, 17 Dec 2026 14:07:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: clock: remove unrelated fixed-clock and soc wrapper
  in example
- [Low] dt-bindings: clock: order #clock-cells before clocks for
  dt-check-style
--

commit 37aa25f78530b5394a36a42bf660bea42b0aa178
Author: Liu Yufei <lyf98405@gmail.com>

dt-bindings: clock: hisilicon: Add Hi3516CV610 CRG

This commit adds the Devicetree binding schema and clock/reset ID header
for the HiSilicon Hi3516CV610 Clock and Reset Generator (CRG).

> diff --git a/Documentation/devicetree/bindings/clock/hisilicon,hi3516cv61=
0-clock.yaml b/Documentation/devicetree/bindings/clock/hisilicon,hi3516cv61=
0-clock.yaml
> new file mode 100644
> index 0000000000000..e9648cb8b6bbf
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/hisilicon,hi3516cv610-clock=
.yaml
> @@ -0,0 +1,65 @@

[ ... ]

> +examples:
> +  - |
> +    osc24m: oscillator {
> +        compatible =3D "fixed-clock";
> +        #clock-cells =3D <0>;
> +        clock-frequency =3D <24000000>;
> +    };
> +
> +    soc {
> +        #address-cells =3D <1>;
> +        #size-cells =3D <1>;

[Severity: Low]
Can the unrelated osc24m fixed-clock node and the soc wrapper be dropped
from this example?

Documentation/devicetree/bindings/writing-schema.rst asks that examples
omit unrelated nodes referenced by phandles, since phandles do not need
to be resolvable.  Naming a fixed-clock node oscillator also matches the
deprecated fallback branch in fixed-clock.yaml.

The soc wrapper is redundant as well, because schema examples already
default to #address-cells =3D <1> and #size-cells =3D <1>.  Leaving only the
clock-controller@11010000 node referencing clocks =3D <&osc24m> is enough.

> +
> +        clock-controller@11010000 {
> +            compatible =3D "hisilicon,hi3516cv610-clock";
> +            reg =3D <0x11010000 0x5000>;
> +            clocks =3D <&osc24m>;
> +            #clock-cells =3D <1>;
> +            #reset-cells =3D <1>;
> +        };
> +    };

[Severity: Low]
Should #clock-cells be listed before clocks here?

scripts/dtc/dt-check-style --mode=3Dstrict strips the leading # when
sorting standard properties, so #clock-cells sorts before clocks and
this order triggers a style warning.  New binding examples are expected
to pass dt-check-style in strict mode without warnings.

Matching that order in the properties: and required: lists keeps the
schema consistent with the example.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-b4-hi3516c=
v610-clk-v2-0-f51053c3d8b1@gmail.com?part=3D1
