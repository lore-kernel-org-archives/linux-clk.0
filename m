Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636290;
	b=tpbivqWGkA46mUUDAr6slbIPs3hu6nl3m76/3KCocLnd7W4xIoqYv6Ed/StqIe9GuBmv
	 bvemViZeyTHE9kpvDwSpXGljqJpevS8dCNdimsTvQX0gEj7IAZqzdyn/zRRqQX9+KLLek
	 M9kcNJBGE1OHKm4hO/aFQxVwKuQjCMIXnrx6DXRX8Owa7KskPVSV3ZSBWe/FB6wPSRNdb
	 O/fYXmhOVQHcW/apepVd83sz9ICUNb6YdotkCJEpx5a5ax8iZYZmnts4+M52UgGI16XIX
	 3folt/xRux2i6PBVTH1AQOGwlNDn1beqQFoQXGtZU3BFfq8y/2fJMX+Tg4gysekPpJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636290;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0IV92FMjEAtsgyyl7CHvflji2+IlBMDQ4uXE4F31si0=;
	b=TYmOAKBiKPhwlbTpSFxadK7neUs1hPRqbv07wjwlaeBuRgJMnRMzxBkriLGANQCMVu2k
	 7437nq3Ga5WltVaPaf3zeTm3SXxSljlc6gHsr9A/Op+qaQY1qKpV0AzOIQt08Cj+MCVb9
	 IvgcICXCP0du3n08YOTI2wf4WvqwGjbeU/kaFwQkhme6seNnZmgAYYia4pJOhUSZITNXl
	 8/GIBVcVeyxKz2x8d4Ek406zdY8btYCH94Z15u8/aNsYQnrsBY79OBTS3FW5tg3zinTuF
	 6Lfk5gzYob7hINeWqO84Njyte5y20wlD6TWW68Qx9dNg+8KChIhVcNXpChx9yktYbCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Itl96UxX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 969FF606A32D;
	Fri, 18 Dec 2026 23:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Itl96UxX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E92E1F000D9;
	Fri, 18 Dec 2026 23:24:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636290;
	bh=0IV92FMjEAtsgyyl7CHvflji2+IlBMDQ4uXE4F31si0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Itl96UxXh5UUCadeTS36X3FUUfrnWeo7WYxv6TqD/hMLDAmr7t7xiIE5oYpVx5gsX
	 S/yGXUb6sJ16BVnYHcC0r259XjBbPuhtjq15oI2n4hhd+QHaVJPCpYe01AXdK1nXEc
	 UDirUaE52fbW4n9k9q7aO0lq5gM87L5JOKm90NPMjT8xddNmhzPJzs35swIpuwWqaM
	 OUO5E4p+CTIuUmFA6Tz4Z7jn7TQ08JKiUAMNlZL5DDhig1hO87jp665b0pkstywJiM
	 eW/+iHnm4vXJKiFKbwvZXHe3K/cM7Jx3TDni8+HTzqZ6vApeTc1UkEXhVZpHVA3sWC
	 ho8tqtwhrms7Q==
Message-ID: <sashiko-outbox-278769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 15/70] dt-bindings: soc: qcom: cpr3: add the CPRh
 controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-15-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-15-34de6f321794@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 23:24:49 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Low] dt-bindings: soc: qcom: cpr3: list clocks before interrupts in
  properties
- [Low] dt-bindings: soc: qcom: cpr3: constrain nvmem-cells count per
  compatible
- [Low] dt-bindings: soc: qcom: cpr3: disallow non-CPRh props or split
  CPRh schema
- [Low] dt-bindings: soc: qcom: cpr3: remove unused irq.h include from
  examples
- [Low] dt-bindings: soc: qcom: cpr3: remove stray leading zero in
  example reg
--

commit abaaac48f7c09549434d81adee3f3f400a07e77c
Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.or=
g>

dt-bindings: soc: qcom: cpr3: add the CPRh controllers

This commit adds a Device Tree binding schema for the Qualcomm CPR-Hardened
(CPRh) controllers on MSM8998, SDM630, and SDM660, along with their per-SoC
eFuse nvmem cell lists and an MSM8998 example.

> diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml b/=
Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
> new file mode 100644
> index 0000000000000..cc26bddd0b01b
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
> @@ -0,0 +1,375 @@

[ ... ]

> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: CPR reference clock

[Severity: Low]
Should clocks be listed before interrupts here?  The canonical DT binding
property order puts clocks ahead of interrupts.

> +
> +  vdd-supply:
> +    description: Autonomous Phase Control (APC) or other power supply

[Severity: Low]
Should interrupts and vdd-supply be disallowed for the CPRh compatibles, or
should CPRh live in its own binding schema?

CPRh runs the voltage closed loop in hardware and does not use interrupts or
a software-controlled vdd-supply, so leaving both allowed lets invalid CPRh
nodes pass validation.  Splitting CPRh into a separate schema would also
avoid piling per-compatible allOf conditionals into one file.

[ ... ]

> +  nvmem-cells:
> +    description: Cells containing the fuse corners and revision data
> +    minItems: 6
> +    maxItems: 40
> +
> +  nvmem-cell-names:
> +    minItems: 6
> +    maxItems: 40

[Severity: Low]
Should each per-SoC allOf branch also constrain the nvmem-cells count to
match nvmem-cell-names?

The shared nvmem-consumer.yaml schema does not enforce equal array lengths
between nvmem-cells and nvmem-cell-names, so a node with missing or extra
eFuse cell entries would still pass dtbs_check.  The top-level minItems of 6
also does not match any compatible here (32, 34, and 40 cells).

[ ... ]

> +    #include <dt-bindings/clock/qcom,gcc-msm8998.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>

[Severity: Low]
This isn't a bug, but dt-bindings/interrupt-controller/irq.h is unused in
the example and can be dropped.

[ ... ]

> +    apc_cprh: power-controller@179c8000 {
> +        compatible =3D "qcom,msm8998-cprh";
> +        reg =3D <0x0179c8000 0x4000>, <0x0179c4000 0x4000>;

[Severity: Low]
Both reg base addresses have a stray leading zero (9 hex digits instead of
8), unlike the power-controller@179c8000 unit address; they should be
0x179c8000 and 0x179c4000.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D15
