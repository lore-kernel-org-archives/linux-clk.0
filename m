Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401727;
	b=MrycQnR6nXV1RW3xAP2eiO525C0OTpvQI+kl/BkQxEGLdJubCuZA1ThTsH6xM8LN6XOj
	 0sTmp/bm43+7D+suJ0LWeMxJxuBu6Zsd6lcGTiy4CrhZASw4S5hwmzf3dW30v8FFIwwB4
	 Dwvi+CNyG26c9Vb8/O+dZiLfjC+JTJnban7QpHvBKWnRHByj4pNylkMIWWfa6zyqazQwY
	 7Z4eDCfFY76+5cmZjbBJ1qLM/YoBino65Eb/k4jtBYUD4mF3ayY/0I7wHr2iZUR/himeZ
	 K0Cp05xQpeEFcIu+U4o1L+1H/kfrEnN76xC9Qwa8Q0/17iBCUEa/Zx3EVXzFBKagL4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=onfyINBL+FoFVCJuPyqOYgi7pCTnoRLa6y7S4Y/hEaE=;
	b=SUTFUkxEFoPqkQgpJ2Zb6qyHphzWzYlHIFVNHVMNN09Y665ccG2d6T8PfktnTA1UQCBT
	 vl6Rd8IhPFj0GYV7X/ZcTtI8Yb4jKt6dpvV4ddptzXFeIDa4Zc/OEIlOOz8V84JOb6+uo
	 LCFFe9Iqaw+M672JMr1LNitae85s6VHJwMWglCyzTHOTTKsDrvO5UTXpgSWgTh0lARGhx
	 k0/H+5I613fbaf4JlPVfQqnK8aEe6obK52Pmh08C1JiOtKxH++T3uZn1AOAI7ZbYSfW0F
	 fouU9sYeNaz4ff4pq5QIgl1YGPkvLaEKIokF9q0rsQ9+POGRHN2dgWwF63BP0q5K1YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=JhgDve+T;
	arc=none smtp.remote-ip=74.125.231.202
Received: from mail-oi2-f10.google.com (mail-oi2-f10.google.com [74.125.231.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD90606A330
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 16:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CD90606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=JhgDve+T
Received: by mail-oi2-f10.google.com with SMTP id 5614622812f47-4b94bb43008so150980b6e.0
        for <linux-clk@vger.kernel.org>; Fri, 04 Dec 2026 08:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796401726; x=1797006526; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=onfyINBL+FoFVCJuPyqOYgi7pCTnoRLa6y7S4Y/hEaE=;
        b=JhgDve+T09ZtXbiNsJ1gUe3fovf19CaXrOmElka46fxFpQnqNClX8hPsy5zQ+LeqFh
         GoqCgF3xvA6EK1PMZiPotsDJRXOlutT2AhlYrzejlrKhGjGEduGP6k34Jvbk2jB4rdGC
         mqX9sfMwI+fHFvaNtfNQ7+QScIMPR5mNFYHQ/GjsN5Qr1tqaLcyYpf57Q20yO/tb7SzQ
         /54tqn3Lp3YCg82pOSBgQnYdGDTD1U1ujCRsUkM3EPfAaHRsXVJ+s7uDNwbkR8DZDp8z
         M/nGcUFqYx6GVDW41gLr8lbWvMLJtItv1Peu/n9WAmv9MMnkVx6RlFQZ4N9uwH+lAPA3
         ERPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401726; x=1797006526;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=onfyINBL+FoFVCJuPyqOYgi7pCTnoRLa6y7S4Y/hEaE=;
        b=lTOPH+TWwxjqsEvsh0ANM+JPgbsbtBiNSSFAlYNgYPg6I/1P+EX6L88mm75WiIVNps
         OUhJbeEVW+/FwujRQKTg0IHDlJWwXsrZWHOJ9A/5V0C1ImmHz2ojwQNBTPoTgJAGvVjD
         0BfWmpqJlGJWigsYMx7ICjBvFQZV49diN1HNMpPiLKTD8JzKUTb1ZR9n1IfdRAl0NevP
         lm2ObI3NF6biJBi/s912cW4+kAXm6cHZPEv4YWnu1CnoXvny55mwWDnEsxBN7vuOKpiL
         lKmv8Xy6bnXzdXSsCVyfcciU66PRh38tGUxahuJfP0MnkKqIXb6D5LJXnd1bGv2CQWDy
         DWDw==
X-Forwarded-Encrypted: i=1; AL+hErH/my+ZE4ldM+oTtB/SS9cDJF2cTukxgpwy2oiUAzRluf3G2eDLr3E3NnNDjIN8h0urFJO7RD9nrgE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DRwh6FhaNig/f7vEXLFB9treEGNI+HUlAAbo+fI3kGCX7lisZ
	sKGSTjKBKyqm567KLxyhPS8JVGyNWoU/LnlLE1NmtLcbXSiERIhPEtfvaOP5j8MKz4I=
X-Gm-Gg: AZFdTZceE/rJ53JB9dFY0H2BYktpaOZlM5RBXqYxWI/f4BoLKdIQkD4x8l20EQUwwFV
	wBnem6ANBrwrFRyMSJVaH3qjcyQPD0/dW+0eI+8i6io6Kj61ym5+mIGYBc66w4lNifjadvXlAeI
	I4NTFFyninFWzzILadEFrJb6Q4Aem2IKniwRYT9DXM49Qm4NWBHpCw3XkGFkHeOM692wNIFx8Ix
	/OfVCKa0YNRfxicK+NcOPiRidj0y0vF3KAHW/05/Wl7l/ot6kTJV0Qra0RGZgHp34F+FlHfDgeT
	P72PrRi0ASUv9KuwwW4R3ZtQZtbvtLGGf8HhrQhioxkJQNpKNJQR/q5p8r03bb8ijwTCsMte2BM
	dXrYq4Sc8Xi6FBDkljGX2aZBm4JnXKxWFhhzBxxQi2MgXd5264Il2GtIS0xVnQSiAjhU+W5wyy2
	qu9nTmdS7Fe6qdV2UO13F8LF1FOcWxx9IxRVBwkDkxLYR3vYA/Z5H5LhbbZ0X7v/t/qUHm50Jwz
	lopRqT1vI4pw9aYiBhK2BLdmm3pZX13REmwCKY4Mrh5sbztQurR1BQGpKsYI/LPmmJ7gchJvc97
	TgbRif0M+7qQvM3RajlGymqXfR7A8s0=
X-Received: by 2002:a05:6808:5396:b0:4e5:2f2e:45b4 with SMTP id 5614622812f47-57f20740688mr2514489b6e.21.1796401726082;
        Fri, 04 Dec 2026 08:28:46 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3bea3f11csm1799336fac.4.2026.12.04.08.28.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 08:28:45 -0800 (PST)
Message-ID: <55bd0749-28ac-4dc8-8cd1-ccdc954001a7@riscstar.com>
Date: Fri, 4 Dec 2026 10:28:44 -0600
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
Subject: Re: [PATCH v4 1/4] dt-bindings: toshiba: introduce
 toshiba,tc9564-clock.yaml
To: Rob Herring <robh@kernel.org>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 krzk+dt@kernel.org, conor+dt@kernel.org, p.zabel@pengutronix.de,
 andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
 arnd@arndb.de, gregkh@linuxfoundation.org, daniel@riscstar.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com,
 marex@nabladev.com, changhuang.liang@starfivetech.com,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-2-elder@riscstar.com>
 <20261204131625.GA2353294-robh@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261204131625.GA2353294-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 7:16 AM, Rob Herring wrote:
> On Tue, Dec 01, 2026 at 10:08:06AM -0600, Alex Elder wrote:
>> Define the binding for the clock and reset controller present in the
>> Toshiba TC9564 SoC.
>>
>> Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
>> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
>> Signed-off-by: Alex Elder <elder@riscstar.com>
>> ---
>> v4: - Reset IDs are now defined in a separate header file
>>      - Clock and reset ID symbols now have a "TC9564_" prefix.
>>      - A missing space in a guard #endif has been added
>>
>>   .../bindings/clock/toshiba,tc9564-clock.yaml  | 74 +++++++++++++++++++
>>   MAINTAINERS                                   | 15 ++++
>>   include/dt-bindings/clock/toshiba,tc9564.h    | 26 +++++++
>>   include/dt-bindings/reset/toshiba,tc9564.h    | 24 ++++++
>>   4 files changed, 139 insertions(+)
>>   create mode 100644 Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>>   create mode 100644 include/dt-bindings/clock/toshiba,tc9564.h
>>   create mode 100644 include/dt-bindings/reset/toshiba,tc9564.h
>>
>> diff --git a/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>> new file mode 100644
>> index 0000000000000..0f55d18c61193
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>> @@ -0,0 +1,74 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/clock/toshiba,tc9564-clock.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Toshiba TC9564 Clock and Reset Controllers
>> +
>> +maintainers:
>> +  - Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>> +  - Alex Elder <elder@kernel.org>
>> +  - Daniel Thompson <danielt@kernel.org>
>> +
>> +description:
> 
> Paragraphs need '>' modifier to be preserved.

I will add that.

> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

Thank you very much.

					-Alex
