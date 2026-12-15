Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341223;
	b=hoMfpiuXE2tW4KQ/ULx3HmcdbBc9SfNHfj+pJ2rD5Suw43y3LhzUVwcNUXW5ACVOTVKf
	 CHwXAK9uQf2aPsze/rfLzZjWOte4PU57LPkukYJFFZfmqlnQanlocMeN9+T4DHo/PSUt6
	 UZJqvKLAnYmmmxxSW5rjrilGGoZAudFWY7n8r+rh7F/ctU9ydCyMlvhE+gu1M/MZ8CZ3S
	 VHqooGqhWqq7cCwwDccgig7UQhP470iLAvrdHIXFsH94I03vm7M1bNk6+CzfXduBF7T7J
	 rg8rmsRJo2qgtG5+L+odVr8q+TEp7iGWvHgsxRp+8tPrz40PkQ9scAHANPSdiWRWdvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341223;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dcSGPveQoJbsvKR/JsLv5oNIjwsnX1MXNBQLYKDXRp0=;
	b=jbBVBJelshxLmb0vfrpQV/7cGhdvwe5G09L3hL9jSaNkyHH/WrA936Wwg/GcktRiAPYi
	 QjJtGONyMAJG+vuf67/rSydobwFqfycqw++C2iO6NnzroDaug/EiA+4Ad5wZyS5p/PAI5
	 SSJSGr3veJs9qHpkQeMfXqfpgVf6/jIDqyRh5NX5suHGYGBtHV5dAdhOW0KhmkVmeahX5
	 a84pBuvW+Wsvc2mW2LjDU0vGvgyoiNFSrJWOSHV8aNG6DsQg6guXieaLtCmjkkDaxOCaQ
	 a118BUQcgIs98Zq/Om7ZAZeuGjUGqGjcVNQ9fym3X+ZDVV8JdiFHIGE2Z/xFjkDGQrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FjLwyItV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b3Y4Sz5t;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538A8606A31D
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 538A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FjLwyItV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b3Y4Sz5t
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD2dEj2052280
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:27:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dcSGPveQoJbsvKR/JsLv5oNIjwsnX1MXNBQLYKDXRp0=; b=FjLwyItVQC4mrT/d
	kl4H5kQSKjlKV/WM/U1bx/e/pJdd5PTApVKJ11l3IDL32LzzNTuwdJx+5mnrWQ0H
	JgmdGJWjuKlpVp0ItMewp0qQBwJ66SPSR9IsmP5h+I6Ap9ljq4j45JFQDZlNoYjg
	CNyNGgdCbc5Vrj4YyAE2gCn+WksZ+0Ja6SmcD8fbpX+U+2Gcm5NI6zXq1426xPQm
	o9n4rTZdab8ylNrS9glT9v7Sgc7IzahIl3+3ViSwLSFrIdXp/jUQwZI5fgCdNKjT
	mXXoXspgIB2UedgdpkLIT7kXidlH15MG+T7TBw1O7e6DLV4aOL9qPmI8LywMkxuw
	IqaqLA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhtxtd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:27:02 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso21876137.2
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 05:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341221; x=1797946021; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dcSGPveQoJbsvKR/JsLv5oNIjwsnX1MXNBQLYKDXRp0=;
        b=b3Y4Sz5t9JPoGO/UhbSea3bbDGcX8Yk5iobJbGs9/Ix2XJ1MHKG8XSaSXtW205XccO
         BvDRSpQ+Lg9bR27lVK/qHzDltIhcnhd/iHmBAay6Iku5IBGwaAvQjCjdyuB8b8fdCbal
         v2y0VAKz6FmBSegMYrejk6IaejlBGyG2LoxywZhds6GQNRNcm7XAabWGU5TndX7/c3Fh
         hTYRK9aMLbZ7e95LgYJYI5m1i4r4TPdOrm65o1HoxxL05mBltkJbQuaZECsQ/TP+s67A
         iImNP02QbK9TCWtjlLudoyp2jgr+YI97r5iezchykNG8NaVJTgPFlP+xAyUyd4z+Ej/4
         U87g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341221; x=1797946021;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dcSGPveQoJbsvKR/JsLv5oNIjwsnX1MXNBQLYKDXRp0=;
        b=qUN4K+3qNMs7HcsXw17r+ng6gnfNFbz3hlQuLSq3/OxA5fGl7JjMMHuIW/zuGMdfa+
         rs9Bh5m74xUVDR3qrxbOAj/AkHbaed6C0lCQYmN+pk3HcRP2kDlAruaj6X0ws8GR5sHP
         ihKAJ0GIdrvlzEay5yyaBuPWVMLN4Qgd4Z7xMza7AqOX8hHxX/NkUcSIkRu+ivuFCR6I
         KCjqr0Z4xPmE1Y1qa7WYz6B23CwsrxcOC+6x5RQbtTV9UNMQTt4za5nBVPt0sVovb/Fb
         S58fWKZZkyXfXCw8d5eJgzY53siNy7Iu3B/Cic1DEQLnICQybYxKRBeA7Equ7sRmkyJg
         YclA==
X-Forwarded-Encrypted: i=1; AL+hErGzHLP2GoX6dQOxJgac6aeukhNVdMxH+auDLyba42iIbMw6He2Z71s4IRwayiR6Eah7IMtnhPivbns=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1eYb+kc57d2Q3LNQBuzIdd7LsBDsVDd2mc3xYvMoPZtGhV3nc
	Cr0Se0AGl6VM9+KAdKHS/tNnwr6g3NHivIzDlTCBgBQ09dMQFFcw3upWVAmuM4CtzVAe3EqrTxR
	1Z6lUKOX4eW4OicIh0P8eO2kYo6NktEzAs0mdPf1otsMpAuCHsBp0r9rEhQyhrcQ=
X-Gm-Gg: AZFdTZdU6P2A7yM05XzLWeXM6yhYPzvxLR/cjUiuJXskIxDtQ2/OPVQkc9HgCd/HkxS
	2ZV3Rn90WxHCenpou35nAnUUg3BklJ3RAAUF+ukmJyMaLD7vn6lF9TMJCBAy+fMF6FU0jwemnoL
	28Wxaz5yAmYxCXAU6mr0zmh9xAa5OBDGgMCPjYfYPpfeNVy5J4CauEMYin2ta4Uu52w55BIyeH0
	lyf0RJ18hfXI5oVlvmSOh72/lc2RVZcvU+0vMrtQx3PHe13i0jShxtT08XtrrS5Q59SEP4tNkMP
	TxgFtgqCikS++3wi8VSxEQGf1d/R26J8LVH1NbzLgKbRHf/dURW+a4bokqsdnpMChLu1bqiMcym
	MZRe91WDu33iEWOMFmrudGYXe0WsToBYTJoyGZY4Ov4GWMFFZZOxn1YNTKcQPAwq+EC7DNVg=
X-Received: by 2002:ac5:c926:0:b0:5f1:a858:393 with SMTP id 71dfb90a1353d-5f1a8582067mr225685e0c.4.1797341221443;
        Tue, 15 Dec 2026 05:27:01 -0800 (PST)
X-Received: by 2002:ac5:c926:0:b0:5f1:a858:393 with SMTP id 71dfb90a1353d-5f1a8582067mr225670e0c.4.1797341220871;
        Tue, 15 Dec 2026 05:27:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ef28sm58920566b.41.2026.12.15.05.26.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:27:00 -0800 (PST)
Message-ID: <41cc19c5-2055-4386-83ac-55f3bb290b2a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:26:57 +0100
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
Subject: Re: [PATCH] clk: qcom: gcc-shikra: Mark DISP HF AXI clk as
 CLK_IGNORE_UNUSED
To: Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
References: <20261215-shikra-splash-clk-support-v1-1-fa343661a749@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-shikra-splash-clk-support-v1-1-fa343661a749@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXwVsSaqpK1CZi
 V9tPC4vhjRJ+dMKPEWgkHylu1xiJwsgeRoF4+4EusiYph4YM+BEjEbYoJAg/pypo12DKaQF21Sx
 rVktil2cd1YJIc5ww5eBlG+yMB/Ri+3T+1NUINuS2x+VakwGs0w6wE8ovDOwkLdermiTgOhGPxV
 CuaJm55CXsUadpMmohFRpSej/QN1tuSAJYCJsEj6XhZmSaS0nmMA0Jyt5Ko0Br4Tr4D2WE0uv7j
 FEg113vWYn6DQHigd1zyJ1mzbqjPHgAnj2YOOJ3JQXVdxr7VNAXSoJ08esEssfLd2Hu2p8S7vBU
 aXOogBb3IJiO6HjTAMbDMNnJ86wXkAh8wgsLDdGAYI3KEkRblzEzhRce2FSsXnugxSvtYUrEXNu
 96Lj/pCV5hQR4nPChiQ5oJwywkD4lO01q8sQdPCT5GpsAfUPH7OOgcIbn1QXkRxrghZ8RMC81ga
 aJQ9uEzseQmVEVHYKfA==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b214026 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=-qlNVHGqWvpmxHQhNxUA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: DcdQDmtzAtRTvis2XW6fH3cDj7_gvcXd
X-Proofpoint-GUID: DcdQDmtzAtRTvis2XW6fH3cDj7_gvcXd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX5mEP0YjJa5CO
 40jOLj1ZuFICI/PYfGA0V/QGpgs4zz2DzdSp/NaQdYiRLpZIyE/73OJW9phsKJtaGCP5a8voIWr
 PtotKi9CE8K6FopU6M/tTYO5QAImaBk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

On 12/15/26 2:25 PM, Imran Shaik wrote:
> The bootloader enables the DISP HF AXI clock to drive the splash screen,
> and it must remain enabled until the display driver takes over display
> management. Mark it CLK_IGNORE_UNUSED so it survives unused clock
> disablement.
> 
> Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
> ---

This is a band-aid solution. MDSS already takes a reference to
this clock and some form of sync_state should handle it

Konrad
