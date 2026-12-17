Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519068;
	b=3EP3CK0G9VrEspzCg6FdZQygpRWTK9WCMf3CZopqAS1dvuondZUGU85ei5cIUhzdkX6W
	 RLVwaBGvLch824mLtvdqBrNyqZ7qmD7GDnGQEgjw9KslHgfPXm8hY/K6Th7oyTgWgZPjQ
	 Vx+/MHigVVZNPpwOKvSQ2PNu+Ov6UTD00hPN80bkI6Mh0mByXr2t95ipeZRjw72aunrjq
	 t7nI+cwREDA6coDCB2Y41QtHKRs+sYRWrEzVPo34FYAxUrbl8hhTp/n9kD0lkLQMx+XyJ
	 8lt0wbWEj0a5sLAltusp9OyMw+3DZWa9efj5pr0MIrSbR4aPN+qzw6eJalDwNTqi/iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519068;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:Message-ID:
	 References:X-Pmail-ID:From:To:Cc:Subject:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=Scw1WHCOY8nlH+cdWl4laQrQwMeY1x87sP+GMYRrleo=;
	b=DguFMid5FMtz5X4/Ak4cc4WaBkmkzztP2MP6cUH4IBQ69VY8xBRnyYBCPo2pgUavL6kQ
	 LqJWEdOt3+BvCoHdvRqh4qCrkilhMozr4mJuTSuKiOYsAeDfS5oVuLigY9glX51K27mem
	 XqacRPSm1h4U3n7+Y0+/2sbt6vsmUT17nKnTutsT5kntr7Uj8ZKEUJJT1KiFpOjVbyLTl
	 nk3vW4qiTBhHvJSym1NFCdttln4YpBgIWK9SWGphPjNlrySjuVAbGMusdjWYni1a4UBqh
	 ONNpn2/Yr2pD/wGUwUj4i7440TimToxfxIWPjRO6MWRp8CRjUNebCVpehEAYh0WE+Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=brar.si;
	spf=pass smtp.mailfrom=rsend.brar.si;
	dkim=pass header.d=brar.si header.i=@brar.si header.a=rsa-sha256 header.s=resend header.b=NEZD7dck;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=CZtHp8AI;
	arc=none smtp.remote-ip=23.251.234.52
Received: from e234-52.smtp-out.ap-northeast-1.amazonses.com (e234-52.smtp-out.ap-northeast-1.amazonses.com [23.251.234.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB627606A31D;
	Thu, 17 Dec 2026 14:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB627606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=brar.si
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.brar.si
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=brar.si header.i=@brar.si header.a=rsa-sha256 header.s=resend header.b=NEZD7dck;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=CZtHp8AI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=brar.si; t=1797519066;
	h=In-Reply-To:Message-ID:References:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=JmyABWfhAfHsS2T5BcZPhrHeORFIX66cAP79QmL2pac=;
	b=NEZD7dckC8fnjgsilnQBsNTp7EfzHGvxAhT9hsb0b3EU8FcdA81dAQtBqe9nm9A6
	sZH390tiBixrWrBQqGhGAkhHojWaou1xyCwctcSKWQCIjil+p8Etj3EJ9KiXvDVUWPw
	8kQl7dXclOFU5MHc38QOtrPxIE2Fhum3cAiWgwNI=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1797519066;
	h=In-Reply-To:Message-ID:References:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=JmyABWfhAfHsS2T5BcZPhrHeORFIX66cAP79QmL2pac=;
	b=CZtHp8AIL0RqtJvih1Wcsw7D1PdG8WyZ6IONVott7rVxbxU0rir25uY2602j8oox
	+cwOnmDxPkksgGaPZ5cLt2ldSIgv5g9Dzy27+mAtEipapdY1Gi37J2rk1N0C5R0HjFu
	THRdvNtoT+WCdyE5KcWNYfJOPMwYzDy8cnwbJlSU=
In-Reply-To: <179748988753.16237.6395546553084742552.b4-reply@b4>
Message-ID: <010601a2847c4482-197b80f7-9287-4dbf-9648-33b410b646fe-000000@ap-northeast-1.amazonses.com>
References: <20261216-dispcc-sm7250-v2-0-ce189b9695a8@brar.si>
 <20261216-dispcc-sm7250-v2-1-ce189b9695a8@brar.si>
 <179748988753.16237.6395546553084742552.b4-reply@b4>
X-Pmail-ID: <1797519065794.2513333d816b@brar.si>
From: Ishu Brar <patches@brar.si>
To: krzk@kernel.org
Cc: andersson@kernel.org, abelvesa@kernel.org, sboyd@kernel.org, 
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	david@mainlining.org, adrian@travitia.xyz, 
	taniya.das@oss.qualcomm.com, danila@mainlining.org
Subject: Re: [PATCH v2 1/2] dt-bindings: clock: qcom,sm7150-dispcc: Add
 SM7250
Content-Transfer-Encoding: 7bit
Date: Thu, 17 Dec 2026 14:51:06 +0000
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
Feedback-ID: :1.ap-northeast-1.5YL5VvZ+qZ0e19wo5UdMspzrKjMAjMWs/SlfuwHJq77JVCQWpVGwyETo7FaXf+sztO4bYMxF6WHssrYHSY+K7X2T1EZhOskwm44pQQStdKG0Jdj3d5ybzIXFkMTcPBXllY63oWIrFhJN26LFqLzTuHiXuqj9UCHxIuFhxi7IM0GCfceBHtKocmWdFsR9dK9X:1.ap-northeast-1.TOS0vxEE3Ar6ai29fkp2i/jb+l2iigajCGeLfF7S3sk=:AmazonSES
X-SES-Outgoing: 2026.12.17-23.251.234.52

On Thu, 17 Dec 2026 07:44:47 +0100, Krzysztof Kozlowski wrote:
> On 2026-12-16 21:38 +0530, Ishu Brar wrote:
>> Add the display clock controller (DISPCC) of the Qualcomm SM7250 SoC
>> (Snapdragon 765/765G/768G) to the SM7150 schema. It has the same register
>> layout, input clocks, power domain and clock, reset and GDSC indices as
>> SM7150, so the existing header is reused.
>
> If it has the same register layout, then the same clocks, no? Why
> devices are not compatible then? There must be some differences.
>
> Best regards,
> Krzysztof
>
> -- 
> Krzysztof Kozlowski <krzk@kernel.org>


Clock, reset and GDSC ids are same, RCG and branch offsets too, but
PLL is not. SM7150 has Fabia PLL, SM7250 has Lucid PLL, these have
different register layout and config, so SM7150 driver can not program
it. PLL also runs at different rate (1035 MHz, not 860 MHz), so MDP and
rotator frequency tables differ.

"same register layout" in commit message is wrong, Sorry for that. 

Thanks,
Ishu Brar
