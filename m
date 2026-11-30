Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023725;
	b=JRVs3cm/OP2DbJftOi0okwHm0d7BXOf0+rUHqrgjhUuStwCvhv4gyPYB/UoYItCrn75A
	 qVvo1PuhzXgFcdaNWmDpbeR+sr3EssFktC9lpd3Jx80U5CSWTzfF/fuJxMsNOLvrhy/TU
	 jQa5KeIxJGJGHTF+Wqennu4a2/NV72YsBp4qXeHSk8wkEUxGX5o0oJ5dHgqV97SzglJJX
	 hguv7bAn0gZS+SqlC5QMAy3sRHnjZIlcdSodkTN4C5XRLNwWHJtS70gjcY+xzfK5YQEcM
	 pQO4bxhfLTHm+EnNlIhrWI+KjrcWspA4Dp0oqEYXo1KUwFxJ7MBb0PFE8e8yrO35RFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023725;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=kcpbbNJ8DrGCm4CYbxo2vR/GqSLKJMvbrtWvVcy+RLM=;
	b=c8B9XKci5mE0rzfyI7Eharbbcs3TRcel3L433lIyw7FOL53/1emls7GXPvPItlNkvxaA
	 xDvB5tvA+7wCTNax2fVT2NxtMAyL92JFJe15K06cPep7HK2gqEvR9LyBO1eYS7c3n3o7q
	 6cA7m5/gi28gxJ4uyfqKxrw604dy7JomvezDlHoF7hPJo1C2F92ujECXpJBDVw8IA2Imq
	 XXcj3NgpCD0+qndFBOPGMVvGBRhjRKd4E+cG2i/Kc6Q4nmyYlmehZh6sGc1+fRzYu2sn5
	 Z9yzsU0NKzqyBAx8nnKmh9/E1G5p7mLg2AT/vy5DagJytilFwajv2IOzKZF4jbhMk4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=eKYPeHNb;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5256606A325;
	Mon, 30 Nov 2026 07:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5256606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=eKYPeHNb
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 089B01A1888;
	Mon, 30 Nov 2026 07:28:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C5CAA6007C;
	Mon, 30 Nov 2026 07:28:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C8D0011EA00D3;
	Mon, 30 Nov 2026 08:28:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796023720; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=kcpbbNJ8DrGCm4CYbxo2vR/GqSLKJMvbrtWvVcy+RLM=;
	b=eKYPeHNbdLxqTchBJ2fOdRfna28JmoNebq+nvKGMXLqr65qPm2a7FxXGj/8DodWMrNkrQI
	pfFqWsNU4SWTvVqHw8sIv8f+rxdS4NbaD8Y+LmD7AUCskkFTvHI5OI06fOa+F6WyHud+2H
	mfzxQmDB+vjtGAK1z1HxryjMXTjBJjuDezUnzuyNVdRN0L3tB7Xvit6G1u4IhnH435+85L
	8R/A8x3Gt6uHtWrY4nueGyDw8tg5BYRPzb1hH8oJo4mvaWfh39m2fbv2J3+S3DOObozQMd
	NVB6Q0NkMvoRUJqYY7S5PwfCXqyvXutapcrEtZFEpx7rXicp+4+5Rs9Tele8qA==
Message-ID: <58ec600e-0295-41a7-b2cd-88bb6d8c7f1f@bootlin.com>
Date: Mon, 30 Nov 2026 08:28:35 +0100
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
Subject: Re: [PATCH v2 13/13] arm64: dts: synaptics: add SL2610 family RDK
 boards
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
References: <20261115102401.3520-1-jszhang@kernel.org>
 <20261115102401.3520-14-jszhang@kernel.org>
 <0828126f-54fd-43af-94ee-35d1047378db@bootlin.com> <awzzwBi7pYStA1DA@xhacker>
From: Richard GENOUD <richard.genoud@bootlin.com>
Content-Language: en-US, fr
Organization: Bootlin
In-Reply-To: <awzzwBi7pYStA1DA@xhacker>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Le 30/11/2026 à 04:55, Jisheng Zhang a écrit :
> On Thu, Nov 26, 2026 at 09:16:45AM +0100, Richard GENOUD wrote:
>> Le 15/11/2026 à 11:23, Jisheng Zhang a écrit :
>>> Add device trees for the SL2611, SL2613, SL2615, SL2617 and SL2619
>>> reference development kits. Share their common console, memory, pin
>>> configuration and regulator descriptions and enable the populated
>>> peripherals.
>>>
>>> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
>>> ---
> 
> <...>
> 
>>> +
>>> +&sm_uart0 {
>>> +	status = "okay";
>> This will be needed at early boot, so please add:
>> 	bootph-all;
> 
> AIUI, this is uboot only, I didn't see any linux kernel code to parse
> and handle this property. What's more, only some imx and renesas
> board dts added it after greping all arm64 and riscv dts. So I will
> not add it.
I guess you missed all TI k3 boards, as well as Freescale's and stm32mp2 :
git grep bootph- -- arch/arm64/boot/dts/ | wc -l
1224

Moreover, the DTS is not for Linux only to use. So, IHMO, not adding a 
property just because Linux doesn't use it doesn't stand.

> 
> BTW: I will send out a v3 this night. Spilit this series into
> smaller as maintainers suggested.
Could you add me in Cc in your next series?

> 
> Thanks
> 
Regards,
Richard

-- 
Richard Genoud, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
