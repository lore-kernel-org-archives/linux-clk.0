Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687910;
	b=zXlO6UX5jDA1EFjLKn2I9A2NIsVwgJx0xAd+Nr/L0s2AkXa7KjekKOC3ajZ98ucy4lhX
	 3kUFaLc7xWttCJjbe34rUmthWNPymGjJVecxriSdPjWw8KbvPGkKiiA7iRSoZtEehjm0H
	 Rwg54pbf+jO4IDD1P6uG/NxcDmZSVEiygI11DnDmYKCLPfDns+XWDDoBB5mqUxTQKXfaI
	 o7XhviM0jjN9USVZSUWQHjuzIxNjxH1PD0BKLfUG4sAZ643/rptOnRiOMbxC3dfcZ1JUT
	 fge0nidv1s6mIKFWiMLbX5+dxOfWYU+VpGIIxzoLoIzT7X0jfy8MtOBQoyrkC56B4rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=a+lXkdfgjADzjI6bGaCR3tzVjsLQ2r7qtRqctfEUfTM=;
	b=J7MVm4M5ABYT9m7J3wsrFxpn1VW05zJZ7qUwFOguYD82cEzVBV21KA/5H2ZFru2JdAsg
	 HXppP7NwwSJLkZCxpOQzr2BP95NmtncvxRJ622DXrctGvBZ4iNY639v+KOcHJd7WbgccF
	 T/oOWigZV5o08VB4UXwo4QhHRMQC58s4eufHu5LvFMG/z+wKrdJom4Pz2d+s31tS8+SoW
	 9qowzIGz/Lrn5yS2T7l4D0audan9rZVvw/CmpBZWRLchrOaC+PAwYWOlaqIIfg4Vtyf8/
	 83SQRyu7hzUKA0oRM4zrIpIsNislXu+v0Q4+gl2MmUL0Tv/Tm3gnD0NrPNOLFmU+ieA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=fnNvdUgC;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3EA7606A333
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 13:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3EA7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=fnNvdUgC
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so20001855e9.0
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 05:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1797687908; x=1798292708; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a+lXkdfgjADzjI6bGaCR3tzVjsLQ2r7qtRqctfEUfTM=;
        b=fnNvdUgCxp/gJAirUEpoA3shlPv+HIjofFg4HK2XiDvUAENLaUjyvwgBhkTQZ1D/Wx
         fgozTh+7tZqdoJzvb1VxL387qD6FuH5wbzF21DkSh4ogneKiBgCZ2Fl2+JieDnEAPoyY
         PMPTkL0deFPgB1pdvwKpgobh43dhUf3SnnkWCg6hwpltY7QW7kjkYTvHFvvd0MJj5Rh2
         SFVLcrA7EY99c74F01rEka+YvxUUZK/z6XEkmWEmhmUDCuj2hjIRxaPtbpuqw5BcYKf4
         zq16a29mifJHXwLjUEc5V7KHhsn1gj+qyh0AKcIeLln7yuL64sZYKJZZpkCf/ItC88mY
         RRhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687908; x=1798292708;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a+lXkdfgjADzjI6bGaCR3tzVjsLQ2r7qtRqctfEUfTM=;
        b=i0VwlIp0dMV7dIljhIInnLyNP2/nyt9cq9sAzBJpevjEKXm/l60ZfhPV62AeXRiHqX
         nbszqomNdb+NKhUJMT5mxYxNNFYnUKvFJq3F5yeHNIJdVVFegD516Pyw+e4GT054utW5
         a9G2XcLKFGDYw1agTBBtEw2U+LvyRQhM3HZ4YJNWwK1KWyTeSZeoGtvs6Bb18dNzRx5P
         hwF2hfsZrV4wbbtykgyO4TMSfTLAbUvFxXFGvLdtvW/5NSasuYQgeDqQGaRnNDnQAmc2
         wy2G2bbt6N7+wxvpu/PhpxsqM7XJphesRyowA3v1goXF9733zjkwUmZN67ZBVAgDreFi
         K0AQ==
X-Forwarded-Encrypted: i=1; AL+hErESRF1+8W7qKW3Q5OO4JOH1+toA4nmZkQ6WKozEg02S5IkyhtVjk3M9PfSkbVkCtxjHmrNVqMa0yPQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkLswd/Tt01SjkD2wH3YvzaMJbbrBTewkg/kysUMsf4nzLVAxn
	gZZgTxwPBwg4+q5IOvMcRpqvJ6WFNheFFJl8DqQekt0Ct9PUVCTwYvDubyeBQjijZX4ijW/UYKy
	6qAn0
X-Gm-Gg: AZFdTZemCiBUzXOFrly8K619h/JZ2CnUxGAC7bgg1/Yij/oTWuyGT+kCXyQb2cWpEky
	7ZKaoh2EM9wfSMPFCe7LeHkxURQg6QgPrayeOFzgeIhfhw+C5BGvrwn0UhYym3bMbTq7Q77jjow
	EJvyMjjhQn2zs4VyzfIZR2KjrE/ok7TjKZqIdsQAbRRQ6LrlTNlfFp0JhhSHDOYyZQPjMsiCwV1
	vL6/wSAY2haJ8uVlgo78Mu/TFvkNKePCGNYibwf/ZtlpK0U9LQnj0jEyiTxeh5mneuq3t/tFTjh
	UrJb6i/hkTZkqfof985hpaJKUmiyaBxP6jKlKuUV1a3g5YrRosKonZ1HObUy4giL21854DX3AWs
	kFSKtIvb+av/Ytnyn8otHHhN8hMDFiYNNmUonJqO5wWykZTv0I9BBOALqSWE/a+D+Xvem9lTkbZ
	46lT1eYywx4EGQqZrwLHkLCV6cmFQm9C7sjYIyvjH3LlhD0PFVp1dyX0TX+sbo16xtTCCULVT82
	uKTLNY1e71H2n+aEacgOnmxfXoxorGoJcPrOClJeobTd3XSoxILLabPq0uSuPd2nE1giGWr/AgA
	7wH9OkGymvbprBEGB04Pjq90OLSF35HQayS7jgWo7lpxq1rwMW7jSywrVw==
X-Received: by 2002:a05:600c:3b0e:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bdb2567e7dmr29208075e9.31.1797687907875;
        Sat, 19 Dec 2026 05:45:07 -0800 (PST)
Received: from [192.168.50.4] ([82.78.167.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419a33sm3672266f8f.28.2026.12.19.05.45.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 05:45:07 -0800 (PST)
Message-ID: <e5a96f44-a016-4139-9902-ee4107ccf5a2@tuxon.dev>
Date: Sat, 19 Dec 2026 15:45:06 +0200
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
Subject: Re: [PATCH v5 03/16] dt-bindings: clock: at91: Allow referencing main
 rc oscillator in DT
To: sashiko-reviews@lists.linux.dev,
 "open list:COMMON CLK FRAMEWORK" <linux-clk@vger.kernel.org>,
 "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
 <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
References: <20261207091603.37152-1-ada@thorsis.com>
 <20261207091603.37152-4-ada@thorsis.com> <sashiko-outbox-254054@kernel.org>
 <20261218-penny-tweed-2dbf1b4990e7@thorsis.com>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <20261218-penny-tweed-2dbf1b4990e7@thorsis.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi, Alexander,

On 12/18/26 11:49, Alexander Dahl wrote:
> Hello Claudiu,
> 
> Am Mon, Dec 07, 2026 at 12:51:25PM +0000 schrieb sashiko-bot@kernel.org:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Medium] dt-bindings: clock: at91: SAMA7G5_PMC_MAIN_RC reuses PMC_CPU
>>    clock ID 12
>> --
>>
>> commit 5446a5867e8ff2cc95472bbe66ba5a36dfef8b3d
>> Author: Alexander Dahl <ada@thorsis.com>
>>
>> dt-bindings: clock: at91: Allow referencing main rc oscillator in DT
>>
>> This commit adds DT binding clock IDs for the main RC oscillator on
>> SAM9X60, SAM9X7, SAMA7D65, and SAMA7G5.
>>
>> Link: https://lore.kernel.org/linux-devicetree/20250207-jailbird-circus-bcc04ee90e05@thorsis.com/T/#u
>>
>> [ ... ]
>>
>>> diff --git a/include/dt-bindings/clock/microchip,sama7g5-pmc.h b/include/dt-bindings/clock/microchip,sama7g5-pmc.h
>>> index 27668634b0a2b..d0cf7d521bf0a 100644
>>> --- a/include/dt-bindings/clock/microchip,sama7g5-pmc.h
>>> +++ b/include/dt-bindings/clock/microchip,sama7g5-pmc.h
>>> @@ -18,6 +18,7 @@
>>>   #define SAMA7G5_PMC_AUDIOPMCPLL	9
>>>   #define SAMA7G5_PMC_AUDIOIOPLL	10
>>>   #define SAMA7G5_PMC_ETHPLL	11
>>> +#define SAMA7G5_PMC_MAIN_RC	12
>>>   #define SAMA7G5_PMC_MCK1	13
>>>   
>>>   #endif
>>
>> [Severity: Medium]
>> Does assigning ID 12 to SAMA7G5_PMC_MAIN_RC break DT ABI by reusing the
>> retired PMC_CPU clock ID?
>>
>> The commit message states PMC_CPU was never used in code, but commit
>> 91f3bf0d5315 ("clk: at91: sama7g5: register cpu clock") defined it as 12
>> and exported sama7g5_pmc->chws[PMC_CPU] (cpuck) in sama7g5.c until commit
>> facb87ad7560 ("clk: at91: sama7g5: remove prescaler part of master clock").
>>
>> Booting a new SAMA7G5 DTB referencing SAMA7G5_PMC_MAIN_RC on a v5.11-v5.15
>> kernel resolves index 12 to cpuck instead of failing, and an older DTB
>> referencing PMC_CPU on a new kernel resolves it to the 12 MHz main_rc_osc.
>>
>> Using an unused index such as 14 (and passing SAMA7G5_PMC_MAIN_RC + 1 to
>> pmc_data_allocate() in sama7g5_pmc_setup()) avoids reusing the retired ID.
> 
> Despite discussed otherwise on v4 of the series [1], apparently that
> value PMC_CPU = 12 was actually used in code, at least between v5.11
> and v5.15 of the kernel. 

Yes, I failed to remember that, sorry about it.

> If we re-use it now, we would break dt-ABI,
> but given we break it anyway with the new clock requirement later in
> the series, what should we do here now?  Use a save value here and
> document why 12 should be skipped, or re-use 12 because patch series
> breaks dt-ABI for sama7 anyways?
> 
> I'm not sure how much sama7g5 based devices using old kernels are out
> there at all?  According to [2] the chip series was released to the
> general public in May 2022, while kernel v5.16 not containing PMC_CPU
> anymore was already released in January 2022.

I'm OK with this break as long as the the DT maintainers have nothing against.

Thank you,
Claudiu


