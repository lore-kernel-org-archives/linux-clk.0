Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149374;
	b=MYkkzEG40Zs02nSZX1WNad7F0Gm+eHme5iIHgeip1YjpqjqZV4evs5yjxbjDE3A9bmm7
	 3boVY2j1ENRmI/MnXeES1yJjvz2U04Inmt3pUQExVv1yUQB5gnmsTPEoWesAwtg5rgY+K
	 KcV56bsYdBN0LAJ9XUZQieUGXIu6cE6ZuDeHAnaGhgI68f9OZtyFOaUuAIgvfaA3tzP4m
	 3CuTZP6suhbDXno3JaWyefRVrHZXTdBL3hYipABBIYtUlbcSuRYENlD2j/NJC+nlzLQ9e
	 MiBWfWTgEnWcAvbqyBYNJx6BMR+DayQYfc100U6MPBkYIhv0MW5ojCJdr1e46c6WV7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=QZ9LfOYL7RQfYo22sQWOeV8wzzIpThUXutI1ADaDVLc=;
	b=bACwDTf2L0eblxdnaD5RbGgDieuDLA8hFMKb5Ga/8yGIRt5HTWoqeGNUwZ8GzK5xu4vS
	 H5HjrBnolZ2i2xsP4SP5JFTQMnrSfTY0vpTWRlqgLF9iQlzPNUC5bapAxlBqqo9E0Luoz
	 B/fmCbD+66Q4s5zGw5GrRnlqpMmXWVZtsbFTsjIRW/OS0FJOXrl0pPcVISiwdONmMjK1M
	 LrfD6FHlrPWq+F+V/uf+dZW+S5JOxozXosr8ONaYmNzL/tUYcIBdQYAAcKu58T1F68ZLj
	 1JhJOmy3gfEplmTWrKHFE56P/87PfkAShvOOcbqC9v6v341zpYT51ugcGeZWRY4GFDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=KFGd3bz4;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20624606A684
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 18:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20624606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=KFGd3bz4
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-53dbe9b8d6eso8523499b6e.1
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 10:22:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796149373; x=1796754173; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QZ9LfOYL7RQfYo22sQWOeV8wzzIpThUXutI1ADaDVLc=;
        b=KFGd3bz4JrbC8fBkhe2lfPNabO6g9JuiNW93rgXZdL8bfT79o4xmgSCKONt3kK+onh
         7DpiDIepp9524o0iCyoP7EygNUXsCdzmBvb1UpS/tOwJVXp5l6Q6zqojxFkDy9otOFa8
         icvGdhlrHg4G9XDki9Q9MeGXVbpYEVce47P6WPXRe/AlRXwWrwSxXwoQhI5U3fpDdFnC
         k/3fzmYO+wRTl2waM2fBBpcJD8SOP2FCW8PvpetUxcPbfw5ovfvrG6dY7QuP1qtq0nGb
         Kq+pqNCAFSB+5SObTngTjvWo4GbGqU3TJ8NRAlofYIoVArMnoCBtSxrUQR8VayJ4BBqu
         y84w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149373; x=1796754173;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QZ9LfOYL7RQfYo22sQWOeV8wzzIpThUXutI1ADaDVLc=;
        b=gtni5vq/gQTFsY+YSVs13qEvo5389Tqq6ANmKR8p6i4wsj0W/9BTgI5ulP7bgAISHV
         /Oq/V/zU6jOQPnowIZazkk8U27uR1c1pBe8R8BpcF0IB/xJT4fS6E816Ls/YXBTCGDYt
         hdQCYaDy45IRsECY2x2HFPYqrdgTq29z8PbsfKq/2K5Sqi5uRRof6V3WBXv8W1QkxH1f
         xTlSguGZCxmMVBKVPEQBySa40fgEaNfwiVACH8z9BMFdL26W+FPJoYe9aBNkJoKBr4TO
         +CcxzVH8yqWwOYbhUZbqQb2uDg2eL+nlQcYIrbtMBmc1tPo8dOp5U610lPzjRxPveQbE
         v6WQ==
X-Gm-Message-State: APuU4Z+VcAHIitKsqkcmYK+hXltmeXbm+gJcAw1nqKbGvMVca/Vwrkwe
	Jp1hHBFoO/bwdqYvioX8Z7yRl+7AboK3ZdJ5MdT2zLB0pUc2tDRKQSbDusaWYfFdRK1+2reVgMR
	HXdkayv8aSQ==
X-Gm-Gg: AZFdTZdkM6V2jaQAmyur98RA9jCpyH3GgbFtuCUQmSFmZ/gNUq85s8LqDgkhoxZdpfS
	6oxzE6HnaSdHjQ11pAv1ewW8yXmOIuT1baPj13m6YR+dU7umiWrpp5CIQjfktcfVXbGQ4HHgWzQ
	bW0wgj+SMyc6XyDXFgT4rYdS8QOes/JiZvUCeGFVRf4htj/BRyZ9JxgtB/2EBWTBkHBnV5ypMFy
	gEAEBYnZ449VIaNaqfY5MdykggwYqKGcJiKY2h+ijPJPx354oJtYOumqh67t+O3VfGhSU96RPpr
	d5DBf+4Gq/JumbAmnvIaw9vghlhn6BlTP7NZ7UNWNeU1dnB1KRxKlZl1PPeYlAIpXceCVXmKAg3
	P2H4sR2a5BAaJl3MyiNiI/z6ldZd8jK09JQaSUQJF05lCSJSKQPhJjfrqxFryaMb9SOzlkdmO9+
	2o+0Itq0Ajxsmb9o1T46yyNrPS6GwpJkW/hLk/8xEkmv3KiK6SuFf0Qs5sYfbYobzIhB2pBxl8l
	flcVpRT0Ht6WcwYmP2d1loaQPHLY7FkC0/XquGfiJf+yqGKiAL0jVdBuMfIvF4ef/kP4B6bgB89
	RyEy4G8kdxTLps2qmSH67RScNwqKkSw=
X-Received: by 2002:a05:6808:4f68:b0:4d6:9133:cff6 with SMTP id 5614622812f47-57a0bb5403dmr31597741b6e.29.1796149373147;
        Tue, 01 Dec 2026 10:22:53 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a35655a5bsm28434673b6e.13.2026.12.01.10.22.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 10:22:52 -0800 (PST)
Message-ID: <93ecbd72-7cde-4399-ada3-e13b1455a6c3@riscstar.com>
Date: Tue, 1 Dec 2026 12:22:52 -0600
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
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-4-elder@riscstar.com>
 <sashiko-outbox-243665@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-243665@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 10:16 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] reset: tc9564: missing select AUXILIARY_BUS in Kconfig causes
>    link failure

Yes, I will fix this in v5 (which I will send in the next day
or so unless I get substantial feedback before then).

> --
> 
> commit ddbbc3eed2e024c35658a17b6bfba3123a686580
> Author: Alex Elder <elder@kernel.org>
> 
> reset: toshiba: introduce a TC9564 reset driver
> 
> This commit introduces an auxiliary device driver for the Toshiba TC9564
> reset controller and adds its Kconfig and Makefile entries.
> 
>> diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
>> index 673bca1e594e0..fe46877ea1cda 100644
>> --- a/drivers/reset/Kconfig
>> +++ b/drivers/reset/Kconfig
>> @@ -369,6 +369,13 @@ config RESET_SUNXI
>>   	help
>>   	  This enables the reset driver for Allwinner SoCs.
>>   
>> +config RESET_TC9564
>> +	tristate "Toshiba TC9564 reset controller driver"
>> +	help
>> +	  This enables support for the reset controller embedded in the
>> +	  Toshiba TC9564 SoC.  The device is created by the TC9564 clock
>> +	  controller driver as an auxiliary device.
>> +
> 
> [Severity: Medium]
> Should RESET_TC9564 select AUXILIARY_BUS?
> 
> reset-tc9564.c uses module_auxiliary_driver(), so enabling RESET_TC9564
> without another symbol selecting AUXILIARY_BUS fails to link with
> undefined references to __auxiliary_driver_register() and
> auxiliary_driver_unregister().

Yes, RESET_TC9564 needs to select AUXILIARY_BUS for exactly
the reason stated.  My cross-compile builds using "defconfig"
did not catch this, because AUXILIARY_BUS is already enabled
for arm64, arm, riscv, loongarch, and mips.

					-Alex
