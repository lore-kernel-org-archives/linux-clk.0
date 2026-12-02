Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229504;
	b=zyGUSSM9wS0qRdubDYED9UFUI8xtbL9DR4fAmE7nf8id/C6Sl1eidGFdUgMR0w3EyzpT
	 L71ZkS4576SmcGvQjhiHTy165rau3+QL6Jwy4VQvuovjOmyXl79C4g03ito07UhBErVZC
	 VTyPIx6UyG2runMkBN7LaFdwOcDHpshERZO6CCEjwYbFWPewvJ3zQ71e7Xe8waAQPtaoM
	 kWp/sJlUzniYNH2AChs41l8BpeurxgFNM6fvB3vaRfk9rrD16eUj46zh/jILgO1hyjFKx
	 /8FirLEpsTuYsV0jgJAVkMMERwwmUUP6u9nAVDZUfOdOyBnp0bSoR2YHTX4zps0T18w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229504;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g9VZXPa1MWWh00vGx4xRAeOqUg+L/ZHFMFai4ALvofA=;
	b=hEPhy84u3PQ8Mdf03tw44PdYprHZ+YET524kK3wwbZQFlLCQzWy+7xDtChzQL2Wuz3Ne
	 s8AW9i1BARj0B+FiCklRqAD1feaebCmCBLlrdeCmjpay/++88p9m9JNa086EA6OxNLnsn
	 A0p5PGLRNmagx5CgsypiMtz1VZHBEV80eJaAmf0JbwSL8knxm9Qn4E01MIQdFxFY88/Z+
	 NPpWh3jV5Z4zpj3T+a1XVzWLhcYkamNKKXPahzieGreAS+JBv4W5zB+VPgaxNmGKib9YW
	 lEIxqBNrrg2xdJj6PSHcPemKT7UzNZflwZA75hlFtLAcEekidbNwBaULW5e9m9EblOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hO2fVuiE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEwEWDOG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38CB5606A323
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 16:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38CB5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hO2fVuiE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEwEWDOG
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Gavk01242262
	for <linux-clk@vger.kernel.org>; Wed, 2 Dec 2026 16:38:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	g9VZXPa1MWWh00vGx4xRAeOqUg+L/ZHFMFai4ALvofA=; b=hO2fVuiEYL+N1XzL
	50iXR/XI79Yg7bMtu7Mx49vKck1G2ClNnskn/Ntmugq0AABexsSaQ0zRla6OFUe6
	RRYawddsINWAeOP2tD7n5zYBZQkKswrpuk0WkpZAcCybCg++VReULxftDoTRdhid
	8FDh6HPI4XURSWBQlIm9exRfNWjx20034ihqRxlB92Tw+svm6H0+HkR+AlqHeSMb
	i8rNHpJ82Tka4Ysnanj0+2z4tkzkeZXlu0SaZRRwOEGHaY5f5lt4hxt3lOOTTIG6
	DyZ8Z5WMnkMX4A90ZFY20FMwjJRUQ2qOMYg/PtGbeAC+WvVwIWzoWzVQNjlG+WUM
	YWaXOw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjsd1t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 16:38:22 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-77f133855b9so503162137.1
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 08:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796229501; x=1796834301; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g9VZXPa1MWWh00vGx4xRAeOqUg+L/ZHFMFai4ALvofA=;
        b=CEwEWDOGYEq2mo4vubDjluTD+pxBxUiB2sIxZ+RaYU5C0T+ahPllOwg9zknQQwpRcU
         NJ8IIxfLwn3fzr8ZPzRJQ1GZQq0OLCZbKecohuCalfjafCYXhk85ymompz8FzqeI5oXx
         mx9x6PycTMw1Sh5E8b6W5373vmidGOGiGUBXdfGepg8/HB1hQo5XavlPiZuHg4j7M7aW
         TjBzz6dFa6+xBVYLneuwqs/ij9rHWDc2jgNfx8LV51EZYEaHxhIBLzIIvmN8V1RzxxIm
         B/MA/4PtZXpvbtIWr/I7qT1L0bUvJCGvEaNC9ChbdZ+JvoH2s7ug0GgFkW/E3Pyr4aRH
         Z2gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229501; x=1796834301;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g9VZXPa1MWWh00vGx4xRAeOqUg+L/ZHFMFai4ALvofA=;
        b=Y38jTmhl+X86IciR+pmOgny3PvUC+QODotn9wuKD/ouW8Ex782GdN8NIgSfN3MbEuR
         QEJoQox39yPKShzmJ5nzj1X90W35dKvMGcoOmEyQieDdt6771UFy+p1cemHEo818/ehO
         z9xpyAsXsUjcKrKmA/PK+wE13e2eI6zyUFMRb+8Jwy6y0YQnP83cS4USMNUGFfwyWe4m
         yw7kR0sWJ0/Nu9wAxnRPrHugRSwUmp5rnmzCtn1wuxKuW1eIxPenzQOI9rId5a/EfIPY
         NQnfRfX2sw3Si4lq6C0q0KOZsSBZGUgl57kSBOjVOm0dr3HrduSb5Ys7s6N3sb4htA4k
         BaiQ==
X-Forwarded-Encrypted: i=1; AL+hErGE0FWVv29zNcK/0+hxsOj4LVXC/5q28uK7uWWdLeTXaY2mRfpJLF1w4rF1uVlkqe6NKwzTFBmN4GA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uRi+HnFdO3KMzYiwovuz7rKKlloipeoUD+6g7LARoY5usU8Ka
	TBQH9W4W/bGDFCuRSZ1o8PoGQjyPo/q6A7trVolYontieSq1bCwXhKTOfYICq2C+ifYo21gIEX6
	bO7OGHmgAdtcrz4aikGkiYz5dn8Sn5IHh1cgUvWp6pkHmRPf9ljaraGfRf6kKBD0=
X-Gm-Gg: AZFdTZfpXYr0c0LZlbrj3bYtfxgE4CiVbaOEkJwydJ2NxfkKEXBJu1VeQkqCrQv5W3i
	2xohOCkGOt2xYXtgJuTlNyVAA9yYsoGZ+FH0+HSTxGjNLKBYDuLGXBCS+W2nS01t6+5b0QVdchG
	G1cc5y6VuJoiC8NECV+bNvu4IqFp+KFavnWVKG5spXDlI8hzimvjUywWwR1lH/1eRDFqlHanI2R
	E81vCzniK3K1iYqEHOmq+IkAxWIXDAf/XhppLbCV1nwHct0PQFkjCP04MEPK52MZ7jMgQYdjeCM
	mj0Eo6onPo42WCzGQiJtJpXIWrxm+IXrSdAGDdt6adTLz4dHSS3Wp6Jw/Nx2IKuD58ZxPa7a1qJ
	WTwyJ97zk/EvnpZrcuhg/4xTx7+2EYLXJVT8cKl0rI2cPM3fAak0KLhrAvBwIkGwTdwfX7g==
X-Received: by 2002:a05:6122:c2c2:10b0:5ec:b706:37e0 with SMTP id 71dfb90a1353d-5ee8ae3e277mr30651536e0c.1.1796229500937;
        Wed, 02 Dec 2026 08:38:20 -0800 (PST)
X-Received: by 2002:a05:6122:c2c2:10b0:5ec:b706:37e0 with SMTP id 71dfb90a1353d-5ee8ae3e277mr30651118e0c.1.1796229496375;
        Wed, 02 Dec 2026 08:38:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aec3c60sm1331205966b.50.2026.12.02.08.38.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:38:15 -0800 (PST)
Message-ID: <c25e2263-4b8b-4673-9927-275c9f4f8eee@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 17:38:13 +0100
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
Subject: Re: [PATCH 1/2] clk: qcom: gcc-ipq6018: keep port 5 on uniphy1 at
 SGMII rates
To: =?UTF-8?Q?Andr=C3=A9_Valentin?= <avalentin@marcant.net>,
        Bjorn Andersson <andersson@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Julius Bairaktaris <julius@bairaktaris.de>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261108072302.2311227-1-avalentin@marcant.net>
 <20261108072302.2311227-2-avalentin@marcant.net>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261108072302.2311227-2-avalentin@marcant.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: HDv4H8P0bR13EU1LUneUtjpv6rGkIPpn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NiBTYWx0ZWRfX9babYR6aYpj7
 CVwbgfv3o/foM+3ho2IHzYUYhfHRb1CF4HTZ1v8IwDF0J98CQKkKjC90TpMaYSzNOEUxt/37iCL
 xjBOQpvFq6ik58LnEHl6irjSuGAqNnA=
X-Proofpoint-GUID: HDv4H8P0bR13EU1LUneUtjpv6rGkIPpn
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b10497e cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=7bAZdoCWAAAA:8 a=E-mnYjgvC9Rf52G08oMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22 a=7DsIbQzYVz3x35o7bboS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NiBTYWx0ZWRfXzGuIcH8KD2/R
 n5xpHHL7QtnBh2qTtBNCf6YDywXEQ1paDzsofyfUoRR1sJB8SJNQCRVgrOlQtfaB6OS6zxpgQaA
 AFJTEGpAxnM0ag3tRsMu0esfiKImQwyhfkz5Zw3HsnSGLUypAO5e8LBm7liNEFDlQZHMPG9HfBe
 gmKoAni/1P8piWbB9oWd75pVJNoP2wZoQ10Wn0sWCCtNfa0bCJqVA9s13yG/94XM2nLn9nMluOY
 /fY31emsAmAoJY0eBD320XkpzwMfV8Ob/cHwv2bLhUWbFd2+/pdMBKCNeSBW0KhAknGoaxx0bYN
 A1KMDpsImP1l4ZHNob8Tose9zarduFLiQ8aCURlD/u5QccJZTRaeRa+1o1eGW1lnURqMhuZ2+jR
 KDtHSN3bC84yoIVDKdMgsOmEIlGuIzSDf/7mSbJzNVlgDaY9mDsgJ58Nj11r2grsu3wRJhsqwf+
 3jFtlfiH7G/4n0/Hsfg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020066

On 11/8/26 8:23 AM, André Valentin wrote:
> Port 5 can be clocked from uniphy1, which runs at 312.5 MHz with the
> PHY in 2500BASE-X and at 125 MHz in SGMII. The port 5 RX and TX
> frequency tables serve uniphy1 only at 312.5 MHz: 125 MHz lists
> uniphy1 / 2.5 and then uniphy0 / 1, 25 MHz lists uniphy1 / 12.5 and
> then uniphy0 / 5. __clk_rcg2_select_conf() takes the first config that
> gives the rate exactly, so once uniphy1 runs at 125 MHz, a 1G or 100M
> rate that reaches the RCG moves the port onto uniphy0 whenever uniphy0
> runs at 125 MHz, and otherwise leaves it on uniphy1 at 50 MHz (1G) or
> 10 MHz (100M).
> 
> Add uniphy1 / 1 to the 125 MHz configs and uniphy1 / 5 to the 25 MHz
> configs. They go after the existing uniphy1 entries, which serve uniphy1
> at 312.5 MHz, so that 2500BASE-X keeps its divider, and before uniphy0.
> 
> gcc-ipq8074 does the same for port 6, whose tables list uniphy2 / 1 and
> uniphy2 / 5.
> 
> Suggested-by: Julius Bairaktaris <julius@bairaktaris.de>
> Signed-off-by: André Valentin <avalentin@marcant.net>
> ---
>  drivers/clk/qcom/gcc-ipq6018.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/clk/qcom/gcc-ipq6018.c b/drivers/clk/qcom/gcc-ipq6018.c
> index 6943dc51153..a86b52e4276 100644
> --- a/drivers/clk/qcom/gcc-ipq6018.c
> +++ b/drivers/clk/qcom/gcc-ipq6018.c
> @@ -513,11 +513,13 @@ static struct clk_rcg2 apss_ahb_clk_src = {
>  
>  static const struct freq_conf ftbl_nss_port5_rx_clk_src_25[] = {
>  	C(P_UNIPHY1_RX, 12.5, 0, 0),
> +	C(P_UNIPHY1_RX, 5, 0, 0),
>  	C(P_UNIPHY0_RX, 5, 0, 0),

Won't this make the UNIPHY0_RX frequency unreachable? What provides
the uniphy clock?

Konrad
