Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315348;
	b=oPPEkzceO2LWwcTQ8CYYZ3TVZ3MUtXKpKZ1D/lnS4XGUop0mxr1z2fHDt1WF5BpouV2F
	 eKnf4sd2GkAligPBed3n+bUbM0YUJsgNkLPqDU5OUZFDabTMjmbo0ACPbHj2dRrIcsjQt
	 9WT2uLjZ8mCU9usDejECM4pwdFjV3zzV69Niz+0hJZsZFlzrUPy32oBcmwqE4tzb6nV9m
	 RoFh74D9XzQ0iOyU5EmOWX02DULLiowrRxeFqFg4aEBC3uUjxI/Owlyf3UbvCgy2FZ4S0
	 Z1uXeZCudatbR9JwdrJDhzA8LT3rNvxNcxZoaenFim193guxHqrgUAZfmqGz3o9Bm4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Nzls/3s2qzjGbZqPdF9ADR8/FHhMI9yu+me2doaDW9I=;
	b=HIjPiyXK4wVCnAZ8EO4LjU725USQD2U/4BT4IgDTSZ46YPluBWery/c32z8XwiI8AWBC
	 3tBhS4fi2m8PzVaYCacz4zQrnSNzn0tRVtHVpXoYsL5SdsnThMP3KfrlQ05JEYNOmEpbQ
	 zD6ORs62+LjIGR3ihH8is80yeCw80oXANoMSoAaRT/OjqNr95u9PI3QwIxUV469cMnYlo
	 0Sr0fR3+eOQT0F+VSwZRWcLiBPNSSS2P4ZwHeo0v22mtARn01pHMMPqY4QpQTxS0cVd6e
	 TPINTpI67WVPj2PxQV6fzl9bInG5A5rI5fQKCZff58Enkji4C8qvxiZ240WgllsYa4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=7PElTj6l;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB6E606A689
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 16:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BB6E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=7PElTj6l
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-833e671ee9fso45476a34.0
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 08:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796315346; x=1796920146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nzls/3s2qzjGbZqPdF9ADR8/FHhMI9yu+me2doaDW9I=;
        b=7PElTj6l9c4YIMxd+8jcgIATUFbolDh6b3RUdJX52qr4QpxO42Pdn8lqGpqLT8O8NT
         cS8KfcZoKon2bb/CmU40TL9Z1jRE9mlO9E7NuFLUTtYoHtDQLUj/sDrgLwe/iQi2EI4/
         whktsB3kj+ptUNu8lDt0+N3Q+lFvh/18fpeRGbM8pyjYOYI1VOo26+Mt5xNx9WLJax3T
         ZOV/G48Iz9GYNuHGSWSobBQBgmrofsgzQ7FriNfhc7BQrIHhKljBGwufIBtQHyCNB/g9
         Vm8dL66EZq/ckRYJ8qd8SlVsZjo+rjRobAu7XMEmZM1SpVajmSJwEKuHtbQIn88qXY0M
         btPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315346; x=1796920146;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nzls/3s2qzjGbZqPdF9ADR8/FHhMI9yu+me2doaDW9I=;
        b=hU17NtlVhNUC7R1Kiayl0vQ7hhoxlYVaqO6Nk2bvVa11PfgS2kbjIwkl3F0V4lDIkq
         iw5L2Y0puw2ZbqLgcDcNQJvnzRHgyTh6S2c7OJ9PJ9IBvVgyk8Op+22sHDBJgbc2Xxpt
         ttZurDyHUrf29RUhxbDGXdzvdZj8+a44w9JomjYxTPmOUW8K5pz9vPaOXGLPH5LJ2GyW
         /mriU8+xhBU7++meI1OOzurmWSESpbYdYAmrVtz+K4U5S7bHWvPLVRz5KE3WqvS18xDD
         srGj5Y3Ki81EJPmxDMrF2+oOqK7B22DHczxQzgqOslAxW8Po8Sg9GuV5PVRiXXvkRkD+
         4nMQ==
X-Forwarded-Encrypted: i=1; AL+hErHcsXWeS33iFbuyC7bNcLXJMLnT2ddDAHooAMO0/0au88YY44gVMkpkLwE9sV1oNxvv2p5aw3HbLgE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ohTF9iuK6dHI69BhyaX0JyggGAuXaGsIbO4roHzwK5eYmwpU4
	kTaV1mmnTooYSGDJCkPB3/Ld6zkW6Ora28ENHrJ4opJR+TgSSENZZpQCta7y+mVHMwY=
X-Gm-Gg: AZFdTZe31Zof0Y7jQ49bjF6dAUQfYv/uPGU8NsbwIOYaYchfYYnX4bIQuAOQbe7xrpe
	YvRqa/YNrE26tAxz1B0LSZr0dyGEtizYXN8Iq99kDHfHhoHdkdFLTKbD3/b6wF7CDGF4UVMSVwB
	2NCClgrxrctTa62RZv9vryMYlD+isReswG46B9U/r54UpgyUqsrYTOPesjssbLEuwrgbOdYr0IH
	+n9J4KI23wJVroe8Ix3AFsGcZDSmExwQw7F5ul8Knh90PJei3bSv4EBzBTomAi80am8EzH9zAhz
	wCsoyOFix9YkwOSo88EsiWBeQzSEGxdyMPCQkW2AsSMTK3tHTuLp/1VQ21WIZDY3+JjWqg0Zumr
	czYw0hJ4tF5PnDJPE/jO6/QeI5ZcCfOSnhObxhYqfuispR73t6iR1E5J8vjjHpL9/KVFkxgUeI7
	5qEVKA+jQ3BcHPnuy2A7kmtIf3lSHpfmjsmdcwBnC1di0rUXFhtz6Ckyo3jUTZGMxBK5HnVGhxL
	sxgr9AoUHpHxHtRc0vwRaBkBgRTjHbS2PFEnIEBJIW5UhG/2EsBGKRBjirQQ+MtK8+eCPNn974d
	Cmtm2oBsbNK4+hBmxjTQXIxNFpmJ36Q=
X-Received: by 2002:a05:6820:162b:b0:71b:c1a8:b814 with SMTP id 006d021491bc7-71bc1a8c310mr10239478eaf.35.1796315346610;
        Thu, 03 Dec 2026 08:29:06 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0ce888sm37222eaf.4.2026.12.03.08.29.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 08:29:06 -0800 (PST)
Message-ID: <d7db2bbe-058c-43b2-8ae7-8dafd12093d0@riscstar.com>
Date: Thu, 3 Dec 2026 10:29:05 -0600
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
Subject: Re: [PATCH v4 2/4] clk: toshiba: introduce a TC9564 clock driver
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: sashiko-reviews@lists.linux.dev, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-3-elder@riscstar.com>
 <sashiko-outbox-243673@kernel.org>
 <872327a9-1c37-4af0-aab7-2e6707c5766f@riscstar.com>
 <179630455194.3767986.11607648073194181268.b4-reply@b4>
 <c827b20f-081d-496d-859b-bf9c6a4f5b83@riscstar.com>
 <179631464066.3767986.13287406761565723851.b4-reply@b4>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <179631464066.3767986.13287406761565723851.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 10:17 AM, Jerome Brunet wrote:
>> The next version registers a single provider for all clocks.
>> That means there's just one clk_hw_onecell_data structure
>> with a hws[] array covering all clocks.
>>
>> The provider only exposes the gate clocks, and a custom "get"
>> function passes back the clk_hw pointer found within a subset
>> of the hws[] array that's associated with a (public) gate
>> clock ID.
>>
> Well I think you don't anything "custom". There is nothing fancy about
> your device. Just keep it simple

What I have now is simple, but rather than try to explain it,
I'll just send the v5 code and let you comment in that context.

Thanks.

					-Alex
