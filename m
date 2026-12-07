Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647886;
	b=piYxVHvb+ByU/O2Vs93Ne8td12Liw2FNwUJcaXsJxN1J9TIBoDsfs+sHdjQSOqboUxH2
	 HhkJZoJ/q1cUCuIJeaBM74lG6HBus8mxWoxV0YYaqCGPmDeyrqPb8h5SvSGRq++94JzQ+
	 8AE5A3JUiD3dsL6YXSu6uhuQyQ1l7DXCZ3avwCCfSVjetaOZDJZM9X6tyLmguqkD5jepZ
	 wcqRTdiX/mfkJ0WVomirehqyfOycEUN+UCW7NRtoGc1r17DLQyJhw5gJU0IhJxgVQiIpU
	 YIb+ViYSt3bU7OlJZPzaCDHeRTReg8eBGbYT+ADu/ZZ785hT66FL8EgzmQtjFsi21ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647886;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=lfZSTMSoOi7j1AF4r7QIQEdP30+N1DnN36iYvPe4grM=;
	b=Tf+RRMjU62FzFQNUItQ7Logozm8kUs5+ZkcX8BFUwQDITNXWhm0qRH0s/CiWl28MLL6Q
	 CGreKVsi3PRDt1iKxZQivLGl3G3EKUi5AdN/aSashLDxpY57+UVFtYUaQwODTn8Y6Ohd9
	 klvd1lRJk7AhWz8g7I2dakRm0cJBlTYzKBcEjk5Dc0ognKTpPWUcARHfvMJ6mDZrQuIzU
	 abRNwxsGQkykzzj4G0IwActA3IZFkrsuZg8uHDBxeXP8TmnJ/jnxPYnZtAUXz9MClamoN
	 kMNZBqEUVjZbpFCajF2b44jedBKj2rU+GLwMfxr7jH5VbLiyeJFGWFD9W8VUhtXBmzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEEQmU0W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D849606A326;
	Mon,  7 Dec 2026 12:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEEQmU0W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2E371F00936;
	Mon,  7 Dec 2026 12:51:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647886;
	bh=lfZSTMSoOi7j1AF4r7QIQEdP30+N1DnN36iYvPe4grM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iEEQmU0WkFhJIoewca822JA2Pu1/FqiyfXwOsywTIkhxCJiqPBZ+Sv+RjeM11aoZN
	 6qPKldieOnM1umK1SznLqTm7ZgP8dUu5glSYXInSBsPqT1EfHpZAnWwLGSiCSxQRLn
	 5MG0YqpzLusq4toDiFw+o64UtPBllvII7dQPlCsyu1yyoRH1oVOpEI7HGyMYi39CeF
	 /pv8/TD+0aQNMCOwkXNJC7u7UG2QvfCkA7OIhl3n05foN7eYfKMZqLre1/utjD2S4Q
	 VPOm7/cgFxhbldTFyli1PLaA5Af9tPpa2uS1WPQdVuQ0SOtJVTurBRcPQ/EXONij4D
	 MUx4zteBMmO8A==
Message-ID: <sashiko-outbox-254054@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 03/16] dt-bindings: clock: at91: Allow referencing
 main rc oscillator in DT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Dahl" <ada@thorsis.com>
Cc: =?utf-8?b?b3BlbiBsaXN0OkNPTU1PTiBDTEsgRlJBTUVXT1JL?= <linux-clk@vger.kernel.org>,
 =?utf-8?b?b3BlbiBsaXN0Ok9QRU4gRklSTVdBUkUgQU5EIEZMQVRURU5FRCBERVZJQ0Ug?=
 =?utf-8?b?VFJFRSBCSU5ESU5HUw==?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207091603.37152-4-ada@thorsis.com>
References: <20261207091603.37152-1-ada@thorsis.com>
 <20261207091603.37152-4-ada@thorsis.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:51:25 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: clock: at91: SAMA7G5_PMC_MAIN_RC reuses PMC_CPU
  clock ID 12
--

commit 5446a5867e8ff2cc95472bbe66ba5a36dfef8b3d
Author: Alexander Dahl <ada@thorsis.com>

dt-bindings: clock: at91: Allow referencing main rc oscillator in DT

This commit adds DT binding clock IDs for the main RC oscillator on
SAM9X60, SAM9X7, SAMA7D65, and SAMA7G5.

Link: https://lore.kernel.org/linux-devicetree/20250207-jailbird-circus-bcc=
04ee90e05@thorsis.com/T/#u

[ ... ]

> diff --git a/include/dt-bindings/clock/microchip,sama7g5-pmc.h b/include/=
dt-bindings/clock/microchip,sama7g5-pmc.h
> index 27668634b0a2b..d0cf7d521bf0a 100644
> --- a/include/dt-bindings/clock/microchip,sama7g5-pmc.h
> +++ b/include/dt-bindings/clock/microchip,sama7g5-pmc.h
> @@ -18,6 +18,7 @@
>  #define SAMA7G5_PMC_AUDIOPMCPLL	9
>  #define SAMA7G5_PMC_AUDIOIOPLL	10
>  #define SAMA7G5_PMC_ETHPLL	11
> +#define SAMA7G5_PMC_MAIN_RC	12
>  #define SAMA7G5_PMC_MCK1	13
> =20
>  #endif

[Severity: Medium]
Does assigning ID 12 to SAMA7G5_PMC_MAIN_RC break DT ABI by reusing the
retired PMC_CPU clock ID?

The commit message states PMC_CPU was never used in code, but commit
91f3bf0d5315 ("clk: at91: sama7g5: register cpu clock") defined it as 12
and exported sama7g5_pmc->chws[PMC_CPU] (cpuck) in sama7g5.c until commit
facb87ad7560 ("clk: at91: sama7g5: remove prescaler part of master clock").

Booting a new SAMA7G5 DTB referencing SAMA7G5_PMC_MAIN_RC on a v5.11-v5.15
kernel resolves index 12 to cpuck instead of failing, and an older DTB
referencing PMC_CPU on a new kernel resolves it to the 12 MHz main_rc_osc.

Using an unused index such as 14 (and passing SAMA7G5_PMC_MAIN_RC + 1 to
pmc_data_allocate() in sama7g5_pmc_setup()) avoids reusing the retired ID.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207091603.3715=
2-1-ada@thorsis.com?part=3D3
