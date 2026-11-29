Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795942178;
	b=40xiUzSlGdADazCVPc8gV+dL1Qg1Ixr6aAEmPphBOPM57SAoPugbQ4FGpNACzIdRQAdR
	 NkacPxFgP+jRPGPyBdUTH1LXfqHYhn7B84pjI2Fc7HAvZVm4BlP1hErWdEAkBAWKigMhk
	 leWCZg6ZuEMCjt2H3jXth+0xcCMfAS/tASMjYtkpQEuBRi7ikHQJkvi31aJUTTu3HYzoc
	 GQNLFwd42MMqSaA14B9+YddmXn8S19kaXf3ycV5ApsK2in6NYMrQuce25rVWlHk+vgv9b
	 XdzZXtfl3L9IqIeWXb3XZB/7sb2AKLM9TB5pnAccMIs7aZoaErA4NKPDhWUtwwu522Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942178;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=7V876ZDrUJZ8C5fHIYngXWyQQs9QHjvfkpE1fIVREA0=;
	b=WqFwuJxWP6QizTgZbtlZSKzsGar2uQJmT+NtTE0KzNv+qw/K+MsTSej6SpyGKn/WA/B2
	 CD/DdlR4nzqBqGDYNsiIb/qhquQbI2PZ25m1AR9KAEciDINCo0A/FqrRQY98w447axIOL
	 OvD+Sg+joKF7uISaFripeV+azqqOeTNrxNpZSoozF0mQT8RNuguv3k9WIXecPfcghn6zk
	 qYcjGYlGt+w5MNjA4wgf+SUDBSteUFfnrroFZg/f1cI3jIwbB6bgUFskE3rw+Rtz+KLOX
	 TkhzA+wI7I0MRfDMaJ8PR7ZvjXFDNaPLttJ0x+VQ+h+KCTv1b66ezeC4nki/Ud4ZdEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OsyGdo5/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C67CC606A327;
	Sun, 29 Nov 2026 08:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsyGdo5/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52BA31F000C1;
	Sun, 29 Nov 2026 08:49:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795942178;
	bh=7V876ZDrUJZ8C5fHIYngXWyQQs9QHjvfkpE1fIVREA0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OsyGdo5/2xIIiUgqpxMdYZbPhGefzm94k6MmPBnJzCUv+JvXjgwW17djvCPHxIw05
	 MrMA5TH0kU458i5UM9T4jZTlQtovHBAcH1c56ekjVWjQo09eGs88RVBQfb0pMGM2Vf
	 OK41lU0ircAtwfA2vQ+ywjYNXkltdEg+YXOQtJXAI389kypS12Hd8eYr3hmlwx+Fyj
	 /ACp7Oq37b7UQ1Kt1Psj047/8O22VV/aQRAQm/XdAbw8CwH0T0Nw9trVeFD9hJpmXK
	 kDINrCdfvvYJSrvxvhbR10Ps5dEK/SiE/74oog1Wl21R1RW4C0LKROTt8Hx92ZeUyh
	 xIqAmmnDFkorA==
Message-ID: <1bc6b056-cae7-4ff1-b1f3-760a2d7a64e6@kernel.org>
Date: Sun, 29 Nov 2026 09:49:32 +0100
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 1/6] dt-bindings: soc: Add Cortina Systems CS7542
 global controls
To: Fil Dunsky <filipp.dunsky@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-gpio@vger.kernel.org
References: <20261127-cs7542-syscon-v5-0-d5a373c72b05@gmail.com>
 <20261127-cs7542-syscon-v5-1-d5a373c72b05@gmail.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <20261127-cs7542-syscon-v5-1-d5a373c72b05@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 27/11/2026 21:50, Fil Dunsky wrote:
> +
> +properties:
> +  compatible:
> +    items:
> +      - const: cortina,cs7542-syscon
> +      - const: syscon
> +      - const: simple-mfd


You do not have any children, this cannot be a simple-mfd.

> +
> +  reg:
> +    maxItems: 1
> +
> +  "#clock-cells":
> +    const: 1
> +
> +  "#reset-cells":
> +    const: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - "#clock-cells"


Also, reset-cells should be required.


> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    syscon@f0000000 {
> +        compatible = "cortina,cs7542-syscon", "syscon", "simple-mfd";
> +        reg = <0xf0000000 0x100>;
> +        #clock-cells = <1>;
> +        #reset-cells = <1>;
> +    };
> diff --git a/include/dt-bindings/clock/cortina,cs7542-clock.h b/include/dt-bindings/clock/cortina,cs7542-clock.h
> new file mode 100644
> index 000000000..c68c6ba20
> --- /dev/null
> +++ b/include/dt-bindings/clock/cortina,cs7542-clock.h
> @@ -0,0 +1,13 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
> +#ifndef _DT_BINDINGS_CLOCK_CORTINA_CS7542_H
> +#define _DT_BINDINGS_CLOCK_CORTINA_CS7542_H
> +
> +#define CS7542_CLK_APB	0
> +#define CS7542_CLK_CPU	1
> +#define CS7542_CLK_AXI	2
> +
> +#define CS7542_CLK_PCIE0	3
> +#define CS7542_CLK_PCIE1	4
> +#define CS7542_CLK_PCIE2	5
> +
> +#endif
> diff --git a/include/dt-bindings/reset/cortina,cs7542-reset.h b/include/dt-bindings/reset/cortina,cs7542-reset.h
> new file mode 100644
> index 000000000..136d21432
> --- /dev/null
> +++ b/include/dt-bindings/reset/cortina,cs7542-reset.h
> @@ -0,0 +1,20 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
> +#ifndef _DT_BINDINGS_RESET_CORTINA_CS7542_H
> +#define _DT_BINDINGS_RESET_CORTINA_CS7542_H
> +
> +#define CS7542_RESET_PCIE0	0
> +#define CS7542_RESET_PCIE1	1
> +#define CS7542_RESET_PCIE2	2
> +
> +/* Reserved legacy composite ID; never reinterpret it as an individual line. */

This is confusing. Please do not add legacy bindings. Drop everything
which is legacy here.

> +#define CS7542_RESET_NE		3
> +#define CS7542_RESET_NI		4
> +#define CS7542_RESET_FE		5
> +#define CS7542_RESET_TM		6
> +#define CS7542_RESET_SCH		7
> +#define CS7542_RESET_QM		8
> +#define CS7542_RESET_DMA		9
> +#define CS7542_RESET_NI_XRAM	10
> +#define CS7542_RESET_FLASH	11
> +

Best regards,
Krzysztof
