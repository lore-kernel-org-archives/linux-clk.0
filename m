Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313571;
	b=m1LkTakmUcOaBBlrs8KAi4Sm/VfKaOxjK1A7sAM5p4LvKZ+oBaK9e8zeBi5AlWzd2Cq+
	 3fGZSN9whn1IMve7j8IE1CyPdvXz8gYdEHWZe6Nk/QrPUJM/ZdVSh21tMVLwyMU+bVj+Y
	 JqjwIqdE9oOejRHV9Cm/qgKeJQUY4PE0oE9IEUjkybFq6+zM+l2OH/RXv2AmADJmuV5EL
	 H+PF3XDH2P/pOgSCSerRbDLJ17q7dk25WzjbgdH7sBTPv7yFq7KJE3epfGfgwFhR9iWG6
	 YZTPs9pCmFYP0EUTGxaMnV3Dkou+wfUUsEFWOUauxjeljHsm0bMpyCQMzPMEHTlAaWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=X5ND2Z9RCKqqYqcY5L2cqeSyy/gwVlw2L7+IxuCQg1Q=;
	b=prtU5QhQXpRyWA1ZilTHnxJ5Y20oCKNYAqExbL3J1J1wzUdnYS6GYEYMj8DQvvS75a+Y
	 NCIT6bxFFOE1W3HtSANbhmsEQFiHwcO8S8Dj6VcWO8BUMB2SBtW3UVcmfRXtV1R9UtOth
	 Y/a3I7wPkVrAi9+sxLhFyCxbYIXCSyYSOj9jR8tKl2Ctk0LPWWzvkbo7I0esNYrp+0Llz
	 XvcSUx/E3nbuvG4wxisQ8UBvc1ZAgysxlWXiCIoHk1kftCpgZ0pqMKfjVL3/bY2rVZbx5
	 55gnkF6sHovaGW9iMYNL5LmdnaYk4DUKQ4wse+NYobsrxHLVV3Lw8GH0gPSpF9DaAuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=W1E7K+le;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8898D606A32D
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 15:59:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8898D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=W1E7K+le
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-845788309b4so9496a34.1
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 07:59:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796313570; x=1796918370; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X5ND2Z9RCKqqYqcY5L2cqeSyy/gwVlw2L7+IxuCQg1Q=;
        b=W1E7K+le/28plAJJOlflXHQGVLLkTfBgY0ViPvSbaqalDQBk1Evxg2SskxeQllf4ZO
         AyE0Pk0wtbkGZRLjvlkfQNsIWM2uyKx72gJ0tM9gy7SPimCGeuX6D5q0IkqVOCiCG+wE
         ASEVdS9QdyRWZatkRtGk3SBmDSiskDfcJ010XRMIVsa+MpgC4UVkCLDoiDIQ/odR9IKF
         5JERv0V2+MFNtP45kIwVakaqleTdi87FUgk6rW81FuMnt2H+xdK18ZzCGeeSb5G9Xz2l
         j0ifYuTJm/qxzkSmHxOuibs2XaxeoU5no8VKr/mRootI1i/rVPNgM9COO0iABYSQngpp
         gRpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313570; x=1796918370;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X5ND2Z9RCKqqYqcY5L2cqeSyy/gwVlw2L7+IxuCQg1Q=;
        b=Zkhyjgzz98HxxZgPNnIBSk5cbM/+j/kef6KLVeXi/v73Y0GDz0/SaSajX8w4DMT0zO
         IU5SNTKwHQQF2sz6OD6xzCuTYVPgG+IE9CMfkas74DnUET7J/3lzaseY+D9TJW1k+/7A
         ivOunsSZXehPPw90s3gEQ1E++JXbUYnWIto9AIBvXiLHALMG+u+t3chwtbWvgg3hkkSv
         H0kWH49hPKr8B8UOSpwBlugCw3l/JLUIqPEfd+DoAq5gUEc50Dae7brriNzp2M+qc7m1
         X8lBFHtvh2MM/81vjf4gV3ig4lt1el1iiWPWnZ1AWsM0c0Nzhvtp3RAgmVosYwLfeQhs
         /hHw==
X-Forwarded-Encrypted: i=1; AL+hErGd4LpUymYJirOC5Gr0bDXXsc4sF1Xdwo6s/b2ZFEzc5dFzMnxCM51vs738VWeYvBiIYuJ+pgbmu+4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3MbcaRYVLvbs5QpYhg5Rak8mzbVkfAsYYmq9cBB3sVtp0+EZq
	igfpCNVhM5EhDd1jeEktE7LkiUl5Q5EJQcvjADUghlDvRzXVXCqASEtuSwFQMcpZE9E=
X-Gm-Gg: AZFdTZfgFgrgNUmoshWo2vArS+PZ0J/GDBm4585jMhL0Yi29EmZzlqPIcVqQ60R8hm7
	3ngWfN28aVShZk94yDwixmRo8AwpNkosOeH2ItKQHxXgeu7JxmRjt97vUM0Ucv3V8e37pvCexPL
	vhYqk9ln25SlHbJrvAIdndx9I6Robop64ykAMG23+hwjzO/ueDK4Do+0qqv8jyIEmhSvF9z8Gje
	SXJjhd8JQaaH/OWtIn6Ivnw1nCOsq0NVUrQBP7T4dHXVgixvdoPnCqWyOGbhaxuH2v7W19SsDds
	90Btkp9kBgMEvhd9fxASW8/mObfIrmIKqemc/EBK2YFeDH+nMljKeQiMRs0OybYuAwKq6svSSTb
	fOIAMqV1tK18XZRSOBCQog1iZpCOYYNhJV8d3MLwnQKzRRyQEfa7T2dJZjqOgtOziKcBI0qdrY2
	z1gYJP6hvSVUaOpnw0tTbDSlZxsQGjlk+1Ko5tt2zgHhy3ahmL7tTJEOhgVrr1Fev5CIj1kGGsQ
	E0+pdANZDXvTk4Icec0yLn0SRKCOdNjiErAiqa10zlzlEZ4w/HhtSQhjT6bzJvt81Nc6NlAXyk2
	yEw1bvYYc7mvqSV5lyeptv99RuTtcCc=
X-Received: by 2002:a05:6830:2e07:b0:862:ef64:cbe with SMTP id 46e09a7af769-86315ae393cmr63790285a34.31.1796313570464;
        Thu, 03 Dec 2026 07:59:30 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8639242b7eesm16687448a34.24.2026.12.03.07.59.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 07:59:30 -0800 (PST)
Message-ID: <3c272e50-2cc2-4b75-99c7-c4efc02d8201@riscstar.com>
Date: Thu, 3 Dec 2026 09:59:28 -0600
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
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <179630588443.3767986.11954138491151588195.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 7:51 AM, Jerome Brunet wrote:
> On 2026-12-01 18:11:39+01:00, Philipp Zabel wrote:
>> On Di, 2026-12-01 at 10:08 -0600, Alex Elder wrote:
>>
>>> Define a new auxiliary device driver that manages resets implemented
>>> by the Toshiba TC9564 SoC.  The TC9564 clock driver creates the reset
>>> device, which will bind to this driver.
>>>
>>> The reset controller uses two registers to control a set of 13 resets
>>> that can be asserted or deasserted.  Only a subset of the resets can
>>> currently be managed.  The I2C and PCIE resets treated as CRITICAL,
>>> meaning their state should never change (and any attempt to do so
>>> results in a warning).
>>>
>>> The MMIO region containing the two control registers is mapped by
>>> the clock controller driver, and passed via the auxiliary device's
>>> platform data.
>>>
>>> The reset driver should normally be present whenever the TC9564 clock
>>> driver is enabled, so have the COMMON_CLK_TC9564 config option *imply*
>>> the reset driver's config option, RESET_TC9564.
>>>
>>> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
>>> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
>>> Signed-off-by: Alex Elder <elder@riscstar.com>
>>> ---
>>> v4: - This is a new patch containing a new auxiliary driver for the
>>>        reset device.  This code was previously included in the clock
>>>        driver.
>>>      - Checking for attempts to update "critical" resets is no longer
>>>        done at assert/deassert time.  Instead, the reset controller
>>>        defines a new fwnode_xlate callback to check it at "get" time.
>>>      - The spinlock used to wrap read/modify/write updates to the
>>>        reset control registers is now handled by guard().
>>>
>>>   MAINTAINERS                  |   1 +
>>>   drivers/clk/Kconfig          |   1 +
>>>   drivers/reset/Kconfig        |   7 ++
>>>   drivers/reset/Makefile       |   1 +
>>>   drivers/reset/reset-tc9564.c | 190 +++++++++++++++++++++++++++++++++++
>>>   5 files changed, 200 insertions(+)
>>>   create mode 100644 drivers/reset/reset-tc9564.c
>>>
>>> diff --git a/MAINTAINERS b/MAINTAINERS
>>> index aa52ede9a1aa3..8fe319f72eace 100644
>>> --- a/MAINTAINERS
>>> +++ b/MAINTAINERS
>>> @@ -28744,6 +28744,7 @@ M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>>>   M:	Alex Elder <elder@kernel.org>
>>>   M:	Daniel Thompson <danielt@kernel.org>
>>>   S:	Maintained
>>> +F:	drivers/reset/reset-tc9564.c
>>>   F:	include/dt-bindings/reset/toshiba,tc9564.h
>>>   
>>>   TOSHIBA WMI HOTKEYS DRIVER
>>> diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
>>> index a3d89c55f17a5..c78c5a817adec 100644
>>> --- a/drivers/clk/Kconfig
>>> +++ b/drivers/clk/Kconfig
>>> @@ -187,6 +187,7 @@ config COMMON_CLK_CDCE706
>>>   
>>>   config COMMON_CLK_TC9564
>>>   	tristate "Toshiba TC9564 clock support"
>>> +	imply RESET_TC9564
>>
>> I'd make RESET_TC9564 default COMMON_CLK_TC9564 instead.
> 
> That was my suggestion Philipp. Both are Ok Kconfig wise
> The idea with imply is both reference are on single side
> Both Kconfig and driver string are on the clock side.

Are you saying that it's because the clock driver incorporates
the name of the reset driver, so the clock driver config is
the one whose Kconfig should imply that the reset driver gets
enabled?

> With default, the Kconfig ref in in reset while aux driver
> reference is still in clock. It feels a little less neat to me

So just to be crystal clear... you're saying you prefer the
"imply" rather than doing what Philipp suggested above.

> The reset needs to select the AUX BUS though
Yes, that was pointed out by Sashiko earlier, for both clock
and reset.  (I built with defconfig for arm64, arm, riscv,
loongarch, arc, and mips, and *all* of them already had
AUXILIARY_BUS enabled, so this problem was not flagged.)

					-Alex
