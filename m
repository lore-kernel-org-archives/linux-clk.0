Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844589;
	b=IVoV4OjlAf2axiC9l13ozSNMxcx3xu38PBWaCpRwS4hcXn04fHnSXbf+LJdo3onD7oz9
	 E9I+P3jE7Lvdez+7rK70jFkIWJm1xekmWMdPBK5RBQ9AosVWHeOovLjy4fPjjVVJUp5kL
	 06CboJ9fDjsrfWdXg21jFcSg8G/A59PptQfq2KQgoTEFBSToiLJT33sfPFVSU369ytCtW
	 OXTBx52YM+McZI+7V7KPZrxPNI5jVVTLGzAfC03SMyavO81xQySouiivPIWwyj0fjm/Ss
	 N/58Hezh/BaLpXegYiDp0+D6HzcFgJVQ7huczC7GLs53ERcTQrIH7yAMEfF2/MjI/4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=b0U70M5uG3IFk6pIRw9n1gzoEZJ48h3WDb/WIRKRlsk=;
	b=MeP6EyZT3Tmayun4oG7ccai9Si4wp7l83VvPl/2ZpWKTmWR7t4j7VQGOVWw1X86YO71f
	 BMgPSLookEOALOP3DaZ2t6FG2VDrQgyojSkhdVuHPm/vuz72g3zFqkBxhZLiPqlNVWLQk
	 GFKvafo5KnIzcVTGmOqxbNx6Vmc4Ns3usf5d2x1EoJf7EwWGairKOUnBYRGGJ81vXH49A
	 6LqVPrIfC6u+I6EEWxsUdaQitmmV06dj3eAz3b2vgMMXgC3syIuXnSxU5nkdVNRBVvR3x
	 oO0nuzeaMEoRtja1+sUq6GJcw9FeuAyGX5Ghj43aAmeo1qDMd22pS53xCl+zum0rJ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=7UHAXOiZ;
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A29E606A325
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 19:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A29E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=7UHAXOiZ
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-4d198f1a591so1256425b6e.2
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 11:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796844588; x=1797449388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b0U70M5uG3IFk6pIRw9n1gzoEZJ48h3WDb/WIRKRlsk=;
        b=7UHAXOiZLWlUXp//abrEDaFrHzpYvavXtvnpFfhkH2IyAFHYWqKoYVY4RALweGmTN8
         sOI6qmAREYkXpGHwErXrwtLKcMwLIbWhHwKaW5AAkUjomm/LWJVQJw+00NyO6nnpxV7L
         1c6x8SnW8mQa75tRf4mZoCthUIDthqnr4h7kYg1ipGS9IA+gKsmh3EGhsGIDPXAjftl2
         5m6KKbxnuignBxX2Ty2IfLTptLV2p/XEVoDPsGVN2B1TsjdpHP3r8KRGyyXF9xOsEZ8m
         6iPNoOvE6B8sNR9zuQhi3CTD3d9ReLoWNqsTGXwE5KWnNc92dBpjGxhMLb3SB7fNIeUM
         eocg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844588; x=1797449388;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b0U70M5uG3IFk6pIRw9n1gzoEZJ48h3WDb/WIRKRlsk=;
        b=C8OZaOqDkIk0bZdbgPY6Obyt97PZsS4LshYcAMWnbZuAlfsLgRJWFxCZi95yV+Ot3Y
         ij7EtSEGEg2zoKX17kDVOKD+T7za/nMy6Pf/lZQ5UMaEAgoLxxKm4FnsJNFkk0IsgvqF
         QC+7IRfB8yIkPy4w4cS8S47uQDZ6Yvl4WmCsspXpz063SCPr6oX6ugK0xK+pvjRS53ES
         AuvL8hs/IecPy6MvwCVCGpivMWvyB7+9IluQo+arLL7zHGXyrjQKOYXOLzng6o3buLFL
         5Y7ssDsD+sTmC9aJXnv4cFdBbNA4NROZdz2jsYb4XAR9n89UtQHc+C5cvDJGAI+kIla7
         /7+w==
X-Forwarded-Encrypted: i=1; AL+hErGKeT68Wn9GDLlKuEM0aCVQGdyK2A8sPZi7toax1xDRzM+LP9iEc62a/A9sbSmp0CDNHAlzfWRELFY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gxfg8/Im1143J5XzAhJPNrP55Og0eqaYz64C847FCOJLhRBSK
	3B92WKOcD6/ow1vQ4EIOPTb4hn2ovZDCFmypeMH/lELYQeOr0CtG3bBIX+E6EAC+wXg=
X-Gm-Gg: AZFdTZdk9okepB5/qxnPActLYoaCGz1lz0COwX8lYugIRcpy9ch4rPfzV3VL3lZ/7fC
	EISg70zGiBZ0GMvGWIij1q1v0m1sAil0Q1cppPQzn5xcEjiyGlq7UHWZr634RR/o5oVD+NiRcUB
	ul91INdTG/RSOB1/9qzGEPpmBBliuFrzGcf+XWlmrhWNPsSU75NiJurJU2GtChspk2MM6HSnLPB
	hxwrib1aP9+zTOF7K4qDMYJhae96q2puhITazoS3QT7X38Ksz3Qx8rzCDcvIzYNge/BN9GFV+VC
	Ky+XmA0zuNEZyGxvS/qLTPWVK6TYfEl/ann/lhK9p1Eb94g1GyegH5NaUfAQcvgoqHBBZyDlBjr
	SPNpPFH9gb5RA57HFfFCMtsjNX3Knx302pUj4Yg/fkSdHmfOYUsXG2KkD16JbnEk6LwumECSvbt
	jB0MnaAoDJeuGrI7DNaFIre2oCmxGpQ3Pw7sX+1PL7pmYTR2/1rq3ObBf2TJrpqnkG5qjfVsyGF
	ecyPC4whVNmqxIp1IXctYv+JNTnzRc2MrIbRFrRxarJz9/k74zzfiIH3Ak5rpMTtyTsyPPpFaSv
	rAOB28+frNyFlB4AEQmLYEaJEHblgMw=
X-Received: by 2002:a05:6808:5389:b0:576:4595:983a with SMTP id 5614622812f47-57f93e731d0mr3068904b6e.28.1796844588429;
        Wed, 09 Dec 2026 11:29:48 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f960d1b27sm2281818b6e.16.2026.12.09.11.29.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 11:29:48 -0800 (PST)
Message-ID: <28ab04f1-8d0a-407b-b4b4-a472412c8654@riscstar.com>
Date: Wed, 9 Dec 2026 13:29:46 -0600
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
Subject: Re: [PATCH v7 3/4] clk: toshiba: introduce a TC9564 clock driver
To: Bjorn Andersson <andersson@kernel.org>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 p.zabel@pengutronix.de, konradybcio@kernel.org, abelvesa@kernel.org,
 arnd@arndb.de, gregkh@linuxfoundation.org, daniel@riscstar.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com,
 marex@nabladev.com, changhuang.liang@starfivetech.com,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209141839.1235590-1-elder@riscstar.com>
 <20261209141839.1235590-4-elder@riscstar.com> <axmnPHSb35fUwQDH@zenbook>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <axmnPHSb35fUwQDH@zenbook>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 1:10 PM, Bjorn Andersson wrote:
> On Wed, Dec 09, 2026 at 08:18:36AM -0600, Alex Elder wrote:
> [..]
>> +static void reset_adev_id_free(void *data)
>> +{
>> +	unsigned int id = (unsigned int)data;
> 
> drivers/clk/clk-tc9564.c:233:27: error: cast from pointer to integer of different size [-Werror=pointer-to-int-cast]

Yes, Sashiko reported that as well and somehow I missed seeing
these in the log.

It's an easy fix, and I'm going to send it, but I already
sent v6 and v7 back-to-back today so I'm waiting until
tomorrow to try again...

Thanks.

					-Alex

> 
>> +
>> +	ida_free(&reset_ids, id);
>> +}
>> +
>> +/* Create the TC9564 reset auxiliary device; called by probe */
>> +static int tc9564_reset_auxdev_create(struct device *dev, void __iomem *regs)
>> +{
>> +	struct tc9564_aux_data *aux_data;
>> +	struct auxiliary_device *adev;
>> +	int ret;
>> +	int id;
>> +
>> +	aux_data = devm_kzalloc_obj(dev, *aux_data);
>> +	if (!aux_data)
>> +		return -ENOMEM;
>> +	aux_data->regs = regs;
>> +
>> +	id = ida_alloc(&reset_ids, GFP_KERNEL);
>> +	if (id < 0)
>> +		return dev_err_probe(dev, id, "failed to get reset id\n");
>> +
>> +	ret = devm_add_action_or_reset(dev, reset_adev_id_free, (void *)id);
> 
> drivers/clk/clk-tc9564.c:255:65: error: cast to pointer from integer of different size [-Werror=int-to-pointer-cast]
> 
> You're looking for "unsigned long" in both cases.
> 
> Regards,
> Bjorn

