Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308513;
	b=i399Me7oCyVhTYsM1ZPkIZhmmVimYXdixNn+d5y1S/U16qlgsMljieQZ724y7DS8oT/7
	 khMOobFCnTiYjHfAjGuEbSm2cr4Osc53g2MBCSF/AymJNyvUCRXFLJbSruL10dPEk4/2r
	 67dA3DXbvhEml6E2VI4VpdEakCHRz/XOVb6yDGLmie911hDLGB926PBNKX4MGFMecdCIs
	 n/EsQ8SeWpK66CbnaTN1gpOVEtFgSaot5sqc94sMSJOUysKa+Nd86qdMWmDMLECFOrTIh
	 /KvxmB9J9IUlOT0d9S1EiO++VhLZqXbkNuqaAwIaNZ02GtwdkfkClT2iNvFGmZ0MGkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9ZGJZ/XMIJXOD+xtnPdbU8Ja1LzwNiw3UOgntqQGCaE=;
	b=GFd0aSdSa3rJUdBTXjh1lmKeHgksIEHRy3FYKqV7l5j0zVwym4jv2x3I5mfUWeI+TJyL
	 We1Jv3uIPBP0tpcCTcconhlK90d+mp7JcrNw+YXFf8O34VSwqlTEjjbvxg00PyKcavC8C
	 DWoDnJ/xapSEde39LxXZwf32HCnwJYMZXEuKkJWE/KqS2FCBpv4LKgdhh3KYp3HUKJ0xR
	 AXuaUg1DQxdC5nyG5BFc3o7Em9bVGbH9r2hzfXDcVNoGfniVTvxCcOKx28sG+WHGSyBQX
	 t+0uAHscdK+J7DQE/4MjB78WmIUzgGuNvNjA51Cwa/Onk3uaaygG6KXBj29DRWXX7dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kgn6P9MI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bpO5cEjI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD99606A330
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 14:35:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DD99606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kgn6P9MI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bpO5cEjI
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EYAN34192366
	for <linux-clk@vger.kernel.org>; Thu, 3 Dec 2026 14:35:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9ZGJZ/XMIJXOD+xtnPdbU8Ja1LzwNiw3UOgntqQGCaE=; b=kgn6P9MI3qW0Zklh
	ltZ3JpbCM6LAaswOXSdMhDi+TPOHcEftZO9IiUZN6cNDLJHt8TOokiAxBG/1NFjw
	k94HBZjUHqGUKbIhk8BAh7pNoNLh6KH9crUgR0AKzjMIOsJppuc+TydLnb32DJal
	wyWgrcSDG5LSt4Ym/RSiAzwb0zcvoM1VyPVV67PbEsMR4dgN8ebP2tCjs+tUBACC
	AKHYd4M0kvdq+j/qAiWm/+pALgFUyWAeUoOq0cyMHDD8ZdXva+11sJhOTYSaDE8b
	8M8/X7AW5BbVgfBGsVYQfKt+ef3ZM00vHf42NgUaSyIPNpNYK9Rm+Pqy35O+h5+Y
	fDvtPg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c99r34-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 14:35:12 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f01884fba1so3608e0c.1
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 06:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796308512; x=1796913312; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ZGJZ/XMIJXOD+xtnPdbU8Ja1LzwNiw3UOgntqQGCaE=;
        b=bpO5cEjIsWEJaRRti5w8KsAs2AXxenheaauVBOhwO9J8tf++GLQGT/DqlCZ93o4Vtw
         8rROKP1womSseH53iaPDAuuGA8LUstQx9DGamhbjYQviUC0hEzQ2M/+v0RWMnvUN25o7
         Kqgdd7Mm2wgfAhrjfaZmTOF6/CxlnfTC6YK9p73sJredBq3NnuaAxIXwOiSSs7zf5jDl
         zXQB1cojZ2s5x+rDOe21xxPEJibfgyPUZntD7Lx4xB17QJQgfDtVA0gywrh29cWoYiCK
         etxpFz3LGFzG3vwAmk0QD8ia+V6nDBtA0mZe0oFD4ZRfXJ6ctarchnuFVARM7C/30dt+
         a0wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308512; x=1796913312;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ZGJZ/XMIJXOD+xtnPdbU8Ja1LzwNiw3UOgntqQGCaE=;
        b=gR9gN9gG29mQfZxvl2K1Mpzx+kMqe6JmpKNvTeT3B3SV+xVlhmO3phzHp4/lHJp1jM
         RSpEgoIwgEiEsaAiq8tSe+u8brpmy8dJjCiOMHh3qbc9vAGWNw8XswB9tZkv1PuqxMcD
         EobXdp5Q3XwwkMFqfO9QYepgdMYcQPzjeV6SxnaQKC91JZg1+JPtesqx4OXqmaDOAFhm
         jrE99BbAzQD80X3WvzrleYzW73e2KI+L3rUFMEwHGNo5Vx5+0zLyhJpEg1dK/W+lV8hC
         1arlGqtf8GyaGsTcyfsEXGJhoeyBLAwtO/ezt0qNSJIEkKYfCvV7rnVD1tvO1JlwAEyD
         vWLA==
X-Forwarded-Encrypted: i=1; AL+hErFQWJmIcOo/YRmHK1s8/I1bydpCEYdzpLbWQfzLHRkZPp4kAqnCBiBTa61T3W5pYOHbxfHBxcCbxQ8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/y+JVGlQ3hVyJzpq9ws+jK8l9wbmWadTuoUZfNnDDgEpVKv2k8
	Tp+zyuDh5icJLztMVBlJyv4tSsSUt30z5BDVoPdyh3Gq0nOO3VTl9iqhgGE1R3jzU1eknaEOWaf
	ZuS2h84oaMwM7zEnSC0XZ5rGS9q9QoO7mfSj2mgsY+o0updBzlqYjpOb090/X/YQ=
X-Gm-Gg: AZFdTZdMuzWxp3j8e/xl1APPbqxaTHvgwjURVz4MZbsfwlNy6t1TGqiabVwLUgOoMuz
	x0i0cAkKjHvsUj3KAczbDvVnbhJYclvXF/hywSKrf7ISvcWamAySCoxivUW+dQtqJJWFJ/ac/lR
	wVIbaiZAB/3OP/hmfWSQNB4qFheNEi+Y42ra5i0B3i1e+xSsBYEOg/KYfY4JKkWoM3TJyrzTOmf
	c6ZXcMDQWMY92eYnwXf2xnmQ8ICpBm7efepXcF49qH/qa8jLyDxQq/RcKrSnJWHTrsx4mQTIeUF
	x4kwP1AxqauTCufu/FK0bZmx7H7cZCpR3WWJZ2srYss5SqrXL2eaJN72a/u/WHhh8wLfNUlF1Ex
	6fS1czNutQ0o0P2GzCYyrLRdVneS5d6KHVN3KUiFA8L/oDpj/IMhJZpGYv5n+iJoAyfN8Yg==
X-Received: by 2002:a05:6122:2988:b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5f00f7a3a64mr1388882e0c.3.1796308511459;
        Thu, 03 Dec 2026 06:35:11 -0800 (PST)
X-Received: by 2002:a05:6122:2988:b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5f00f7a3a64mr1388838e0c.3.1796308510986;
        Thu, 03 Dec 2026 06:35:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b003eacsm1449523766b.81.2026.12.03.06.35.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:35:10 -0800 (PST)
Message-ID: <74b41164-52ea-42e7-9568-e1e8be0b7827@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:35:08 +0100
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
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: sm8350: Add camera clock
 controller
To: Vladimir Zapolskiy <vz@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Conor Dooley
 <conor+dt@kernel.org>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?=
 <u.kleine-koenig@baylibre.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261107173621.3538964-1-vz@kernel.org>
 <20261107173621.3538964-5-vz@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261107173621.3538964-5-vz@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b117e20 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Tm8VFhQjbRRl4xH2PoUA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: EzFToMttjV4xoveaIC25VU2nEuk__IsL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX4KZq3ABKKsZ8
 vQsnkvoFi/9e9d1H7/E3gtGIIkUaCNdVfx5j/dq+j1k+Lp1U2X53k2LaJ6Lm7NFq4zYZu+VLWEc
 OyjdhCVCuGBXS5sIiEso0pSoIMQzfkWHr2K1aW/ee1LRmt9GUgt/yXEkSr07cwHEEuzF75ilOOY
 hVFfw0Zg5EFsRFV2HOYslT6u/iZuBjlhcDdspR11IM9gHURC9CeJ3FDCS2O3B8IFQqyJunlDRXL
 VAG6WcWTM35ygmz7/o0RXtIc9K26flHMHsPRUecIxStKwfffpGBKNHej/IWN5AnRPTkq0zxObtT
 eCA2Flw5scuHnL0rS5xGX9Rg7l9lzLRPIxkRkQaxCnQE/ZsgBhJiISgKfvPESimWn5VVonkVy35
 hMgzQTCxOKI/Yq1r7UGugJanslne4HSN8NNuXcKkAQnwX2Nr3H9WdDe3yf2ZQDRAHOTnRAAY+Xm
 3C/YZMtdYnQO6UcgV6w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX9B+gmAc+5hyH
 WUSccqPS0ihEtqyCHhYPvs3GfX+ZdE95N36H9knelYclGpvnLeeWft3Flr3u3rAy06SUDJgApfQ
 26bWU7fCURpfo3nPY1dqNTTn5/Ebpb4=
X-Proofpoint-GUID: EzFToMttjV4xoveaIC25VU2nEuk__IsL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030057

On 11/7/26 6:36 PM, Vladimir Zapolskiy wrote:
> Add the camera clock controller device tree node to SM8350 SoC dtsi.
> 
> The camera clock controller PLLs are powered by MX rail, CAM_CC_PLL0
> runs at 1200MHz, which requires SVS_L1 level of MX, while all other
> camera clock controller PLLs can run at SVS level of MX or lower.
> 
> Signed-off-by: Vladimir Zapolskiy <vz@kernel.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
