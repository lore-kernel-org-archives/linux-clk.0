Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389934;
	b=xHTMkjiuqTtZvyVIP1GeHUOCFmxkg3qb3IHq8xzX/FarC8m6dGQKl6lzhBPKgIV+MWWn
	 KPvSJOeog0cqc9CTFUjwpFAqGtkjLgz51iPpcFkcOH8dhcHzIeRIVX6KUe4is3MW2YQkg
	 /J2+VaX+xESpSGgNsIoFPn16dDoZh/hlYQdGuHy0ayvjZ9quE0ttrx/qQzrT1PKZi66Ix
	 WImhkLRm/dNVaBE7HxozdEQpVW78PpvcSFHs72adOeiwkP+lCLTWJsLZuUuj/+z2Cnsqf
	 7w28+uOWNsYxlIFLcFa66vKwHfKLlC51GU2cBI0FYn9szj/wuXWJ6mSIZu5AshgngRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389934;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8FZe8RPO5As8wIoepCSNXnuH2XvsqhmviCmw9RUmpqc=;
	b=ldWDO8kl1lEJlX+GmqKcq3zsF7ZutIPOZDmVbwEXiZDmiFdpkVA9D/8zt5ZwzsmYymTu
	 werUHBuVAbOpFXmNt3sDb/V14b+p19ZAIglP+MgkZTwbnt2bbSsN7dDu87R/18Ro2y3c/
	 F8HQFqnrNbsz7Sv+0potujuMuG3eq++oai6C4ncG/dpyOaXy77KfD244UsWW9jslzbjn8
	 z4FpdXcJruFai7QuMytNQV47zLB0R7V6cpukg4M1tL85BjPKZVZk6hA7fSJmfy4ZpISY1
	 xCOMuoxLLESSET82Fnl/Ec4IEx2Cbh6Z/WKUfCapElAzRFodRwNz1tt5QZ4EYl5CnHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8dOv9WQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B44A4606A31D;
	Wed, 16 Dec 2026 02:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8dOv9WQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 611F71F00936;
	Wed, 16 Dec 2026 02:58:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797389934;
	bh=8FZe8RPO5As8wIoepCSNXnuH2XvsqhmviCmw9RUmpqc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M8dOv9WQ5MjcUzAkpRJ9p2g6Vjo45oBTOoci6IKU/h42Tt4la8uDL0SMEhpkaLHjw
	 8WyWTy88uCgz9tCMpRPV2wgkUCoHSOgrXEB2R2XNE+DnnxuMx4pc5Z3k5+vUkLGH9C
	 XhkpuVbxzFOVbSuYfdkjghVty4UK8E/WYGLlK59GLNDK7QWdcLflp/jVQoGA/pCOXQ
	 7Ty93dJW+UL2qCn0FpmfY+XtxlMvKQJjjof0Nx+WPOZxCo6EK4b51PsWWO06vcchxy
	 CPhd4ZUaAj56NfXWk4Q8WCv4x1nlZ56YVC9JFtS2j5LG/hy0SfDbEuDLpfPP+G9ZHW
	 w/z9kV5+/ouKA==
Message-ID: <sashiko-outbox-271925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 9/9] arm64: dts: realtek: Add clock support for
 RTD1625
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yu-Chun Lin" <eleanor.lin@realtek.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216024639.3411373-10-eleanor.lin@realtek.com>
References: <20261216024639.3411373-1-eleanor.lin@realtek.com>
 <20261216024639.3411373-10-eleanor.lin@realtek.com>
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
Date: Wed, 16 Dec 2026 02:58:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: realtek: deprecated non-generic node name osc for
  fixed-clock
--

commit ac47b018267c18007ad48ff282862e78219cb3de
Author: Yu-Chun Lin <eleanor.lin@realtek.com>

arm64: dts: realtek: Add clock support for RTD1625

This commit adds the osc27m fixed clock and the CRT, ISO, and ISO-S clock
controller nodes for the Realtek RTD1625 SoC in kent.dtsi.

> diff --git a/arch/arm64/boot/dts/realtek/kent.dtsi b/arch/arm64/boot/dts/=
realtek/kent.dtsi
> index df0d5ee3b1b94..fdb2bc2b3c79d 100644
> --- a/arch/arm64/boot/dts/realtek/kent.dtsi
> +++ b/arch/arm64/boot/dts/realtek/kent.dtsi

[ ... ]

> @@ -26,6 +27,15 @@ timer {
>  			     <GIC_PPI 12 IRQ_TYPE_LEVEL_HIGH>;
>  	};
> =20
> +	clocks {
> +		osc27m: osc {
> +			compatible =3D "fixed-clock";
> +			clock-frequency =3D <27000000>;
> +			clock-output-names =3D "osc27m";
> +			#clock-cells =3D <0>;
> +		};
> +	};
> +
>  	cpus {
>  		#address-cells =3D <1>;
>  		#size-cells =3D <0>;

[Severity: Low]
Should this fixed-clock node use a generic name matching the preferred
pattern in Documentation/devicetree/bindings/clock/fixed-clock.yaml
(for example clock-27m or clock-27000000)?  The abbreviated node name
osc falls into the deprecated branch of fixed-clock.yaml, while the
osc27m label and clock-output-names property can remain unchanged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216024639.3411=
373-1-eleanor.lin@realtek.com?part=3D9
