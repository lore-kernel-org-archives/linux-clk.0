Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026408;
	b=LTEbBE65KDAHKG4lWW2OTwdDRke1FwpxomPlpWWlvM4AYw4QfY6USHI+Yj+9U1N3lFq1
	 miMMxfHzTu9qBe+TygSLUK7OYMMYxQpU1/VtiJk/drpI4MCLFQMUNt4B6WjsxeiYtCVMQ
	 55RtFJ4JEOpNmQJMASgBqO5NoMcOyITn2Jtl8pczOSeqMRjnxKXcvfHl811pX0lUs9t4x
	 y7DZPMIK+ZWe4s60Kwa2p0A2VxhuCxhWeldFQFVa92F+ClkUcCBZZxXSGSdnOAkvbZW5q
	 PORa2t9keRW+c4cZ7uS7fhnTOyJ0oBrIeQpL11RNoHKt1BBRw8zbJ9acHxl2yPknqTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026408;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rTN8SXn/lhYqzFlrwogZvIsfWfj3gdLmFQvnIGSoLvI=;
	b=lhnHt0VcKq3nf/3Nrb6uz8uwlgVv/nfs4LQhfvm1M6EFZOKpxTN1rzCrc0hy91GyYvll
	 bWKKegUeb7HXRjPySsNiVYvc8z/0TkJ6X5KNfxsqUxpGQPn/bSO5+dlR4Jw1aZYUD4309
	 dL0HN+Bb9Wx3xh2HzYf2O0tPNgnvsEdei/uyeJfabfoNrNZRz5lgrp8d9Dhr7M+0xPr6r
	 IYVEVOALwg5fOWNGPHStg27KINVByBbkWop94cK/33xHZ9XqXeRyNJsleEUDH7JB5LhWH
	 oxvmN57mUaFmjsG84KF4/IWEtpRHFV0oWtVLCFd8dr62XCwsKbyLA3bU3/gmbGKzyig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="gHWU/zLm";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ejx2/tjZ";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8AE606A320
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 08:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC8AE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gHWU/zLm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ejx2/tjZ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5HJmV3367568
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 08:13:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rTN8SXn/lhYqzFlrwogZvIsfWfj3gdLmFQvnIGSoLvI=; b=gHWU/zLm2gB17oQ1
	hauSdnf3S9ZNbVxuHCYvYstUPn9kgtSQIWUxzn5o1o5TfpHRgIMAP5tQ2oeh03HN
	UcZAqaavpzOy4VsBoit+KFUcDN47sRrMk2N79k01jwpqXm6NLDRfgXvdHQAKGn71
	V8qIaYB2IOHSMok5Gx8rjO7+SrFLjcjPEY31wgfr9Pm5/nC/pvN0seKpIWG1A0hJ
	5g92ecW8qUYC64/CbusdqZXbzK9qABVzw/uT/0uCqLTKmLcjsI39DfKx+bFG0jBj
	tK9b1CAkqeVwBzlI1TckXB7MIth0f5DXc0mEWNKWYI/NKro5RSGPUBKWq7EKatqN
	WegVGw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyhrsb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 08:13:26 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-945e8a244bfso100216885a.3
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 00:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796026406; x=1796631206; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rTN8SXn/lhYqzFlrwogZvIsfWfj3gdLmFQvnIGSoLvI=;
        b=Ejx2/tjZpl9Kpnv+wjM0KWftliWkU3FhAhaxFTmNdH6bRuFKtrarPCozFo40r0vSVz
         vW1hjZXyprSKFcMmNwzJppau00q9ClUxyU5+axDS5M0asOJJxyXh8VDwUsTgQNV9zImM
         m5kwf0l0DmALBqDc0Vz0TdguzuLM7sRQM2GUlrg8gYRCZcV2bICdoDfmV0RkyfnT47Wn
         wkIr/56XHsr7Mmr75P121vcaasFsjAUEOfvXLtbYUSOhEcKePxFCfeUCWFdtRFS4Ruaq
         UhLKnOvru66qbuEDysrkCX/r/ctEZCwHZiEHMZHDz7THKbeatK8cFW7nWsaMm8GMBGp/
         0FDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026406; x=1796631206;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rTN8SXn/lhYqzFlrwogZvIsfWfj3gdLmFQvnIGSoLvI=;
        b=A67tpxysDoN1DaC+n3behjLB8Sq6vJJyTyv/AOxjlRtchOm7AZaBY6NU5uYWDS3ql2
         FVARm3LSUQeFz0TVd2CpI4al1s8HxKh9PbvsHfDwu1Cp1S7CYO3YglPoUAQrcnBaMA8l
         k1FyqXbkkAH9L04pw436ZEP4uv+lTdZT5DNaaMDwRpgYg6GNi8qUuP0yNRFcQAqZMSXj
         nXlmvU4L5kQXzfIXZrvLL7L+QnQKl5zotT+mN9Iqz56aVc+ORtrTlbRVfrEaWE9rd21q
         dBqlbu4Tpwf6BM9/udWoK9NWq2uSMm6sWtGoe8o3ZIjur7+zm/DCe2llEWvZ/3Khlk77
         TQpg==
X-Forwarded-Encrypted: i=1; AL+hErFbl+T3BvaEUkIk4QLI1wsxJkMFzxuZWGqDR50hd+/Bqnt0gLjSFqeVvMXQxMBczOsdyyde20N3l4Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BBJKoqcGUPRGiGUrJnvJPJoheD3/LHLExsE93AwaiERuuZd3W
	DDPC7ABhftwwTbDn9dUc6FDqdm+v8VhTDpJ63VEdq0ulmzhvlUBrtVkDtWqoUv5xbtxOe6wC28K
	ZMZ6vkpKtNE4fa3N2Fmy8u7JO066syuz+s8XZBVBl6XW5Dmzambpee91TBn+E0tw=
X-Gm-Gg: AZFdTZeiOGLVYL+ntRAEtY87URJQnPrMVIjca7UBqZpOaUwU3s2RlIZRKyzeDIE/kmj
	RcPDs89vaTXwd8+IfRLazzYtBlMWQewmJQTLE4O0qzmc+OpMjk2nzXMNTr0CBbjGmv7BDx9DJ6W
	nUVl5ptdfwRBpDpOXj0Nrl+Es2nMFgDdT8lttHivP0H1f16VYmZV+URSrvpg1jgQfPsolXui7MW
	Psjr2v1NzvwXQdhB2qfoXE37VGcI6P/6uMSVLtQbJC5fYUEQgPEtQYFBIWMMoHfKGUS8Ws4GLtv
	IIaSsysPuaXk7W7Ehxm2o1/B5hZHEEqT/HQ2WviF9HlwejaPsoOdcVFOt4nl36SNufbvvFujQCV
	QFVmY3GR494ot1AS3MJER6shq91IkKhgOgT/bs1TofCZ5XaxPMn69K7YN1XbLrLZKIEzfbo0=
X-Received: by 2002:a05:620a:2310:10b0:944:12fe:c8f1 with SMTP id af79cd13be357-949ba68ae5amr5701208085a.0.1796026406002;
        Mon, 30 Nov 2026 00:13:26 -0800 (PST)
X-Received: by 2002:a05:620a:2310:10b0:944:12fe:c8f1 with SMTP id af79cd13be357-949ba68ae5amr5701205385a.0.1796026405565;
        Mon, 30 Nov 2026 00:13:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad010a6sm1148163966b.7.2026.11.30.00.13.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:13:24 -0800 (PST)
Message-ID: <6daedc7d-88fe-4c57-8b71-4154230843cf@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:13:22 +0100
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
Subject: Re: [PATCH 1/2] clk: qcom: kpss-xcc: Fix potential use-after-free on
 unbind
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, andersson@kernel.org,
        sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
        ansuelsmth@gmail.com, quic_srichara@quicinc.com
Cc: abelvesa@kernel.org, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org
References: <20261130-7242f82796-u09-0@mail.sdu.edu.cn>
 <20261130-7242f82796-u09-1@mail.sdu.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-7242f82796-u09-1@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX6OaBnuHJOCcS
 euR+GI/U5jMujuhKOVroCEN1lKz8P42gWG8bpPOgOSdjahT+g3eUMhC4Im4byR9B7jKGiTmspuf
 qKgwa4Ks20jOTQVOdvvaaiYM4rvS33/K0gslS56JZZHDET8TL5cOxpRpdxuMQhDW3stb4EXzVhI
 rqb8+Qv68RpQBYv+kpDrd6W0dfOakWi5NZWyMasagAdeEqCpy0004KthsJbRy3SvBlhpFfWXXNG
 woZrELFYdlRSr28FwycrW07HoQk6/uTIcnZ6DNQyu8pfLW0Uqx1MB09JilFHvmbudYXqP8W4tyE
 VMeceCrRolUPtYZ3P8IrxAMqn2EWTfM0Px1YZSKU0keZ1wmVxyonAVna9+Onq8VtL+oZnQnD/KR
 lKG6da57xeEHG0oU+a5Qtp4R0Y42UPDV3g5WZ2XVNI1nbE23hie8142qU7VHWkSIBcHIBu+lZ78
 tOxG6UHvahgxfM7CVlg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX3OZSfr8ij9D6
 eD1wK+/iCMeleoFIHUFONsGv+TKxjzIO+8Um7BgH7TXNQR+zrvOx9s0JqLYLA1gWaBgQwbQqXfd
 KZI1PgxLQsc3BqdMdfsBUNc80XlEflU=
X-Proofpoint-ORIG-GUID: hNvT_i5uYUTeAMpbPyT5MMFO1I75CEJ8
X-Proofpoint-GUID: hNvT_i5uYUTeAMpbPyT5MMFO1I75CEJ8
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d3026 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=zPGdbVjC3NfpPOiwSosA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300032

On 11/29/26 5:25 PM, Guangshuo Li wrote:
> The OF clock provider remains registered after devres releases the mux
> clock. A later lookup can return the freed clk_hw.
> 
> Unregister the provider from the device node during removal.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 09be1a39e685 ("clk: qcom: kpss-xcc: register it as clk provider")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/clk/qcom/kpss-xcc.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/clk/qcom/kpss-xcc.c b/drivers/clk/qcom/kpss-xcc.c
> index 97bfb21a5e5e..568a290551db 100644
> --- a/drivers/clk/qcom/kpss-xcc.c
> +++ b/drivers/clk/qcom/kpss-xcc.c
> @@ -60,8 +60,14 @@ static int kpss_xcc_driver_probe(struct platform_device *pdev)
>  	return of_clk_add_hw_provider(dev->of_node, of_clk_hw_simple_get, hw);
>  }
>  
> +static void kpss_xcc_driver_remove(struct platform_device *pdev)
> +{
> +	of_clk_del_provider(pdev->dev.of_node);

Instead, let's switch the registering function to
devm_of_clk_add_hw_provider() which will clean up the device for
us

Konrad
