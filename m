Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313575;
	b=eJ3kSF/c7HZz3o8LpiQqEG9J6Y6DbLhfiKjLX2/apgMZLVXKlNxW7k37p0sGdvsLlhua
	 Nah5Z+aFGZ2PLwyJJTEbQXzudDwmjlAIXpf4HOSMI2hmT6Z8U+41tkIlC2Mzcr2iMnO+a
	 h72/sX98f1EfF6jh7GG8obEcSTVRnRzrK+Fff2Q1vQGoKDQ7PoPGAPREQqD3ZhdL+z6qb
	 TZsJ+ZKyaD+Y2JfYfd1luY3XatJtY86MmYUDLdgCNW1Tr6u69RUL7xFgPte+nPHG+dAuE
	 ZIkds6/SC9Wro34crZ4WFuVFR03yiGIqbRAkPszlpd4BAxX1QQE1qM21MKhSaONoATg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PU92buAZzKuuS7ReNxN2XiOylvjhdBOCuLc8vkVE3vs=;
	b=rADDXWFB2fEMikBALEBbtQ7g+hfb8quf+NboYzZ3XciwWONmCvBbZkfLwDjhKXmxjxbH
	 GZ8+kn+wtbmgefaIYb8OC7BxxqGhisl5jV8vL7vZEPk+XARhFBdmgu9z8n+/hmvOh38kE
	 1mAReWAoyb44ILCAT/gQocIyxAhkSaSZvPZMbIWSiEmcbgII7KfPQa8SR5pHUY6mv1mxV
	 eplA8OxsO0qvi9RzK1TaOG5YxMYC3H7TpZ/21pjHs6G8C2UjxuwQTlXvGCb0lth9p6cnX
	 K+tLkvb0MWr/a+KLEVLckrs+l36+pxR0orGQDY6FSQcu13R/w8uXOhYPIxktUlejcTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=iJAflLt6;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03DD606A339
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 15:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D03DD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=iJAflLt6
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-862aa241d77so10385a34.0
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 07:59:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796313573; x=1796918373; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PU92buAZzKuuS7ReNxN2XiOylvjhdBOCuLc8vkVE3vs=;
        b=iJAflLt6OWOMJ8pEXnjWseC57VtJ9sUK9i8T4G2NFvURZmFV/dKJW7tWCZhkXteCbB
         fdYyseI98VpfbJvmlNcjrBY+EwIK82W57pCecaM+FG296a4s/SyjP7jMPYkXHw3Y2JT6
         qf+yG5Yc3f4AbyDWWvdi7W2YnW39eQLFQ/5wxInG1YQIo8MCuKFCunBc9CO8Bc9pVhf5
         MfK5K98N9dNdQYCjrMJS8oajaK/6Md9lOiPkm9BQfYMpWVtyCBdw4CxAJyqToX/Yd2nW
         3ngeru3AHvQSR09a7SOsJFgDwerpkhq2hbLDf9TsdBFIlNczeq/LrLBoxOBHTDCYNoDD
         51SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313573; x=1796918373;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PU92buAZzKuuS7ReNxN2XiOylvjhdBOCuLc8vkVE3vs=;
        b=GHLKlbOmattxSsRAnm32Al7XsVmbOtxQ/9g/WQIT8DiEnFDsBHsgFQfseWL2hXp3hh
         a/5vgj/3YMem12KIkM1qBe1ArwJSXgZP0kMTQoGCLC/WOWcucL9xbndckMDg9fEbrX9E
         hX+p7GbGR0poeaTvBNfYqfD69UaoxlF3PbSO1RofKTLdO7dTCImszlLB+LSFMRACCwVV
         G5SBbzvb3MqnMy0R326TaGZc5YAjisUVu34SdRBKqYcH8uIWi2FqWEIPB/Ix/csKAcvk
         Y9k9pfTcs0aZQyMt0z535xPxV+2azSWfX7FOCsLGdDi1OrQHVv/HiXuvTFZhzBhuqGXj
         XEkA==
X-Forwarded-Encrypted: i=1; AL+hErHwjMht+bwczogiOp1kZVeEzGOwWnSGDDO0VrHXxGmAz+XdPBIrFCc6K2ov+4Teh6ny3QI2jnGnjRk=@vger.kernel.org
X-Gm-Message-State: APuU4Z87lYcYzlgVguUARgVHwP6J+qE6yG7ELfIdcyf/5UIUTeogNBbH
	pWbtKSdRjzIVmjsI6tuwsXUaGtvoBhATIz7kuoOGllZVYny1QCqvayRnMVuTFfFR1HI=
X-Gm-Gg: AZFdTZd1RCZk3WuB6PaVHpNzs2UpCbt41eYyEXGmoRToz8H0Jx6AJqLWTI2f0oe1AU8
	7zsA+XuVf4Iju3dg/8U8eHb536KYDhFAkM4buhWtbuEK+ibAhcZdALcGSw44hqXiIZ/RcGeXF8/
	O9Vn50irHyS34GAjqbQ9bxUDQ+nWjF5KuzvPIDfWnmYqNUXE8qUcPhLK6UTT95EJ2TSVdrioG47
	8RxVZ+7LEarnoqR1iwKooDrKcbcbX0RLskN0nJhhEr7/PS6Ozbx3bc5R1BdN2HHJ7ZqIe1jAp9Z
	6YTLuKObGgbv9sLCAnJm6+9pravXEiCybQVA90vZIMG5xgPVLq9D1vgaer8wT7COgbPQlgT0uDa
	rHNZFxUrHjrRjB9S+9riiTpv9PIIszVXohwlX4xKi6msHZwAiJnMzTEhSZn7jCf61E0PRdT87ap
	38EAZK8gbpY0ZnvxtItLQvtbrg48JEva1mh35Nhuslf6zxDxBjdT9tZxgxFIGOUuS7A5IHAG/gL
	gspULVU0loHrxqPYDQPgptP5jecd0rUuIympp0tW/pGG1QCSEA9y5fi5ysHsXmObGYp98sDny+S
	GOv7zV3HxV16Dsobme0Htnd9j/BlsYw=
X-Received: by 2002:a05:6830:a208:10b0:863:3892:70f1 with SMTP id 46e09a7af769-86338927985mr26141561a34.27.1796313573449;
        Thu, 03 Dec 2026 07:59:33 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8639242b7eesm16687448a34.24.2026.12.03.07.59.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 07:59:33 -0800 (PST)
Message-ID: <81f2f5a7-0014-4a79-b773-9f4e09bc08cb@riscstar.com>
Date: Thu, 3 Dec 2026 09:59:31 -0600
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
Subject: Re: [PATCH v4 0/4] clk: tc9564: introduce clock and reset drivers
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org,
 abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org,
 daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com,
 alexandre.torgue@foss.st.com, marex@nabladev.com,
 changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261201160810.2422466-1-elder@riscstar.com>
 <179630594987.3767986.1784199712519828196.b4-review@b4>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <179630594987.3767986.1784199712519828196.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 7:52 AM, Jerome Brunet wrote:
>> This series introduces a devicetree binding for a clock and reset
>> controller, along with a clock driver and an auxiliary reset driver,
>> to support the clock and reset components present within the Toshiba
>> TC9564 chip.
>>
>> The Toshiba TC9564 is an SoC that attaches to a host system via PCIe.
>> It includes a PCIe switch with three downstream ports.  To one of
>> these ports an embedded PCIe endpoint is attached, and that implements
>> two PCI functions.  BAR 4 for both PCI functions provides access to
>> registers controlling blocks within the SoC, including the clock and
>> reset controllers supported by this series.
>>
>> This version of the series addresses feedback received on version 3.
>> It includes adding an "imply" statement in the Kconfig for the PCI
>> driver (located under drivers/misc).
>>
>> 					-Alex
>>
>> Version 3 is available here:
>>    https://lore.kernel.org/all/20261125202141.1288493-1-elder@riscstar.com/
>>
>> Between version 3 and version 4:
>>    - The reset driver functionality has been separated from the clock
>>      platform driver source code, into its own auxiliary device driver.
>>    - The clock driver now creates an auxiliary device representing the
>>      reset controller.
>>    - A few definitions are placed in an existing common header file,
>>      to define the interface between the clock and reset drivers.
>>    - Reset IDs are defined in a header file separate from the clock IDs.
>>    - The three clock types implemented by the clock driver (PLL, fixed
>>      rate, and gate) now have distinct zero-based identifiers, and are
>>      no longer represented within a single clk_hw_onecell_data->clk_hw[]
>>      array.
>>    - Clock and reset ID symbols now have a "TC9564_" prefix.
>>    - The function that formats clock names using kasprintf() now has the
>>      suffix "_alloc", to make it more obvious the caller must free the
>>      returned pointer.
>>    - The clock driver no longer *depends on* the TC9564_PCI config option
>>      (for the TC9564 PCI driver).  Instead, the PCI driver *implies* the
>>      clock driver config option.
>>    - The clock driver no longer specifies that it prefers asynchronous
>>      probing.
>>    - The reset and clock drivers have separate Kconfig options, and the
>>      reset driver config option is *implied* by the clock driver.
> 
> It needs to come before the clock patch is the series then, for the Kconfig
> symbol to exist before you reference it

Yes, I agree, and I'll reorder them.  Thank you very much for
the review.

					-Alex
