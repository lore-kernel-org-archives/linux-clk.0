Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434327;
	b=rWVgT/Rtm1BDeBwu8WvL6CUBpTcrsobp9XqCcY0oWz9WBSFtfLaZ/2SsWm/LHTgC6hik
	 EE+1kgztwwkide6FvehGlvp9PE/xXASopDichvEY9hq3QOgUhnDr1n/0R3wDipIh7DWp7
	 d6G+VU0D5LzVSEEXsBQFjb4OqDsBcKouwZE/nVVmTzsDTg2FAbmC7X/LG0nnel1tXYqqX
	 hlZusJxBcHAIMuoM1MvdOu2QJsqrdIDhPewmwVdSOqRpHfEPuuYRbqNylN9vC8rqjBS3W
	 haOsny9NpcwdnDVIMYbD71LGIydZDOtbQkBoY3nJxv4i/FVi0acX4WBciQLUVwbHp1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434327;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2G4cUXzpx+yye1DJrT6sSiuSRfFkU+goRI3aPHXESBA=;
	b=F7BnJAHuEyaWfO7IJ1jwmARDyzFtj8YQogdsvUzBUaBDrNfAiuua4DEWIyunWBHUgqyF
	 OuX/jnCsAF3Gi2IzTjlc6ukHQZ+CUQmPLTlwMcDUkkHhTaKdtS6ER0v2hhM6xgw3A+YPU
	 IHjIaVJX6AMhNNQOJwPF+/wGbw1Dbds/5FIMH1qIBVYsCe/3niMigzpin7JEwI6vCdeqG
	 ktBanCJqRHQ0DH3DDsGHOtoU1rhonQtbTB28/f8AkvEEyvosfvQUZLBfhIDw3ndX3oxWL
	 gLMrAaZ3icM0UkWJO3FDoqVq9gtKn1znCGAfrxOh0pda1diQDNx5cPPgnyhOP9puEmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DwFEwaXG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E401F606A31D;
	Wed, 16 Dec 2026 15:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DwFEwaXG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 548EC1F01567;
	Wed, 16 Dec 2026 15:18:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434326;
	bh=2G4cUXzpx+yye1DJrT6sSiuSRfFkU+goRI3aPHXESBA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DwFEwaXGmyI/eZ4r/EeGIwNNjbPrBhJzBBKfpyZ+zIK+zM9DqeVNLqhafDaYmy28J
	 Vs2xgfAvD566U7mnTR7A5Wb5puMWeJlV5iiGktqRWp29YXM8q0g331d4mWn4an2nhW
	 WPMhYyinpgpk5seAh9eu2xJX/m0hc0MaWwlPY4W9LTpt4mGlW+Qxupe9axqWFQ6onu
	 pnywL6EBRLHg85IRslR78TOtID8YDh50hZpxw3xKyNbPjFDXxT6W+ru5XMNSHF9E5T
	 2vCRGRZ9eUe7GLFd1P05+azreHK6CxUn/LuTWEKIGgmC1ym/EGXPEkbpqwnXSha6gk
	 fXrRYR1dB4odA==
Message-ID: <sashiko-outbox-273292@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: clock: qcom: document the Seca main
 Global Clock Controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-seca-gcc-segcc-v1-1-005852d6ae90@oss.qualcomm.com>
References: <20261215-seca-gcc-segcc-v1-0-005852d6ae90@oss.qualcomm.com>
 <20261215-seca-gcc-segcc-v1-1-005852d6ae90@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 15:18:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: clock: qcom,seca-gcc omits required CX
  power-domains property
- [Low] dt-bindings: clock: qcom,seca-gcc duplicates qcom,nord-gcc
  schema verbatim
--

commit 44a7e58851ed1c5b6347e19f75ee57b7758124f2
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

dt-bindings: clock: qcom: document the Seca main Global Clock Controller

This commit adds the Devicetree binding schema and clock, reset, and power
domain ID header for the main Global Clock Controller on the Qualcomm Seca
SoC.

> diff --git a/Documentation/devicetree/bindings/clock/qcom,seca-gcc.yaml b=
/Documentation/devicetree/bindings/clock/qcom,seca-gcc.yaml
> new file mode 100644
> index 0000000000000..fb547605e64fe
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/qcom,seca-gcc.yaml

[ ... ]

> +properties:
> +  compatible:
> +    const: qcom,seca-gcc
> +
> +  clocks:
> +    items:
> +      - description: Board XO source
> +      - description: Sleep clock source
> +      - description: PCIe A Pipe clock source
> +      - description: PCIe B Pipe clock source
> +      - description: PCIe C Pipe clock source
> +      - description: PCIe D Pipe clock source

[Severity: Low]
Can qcom,seca-gcc be added to qcom,nord-gcc.yaml via compatible: enum
instead of duplicating the schema?  The two bindings define the exact
same DT interface (the same six clocks, required properties, and
$ref: qcom,gcc.yaml#), with the differences confined to the ID headers,
and other Qualcomm GCC bindings such as qcom,milos-gcc.yaml share a
single YAML file in this case.

> +required:
> +  - compatible
> +  - clocks
> +  - '#power-domain-cells'
> +
> +allOf:
> +  - $ref: qcom,gcc.yaml#
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/qcom,rpmh.h>
> +    clock-controller@100000 {
> +      compatible =3D "qcom,seca-gcc";
> +      reg =3D <0x00100000 0x1f4200>;
> +      clocks =3D <&rpmhcc RPMH_CXO_CLK>,
> +               <&sleep_clk>,
> +               <&pcie_a_pipe_clk>,
> +               <&pcie_b_pipe_clk>,
> +               <&pcie_c_pipe_clk>,
> +               <&pcie_d_pipe_clk>;
> +      #clock-cells =3D <1>;
> +      #reset-cells =3D <1>;
> +      #power-domain-cells =3D <1>;
> +    };

[Severity: Medium]
Should this binding define and require power-domains for the CX power
domain (and include power-domains =3D <&rpmhpd RPMHPD_CX> in the example),
matching qcom,seca-negcc.yaml and qcom,seca-nwgcc.yaml?

Neither this schema nor qcom,gcc.yaml defines power-domains, so
unevaluatedProperties: false rejects any Seca DTS node that declares the
CX parent domain.  Omitting power-domains leaves the nine PCIe/NOC GDSCs
exported in qcom,seca-gcc.h detached from RPMHPD_CX in gdsc_register(),
preventing consumers from propagating voltage-corner votes to CX.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-seca-gcc-s=
egcc-v1-0-005852d6ae90@oss.qualcomm.com?part=3D1
