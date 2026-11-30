Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064449;
	b=cXWHMlMOcq/tb6fMYJNVNZ+8/+fpoHJbB8TZu4IIHbyITN5r2fcppXI0FTa0le50nQ3Y
	 Xx4tlFyPH9cG6CWGdYEE+i9TbCJ8XI5h6zSGwuHpoxEeici4TN2TWM6hfP7YHaztggFzK
	 EzYnbLjkn/FnuwuebJaxhr7tWbOCuO6Kgs5ZStONfwPyVQrVTeyqUu5+7UUyxu65eetQf
	 Z3C3AsRKxikdyKYay5reEcDvjtZ4DuDDkmtk7ihwENSlHyb6hsHYieqtyHyqmrTDYKM2k
	 cMrgC3HPUgrEyLlCoNvACgbhgH7S0w1MrQUyMgTGal6g0aicdRoYI5xUsfxVOlPdaMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2OkRvUz1M1Ei3/qR9JHaOsu0xbvcQMz6lcUBl9pO7qI=;
	b=xglM9FWlJ4mVSfYK6aGV2hmVWT86SNsVZgCxvkhbsJCjUHcV1C58dRXEj+3oUZm0BOKv
	 aaNgn7fd3dfQ05LUYJmveXFsAuCyJlWQ737kcDrIvMWb8Os3I21bW2izyVegPIYXuR8lG
	 duDd1a/9GOsDTBuqWR2W266pCQRQGDFWd+22jhUxMWYqPa/Ppfg1OjFdzb79IPPcDmb76
	 iEl/kj+T+vUJfm7Obm5idO8zg4yGBEuvXJhR8qdaRKLMBn6WuwnH705+Bs4VeJ2u2o1ft
	 fJIsY5iTOTPTY8ey2xfsB245yZCHUJ75kMZDr+VItqB9GUGlTnSpuYA15adiuDiKVpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=uHzQUn4w;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 646E3606A320
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 18:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 646E3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=uHzQUn4w
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso7161359a12.2
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 10:47:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796064449; x=1796669249; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2OkRvUz1M1Ei3/qR9JHaOsu0xbvcQMz6lcUBl9pO7qI=;
        b=uHzQUn4wp6gBWpcGQrboeY8qAsG3BckADaLhmuRTT1mMAWYirnKCALxXM3hDgBwVBj
         26zUb2sD6gCfVe2Mfp3rTosufrZ+xIKRzpNRROGMtXSUdNXPCSUiUYt6sh7DwLrSViGa
         XaoM593paMD6IqOa7AlwY5u4Jzgx2ir4ITSEbDVJe0T6EAG1LL7uVhC3OOCXphPh90HJ
         JvGYC/0aauQ8Xgt1eGnVmbVSTt8v1mebzSA0YwjYKKeN+y+Yuxj93YqxJOAiYsDJBnTY
         GcxIxIg7X2tKhWBYwLBKS0S1PpEeYl1yNVLpfj8SDmXewehNWSbJpx6Wr0dPKYmeYH7t
         qBUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064449; x=1796669249;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2OkRvUz1M1Ei3/qR9JHaOsu0xbvcQMz6lcUBl9pO7qI=;
        b=VqxuxM1c8HDiHhNT4DFjjfazBGDQUmLPPL1JdReor84Qae9qvrsAX1UFwv8Ag0tbi2
         NbpfgvinQEKR80q+mAzhBvyv1C3k6zmR1ggqxq4GlCeUQLnbpj+fSqLRiEJ1plH7ZzCX
         6az+0cM9I3Up8rGU/Sn4g6dqlyJ5E5LsgZzratlW80gwikbpo4srvU3BNQJnaf359lIw
         RIZhxE49RG7EiTb2izzsv4WhVo05IFuxoBbCveoJMNt+gDLYfkUOBrOWSnLwC9v0Oqnr
         uxvp43JIcytKQNTrS0ZuoN/QQZ7fjaXXM55lHTtRjIKMVlNp5VH5rr/gs6cvFw20UycY
         XT+Q==
X-Forwarded-Encrypted: i=1; AL+hErGdu4Prprz7CrRujHQ1q2WUWUS6lI/X82kaP6nXkbblowTbmYZtOsg/+SNnHG0XcISAv795m238Yog=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ztcbx0wbABeo1UTnldOt3cv21M6YNTeGXbYdt2/ki6BXJd1RA
	Q3Cu9/G57TimgD5G7at7cdDs5cKXuo56I7Dq8XVzlZVYnXUtW8F9Gw5uR6jlT84KxoI=
X-Gm-Gg: AZFdTZdCI9+Dw3zn8LLTb8LeXowp4FGm+B7EJcbatTTe6dVouBqfTo6SsXC1Tz/co67
	pthHyQCd1kSkxpo85QqoOvLEW+mkttkO/yrYu3ftrUiHyvSz7qScoD7kmBa+TsteYoEd+qW5xB6
	FNdQy7X8KGEsIzKhucYou6YWR6bUYovcw6OEkiTNxKpS+m2Xv0GC5uXN2TGUcMJqMzmuLbB1KEZ
	xUgA8l67IHD79ERngTmJpPuDzRvdzGa2RS685+45m7QsM+ow1NsUUe9GiYY+i0ezpXKEcJTgjfb
	W1JRJNoR0h5QnuwKKC0d+47omqc9snFS3lGG5OfqtpNdXFmRHwuxw41Qm1+KUcoJMtTMIBAWfwf
	mhNO0FAukHE9FXKCJTE8YcK8T7bLF82N7hPZBvL8Rd6gDm0k/11/0rVSrVVmYno/qwRv6BL82KD
	4w4KplpU8UlP61ErEYvk5x9yHHI7HxAsc16eqBoqS7FbdSJ4llioBmBZ/0PCPKzNQewVjqAL490
	+EB3GX6yd47WOopaILqQKW6LgNbujiPNr8oak87ygjIZ5uNkBQ0yD7UgzqvjCXbqQElorK60Xfb
	yEoxxGCMl2LSVveMbQjP2tQthuQuVCH2
X-Received: by 2002:a17:90b:388c:b0:3b0:a378:1cf with SMTP id 98e67ed59e1d1-3b41c9b2d39mr35355722a91.22.1796064448623;
        Mon, 30 Nov 2026 10:47:28 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41aab4729sm53305254a91.0.2026.11.30.10.47.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 10:47:28 -0800 (PST)
Message-ID: <c427f0a9-aeb7-4942-91a3-85d74ac6dfce@riscstar.com>
Date: Mon, 30 Nov 2026 12:47:25 -0600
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
From: Alex Elder <elder@riscstar.com>
Subject: Re: [PATCH v3 1/3] dt-bindings: toshiba: introduce
 toshiba,tc9564-clock.yaml
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org,
 abelvesa@kernel.org, daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com,
 alexandre.torgue@foss.st.com, marex@nabladev.com,
 changhuang.liang@starfivetech.com, devicetree@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261125202141.1288493-1-elder@riscstar.com>
 <20261125202141.1288493-2-elder@riscstar.com>
 <179580249573.2809466.11034484697919897942.b4-review@b4>
Content-Language: en-US
In-Reply-To: <179580249573.2809466.11034484697919897942.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/27/26 12:01 PM, Jerome Brunet wrote:
>> Define the binding for the clock and reset controller that present in
>> the Toshiba TC9564 SoC.
>>
>> Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
>> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
>> Signed-off-by: Alex Elder <elder@riscstar.com>
>> ---
>> v3: - Added Lorenzo's Reviewed-by
>>      - Changed to @kernel.org e-mails for Daniel and me
>>      - Only the gated clock IDs are now published in "toshiba,tc9564.h";
>>        the PLL and internal fixed clocks are implemented and accessed
>>        only within "clk-tc9564.c"
>>
>>   .../bindings/clock/toshiba,tc9564-clock.yaml  | 73 +++++++++++++++++++
>>   MAINTAINERS                                   |  8 ++
>>   include/dt-bindings/clock/toshiba,tc9564.h    | 40 ++++++++++
>>   3 files changed, 121 insertions(+)
>>   create mode 100644 Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>>   create mode 100644 include/dt-bindings/clock/toshiba,tc9564.h
>>
>> diff --git a/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>> new file mode 100644
>> index 000000000000..026ed949f0f0
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>> @@ -0,0 +1,73 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/clock/toshiba,tc9564-clock.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Toshiba TC9564 Clock and Reset Controller
>> +
>> +maintainers:
>> +  - Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>> +  - Alex Elder <elder@kernel.org>
>> +  - Daniel Thompson <danielt@kernel.org>
>> +
>> +description:
>> +  The Toshiba TC9564 is an SoC accessed by a host system through the
>> +  upstream PCIe port on the PCIe switch it implements.  The chip includes
>> +  an embedded PCIe endpoint that provides access to various peripherals
>> +  within the SoC via its BARs.  These peripherals include a simple
>> +  controller to gate internal clocks, and a reset controller.
>> +
>> +  The TC9564 chip has a single input clock.  Internally that clock is
>> +  multiplied by a PLL, and the PLL signal is divided internally into
>> +  a set of fixed rate, always-on clocks.
>> +
>> +  The clock controller exposes a set of simple gated clocks, which are
>> +  controlled by two registers.  Each is derived from one of the internal
>> +  fixed-rate clocks.  A total of 21 gated clocks are implemented within
>> +  the chip, but support for enabling and disabling only a subset of them
>> +  is provided at this time.  Two clocks (I2C and PCIE) are marked critical
>> +  to make it clear that they should never be disabled.
>> +
>> +  The reset controller uses two other registers to control a set of 13
>> +  resets that can be asserted or deasserted.  Here too, only a subset
>> +  of the resets can currently be managed, and the I2C and PCIE resets
>> +  are treated as critical.
>> +
>> +  Clock and reset IDs are defined <dt-bindings/clock/toshiba,tc9564.h>.
>> +
>> +properties:
>> +  compatible:
>> +    items:
>> +      - const: toshiba,tc9564-clock
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  clocks:
>> +    maxItems: 1
>> +
>> +  "#clock-cells":
>> +    const: 1
>> +
>> +  "#reset-cells":
>> +    const: 1
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - clocks
>> +  - "#clock-cells"
>> +  - "#reset-cells"
>> +
>> +additionalProperties: false
>> +
>> +examples:
>> +  - |
>> +    clock-controller@1004 {
>> +        compatible = "toshiba,tc9564-clock";
>> +        reg = <0x1004 0x10>;
>> +        clocks = <&tc9564_xo_board>;
>> +        #clock-cells = <1>;
>> +        #reset-cells = <1>;
>> +    };
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 93abbb315065..4d1f4cbfd731 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -28332,6 +28332,14 @@ F:	Documentation/devicetree/bindings/media/i2c/toshiba,tc358743.yaml
>>   F:	drivers/media/i2c/tc358743*
>>   F:	include/media/i2c/tc358743.h
>>   
>> +TOSHIBA TC9564 CLOCK/RESET CONTROLLER DRIVER
>> +M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>> +M:	Alex Elder <elder@kernel.org>
>> +M:	Daniel Thompson <danielt@kernel.org>
>> +S:	Maintained
>> +F:	Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>> +F:	include/dt-bindings/clock/toshiba,tc9564.h
>> +
>>   TOSHIBA TC9564 PCI DRIVER
>>   M:	Alex Elder <elder@kernel.org>
>>   M:	Daniel Thompson <danielt@kernel.org>
>> diff --git a/include/dt-bindings/clock/toshiba,tc9564.h b/include/dt-bindings/clock/toshiba,tc9564.h
>> new file mode 100644
>> index 000000000000..7de8c8165199
>> --- /dev/null
>> +++ b/include/dt-bindings/clock/toshiba,tc9564.h
>> @@ -0,0 +1,40 @@
>> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
>> +
>> +/*
>> + * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
>> + */
>> +
>> +#ifndef __CLOCK_TOSHIBA_TC9564_H__
>> +#define __CLOCK_TOSHIBA_TC9564_H__
>> +
>> +/* Clock IDs */
>> +
>> +#define CLOCK_I2C		0	/* critical */
> 
> Name seems a touch too generic.
> If everybody named clock this way, we would be very likely to get collision
> in the DTS.
> 
> suggest TC9564_CLK_XXX

OK, I'll follow that pattern, and will use TC9564_RST_XXX
for the resets.

>> +#define CLOCK_PCIE		1	/* critical */
>> +#define CLOCK_MSIGEN		2
>> +
>> +#define CLOCK_MAC0_TX		3
>> +#define CLOCK_MAC0_RX		4
>> +#define CLOCK_MAC0_125M		5
>> +#define CLOCK_MAC0_ALL		6
>> +
>> +#define CLOCK_MAC1_TX		7
>> +#define CLOCK_MAC1_RX		8
>> +#define CLOCK_MAC1_125M		9
>> +#define CLOCK_MAC1_ALL		10
>> +
>> +/* Reset IDs */
>> +
>> +#define RESET_I2C		0	/* critical */
>> +#define RESET_PCIE		1	/* critical */
>> +#define RESET_MSIGEN		2
>> +
>> +#define RESET_MAC0_MAC		3
>> +#define RESET_MAC0_PMA		4
>> +#define RESET_MAC0_XPCS		5
>> +
>> +#define RESET_MAC1_MAC		6
>> +#define RESET_MAC1_PMA		7
>> +#define RESET_MAC1_XPCS		8
> 
> Those ids do not belong in include/dt-bindings/clock/

I only combined them because I saw other examples of headers
under include/dt-bindings that combined both clocks and resets.

But I'll create a separate include/dt-bindings/reset header file
to contain the reset IDs.

> 
>> +
>> +#endif /* __CLOCK_TOSHIBA_TC9564_H__*/
> 
> Nit: missing space before the closing */ in the comment.

Good catch, I'll fix that too.

Thanks.

					-Alex
