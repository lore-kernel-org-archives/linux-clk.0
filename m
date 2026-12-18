Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589917;
	b=RvMxNtmzOk3I66zHW4/cgGsFj11y2aZHP9NNoy9UxameMMtQxGiCFGcVme27A4C1UaMA
	 ELf9TUekjgVD+I7XnluqGNu2vtPFqMMSwYomflEFPG7hStsGPhuzmHqGKj3hoICPJfMZy
	 1rM+ciQOeCLYlxfp6u3Cz62HgzrHTFcZyzjkxPR1EBmOC45B1rCgrXXAE1rQqv5RumeRR
	 vAX9tbk1d/x0IB4pSwbDmthHmlg3qtLb0RG1Wm6ykGZtLEoY1jQgBT9cDgT+1VwYL35ZW
	 i1VQtJbXVn2EpyJucjpD+Xrk6ALRJbud7vU4siCHDsICKC+231/TPifter+i4Kd8HjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589917;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9o90oThy0Zh5E25B58fCsXIJ3hkVLox9svRaikklF/U=;
	b=CG6TCITvrC7+eCC8Oi4l7beuIePR0RlVfke10r/+operT2rl/3jOgRoY14X3XhONS+3+
	 vg4RoXuPscHXZ/LPmS82vLtFnZiwSTCX4aGNg59KYqY6TX51K1mn0GMuvBfE5ZWW7NJQ7
	 EnHL4Zq1LJn4nMdqsjBrBcVexy8GTBBwmFJlwolYJk/nnb7aiKmS28He2w0JUuH84HRCu
	 650sz9RiDPWBhE4FzabJNFLMFtiK5QYxSZob4h/bF8/2CnjOSGn99+tKjeYIrXBy9FaUZ
	 IAXGBPHDnp5svtGSRX9tGXV60ekDNMRYeTKlvHwySv6kxKf6CeYFRDjuxp2L3fFdamw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYeIZin9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B945606A32D;
	Fri, 18 Dec 2026 10:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYeIZin9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D69F71F000D9;
	Fri, 18 Dec 2026 10:31:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589916;
	bh=9o90oThy0Zh5E25B58fCsXIJ3hkVLox9svRaikklF/U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XYeIZin9j8Ah72d81jP+Ybk5Kw0uXEiWuavhDjvfqkpogwD/t1tD9cQLdaA0rJxb3
	 M0mR/1Cf8HUVk5DkIRVe+ItqafmBekQcpT1nZa4m6UjmqclZOd9tbaO4qlOkQ+vCZ9
	 dKnH504Il4qDRW4At0vB/InZ5KiPHHjVEwh93m8uXaNodsaCCPr/4bg96UDGYT2oBV
	 1hNZ60mYycMeMMcPEPYnpzIp5T5LO/sFiKLDr/XsoQL1teUS3eA+gjRvgxz0UiR7iR
	 gpuDs6W9fubP6qIr03kWHYyW8hV+dInKCV1HIBuPJVUFfwXsuAs4k6wrXLyOlO0scn
	 UA6UCGXWC8Itw==
Date: Fri, 18 Dec 2026 11:31:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ishu Brar <patches@brar.si>
Cc: andersson@kernel.org, abelvesa@kernel.org, sboyd@kernel.org, 
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, david@mainlining.org, 
	adrian@travitia.xyz, taniya.das@oss.qualcomm.com, danila@mainlining.org
Subject: Re: [PATCH v2 1/2] dt-bindings: clock: qcom,sm7150-dispcc: Add SM7250
Message-ID: <20261218-realistic-grouse-of-grandeur-678aaa@quoll>
References: <20261216-dispcc-sm7250-v2-0-ce189b9695a8@brar.si>
 <20261216-dispcc-sm7250-v2-1-ce189b9695a8@brar.si>
 <179748988753.16237.6395546553084742552.b4-reply@b4>
 <010601a2847c4482-197b80f7-9287-4dbf-9648-33b410b646fe-000000@ap-northeast-1.amazonses.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <010601a2847c4482-197b80f7-9287-4dbf-9648-33b410b646fe-000000@ap-northeast-1.amazonses.com>

On Thu, Dec 17, 2026 at 02:51:06PM +0000, Ishu Brar wrote:
> On Thu, 17 Dec 2026 07:44:47 +0100, Krzysztof Kozlowski wrote:
> > On 2026-12-16 21:38 +0530, Ishu Brar wrote:
> >> Add the display clock controller (DISPCC) of the Qualcomm SM7250 SoC
> >> (Snapdragon 765/765G/768G) to the SM7150 schema. It has the same register
> >> layout, input clocks, power domain and clock, reset and GDSC indices as
> >> SM7150, so the existing header is reused.
> >
> > If it has the same register layout, then the same clocks, no? Why
> > devices are not compatible then? There must be some differences.
> >
> > Best regards,
> > Krzysztof
> >
> > -- 
> > Krzysztof Kozlowski <krzk@kernel.org>
> 
> 
> Clock, reset and GDSC ids are same, RCG and branch offsets too, but
> PLL is not. SM7150 has Fabia PLL, SM7250 has Lucid PLL, these have
> different register layout and config, so SM7150 driver can not program
> it. PLL also runs at different rate (1035 MHz, not 860 MHz), so MDP and
> rotator frequency tables differ.
> 
> "same register layout" in commit message is wrong, Sorry for that. 
>

Please rephrase commit msg, with that:

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

