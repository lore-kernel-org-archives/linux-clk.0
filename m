Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315351;
	b=xiZSTXiNzJwZgEAW0I/SDQZMsIxkElmYey3pZbv07q5+zmM0mvO4K3CfqWyx5xwQeQs/
	 wyaEVd+Wj43JjzQZg17KQ7aN76Cl6YxZdGELYBor4AGsp3xHz7AWScWG04ILLW02n2Y8X
	 UzZHMsWsnRvvneDLnxv8tTYgK86bcDN+Q1pNaBy4DTwcXw7xqOHdEJcEtPWyd44ttwmR0
	 7tHsyQDf9JiPLimiAkYNafGeyTzF0RCo1dtjkajHJHqk10WF6f6TfJj8e6lCh82WyR9Pl
	 m9tNnTJvwPiKhwWSHOgJaPeQkT2ka86iovg5066vMmEp2eqm5lleMj+5pP8gGq3FZJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CEKwoUlDo74zvlWeyC+2Mn6N1lqv2MYXZUsUUsgJtuQ=;
	b=RBNDjDObPnY7bvT4BUJvZ0Yt3xm7LQaPb7Ni5L7M6ayGCSnc7ltX1NYPYDwz0EL62O4c
	 qW81sdwZ4y4d526DG6ZfI7LOzPxIl4dolC+jJ4nXTldet1lu2ACXzKmv8VnPj4dN+JZ4a
	 //Tc29/PXTCYs6YZNsf4rWZfFMvF9A8RWNKPoqCB5F3+4f/nyY4TF34d22E9UQgmRgPwU
	 O/HIAtH51YzhmtbYtMFJl5cpmxxSeWGCwFO4Dwl62D7tmFFQPbcu1bwCfVZ7+4yqi1d9L
	 SsAxqd7xGX0iRIRB6Xi75oq26Rz/QCQF42dzAibrPkFVQBa9l3TPnTIkAxPcjrXWIUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=pc7lL3Nk;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1AAA606A33A
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 16:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1AAA606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=pc7lL3Nk
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71ab5e64742so8703648eaf.3
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 08:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796315350; x=1796920150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CEKwoUlDo74zvlWeyC+2Mn6N1lqv2MYXZUsUUsgJtuQ=;
        b=pc7lL3NkU5dRwlpdMfpjY6nGL/vfNbAAmP+WSHhQFozyjbCDPs3V4p4oeLnRticyS2
         o/QWwC03wj7+pef/cDJCZUqWmb6zAA3VKlz2vZTNpJgcz4E7h8ndvBGc09LTb9SL/svn
         z+Y5RtwRKugFgLtQdsMOoqdWi2gf7rai4EUSOKfGMWFFd8xDz7rj2GMglysO6o1os+mf
         uxXkrpTDdbCr1ODuRo0KA1+5upI/7Ra8qDrWTCmkTEATUCoFpUzm70IeN+nwnhqSSeNh
         iqThfGTixIdBcqeLdOmKw5H1LZLo7tRLQ3l3/2sc17lkFFNoxoUwNIHeOiOnMQg2OAvY
         rGXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315350; x=1796920150;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CEKwoUlDo74zvlWeyC+2Mn6N1lqv2MYXZUsUUsgJtuQ=;
        b=u+AQ/C1SHnDE1x797G1w0oEah6DIDF8Jupc87xZ6cQQDcS/EhYvyMmjlcRYEblsdJm
         dYjPvOdlmRMFMpjQt9HWiZXEpEotB5CJLBRQDcoMEvcHltUHbPLtzEmdO2ukRXI9vFK7
         y652WmYgmzAet03SSDgmGmrQ4HK7btvmnl4+qZKiybbofKBeV56+ET1w4usMHohOT/ry
         pMzprYpaNmaasJoZKZNV++1vkgffekIJB++yVgAl2liV79Qth1nTmAO4M0i9oUsm2NNL
         wsrAP8C6o3V/wWBgOzlPX2w8y2L3KdUn/22Db1jYYxND0gE4ODeH0MsWbsQGg1CkEmt8
         odvA==
X-Forwarded-Encrypted: i=1; AL+hErEV3JlE11B74wzJbSrIHLx9B9k8kigeBJqdBYz0OoNKLN1NEhK+OZ3HR37qXhpmRr4BiXN859nl4oA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gWZqkhBgrLPHo5P3QmRwXzpXraZPgDiDQTZ64gj+MuPrvFGyE
	/2oW6TsoKOPKS8/g2TAvApXIHMBhInq3WNTU8Lv2JlmlELuwD+OVxGLwceGAc8tJmuk=
X-Gm-Gg: AZFdTZeJ7c7Rm8NwzpdXbPdInxXmrEOyx2ELtWEiVYSpBBfDLar0MXyIj6qNGQ7vhdS
	tgtSgbJHHWbTeDeZZJgnatdQmuvBzH/Is8uh3jGDRc4dMuNU6WS5gWK9mR0TZznB4T2S8gOva2n
	/kNkHuyDL2F49dVntFWp2IXM61TilsPwuQqJOfFkb7P7j4IStMH6vTh/5ED4wjMNVdJxQ75ettP
	8p2WkN0JnrFDdTzP+aSR20LQL3VhGUPxgHtvbAUCknm95c6FdDJ0iaxcwHmob3vDmbAo9HaQaY+
	6aXlwkTVeS12mbABToOT+QnuK1zg9V3LG/BNAh7d0B8NRnZOW/d7c+FJwtCYGWtfyvr8JuKxO1O
	7+Z2FW1oB762RBgNs+VwqYTo12NaI6jQBjaQoB9R2WjKdD3m8C7WCofFg0cDGFb0DVsEfoGDfMa
	DC9hcpD/a9f+s1B/OhY2NrrJop4/634ovrDcDsFKPRd6iowgrXCl62eTqziF6PwFBis4uOpGUGp
	9iTTuUHt0kU9nM1RErx24lhkUsfMrncBm9A5hCe/JMk64RSR8+qwBFEvUA6ZfaLlnt/iCKP61ui
	1qz+rfT0paES+mRY84MFktghwzNli4Y=
X-Received: by 2002:a05:6820:618:b0:71b:436b:6f91 with SMTP id 006d021491bc7-71b47fed4bfmr34076560eaf.40.1796315349927;
        Thu, 03 Dec 2026 08:29:09 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0ce888sm37222eaf.4.2026.12.03.08.29.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 08:29:09 -0800 (PST)
Message-ID: <e224d6fb-2d42-48b4-9a89-6986bc20dd52@riscstar.com>
Date: Thu, 3 Dec 2026 10:29:08 -0600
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
Subject: Re: [PATCH v4 3/4] reset: toshiba: introduce a TC9564 reset driver
To: Jerome Brunet <jbrunet@baylibre.com>,
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
 arnd@arndb.de, gregkh@linuxfoundation.org, daniel@riscstar.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com,
 marex@nabladev.com, changhuang.liang@starfivetech.com,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-4-elder@riscstar.com>
 <177dec54772e01a5ee48feaf27fc600f7fd4708d.camel@pengutronix.de>
 <179630588443.3767986.11954138491151588195.b4-reply@b4>
 <c81b6076e3c9db151c033850df90dbdace78507a.camel@pengutronix.de>
 <179631471105.3767986.8257648807787287380.b4-reply@b4>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <179631471105.3767986.8257648807787287380.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/3/26 10:18 AM, Jerome Brunet wrote:
>> If you're fine with this, I won't object. I just got triggered by the
>> optics of a "reset:" patch touching drivers/clk/Kconfig. Because of the
>> shared dependency on patch 1, I expect this patch to go through the
>> clock tree anyway.
> The reset patch shouldn't have touched the clock part, if the order
> had be been right, as I pointed on the cover 😉

I will send the reset driver before the clock driver.
The Kconfig for the reset (RESET_TC9564) will select
AUXILIARY_BUS but will say nothing about the clock
driver Kconfig symbol (COMMON_CLK_TC9564).

The clock driver will follow the reset driver, and its
Kconfig will also select AUXILIARY_BUS, and will
*imply* RESET_TC9564.

That's how I understand what you prefer; if I'm
misunderstanding, please correct me.

Thank you for your quick responses.

					-Alex
