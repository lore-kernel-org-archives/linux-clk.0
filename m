Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391440;
	b=4wzo2lempMbnquDHMKuijgkUPuFLcQZNwJZct8aU211mWuhADLM9jnKBa8iuDzqvI61n
	 7AQ08BDC5mjtwJZ6kwV9TSpO629/dIeUwC4fhZxWG7Dp4P19l7MWKh5n6oIadBU/QiNM9
	 CDXwmG/+PPLJalgeuzokvpS59xiCVSgUStbc5QBYh/gkpk1SsFamU1ipPe6OPOn19AAW8
	 xnF2hQYsfDwM5mnr77+wLtd+JInlq3WaTw9LLJyzWbVBjm9XfHcpzGe9Gqodr1PGkKx3B
	 MncnJbL4X0qZTIOdli/efntD2dOUhKV7AtrO2L8AEju1Hbb+VmSetIjqC10QS2Il6EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KhGHzvH3bn+aNsCOGVV+py9jw2l2WCV7ga5rtEUXUXw=;
	b=Syo964G5D7Jd/hi+M3W66wCFc8/0zGj0Cz4Toh6xaOGJynMWulBzX+T2NoWPWqOQrqsm
	 zsw1Idli6MDm9A2xSLzJ1s+qCo6ngWEo3TR9jQZCYIM6YYXN+Uur2ZFmqGbL9bCZNPLZC
	 MFEl4FtByyaX91UR9i9vmjn1azzB3se7JFSqWgQgCE2WLB8bQ7fBKPqwKWPZ5iW4wHQRO
	 CklIoBADNSul9n7fzOa3U51QhypalP1tptbWZuxsIfAQCAZOcJA0QiybemmmVR9K6GJSg
	 SZXKWtqePK1ZS1QRtd1UQ3aG/sbS601ASg5NzDa7Dc5SQnvd7lCMXF4UfN7cKTJmhUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=k7VjucHj;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17375606A32C
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 13:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17375606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=k7VjucHj
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71ac9e15640so490185eaf.3
        for <linux-clk@vger.kernel.org>; Fri, 04 Dec 2026 05:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796391439; x=1796996239; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KhGHzvH3bn+aNsCOGVV+py9jw2l2WCV7ga5rtEUXUXw=;
        b=k7VjucHjzrRH/B+eTrLkiXKZxmuVDtEZaQ1r9am8EBYNietxVWGq1qPgVsnlYapmkM
         17M1UfLJslTo9NmcN0Md/6OQ0bnzlLdiithrT0fQKBZ0WY0w5Lqdw9CuEXszE+a1VN5K
         BOgHKked6ygiXCppEyk8Bbdcg1v3BRSXXJDfzSKu2QxMJrwQGye+xZLz0pSaLs/FT5j+
         K0ZU3D+/bT/QFjHufcjMXv8cWgFHDoGjFl/x/D/tFjZUIJ5oXyvT88Qw5V8+mOL5BCTy
         BlkAAf2mU46hqjnNXKHw87KrOBddLgSxC9pOTUuk21jJk2uFB9p/Y3L4CI5XA9x9xThz
         5wTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796391439; x=1796996239;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KhGHzvH3bn+aNsCOGVV+py9jw2l2WCV7ga5rtEUXUXw=;
        b=fcYCgcNMIylVGyKPl2GAbvHxm88LDIsBet5vKzYTERhCWkdR0/O2JJUqQwOnxbLJrK
         xmvqv0cgZj36fpprLQwh0BtQTt9g/kMXMXE58tEKKzfXW6XgTUEN7g6YQ0ZcIlmVcp3A
         80H5P/ls4poFuR8/+MwTcPkJvMa3OSfC+OUIAVanJjtp8fbRPAcmjWjGTGb6+vd8C9oc
         7PKe0jnF3D/WD7qndlog02u/twXWqGz3FMkEGWJDZgvAAEduGak/3n9ip+/EeDLu5N/n
         49YsQ4GK539GweK/STg0i43C32Ge8pmUh2gbYWETcp/K/hnHp/KLcGXf5lV0L7vtOP/S
         SlOg==
X-Forwarded-Encrypted: i=1; AL+hErEHlLU3Zc9AfClrww216Gg2BLer/Ybt1wgK411jd1cKSpw/zRh3zF3qbUtdXRo3BvIjT23vi7WRJek=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9hMWPxgyNkDZ8DER45P6bOyQC+i0oFsmnGaZB5OjGZbAsGCHL
	G5RVQ6Qeu608RFYcrhMYzNS8e3kn2x4ePhXnXg5XEy09YlpYLY33ZRa49Oct9kRfa2U=
X-Gm-Gg: AZFdTZfEHx4laF0xpwwE6wb+ULp/mNTPrucz3+Gkqn/E7Gu1m4GeknZejAghX63c0qy
	RHg9UOC0O1ONxEX6hBi5X5GA/W2VgkNi9qUA8FQ629+wkbzOt2fM7iaXr7sJKdKbXIqnSieiXlj
	JQQYx81kp0HyFZtvl8sF08I0M221m/YyKGgwslcucwnqgoWGzPU9DUJ3cFE3rgKkFNpG0z44ltd
	ZAhN0J/fJY7O45w2FTCyL9oPs/0857E/zWF1hs3V0wJFuMBo4OaKDQFQZGTynNnI/L0Ka8xAXrv
	EQqALGblunFS8h9LRRFiWBbkRnArRdPOnkTV8DspZfV5CvQCBgnjp/tteQblk7TURrYtOJ8TTUc
	V8h7CzMLO7OOUEQSrOOhS7/ighOCYwhdz/850hVEi0sM/Q22lQEfhaYCphHMrecIb5QfnxgoEDQ
	MqgFlI7Z+Qu+l5ygvkUtpOcGrD+66EPixoW+2srOs2FByX5ke1JRAomh/40WhUm19qVcghlEMUV
	CwK/Js9U3yL1H/XClf+2zVKyob1Fw+DFyskvc9iM+3KTPzK3ASs7EAZk60MvpJ0RuFBCbv/EMAU
	iAf6ABt88PsI+V60CxnFcxlYyOEK+OU=
X-Received: by 2002:a05:6820:8592:20b0:71a:df61:2ec with SMTP id 006d021491bc7-71bf21b6768mr1205299eaf.90.1796391438919;
        Fri, 04 Dec 2026 05:37:18 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e76bdsm2145525a34.8.2026.12.04.05.37.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 05:37:18 -0800 (PST)
Message-ID: <70717fcc-59a5-4029-92d7-42617160c757@riscstar.com>
Date: Fri, 4 Dec 2026 07:37:16 -0600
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
Subject: Re: [PATCH v5 2/4] reset: toshiba: introduce a TC9564 reset driver
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org,
 abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org,
 daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
 fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com,
 marex@nabladev.com, changhuang.liang@starfivetech.com,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261203200948.1595470-1-elder@riscstar.com>
 <20261203200948.1595470-3-elder@riscstar.com> <axKLBbXWC7FjG9Ns@lore-desk>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <axKLBbXWC7FjG9Ns@lore-desk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 3:42 AM, Lorenzo Bianconi wrote:
>> Define a new auxiliary device driver that manages resets implemented
>> by the Toshiba TC9564 SoC.  The TC9564 clock driver will create the
>> reset device, which will bind to this driver.
>>
>> The reset controller uses two registers to control a set of 13 resets
>> that can be asserted or deasserted.  Only a subset of the resets can
>> currently be managed.
>>
>> The MMIO region containing the two control registers is mapped by
>> the clock controller driver, and passed via the auxiliary device's
>> platform data.
>>
>> Some common definitions are added to <linux/soc/qcom/tc9563.h> to
>> specify the interface between the clock and reset drivers.
>>
>> Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>
>> Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
>> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
>> Signed-off-by: Alex Elder <elder@riscstar.com>
>> ---
>> v5: - Code related to the I2C and PCIE resets (including code that
>>        warned if they were used) has been removed.
>>      - The Kconfig now selects AUXILIARY_BUS
>>      - Philipp's Reviewed-by tag has been added.
>>
>>   MAINTAINERS                     |   1 +
>>   drivers/reset/Kconfig           |   8 ++
>>   drivers/reset/Makefile          |   1 +
>>   drivers/reset/reset-tc9564.c    | 165 ++++++++++++++++++++++++++++++++
>>   include/linux/soc/qcom/tc9563.h |   9 ++
>>   5 files changed, 184 insertions(+)
>>   create mode 100644 drivers/reset/reset-tc9564.c
>>


. . .

>> diff --git a/include/linux/soc/qcom/tc9563.h b/include/linux/soc/qcom/tc9563.h
>> index 086f37a40d801..f778ce9ae2e7c 100644
>> --- a/include/linux/soc/qcom/tc9563.h
>> +++ b/include/linux/soc/qcom/tc9563.h
>> @@ -16,4 +16,13 @@
>>   #define TC9563_GPIO_CONFIG		TC9563_GPIO_EN0_OFFSET
>>   #define TC9563_RESET_GPIO		TC9563_GPIO_OUT0_OFFSET
>>   
>> +/* Name of the clock driver and the reset auxiliary device it creates */
>> +#define TC9564_CLK_MODNAME	"clk_tc9564"
>> +#define TC9564_RESET_DEV_NAME	"tc9564-reset"
>> +
>> +/* Platform data passed to the TC9564 reset auxiliary driver */
>> +struct tc9564_aux_data {
>> +	void __iomem *regs;
> 
> nit: I guess we do not really need it.

I'm not sure what you mean here.  The mapped registers pointer
is required by the auxiliary reset driver, so we need to pass
it via platform data.


If what you're saying is that we could just pass the pointer
alone, rather than a structure that *contains* the pointer,
that is technically true.  (And I think that's what you're
saying.)

The reason I did it this way is that assigning an __iomem
tagged pointer to a simple void pointer (like the platform
data) produces a "sparse" warning:

   warning: incorrect type in assignment (different address spaces)

That happens in the clock driver (when setting the platform
data) and in the auxiliary reset driver (when getting it
from the platform data).  I didn't like that, so I enclosed
it in a structure to avoid the problem.

I *would* prefer to just pass the mapped pointer.  But even if
I try to cast away the warning with (void *) we get a different
warning from "sparse":

   warning: cast removes address space '__iomem' of expression

I think the __iomem tag has value and putting it inside a
structure preserves it (and avoids these warnings).  So
that's how I did it.

Unless there are other objections I'd like to keep it this way.

Thanks.

					-Ales


> Regards,
> Lorenzo
> 
>> +};
>> +
>>   #endif /* __QCOM_TC9563_H */
>> -- 
>> 2.53.0
>>

