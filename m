Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271013;
	b=eWB9Zh2ilWRSf19Lwfm2HkJXPtXl8FqoH96lkQrEhzl3pAN7MDCRKLZ6DQZRtWYVBu9s
	 d1ChPBTS7oNwRcS7nsX3DUHjy4ZI/nQMyAkQE4My2reiRu5IEp7ZuVdKsZJVq+wFcY/Ck
	 JjseHH5SJQ76f8K7wfv0sXJjFSGeKy9xCMRkSmBc0RMLeNGrCoe6H7cifpNAFbfh75HKf
	 oHjsefKkPC0YfkjhMSlOVorNYQL6vTHkWzHLP13yHGSc1dqv6gHEn1AtCtxfQjITRcPY7
	 KF+565obNVgd1BvJZV0WH+AEG3+KjyFVGtBKOYU+Mbx4xEiQext4He0zXzJz1Gnopww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271013;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NRbNuSUG4WAApEdhr/+XaIMm0mekg9l+em4AG5Pqwgk=;
	b=LhMTQicNWdrjE6HUKwjWdevqxCPMPvC1sTV/VZ/gNhIS/u45OvkEWOrMlL+qiRNLMkyU
	 D1wxqwoaxN+82+pS+ok/Lhek70i2PMpnxYCtsrOsu62YoPSH+2AOE3xtoYdqvqYaOsTkZ
	 /moaG3GV7d6y68LdbQ/oNOIDz+opXb8utFZ0W8fJ/FgkvgCjQp+ZAzmleHzuG/sjhYhVx
	 loi3Qhj0nr0bwxWsnwkzHrIKrVv5F0CCpCjMFCVGsBA0VTfyFDSqrLtnDYmvwwEFXkuaw
	 Od57a/DsAJzmEGKaNpssFo+TTTS3xWsBFxEIIacN0b0mNl4tOAKIxaPwJKeQu+baNPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+QMvo+U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3630A606A31D;
	Mon, 14 Dec 2026 17:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+QMvo+U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EB5A1F00936;
	Mon, 14 Dec 2026 17:56:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797271012;
	bh=NRbNuSUG4WAApEdhr/+XaIMm0mekg9l+em4AG5Pqwgk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y+QMvo+U9MIK7v5GC2NCCjrkXxIIJOrG4gKzlUmWtiTfRENnFKH6rpvN04W61ixf9
	 U+VBn2g0TbHvK5M8AOBRCPoH9eEBTdZHQvaEV90W0TdAHwWM7YEr8WFFYy9vo3Bx8N
	 pADCLynQ8jk+FrLrzhwkOgumS1Dv5zE52xZarPKWmOReCszdpQxDR/q9vYtVW0zD1f
	 H3kf33Dx/9C3S+IsrQL4tLoEvfAPcnKk8y3xl2UUVIAGRcNU1alhUVihCER/OGLv8V
	 OLWyF6d7vUSL19hfY+z9UPWMpEU+Wz2jyYyPXinHbxchMCHxQepGve1KV4DsdZuydr
	 iNV3MPbfnmGdQ==
Message-ID: <sashiko-outbox-269214@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] dt-bindings: clock: qcom: add SM8650 LPASS core
 & audio clock controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-topic-sm8650-el2-clks-v5-1-02f2fde714b7@linaro.org>
References: <20261214-topic-sm8650-el2-clks-v5-0-02f2fde714b7@linaro.org>
 <20261214-topic-sm8650-el2-clks-v5-1-02f2fde714b7@linaro.org>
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
Date: Mon, 14 Dec 2026 17:56:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: clock: missing per-entry items descriptions for
  clocks
- [Low] dt-bindings: clock: lpasshm requires #clock-cells despite having
  no clocks
--

commit ce7f335b95e3d8707042cd4e0d765d33ed75d1f1
Author: Neil Armstrong <neil.armstrong@linaro.org>

dt-bindings: clock: qcom: add SM8650 LPASS core & audio clock controllers

This commit adds the Device Tree binding schema and clock/power-domain ID
headers for the SM8650 LPASS HM, core, audio, and AON clock controllers.

> diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscor=
ecc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.=
yaml
> new file mode 100644
> index 0000000000000..6d8d3f303e2be
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml

[ ... ]

> +  clocks:
> +    minItems: 1
> +    maxItems: 3
> +
> +  clock-names:
> +    minItems: 1
> +    items:
> +      - const: bi_tcxo
> +      - const: iface
> +      - const: tx_mclk

[Severity: Low]
As reported by Rob Herring on v2 [1], should clocks declare an items list
with per-entry descriptions instead of only minItems and maxItems?

Each compatible takes a fixed set of positional clock inputs and none of
the allOf branches describe them either, leaving the role of each clock
entry undocumented in the schema.

[ ... ]

> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names
> +  - power-domains
> +  - '#clock-cells'

[Severity: Low]
Should #clock-cells be required for qcom,sm8650-lpasshm?

include/dt-bindings/clock/qcom,lpasscorecc-sm8650.h defines only
LPASS_CORE_HM_GDSC for LPASS HM and no clock IDs, so requiring
#clock-cells unconditionally forces every qcom,sm8650-lpasshm node to
declare #clock-cells =3D <1> despite providing no clocks.

Disallowing #clock-cells for qcom,sm8650-lpasshm and requiring it only on
the other three compatibles would match what the hardware exports, just
as #power-domain-cells is disallowed on controllers without power
domains.

[1] https://lore.kernel.org/r/20261207151122.GA4062722-robh@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-topic-sm86=
50-el2-clks-v5-0-02f2fde714b7@linaro.org?part=3D1
