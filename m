Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730714;
	b=yN4DSAB+lHcRiNf7L+eV6zfMlRAESKxUGcOXayVMvENjanu1DmsAcPoytEMgEdoKRG9g
	 3kMmZWgvKGHR1BuJNRANDCOC1cW4x1lbjTpZOgZb0DiIsr/hObQgVZAmu9mJgduDucrNq
	 FUR2GDnwRPLhJrNC1KmNMbI0L5x2E6aM992brW3BSVZ/ycycb9gF1bEWjzy+XWByvk6g4
	 xYB30lblMHIR6KYeP6Ka+DiKvxVvSGNSIlC9aiI2KHlUno6vTJoQlwRBArvf8xjRsZEeL
	 4SKTN9eGeOEEcTW4oDL2o3sZFvTmLOnHRyuTtn/b1kkDzyk7fHuu3ISdluID7OOea5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730714;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OrtL1Z6+XvRTfSMWyaBMep1seFyYBTZ39ugu6DDFxhI=;
	b=O17XghahjShH6eSePoWCGSkNvdikskzLGMJ3etGZBSrL8lp7Fd0jj22rBwvwUz/g+8SX
	 zp8Y0Sz5qvGBMTzj5SDCA3AAYbeH8MhlVCp7C/BebLvrKODAwL2/8/9t/JKqj45LgrmWr
	 1VnidBJNqt2O09LmdKvqlVDip0OrJGkMBnweHdflGI1wRiQQQK9FOQMXq9n+QAw59eyk3
	 IFwxnzP/bzGJFZqAvvzCXzuoB6WjWZKW7qAweyW/RgExjUrQtHPgUAMtOEJTnMseg8FVF
	 2qHaYnwuTrLz267uZXUfnAyj1Qv101hkP22goUbGMLTNQ18ZKTcEP4knC3+T1SWk9YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7yUH+33;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2818D606A31D;
	Tue,  8 Dec 2026 11:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7yUH+33
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DB641F0092B;
	Tue,  8 Dec 2026 11:51:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796730713;
	bh=OrtL1Z6+XvRTfSMWyaBMep1seFyYBTZ39ugu6DDFxhI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f7yUH+33zUl8I/8ZSmr3Zy3gjjcE6R5FUoAVEZUUoFXp67qu73sRVZ2GEOpdn2SQl
	 af0k4uTA9WumlbF/hZMb6/dsG14Az0sTy02Y/jtLHsD6jD8mpeoyxd6Dub9JAihXEy
	 bWlEvNHNYyfaU6tgl+x9fCv50f05R3kT3dwG4VDIXd7mfENDmm2hOTLGmIFS+ThCuO
	 zMElE3HuZPbDPQpzKl7GGwVF6DphmasPliAZHIN4YR9QajeWgN13lDEHzW83SnOVXp
	 xIjiPjJVOtZrR8TAZkwseji1YGa4AiXl8egCkKG1/0A2yP7o5KgMIPhj3AezDwOnpa
	 SYnLIQ4NqnpaA==
Message-ID: <sashiko-outbox-256347@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: clock: qcom: add SM8650 LPASS core
 & audio clock controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-topic-sm8650-el2-clks-v3-1-04b203eaaed8@linaro.org>
References: <20261208-topic-sm8650-el2-clks-v3-0-04b203eaaed8@linaro.org>
 <20261208-topic-sm8650-el2-clks-v3-1-04b203eaaed8@linaro.org>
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
Date: Tue, 08 Dec 2026 11:51:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] dt-bindings: clock: qcom: allow #power-domain-cells on non-GDSC
  controllers
- [Low] dt-bindings: clock: qcom: non-zero start and gaps in
  lpassaudiocc-sm8650.h
- [Low] dt-bindings: clock: clocks item descriptions not hoisted to
  top-level
--

commit af5ade37f7a73995d71531793d21021595ce0561
Author: Neil Armstrong <neil.armstrong@linaro.org>

dt-bindings: clock: qcom: add SM8650 LPASS core & audio clock controllers

This commit adds the Devicetree binding schema and clock/power-domain ID
headers for the Qualcomm SM8650 LPASS HM, core, audio, and AON clock
controllers.

> diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscor=
ecc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.=
yaml
> new file mode 100644
> index 0000000000000..87178c4f29f22
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml

[ ... ]

> +  clocks:
> +    minItems: 1
> +    maxItems: 2
> +
> +  clock-names:
> +    minItems: 1
> +    items:
> +      - const: bi_tcxo
> +      - const: iface

[Severity: Low]
As reported by Rob Herring on v2 [1], should the clocks item descriptions
also be hoisted to the top-level property alongside clock-names?  The four
allOf branches each repeat clocks items (including "Board XO source" four
times) instead of narrowing with maxItems: 1 or minItems: 2 like
clock-names does.

[ ... ]

> +  '#power-domain-cells':
> +    const: 1

[ ... ]

> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,sm8650-lpasscorecc
> +    then:
> +      properties:
> +        clocks:
> +          items:
> +            - description: Board XO source
> +        clock-names:
> +          maxItems: 1
> +        required-opps: false
> +      required:
> +        - power-domains

[ ... ]

> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,sm8650-lpassaudiocc
> +    then:
> +      properties:
> +        clocks:
> +          items:
> +            - description: Board XO source
> +            - description: LPASS_AON_CC_MAIN_RCG_CLK_SRC
> +        clock-names:
> +          minItems: 2
> +        required-opps: false
> +      required:
> +        - power-domains

[Severity: Low]
Should these two branches disallow '#power-domain-cells': false?  Neither
qcom,sm8650-lpasscorecc nor qcom,sm8650-lpassaudiocc exposes any GDSC power
domains, so leaving '#power-domain-cells' allowed at the top level lets
invalid DTS nodes pass dtbs_check.

> diff --git a/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h b/inclu=
de/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h
> new file mode 100644
> index 0000000000000..c10e2a2639f1b
> --- /dev/null
> +++ b/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h

[ ... ]

> +/* LPASS_AUDIO_CC clocks */
> +#define LPASS_AUDIO_CC_CODEC_MEM_CLK			1

[ ... ]

> +#define LPASS_AUDIO_CC_TX_MCLK_WSA2_CLK			13
> +#define LPASS_AUDIO_CC_CDIV_RX_MCLK_DIV_CLK_SRC		16

[ ... ]

> +/* LPASS_AON_CC clocks */
> +#define LPASS_AON_CC_MAIN_RCG_CLK_SRC			1

[Severity: Low]
Can the LPASS_AUDIO_CC and LPASS_AON_CC clock IDs start at 0 without gaps?
Right now both namespaces skip 0 and LPASS_AUDIO_CC jumps from 13 to 16.

Because this header is DT ABI and cannot be renumbered later, those holes
permanently leave NULL entries in the driver clock arrays, causing
qcom_cc_clk_hw_get() to return NULL instead of ERR_PTR(-EINVAL) if an
unassigned index is referenced.

[1] https://lore.kernel.org/r/20261207151122.GA4062722-robh@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-topic-sm86=
50-el2-clks-v3-0-04b203eaaed8@linaro.org?part=3D1
