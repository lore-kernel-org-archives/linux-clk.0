Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299733;
	b=Gx/wraSS8CjZOf3hQzBpFaYEitmMatVprt4vzQM9SegrlwTqBOl7PERgh7IZMqRvcW8y
	 jK45tCJBmQW2lMYVdze+znil+m6qFIHGJk8EYqQknvg1ZLI06QbCN/vKo/BwGUhYAXkQe
	 /53kIPdTUmgcQVJC+YHtlydjvVs/lhidYND8p1+iEznlg1nbxh8rb5xskOUUFI7TXkjqB
	 E+W4+4w4rlBXGU9Wy1etJu9KHe20QqXjPu8jXdofMAQdG/dfZxJu5MZ8l+przHbn15TuP
	 xRI6f8t3YOJv0uw3XOQSmPjNB+uyUoxYVIJLA5NqjryunSTTVA8cOVjQxZ5O6Ekrirw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299733;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sPM4tLRr3HwMA+oF1YDIC62l3xl3fTBQ4SxXWmAnu3c=;
	b=t1kl84NHj0Mw6T9fqp6YkVCwa9fczdT//JJklIYkfkz9hQVMB5gUSrMZC/+hJIFrR74R
	 M+1uG8mKDz/Mc0kEDK5RTKX/zQcJNtmfuxn7yjLHDUuyMQAN3mMBq/Y7BbxVBwx7VBhX/
	 qsUnrMB9ccNA/E2319snWJ++iWalv93HtpcD6Pt1RUlZd/fZ9o9dRjBVgC/lazG4lqni/
	 OaGfl4oT5cXwOltgQYcH9lTSZoaGM6GUtDAAtxFt6UnHJfTgFr6YH5m2oShoWwMu3Ei0r
	 b/tPnfasUsUrCsSdE7miVYOandJFGw0N5cF/sHLjkI9gXOV8xltKZ1/RVFHEUC/3W+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GUCQER6s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KecMfr4X;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B116606AA71
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 12:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B116606AA71
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GUCQER6s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KecMfr4X
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGVhj192082
	for <linux-clk@vger.kernel.org>; Thu, 3 Dec 2026 12:08:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sPM4tLRr3HwMA+oF1YDIC62l3xl3fTBQ4SxXWmAnu3c=; b=GUCQER6smnjFmHPj
	uCuicqqoXFJGJXHXu+P1AyxjWPZeet9edamoUkLmt4SsbQ7j9l4UUTg0JiNQ6eA1
	X9JwktTOZa1NDiQtl9kdOaJlqFiqRUj+J9SWmmKfHhRVCcaTyQXniICOW/XMJdS/
	H3GqLeaaEfIhhXf6xhrGJtlLTu1aSBlCdCoASZzlsnV5aSfuASFCfk6N7a18VYSH
	9hYaw5AO7TOK3Msbk0guF3qRXO8o6D6J1i9toTviOd4ZZTYF3gFkLp5Fqdj1s+4l
	pHPU8+wwEuf8npijgV8Bkw2PqcHkiurSp4HbsnY4cpDMct4nEUla1azFNHgEsXam
	0OKBIg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnrgs4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 12:08:52 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5ec78f43e7fso775096e0c.0
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 04:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796299731; x=1796904531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sPM4tLRr3HwMA+oF1YDIC62l3xl3fTBQ4SxXWmAnu3c=;
        b=KecMfr4XnBJJF0wG/EDcXitgsHdTnE7mcoUPslSembMxGeb27A7KiGEK0Aq/ERE4+/
         loqtH63eSdH4QMcu9f1bigQWogvgygiWHQ9F6tWGouf9AFkOo2kDzQ7POXRSOb8Ge9qg
         N6QfVO1B1Az0ePIuulL4x27z8+j38qkcetNTLKYYEA0aepGwoOhG5c0xqRMTxVWD+irA
         CePCBtdKQ1u3v/h5+wmpavgletEzWeEBYZIpsDxzkZR+HrIDcEjZQzKhP5vegzM3kYMV
         BzX0ExhTKhprNcO1q8I0ku9KT8yS816vb/3r2pl92j01PnD2iynY4UnUckgAwu16ktam
         HEhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299731; x=1796904531;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sPM4tLRr3HwMA+oF1YDIC62l3xl3fTBQ4SxXWmAnu3c=;
        b=nDhBahxLpguts5VqwNuimx3ELwMokJJTgcKS3PRRdbE7c19XcaSG05xbZ2A4qmYrgs
         l0O1jYHetndHNQ3v/afyOFBpHl/LLUrA37q2T2L/KGLi72RC3Qd7qoQvS5DpK7Ob4DQh
         3rPKF1BiKqzJM6OG2O79lJ+cMUgsMScSxKwp9FujtxVO4GI50TSOzri5UpMSKhrH7LrF
         Swc/wyed4fBaZa3Emcn84NkqovyxrJTJtWlpZUMgDe9RN9tm7tS4pTqhdWW+DE7lZ2G+
         FM6d1Osn4E+kUNn6qn4JfUJc+HxOPBm0ozqbHxmvNioqmBolAcHDMEcg40cEYNpEj8Cc
         WKtw==
X-Forwarded-Encrypted: i=1; AL+hErHBwshzLrtYvZsgJZ1tDuN31sYKFyLCeQ32o8Q+htehVmd+Udikpd0CZmPcP8+UmVakV8J33wSq8jo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zevAkH3rOu7YjeGgH1EoSdyr/68VZfkGyf8T32jy4zNI3KIDO
	1P/QWCaNmWwcoBQ8wETRAEuWT3t9gKCe5WaVka4AraICpxUVviikj+RWd3G9sIEsQlVR2owYovR
	+siVaaUwjRUzxUW/oErYGyCswa8XJc4D0lHWa+uvpmcuBB+jQLGwX4HckX437ZLg=
X-Gm-Gg: AZFdTZcDtPcL3egTapUK5nS8E6r/vNJMrc6+WoA5b5VJ1S8KQ2WdtNmRbgmuWw06v3v
	np/pSRsA08eiYSrz5ymY1bh2ggfjvjOfS6zqqTDKNJGmNsAT3heX4Bau5wthOxmfLOAA5zXuDri
	RehL8vfpFTrEXxJijNBfcNxsqQ0uNCicYy7NTBovFQLpZzr2M3BotVyeyTc2tSD7SeIbMmqLOCe
	kNwZRXV4Mr0eMhgA3f0zfZOXTI/aWX1VQ3w19Hi+EX1M41eG47qS8hofjbfvvQhcj8FY39KmeGM
	1cbWjy11zVyBOvCMv3owV+3YkzWt94nkdUEOq0HTDcH8PLBiK3OpwOtDexB/nUFiIoCo9k9l9sr
	Elme9tSQStRJWUJyGvdzVNcBwFIug9hZ1mj8OqZpQ5zY1K2NbPscB5Udy5wTZIgWUXVCEsw==
X-Received: by 2002:a05:6123:4247:10b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5f00f8d8989mr701564e0c.4.1796299731405;
        Thu, 03 Dec 2026 04:08:51 -0800 (PST)
X-Received: by 2002:a05:6123:4247:10b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5f00f8d8989mr701535e0c.4.1796299730870;
        Thu, 03 Dec 2026 04:08:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b001172sm1468003866b.79.2026.12.03.04.08.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:08:50 -0800 (PST)
Message-ID: <0b0cf9b3-4c6c-4b98-b62b-2c28072d8bdb@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:08:46 +0100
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
Subject: Re: [PATCH RFC 05/16] pmdomain: core: Support subdomains without
 pstate propagation
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Mike Tipton <mike.tipton@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        driver-core@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261014-topic-qc_clk_dvfs-v1-0-3041b788e9f7@oss.qualcomm.com>
 <20261014-topic-qc_clk_dvfs-v1-5-3041b788e9f7@oss.qualcomm.com>
 <CAPx+jO8RgKnZEH=H5vD2PkXU=q6n3iApgQSgDyN8YcG=rvQ1WA@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAPx+jO8RgKnZEH=H5vD2PkXU=q6n3iApgQSgDyN8YcG=rvQ1WA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 0F9al_GxcFNB-kGbFKtgGOYpMGwU_Hen
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX4pm5yirlxi9b
 c7IXDMUWeDB7bh3A58arkHQrBNDZ3ARTnUX6lxvuTzUC2t3RmCpWPUHWiZMT+odv9N3E8seUMQt
 jq9xthLwLkk3/yLcMOausMf0TPMH2f0=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b115bd4 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MMziP-9YtKDh5qupjgYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX30LzC+BzCzVS
 wm9u/bi45cgnjCmhG4XSTBAC3pOPHCF/GFpVAFmTdrj9Wzl0ZDh95swSOUvn5H6Y+ELg4qrm7Xk
 8yv8RRBlBoA7yH5LeZKr9ZeAHs64zQfS9eKryXMrcQO6BlBnPCQbJBhXLYuDR4cV+4cffhuJBlv
 nc7gUxOfFOzimBI4BbUOeE8koSBxozo6TwRA9vZ8+C5y2GcqK0BlC3l8rwIwaDi7ClTUYtX5EiX
 tiUupnHuUxiRfLeSj6goTDZk80CwGCITwLsC2m9YrlUL2DfCZ90rXs+O1aciLmOxsfvHdaYR2Cc
 ZTM50H5lMoVcLtDysx30h3hYPIOvHYA4pLtYivmfEicb4drpoEohTTYVgFnVm88mPdVx947ptjR
 5EqXkiDYc7yB6vaF88FTJ2Zfmo6bu7onfgOUQNPTOTTFtPthvVO8t8Rimm/NuVKYgahmugflAn3
 2pK82lX4bKe4w9kHc/w==
X-Proofpoint-GUID: 0F9al_GxcFNB-kGbFKtgGOYpMGwU_Hen
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030048

On 11/12/26 3:28 PM, Ulf Hansson wrote:
> On Wed, Oct 14, 2026 at 2:21 PM Konrad Dybcio <konradybcio@kernel.org> wrote:
>>
>> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>
>> A subdomain may need its parent to be powered on without requiring its
>> performance state to follow the child's. GenPD currently couples these
>> requirements, so increasing the child's performance state can also
>> raise the parent even when it only needs to remain on.
>>
>> Allow subdomain links to opt out of performance-state propagation while
>> preserving power ordering and active-child accounting.
> 
> I assume it's intentional to do this on a per subdomain link? A per
> genpd flag/bit is not going to be sufficient - or is it?

Right, we have the following topology:

--------          ----------
| PD_A |=========>| device |
--------          ----------
  |     -------------------------     ----------
  |_____| non-propagating child |===> | device |
        -------------------------     ----------

> That said, I guess we may need a corresponding DT property as well, at
> least at some point, right?

I would assume this would be handled in pmdomain provider drivers
as they carry platform specifics anyway

Konrad
