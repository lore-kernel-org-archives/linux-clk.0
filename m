Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636760;
	b=wVPa9KjmCeiT0gJEZiBZiIOxIa5j7qYycGtRWVbgunS3vIDrwsxkb679o5nkoXLtnfs8
	 q5j2TzbSmXdwpyofUQPgQ+m7aaX6k1KyL7oxFKLArfFwpHQCG5jmZSMt52eLFJjRYWYlt
	 exSybqF1Cnn33/wVHSqRBhHhRoj8qIIGBVw9tDpaXnotCJamkyCa2d84zOx/N9geW7IMS
	 pv+5aTvoiW75eroy1u+cYOdPetnqcExqcaKQ7MYQNmJVKCHGp0uiW72KBJtDLhMdwTbOj
	 j6rkaK1407lccPhpqkMG5aM6PjPTdf+fMu1J9WmgV7Y3s/T9xxid+37bjvoTNkD8VAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636760;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9A9UomshiwkujcWhqzT9joRTlGHQd2TnvmYgkXlJ2fE=;
	b=oUDg5UyNVkPLGMafIZDbf2F8XW6qaQAbaGo/JZJi0Vu1/DATA23yVAlO3w1+mQuluxDh
	 7bdBZbNj8xu9EGrU5JrgNH+wNqk0LbuMMnK2rWd9jd9dh2rl5S+8XlFulzh86SwLzdkDP
	 fxzAaabeuclMk4C12ywn0LlOh4WJM1bOVtyludiCGWykiOCeq+RG3Y5sr4CM9hpglzHE1
	 ZpXnswdMFSQXoyUal+vmoAhGuEvu394/QT5IP6HrDAy3Jyv84H6L95adv07OGIGVCs9or
	 VUmJDVaB/zgAGPg/9clY0j7XLDZdQpI8q5exguRaCGa0HooJbEHSbDxV0BnZG4Lyp1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVzjS60k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE98606A32D;
	Fri, 18 Dec 2026 23:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVzjS60k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C57FD1F000D9;
	Fri, 18 Dec 2026 23:32:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636760;
	bh=9A9UomshiwkujcWhqzT9joRTlGHQd2TnvmYgkXlJ2fE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JVzjS60kFEOKIz5zJLLXwsQq3n3/zLOu2GLoI8bmmFnApKQxAYy6nIt61em66yktW
	 oG28PdpJ20H99Fj+qeTIiqceKyGnmUgeRZxgVazVnSnakcciUnwBOlw1UlbbWG3ECz
	 NfOtQmH+s56w1FurttVww4QGHwYNn/VGe/IkHabVvM0SLUQdpUqDfjbsU2q05eHbL/
	 PPrb+KsXUuUmlNIc0yaMCsIY6la+jt0Mj9LUqjeryOxeQkAKYcakad3dZWySDd1Eev
	 e0X5oEPbupDBsOy/i+L6LW+y8RLj5FonX3KV0ZC0v8JbLvLfMQF0FZlUUscUXzrdlr
	 tetOsk0Jz7asg==
Message-ID: <sashiko-outbox-278798@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 47/70] dt-bindings: cpufreq: Add MSM8998 and
 SDM630/SDM660 CPUFREQ HW
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-47-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-47-34de6f321794@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 23:32:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: cpufreq: mandates assigned-clocks with hardcoded
  300 MHz rate
- [Low] dt-bindings: cpufreq: #clock-cells omitted from required and
  examples
--

commit bc05652d2b6114780220a82c2b5f93e4b9368ba2
Author: Konrad Dybcio <konradybcio@kernel.org>

dt-bindings: cpufreq: Add MSM8998 and SDM630/SDM660 CPUFREQ HW

This commit adds a Device Tree binding schema for the first-generation
Qualcomm CPUFREQ HW engine on MSM8998, SDM630, and SDM660, describing the
frequency domain, OSM, RCG, and ACD register regions along with its clocks
and speed bin nvmem cell.

> diff --git a/Documentation/devicetree/bindings/cpufreq/qcom,msm8998-cpufr=
eq-hw.yaml b/Documentation/devicetree/bindings/cpufreq/qcom,msm8998-cpufreq=
-hw.yaml
> new file mode 100644
> index 0000000000000..118d00e1b1833
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/cpufreq/qcom,msm8998-cpufreq-hw.y=
aml

[ ... ]

> +  assigned-clocks:
> +    items:
> +      - description: 300MHz LUT[0] entry clock source (CPU SMUX clock)
> +
> +  assigned-clock-rates:
> +    items:
> +      - const: 300000000

[Severity: Low]
Does this schema need to constrain and require assigned-clocks and
assigned-clock-rates?

Core dtschema already allows assigned-clock-* properties on any node with
clocks.  Hardcoding const: 300000000 and requiring a single assigned-clocks
entry locks an OS clock-rate policy into the DT ABI for a clock already
supplied as the alternate clock in clocks.

This also prevents DTS files from omitting assigned-clocks or adding other
assigned clocks.  Dropping both from properties and required would let core
dtschema handle them as optional properties.

[ ... ]

> +  '#freq-domain-cells':
> +    const: 1
> +
> +  '#clock-cells':
> +    const: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - reg-names
> +  - clocks
> +  - clock-names
> +  - assigned-clocks
> +  - assigned-clock-rates
> +  - nvmem-cells
> +  - nvmem-cell-names
> +  - '#freq-domain-cells'

[Severity: Low]
Should '#clock-cells' also be listed in required and shown in the example?

This is a new binding with no legacy DTBs to preserve, and the hardware acts
as a CPU clock provider.  Leaving '#clock-cells' optional lets DTS nodes om=
it
#clock-cells =3D <1> without dtbs_check flagging it, which prevents clock
consumers from referencing the provider without updating the DTS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D47
