Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827995;
	b=kbcdS27E6ozNx+U4J1PSWFr7Nutr2iBUtudGRS3KnFUtgGACylFz+uPQYUh/2l63P5ZV
	 Xda0DjyPvRVa4VhbdUyMjRA8yAv9UuvDpb51p1TNhPJXbVvDqDYicnoJIpU7C9lMQnHjY
	 n6rD1uACRR0l0yzELExsVyT76mTABqGWDQgBn2x40qZZtuuWdASmyfFQXYDQL/yyv7UK1
	 lWFM3yjhfRJrKP5F1Xh11w34hM2DXIwzSuIdzAmppFiSEjZ1OT5t6UAM+JKqjnYtxoDZv
	 VAqdelZD2cXy00HVaTqXQlpDk1m1n/gTZQD3W92ONGGNPiJ/nmi4zM4uicSjHXIPXxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FsSGTgRLnWE9Vs/8lQC4RZp6Kk1rsKx8ottmNcMrKh8=;
	b=e+MNKKMTCFwockX0Sh9vbElcnudAkX+7zaPkjehIBKdG6RSjm5n3ynaioLrhpjZdND+m
	 kgO/TX82G6l7btoEfJGbF7UEM/x9pML+YgDax2oQY5jObB/mfBqUmT5bx56cHNkXQd/WD
	 UyTczouMAyT7LWqTQH+jOFYJLCWqxNZKSC2eBDRESfyn2/P7nXqQLF9wj4ZZ2rTEQ+j7P
	 Xn0RF1u9Xd9HAHiwhhM9vv4lsmexjLHMAyOIviM8aa2rQdUB97WuwCMV5oqTXNfCFvc2u
	 UJtNlZYZhRuo6UUW6FN4Uor+aw7dMpAhmCh0VRqz4P6j5miTDUFssN00F8IOZqoyLoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=TMs7Q7Qt;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A473606A33A
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 14:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A473606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=TMs7Q7Qt
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-862b090e41eso585628a34.0
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 06:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796827994; x=1797432794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FsSGTgRLnWE9Vs/8lQC4RZp6Kk1rsKx8ottmNcMrKh8=;
        b=TMs7Q7Qt5+iEVZgaRLyr+Jzlxifk7AUnLkniSDVM0orVfYVp94DKv5kmMOhIiYWkjU
         4Py4rY4/zYlYx+CmDOQmiqh+sA7VOrr02aqQYtqf+/ma3sb05xqkZPAqkMd/PJuE2ncg
         Ve/FCVs/CG/UYBTcEZ0LTFLFbu+tEMKOOY2/Igx6MsERR+Auo0a8cyEyk9QJffl/xPZv
         B2FUm1qAguAqRI+BF7PjbkSe2MKkZLPBfxg/M3Tbz2wcK5GqB+R0PVDn6Xuo9brdifAc
         V46E83dl+IXcY4+O2EYInnIGUJ48WfandxdslVmE9mhSYHPbJf3c7qde1wNQ1FDO0Gvt
         DINg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827994; x=1797432794;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FsSGTgRLnWE9Vs/8lQC4RZp6Kk1rsKx8ottmNcMrKh8=;
        b=ZYkuUr8/dktzzc1lpvrFDXM3ARp/wiD7Ym5k6ywlw/4b6dLeIS45QELRVFvV3kpkTa
         7BpJ3ii6Dc7V27ZIPWtsulnf0VhF+aDO4aHQo5cPrMrmVJroRuamdUn23hNhGO5IyAet
         SFhh1RG01ZWg4WcfVLZ6apcXX1pXNxeSF0q+nJkQiQQnWMFoBOd2xHRJwAEN6Hnsm9fa
         R2sXQXI0XeuTPsgCAnFCVRsnWWWiEoMGfu/gYUpQL/8dsYHsqdkgBP5MR7YkuERMGwbL
         vxi7NwU6guVJxrZ3VhIF1m1lClqwLdErrZzWKBqmXraWbqs5LC82TpUATIlBM1tDVgxu
         qxgA==
X-Gm-Message-State: APuU4Z8V6nXY0be3v8fDd/faNz2IfmyIsJ5uzMNBACUVwtLdUWl5HXys
	EBilApFuSd+D86wix12DiaYN9eG6iN8nSQpxGC17SqI1cIX4+HQoPT8sR7/8V4aN1IGRR+f4wZE
	RPsZ8XV4=
X-Gm-Gg: AZFdTZfTf47ivA4LzRyJv3VAEvrbK6K185r8yBzhQXGXqbhfZnze9tJ3sOOGM1dkBFC
	6hg1D8gYNLu9yGCTjb7/7dMHHERVHzHB/aZ+N6Fh2XL00/trKaUS+JGjVeCy8N2JRzjiynFzpOi
	L0VXtqKv5ZahK8RYMK3hRO2QDdAnDlmJuoDEdiFqUn4OwWycZ3VXzyQsPDaypUXq7Q9/VEVyDvo
	V4lwYApaMdLEJBpJokGvKSz4My3uULuouWYDE9YyjveR/rel8+wyNL4SmA/PH/arIjzl7gRNpjp
	w82uknIqt5jkmzHnVKdu9Nq2/3vUWNSLVubR1HtWSeQRLHrxxYnYlFLDQxBwqXkJu879OMmZUzh
	2T+afhWj76HE7Nc22K89LLLR0J+BlnpDoo27bPxZMkicSY+3S/VX2CdWKYsDR8tA8FFLf8zz2ts
	olsTOF+YW7mUZZ3yI323d9R/iKBw/2PpPqNzsVPPRhRK7KJp+xuODRkwZJHqmMBxk/gSNaLLFU8
	E+gGqxrWzNZWGGNxpGBU0qr1qdB3j9FaU23FLOci/Hai78oICkMityQamhbIzs4fX/iPC5/41+m
	8w7Ga0i415mYYVJBO8Hk+YZQCXQpyzE=
X-Received: by 2002:a05:6830:7199:b0:862:acfe:9281 with SMTP id 46e09a7af769-8643c4d2ee8mr2214602a34.15.1796827994068;
        Wed, 09 Dec 2026 06:53:14 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d9838d2sm2454330a34.22.2026.12.09.06.53.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:53:13 -0800 (PST)
Message-ID: <85098e37-bc7c-4823-b879-d6373397caa8@riscstar.com>
Date: Wed, 9 Dec 2026 08:53:13 -0600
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
Subject: Re: [PATCH v7 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564
 clock node
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261209141839.1235590-1-elder@riscstar.com>
 <20261209141839.1235590-5-elder@riscstar.com>
 <sashiko-outbox-258918@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-258918@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 8:31 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] arm64: dts: qcom: BAR4 translation fails for TC9564
>    clock-controller@1004

The above is a known and expected problem, fixed by this series:
   https://lore.kernel.org/lkml/20261105212412.591931-1-elder@riscstar.com/

> - [High] clk: toshiba: direct int/pointer casts break 64-bit builds in
>    clk-tc9564

This is simply repeating the issue reported in patch 3.

					-Alex

> 
> commit f2fd9e33ccfab50083de967ab8bd2f4f555a73f7
> Author: Alex Elder <elder@kernel.org>
> 
> arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node
> 
> This commit adds the TC9564 clock and reset controller node under
> pci-ep-bus@4 along with its fixed 25 MHz crystal clock node on the
> QCS6490 RB3 Gen2 board.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
>> index 6cdaf5d235461..dc62fc487645d 100644
>> --- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
>> +++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
> 
> [ ... ]
> 
>> @@ -979,6 +986,14 @@ pci-ep-bus@4 {
>>   					#size-cells = <1>;
>>   					/* Map 0x0-0x1fffff to BAR 4 */
>>   					ranges = <0x0  0x4 0x0 0x0  0x200000>;
>> +
>> +					clock-controller@1004 {
>> +						compatible = "toshiba,tc9564-clock";
> 
> [Severity: High]
> Does the driver for this node fail to build on 64-bit architectures such
> as arm64?
> 
> In commit "clk: toshiba: introduce a TC9564 clock driver",
> drivers/clk/clk-tc9564.c casts directly between 32-bit int and 64-bit
> void *:
> 
> drivers/clk/clk-tc9564.c:reset_adev_id_free() {
> 	unsigned int id = (unsigned int)data;
> }
> 
> drivers/clk/clk-tc9564.c:tc9564_reset_auxdev_create() {
> 	ret = devm_add_action_or_reset(dev, reset_adev_id_free, (void *)id);
> }
> 
> On 64-bit builds these trigger -Wpointer-to-int-cast and
> -Wint-to-pointer-cast warnings, which become build errors under
> CONFIG_WERROR=y.  Casting through unsigned long or uintptr_t avoids the
> warnings.
> 
>> +						reg = <0x1004 0x10>;
>> +						clocks = <&tc9564_xo_board>;
>> +						#clock-cells = <1>;
>> +						#reset-cells = <1>;
>> +					};
> 
> [Severity: High]
> Can clock-controller@1004 translate its reg property when dev@0,0 is
> already a static DT node?
> 
> dev@0,0 defines placeholder ranges mapping BAR 4 to 0x84000.  Because
> pci_set_of_node() binds this static node during enumeration, the Toshiba
> 0x0220 fixup of_pci_make_dev_node() sees pci_device_to_OF_node(pdev) is
> already set and returns without calling of_pci_prop_ranges().
> 
> When tc9564_function_probe() calls of_platform_default_populate(), 0x1004
> translates through that stale range to 0x85004, below pcie1's 0x40300000
> MEM window in kodiak.dtsi.  of_bus_default_map() returns OF_BAD_ADDR, so
> tc9564_clk_probe() fails in devm_platform_ioremap_resource() with -EINVAL.
> 

