Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588921;
	b=DCue5V733Gyp6FxZmfsTkwNzj15Xvb/LJfdmWMQYXiJM0N8oKYkbxqu1HXz2yLA+lisx
	 DqdmKhbA9yOHL9P8W0RgnqczA0TlvI7rvU2F7AVlqDkTAO+sXk73ycClvyusHVLyOx3y1
	 Xp6iG6xNwvnjmoasfv+4Y+BTzed9taAz0Bc/glnerK11Ot3rorMoS5OS9lBvWIlyGIzp9
	 atcPLDnl2kV5Gm7nGVKvOTtyE35ychvK6PO7u+kcMOlfihxmy0KJSsUlf91KVmTUkRcig
	 /+U4Le1OMTrpAT/hRkpOaAu0DfK0TLrDh92h2fVuv6PkXgfxg7Hs3MQZs4xwezaRsjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588921;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iG1hSsdAthZKkKbS9udf8deqX9kzlCQX1Czhq/5geIY=;
	b=mA/IhpPKmNiD7NWLdjkJZM6V6soQz9vOn6VmecDvAanApCPZNSyqQLWsO/qRHET4yYac
	 fVwjVEsgP49124Gvw9bbibPC2ZPMnOm9f77hGX0p2tvpyQ8rKwSwjvSLoqdiWLSSaq+Xw
	 b2yCalLFpB5kW8pPU/fZvsJxSIsofO19HEga45BV0I/B3BbV1Kyt/DInKy1URTx8l7OBj
	 AhAtvOkWXKMaNs5hhJj0KGSj6Zwen+3H+VdxX4PB/Ei/faZZZGgr/uGi0TLPST2AHIK5H
	 bH6CezpQ8KKdJk8d/q+qIgMo0vknhXvQ92fBlCpi4pfeAhEEVYMnya1ajpGa368w5Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgR4lnYb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E08606A331;
	Fri, 18 Dec 2026 10:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgR4lnYb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2335F1F000D9;
	Fri, 18 Dec 2026 10:15:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588921;
	bh=iG1hSsdAthZKkKbS9udf8deqX9kzlCQX1Czhq/5geIY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PgR4lnYbPFlq9LrNf1vzaqS2WriwPO+Um1VgCdFIFAQOa5mr2feVQb8b9QLtgq8og
	 okneEP0o7glmGYdoXvr3fwjeM00zoop23eRpdO2nvH6Zxi54vH5KrmjQ+acxlGa/Ss
	 lqaPwtgb/AJik2xLmJjR+4CbrfWZFO3+hAM/kgvVMgws56GTT1NtlI1K4emXMHOFk+
	 Am4v9hTmcwoPAqG+lIpv5fu0pYArPA/BklZkRcsZhWTBzKEz4DZjaixIjGDD5XckLs
	 3kUUE83FhHfRtgwA1R1adyhSBpqyg6a3dResXltKCVAgJOIuwFidxIeMgj2tVSySJA
	 dmQqxmq3VqKrw==
Message-ID: <sashiko-outbox-277277@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/2] dt-bindings: clock: qcom: add SM8650 LPASS core
 & audio clock controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-topic-sm8650-el2-clks-v7-1-c1dd880dabb6@linaro.org>
References: <20261218-topic-sm8650-el2-clks-v7-0-c1dd880dabb6@linaro.org>
 <20261218-topic-sm8650-el2-clks-v7-1-c1dd880dabb6@linaro.org>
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
Date: Fri, 18 Dec 2026 10:15:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: clock: missing per-entry items descriptions for
  clocks
--

commit 961f104946658b211545eaa7661285f91f8ea3f1
Author: Neil Armstrong <neil.armstrong@linaro.org>

dt-bindings: clock: qcom: add SM8650 LPASS core & audio clock controllers

This commit adds the Devicetree binding schema and clock/power domain ID
headers for the SM8650 LPASS HM, core, audio, and AON clock controllers.

> diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscor=
ecc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.=
yaml
> new file mode 100644
> index 0000000000000..deb51ba4c7e8f
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml
> @@ -0,0 +1,174 @@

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
As reported by Rob Herring on v2 [1], should clocks define an items list
with a description for each entry instead of only minItems and maxItems?

clock-names already fixes the positional entries (bi_tcxo, iface,
tx_mclk), and none of the allOf branches describe the clocks either.
Defining items with per-entry descriptions here while keeping the
minItems/maxItems bounds in the allOf blocks would document each input.

[1] https://lore.kernel.org/r/20261207151122.GA4062722-robh@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-topic-sm86=
50-el2-clks-v7-0-c1dd880dabb6@linaro.org?part=3D1
