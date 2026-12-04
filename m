Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352178;
	b=k+wRCTSmQu3ZqRUpjN55Zdel7ekxIq6zcuLmC/chJJBj5nGHR2yto8n6GCOp/xztucQM
	 x4/Bt+AvmNaoT4FxzxCcI6n7XU0M0lnet4amTqrzr2E+/hTvIkKk/Luv8gafuwG2GMLe7
	 pU3z5ebo3Ty7ll/++GXNCfpaZpMTHLg17J0IvO7raO/FVs6lHGwe72PjINQ1iyt1kaaZB
	 nBUtaEqSS8Sz6dUe75pbL2yn5nUiIzIY5wHCAVtZvD3p6EEPTzbAfhnkdIYrPZpwsT8B8
	 H0T5orbhD/Vw34dIknRznkuowXPljH4EKY0MkVyn6YvpO9ddqM8R8iVhE6ltifq+Q0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MnPuS4v45rtiXNsonuP97G/1UlnPTFvNgGvgsyUSlHc=;
	b=uGu/Tvr13shLKiaqM6t2qm5zc3bhSQYJOcbePiSBvsaGQblarkY+SyP1Xa8rq5Loh42g
	 V8HHZycKOapJvSEFWkvwBKvhIp64+bXi6ZFlA1JpDaqOcVwezaaqd0tvXNkw6eEdCvByF
	 n1PPIS5nRVOrsaMLAzXcvbyHIVkOWCJTl3dexDU74+x7xxe60kGiKBhmGJgjtYRv20PfH
	 +Pv6nLktIfyQwPn2n456dToN3/vKvcaMdocDdHv/JM2ef8DBA3rq20l7tSuSRAWLvzG8c
	 jwp5uDOG2ihKuyus3mv8fkE2KKIaPBKyrK3tGGcn/go6Yh7nriT1k4CjHpDkoKu+vcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=InxJpo5f;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2278606A330
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 02:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2278606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=InxJpo5f
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-55650fe1f0dso315892b6e.2
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 18:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796352176; x=1796956976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MnPuS4v45rtiXNsonuP97G/1UlnPTFvNgGvgsyUSlHc=;
        b=InxJpo5fwVxii7o3CMw2WlXU72spCyo4mnm1DG0kB+/uCLTjZuXyLSp46ABFg6HTJM
         8iTP3TF8L4pZQYhCxZMQNSvKc+AHR+fxHjFLtcS4z67RPYCKFbf79Amthi1x8koVCBkv
         3tTfX6JiTNkkKyZ5q/z9cHy/D6mtMWfUGdojJL4uTmpS6PWCHVgyB/BrK86wse8BgzyQ
         rcviCc7oiRSTjbws0GYnSQNNhPYEBCdHZ5DD9JxbJLUDPNRVFSV2QkhEn7NpemWf6Y3r
         dd4sOg9Wg3w5ipNJp/RZ0bo5zM0c06C5473KUdmFmnHE3cAIG5+raT0aRNpxHhumvCcd
         necA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352176; x=1796956976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MnPuS4v45rtiXNsonuP97G/1UlnPTFvNgGvgsyUSlHc=;
        b=FB5sWrjnctUTU9qjB9v4Cj2/pGBdyF1N6U1jLmiVax2sDyXyKynWS2k6SecmfpwMa8
         lrPNRu2tcKbqKVSHRDeR05KCfgdcCUSSW9xOrbTjtuFGSfNb7E7oes1DwtgnAliglPYZ
         8dMdVUT5iIJQX7UwT6ZEX9b8oJNoCHTBKqwfVdqJsHSFC7A63vzh4YfnXdxa8SjGYhUd
         8se6BUAaIKQ42jkTBp+trSaZnojm6dRg/4IPpHPd5ISmtKRQK2u6tQKXBHNwb+xkCsyK
         bauIBraKhvAhsauKR88AKV8nmaXsZ5AHomH+bIY183PPNf8DuRsk0h9JcP0ceCHTOd0I
         8BPA==
X-Gm-Message-State: APuU4Z/PS1c7GZinXVuqIKg8FyXdJO2JcgTjPVyAO67mojuu3LPibNyC
	PD2BDOT0omp+mTqd0gkxgWe/dpK3xFv7ZTJ5FZhV7Q1xlEtiU+cwfHKXGlhgcBh/NyU=
X-Gm-Gg: AZFdTZeh/mFWg4wyrYyIma5+LPWF51/iAOW+/3wcK4KzkYoR/HLufRZzWMGjEedKdf2
	xgw7pg9VZexpVsC6kAZs2eFPBa5iFQNnpBRheiX207ZdmRTP97182Ah69n4ObxmCQkM2+0RNWjq
	iqlZJ+gmuVOAaaASZFJiRYKjaSP3TtNGHPGtCDQG7rbck6VKux1yJp436rgtzMnpd4eRTsN9WLK
	vxq+QVwkNy3/WW6UgJqheMG9MhZQyhDwtp2h7lzF0wftYPl+rowYDlIGbUO5KLHYc3gxnq09kdW
	x3/QkDMF7VfilqZGjZdHiWFmjGlNwFwep0OATLDvzegyUc6czZlQ3FYZZOb0DpIGT7+hRfFY9A/
	60chWgfaEh+1zmMDIFCXG2svYAL2YR6bMxjehJmYf7r9GcNoNePFDBy2y3K8Qhd+STAg/X+VsWi
	wEA88CJ4+QzzOtDqg02EiAfc634mokC1UR18WdLkfOO2mfT/ks9wa7GqdyGb8ASPrf540yuNy64
	Wc/NHBO1qT/7yp1qrNti6Mwum24+u5X1N0WkeR14XhruPqKSSb6Rqv+Nltg1g8hGe2iDebTKfR8
	8Y/+erOjCvhyKdRjsahu3V3v14O7If0=
X-Received: by 2002:a05:6808:3199:b0:53b:87e5:8c9a with SMTP id 5614622812f47-57f2075368amr700823b6e.17.1796352176595;
        Thu, 03 Dec 2026 18:42:56 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6a74e8sm572711b6e.7.2026.12.03.18.42.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 18:42:56 -0800 (PST)
Message-ID: <00279b9d-8e3b-41c2-a1b7-7a73bd7b3092@riscstar.com>
Date: Thu, 3 Dec 2026 20:42:55 -0600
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
Subject: Re: [PATCH v5 1/4] dt-bindings: toshiba: introduce
 toshiba,tc9564-clock.yaml
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261203200948.1595470-1-elder@riscstar.com>
 <20261203200948.1595470-2-elder@riscstar.com>
 <sashiko-outbox-248615@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-248615@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 2:18 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: clock: stale critical clock claim in
>    toshiba,tc9564-clock.yaml
> --
> 
> commit 4d0e4fae8599dbb4b32f9fb34cb179cf3508509a
> Author: Alex Elder <elder@kernel.org>
> 
> dt-bindings: toshiba: introduce toshiba,tc9564-clock.yaml
> 
> This commit adds the Device Tree binding schema, clock and reset ID
> headers, and MAINTAINERS entries for the Toshiba TC9564 clock and reset
> controller.
> 
>> diff --git a/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>> new file mode 100644
>> index 0000000000000..2217eaea05e21
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
> 
> [ ... ]
> 
>> +  The clock controller exposes a set of simple gated clocks, which are
>> +  controlled by two registers.  Each is derived from one of the internal
>> +  fixed-rate clocks.  A total of 21 gated clocks are implemented within
>> +  the chip, but support for enabling and disabling only a subset of them
>> +  is provided at this time.  Two clocks (I2C and PCIE) are marked critical
>> +  to make it clear that they should never be disabled.
> 
> [Severity: Low]
> Should this last sentence about the I2C and PCIE clocks be removed or
> reworded?  After the v5 update, neither this schema nor
> include/dt-bindings/clock/toshiba,tc9564.h marks TC9564_CLK_I2C or
> TC9564_CLK_PCIE that way anymore, leaving the description stale.

Yes, this sentence should have been removed when the comments
in the header file about these clocks being "critical" was
removed.  Easy fix.

					-Alex



