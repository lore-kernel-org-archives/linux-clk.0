Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669069;
	b=ZNDn08PWGx9bCEQjZhRxFe+c0HJGLoSZDS+T/lQkcqXYsOw3zbu5D2SvUBwlFTxpFeRs
	 MRppi+hPxnxSu0Ynd8CBbKPQkP68/U/1QkvUYneKRUx3cdfblEEJdWvs177H1sJCnIpbw
	 ZJVz1Drb6rxLEjK0WtoNGbacn3+Vj9cpQVhLKrF6bUvTRRcCmQP5NLGhPsolvZcMsQKk4
	 +/rn0sicJ+W7c1FWiQEQBq2Ez1ugQnfkHYDaMiqUqYKMTB3Qdcl3EL1OCu9QZ4xpTvWi9
	 mSk5xJs5X2d0ZI1OCv3SYHh4/N44xPLMqpcHd9VBn3U+5huOy8uRJ5oM9DTjhq4AffQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
	b=XXLyWA+6gImcL+h9nGWgNOkjyr2Enqj/X30kThe3ql4qr7r3e5L3QIRsfus2vwr2wVPU
	 W9VV7tnNkjjx+DdnGgb7M0g3PiUidqJb1qbDJLYf0x7znxkfdHQwMNdzcNTcYZlUuFWhB
	 BuLit+BkNCdiPhwrLjP5BKIXWxSMaUMFDaqO8FzkjQABFaL+duB2TCX8XVghoachFNy3C
	 6GPsRWvlbg20xnh+xXiYf6j8f0YfAU6wm4tL/2c6ANpvTSBsWK++lB0PYAouiZEaZMsX/
	 Bv7y4ISTt5GYlfDT89CCYXi6q8kmIktcDFAs/jddjE+Http4IppYrBmO2R8vuF9j7Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQGcE642;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ZN/pjQoP";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 469E0606A33C
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 18:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 469E0606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQGcE642;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZN/pjQoP
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVGgL3865012
	for <linux-clk@vger.kernel.org>; Mon, 7 Dec 2026 18:44:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=; b=DQGcE642x5ielnhh
	QFcQ9aZsxBytqJ6qmhHrifW3mp9Rusx5eRXwFeO3WAWvZWW7oAri3qC4zgNUNEIF
	zetHukC9ddYex77mOk15LoDHcVyPHtRPSrNTt7+Kh+Pvo/ZaVfUBqsLKeB/VS3BU
	ySYq9yJlGw/tIf3KY0zXUn1pyCQcIJz2tjFsuak+epzzYDQM4ovIH4fdGSXT/tFA
	tBjxUCFLhYkb9e78PSYZmzNvttHoZkFSr/mpy3xW1mK3Fua2rT6bo7eLjbGco4su
	/9iZdUlyKuQ7XkaLagGdTHNaVlf5uO45CL2IM1L0qct6JkrEyonV6hVdjD1BdOaR
	d5dWSg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayj4m7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 18:44:28 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f3969a2a7so521245785a.2
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 10:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796669068; x=1797273868; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
        b=ZN/pjQoPegU7T8GhjQ2OKpSQA50fvrS/1NWKVfHThCMHPVuopf9PnyB8zYI+HqhM1L
         5rADc7xsGmlK7RxrMwANRWM10QrGeAVmIKw6DRR0VqvxFTSjBPr0y/KMbA8Ot773/TQs
         weZToFDEDLUnWbUEfTtXHh4276ok/Ss79Rz+Y8KbiKU28iINiC7aVEQRcOC4szb736RM
         siT12jcu1sLEJ4/GY467TTQ4L/K6VHEsxf1vdsTNy7UmqcKYQDbr1aVPKXrXIynutBq5
         bBUHcQmateIA09MytQcHgt49R9SF3fA44xC3hC/jd9Ga81JVo7bbMbWVCTKxC+Te7Y3Y
         ukpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796669068; x=1797273868;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
        b=kUNW1N8el+wG0GsG8vbvCs386aZ8anfb6PIkdSaPsEymbgkIM+8kPLxxLjAZkiiaBy
         6Hi92GFhDBbQ6j7wE9+BKJdS0fiMB2z6nRuze1dx4lL1HyQjpxXgGMbVisBnK1YNfgl3
         1vuuER9WLhj+Ab79TRVO9YlbeduT1yymtaTamsMu+arirnyNYYw43MBPW0INKefbXh/Y
         P04d1LPVmqB0zfQKC9FpKuQTwdU28ZYd7e+kkw95D6C/AX7wU6GwZaS7ud5669EzaTMc
         g8Q24KhRfkERKHOFINENxoyxSvtSr1rROkr0pReJM8DC8usoKzC5mGZwKnGQzDYp+9N3
         HV6Q==
X-Forwarded-Encrypted: i=1; AL+hErEEi14l203znG8qz9rgYhaMRdwbq9axNQb//7ESrs2XVa2BQOHjQfuhxDEiEdOnV6QxReXOLJCFZHE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+782bUj8HIInFODSHv5hya3uyOozHbIy+apt/Qk64vihZHgLFi
	jceuyqAzHIHaCGW6Uo9IFAUsLop0FWQZjJ1wCMX+Bzoqlx4vp4pvG7WSAPYkPfAm39+eIH6Y5eV
	Wdlueugwy1q9fIm7U9vKL3J/5fVltg2iDXxd15XowvI2DHGEGZkncwi2aFhwJdI4=
X-Gm-Gg: AZFdTZdUxPswRP5UElHJ8ZnYeeFO28NIRI3Dlvk8FXc7Py9KPqiXPJguHhOihsNxTOb
	zU+XtHk/kv2pxMKHNma0/G50PT4lxDjKSydAyMEOct/RLQ7kIPFspKA2ld8IP6l7PgXiFiGD3wW
	CGmgPKSOIeI4UI+j0o3vcQt4+YfxJhk8IPjQRruPtB+MG9qg8e5cLqgkTXcKipqOXO0yXdDmeHS
	8YFccaArM3XhZBK2yr3ZIHIBXC40+6eDEObMMvTRK4xOV153UJbEUBIQfuWygs45W95nPLCVE9L
	MsKOk1pY03Y5p9pzTGhcidQyCABvx1lrP048NpQVf8URqPKA1pMY1sKrSZXKNEoyc155Fdtno+g
	ItW4RMryT4ukFQDLL6PFF4NoPyHsZFYdGtg5KlYDMQpuj9j8r3aeL54psGsyz6CBBXdyOpO8CeC
	wEoTk0Bj7Otf2mfPVfh4mZkVLj4qk2TSKiETRc8mmbaYLny7hlns9xzsY9zqyJ/OT7PvmEECUuE
	Q2Am7Dr/ldP4T23OdlltTbNYfWgtwskUvDAX6/5dQ==
X-Received: by 2002:a05:620a:261b:b0:93f:2d10:ea49 with SMTP id af79cd13be357-94a82dee1e0mr1690786985a.45.1796669067320;
        Mon, 07 Dec 2026 10:44:27 -0800 (PST)
X-Received: by 2002:a05:620a:261b:b0:93f:2d10:ea49 with SMTP id af79cd13be357-94a82dee1e0mr1690780585a.45.1796669066747;
        Mon, 07 Dec 2026 10:44:26 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5560a98be1sm111023866b.7.2026.12.07.10.44.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:44:25 -0800 (PST)
Message-ID: <2df09fd4-179f-405c-b3fd-6471978ee0b9@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 19:44:24 +0100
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
From: johannes.goede@oss.qualcomm.com
Subject: Re: [PATCH RFT 01/19] ACPI: LPSS: Pass struct device * in clock
 registration
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
        Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Andrew Jeffery <andrew@codeconstruct.com.au>,
        Billy Tsai <billy_tsai@aspeedtech.com>,
        Tan Siewert <tan.siewert@9elements.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Taichi Sugaya <sugaya.taichi@socionext.com>,
        Takao Orito <orito.takao@socionext.com>,
        =?UTF-8?Q?Duje_Mihanovi=C4=87?= <duje@dujemihanovic.xyz>,
        Andrew Lunn <andrew@lunn.ch>,
        Gregory Clement <gregory.clement@bootlin.com>,
        Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
        Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
        Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
        Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Santosh Shilimkar <ssantosh@kernel.org>,
        Martin Tuma <martin.tuma@digiteqautomotive.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>, Lee Jones <lee@kernel.org>,
        Jiawen Wu <jiawenwu@trustnetic.com>,
        Mengyuan Lou
 <mengyuanlou@net-swift.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Linus Walleij <linusw@kernel.org>,
        Thierry Reding
 <thierry.reding@kernel.org>,
        Jonathan Hunter <jonathanh@nvidia.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Magnus Damm <magnus.damm@gmail.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Nishanth Menon <nm@ti.com>,
        linux-acpi@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
        imx@lists.linux.dev, linux-media@vger.kernel.org, mfd@lists.linux.dev,
        netdev@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-tegra@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
        linux-samsung-soc@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-1-c6e928b44ea4@oss.qualcomm.com>
 <axbjbUXrdCii_0qs@ashevche-desk.local>
Content-Language: en-US, nl
In-Reply-To: <axbjbUXrdCii_0qs@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NCBTYWx0ZWRfXz7V58gubSH85
 B5sMocjke9iG8pL3V0vl+djFYZWtol9/OwT1Rr+ynqRqPEIj7YR/2T/jEFByH1mBxez+wwgXYhF
 0905w2up/iMcNyKFmh7fqdasbEe28sHhv/bb6S42Aks9gVhv1+HVp7+lRZ2tT77+fFjdUyngXYF
 bL5UiD9SGr4B3bRIhbBYgy4bcN3KYW15sFfvxauaOzbls4GkgT7tMijigc1M8RmB5QlOWqzdUwr
 21qsQ15na8F3umKENpWo9Jr+/RO67fWSqIRkcDpw2sWZ/w12NkZQdAaUBhJBIAweXeZxapBb3Gm
 sWZgGMK9prA7zjSgNzM4T8s41r/g/8kUgUD+dIAZJJBmomPyk2sofVcWDbKgqqK3y/wQuicKKRz
 YpY52X7nFY4z2iZtzJdpeTzs8iu9n9V5wfgEB1JnJMcmT/lNjgAFU258EwRPqKywlz+V6OkZal5
 h4zfFVAz0ASI3e91k6A==
X-Proofpoint-GUID: 7lMdcMZJfFAFHVo2UYQMyefuvfq_3c30
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NCBTYWx0ZWRfXx6bjQWT4MnEY
 k47Iw8PZR0UE0RzYTEtnu4K5wIOpicuKqrhQ+v0ZGft9rSi1tzJTKUb3jJ6eMS67A1ZncIuJHkZ
 Y8eTBCeUl7/hpboShzLJqU6DQ7AtiwY=
X-Proofpoint-ORIG-GUID: 7lMdcMZJfFAFHVo2UYQMyefuvfq_3c30
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16fe8c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=cVjT5PipJKXvpAtJYvsA:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070064

Hi,

On 7-Dec-26 17:48, Andy Shevchenko wrote:
> On Mon, Dec 07, 2026 at 05:40:38PM +0100, Konrad Dybcio wrote:
>>
>> Clock registration functions allow the clocks to be associated with
>> their provider, e.g. to track their runtime PM state. Pass the nearby
>> struct device ptr to enable that.
> 
> ...
> 
>> static int register_device_clock(struct acpi_device *adev,
> 
>>  	prv_base = pdata->mmio_base + dev_desc->prv_offset;
>>  
>>  	if (pdata->fixed_clk_rate) {
>> -		clk = clk_register_fixed_rate(NULL, devname, parent, 0,
>> +		clk = clk_register_fixed_rate(&adev->dev, devname, parent, 0,
>>  					      pdata->fixed_clk_rate);
>>  		goto out;
> 
> I'm not sure about this. I think for pure ACPI device we must have a platform
> device as physical representation. ACPI device per se nowadays has to be
> considered only as a virtual companion. Rafael will correct me, if I'm wrong.

I believe you are correct. acpi_device-s really are firmware nodes which are
also a device for mostly historical reasons, but acpi_device-s should not
be used as parent-devices since they are really firmware nodes only.

Regards,

Hans

