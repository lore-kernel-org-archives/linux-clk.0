Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252172;
	b=rj5tpm8ezGKqDCemvj7rhNGqnh2aK2v00uURHkrrs497becTVdj4ECKFkBWPA8dXqYxD
	 gMjuaURTZVC8TkAZsZTVCyDHp3gEdAJeuHzs5cfWXRPkweT0N3xlMZ6fkGTE8qy0y8t9o
	 bjfi1SmjjkfEDNsfxQ5KC1XmfA06HzWd/2u96HZlBCGt1WbGOCB2kmRUTmMj4Cz8x6vEJ
	 vrINJFBlX6NYcha4yU1zi5Wt3wsGroMPJFBzG0kIi+tTfrmMFgAzlcbyZzgg8radO/TQy
	 TDj+zYLkg8ceIal+Q9D0hMdLSEXxkk4PBi9pF+UOVI+NwyWHNhk38x6sVlrTGl2iK1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252172;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TW7Ns9JUuPwuuJ+3NOVVxAjv28gIkK0gnA63FuCpEgM=;
	b=tpU4FGhkBh/+D65qVBz2kS31/0FJcybbERs9CuaGadUYcL6b8WTelY42lGCMJa0O5fAH
	 V0x6z45kuNEZvvM1sCiXGjr3jSg07yEiDgTZ+m3Psuo0F/jsLuyIt4e65ErtmQIF7ohHs
	 mgc9J34g1NVmgNwueGdM7WHPTiK6GsEAOsDhlERYALAXRiakKr7f6OYy71D3nq1l4a1X5
	 giGkVDzSQBf89hzCkkewGpJ7wIJjT+8OsaiUKJkSZb9WzkpFP2P+KEL5ac8x9UAl3OABt
	 uVJbRTmGYh+qSaREsjOfWE3zxnKzKYk4yJn1bZ1kMUhsJZQeQyLqS+O4djZcBEMExoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kD+9uhqU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P+y3jMCE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE7CE606A327
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 12:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE7CE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kD+9uhqU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P+y3jMCE
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHCPF039000
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 12:42:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TW7Ns9JUuPwuuJ+3NOVVxAjv28gIkK0gnA63FuCpEgM=; b=kD+9uhqUf5ndUskl
	ez96lMX9KqO1lSWB8n5wVwrA/8qmvXrv7Ed6kQ8NpfRTz5M3g/l3AoAbIZiHlpPh
	BKcYX0LFc5Cs6NINduNl/6poBAas4+QQ89QLg2/bC56abNY3MeVUaP84E70Jp2r8
	PjI/L6jHk81fbt6O208CNGa8tgqO8hg1vDPH6JjPS3662vQaET+BLTFH0pQgGt6C
	dcox/xXeadZL04gf2qD1XVOoCzspwxUW771fA2j6Pc8XcE3+ANn/dxHf3MRiIaXg
	NUrpnnYvrXU7PmtcZ9HGQrVYwhRXJFcgcHs5uLxLDGpid8AmkhIx/63bXSESzsAp
	MXIGEw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2gudk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 12:42:51 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55f5dd405cbso2189281cf.0
        for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 04:42:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797252170; x=1797856970; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TW7Ns9JUuPwuuJ+3NOVVxAjv28gIkK0gnA63FuCpEgM=;
        b=P+y3jMCECDO8GtvBKybj0R8rGDRgMk5/bH74BOgmxVQPMwodIr829i9QVfGJ9x5TqS
         TzwqM+PhSpMNT2wprwSLgPjxjWo1HRs5m6HPcwtTGQaOsB+0uybwXh7zkC9CoJjrM+tJ
         vvI3OIgvpAuHmqU3USoAvLl8n4Oo6e+f/3L98KFGYcwch+81J4LoXiC7GbtE3Z2TFM2I
         3B6KqT3LWKKk+BLlWH8M9/lajKi6k3qtXBef35hl6jvIkg97e+xYBDZjs+W96LkG+JS1
         nGZN6kaCuwoajh85Q2u1JfkaI4luVlU3tfdF6Y1y9S39Vd6IR8ppAtxEohHWJcZXduF7
         FomQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252170; x=1797856970;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TW7Ns9JUuPwuuJ+3NOVVxAjv28gIkK0gnA63FuCpEgM=;
        b=Ni4/QZUxRTndtQiHx7q1GaSwDGl6qhpQzbepxcN6xayvvgUPs4tvuFNmbVXYsc+L8m
         RAPyUwM7IpExPXJSKXbXAp93i/fXeuy0IWrsmc2y5nagrTnkBgufJFODp+a0HpoVJDsk
         Tsvh3s1jmJPqKK6GUWM5dCSVaChm1tgP9tPPW8dJPF4eTLubt5WOi3yBlMnjszS0Fy6z
         NEZXR2nlniox/NFeYDK+LFBl+XJ511OBYLnnuLUONSHxNwpO3pHJO5170MeBZaeZ5euI
         x9QWHmzMIzrU59x1LyX9ha9cY9RIEqyZ+iWrsf4ZK+C7fWP6JH8bOdKFRdTJIkJIOv88
         dvSA==
X-Forwarded-Encrypted: i=1; AL+hErE7AmpSFchYlyuItQfvv6IN2/Pi7A3e4wVCh0FFqArFRg2gCmxRW+Yf7XVXJePDnVmrcdYe5DDalpE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TGO21y7dWDZmM0yrBAwrDCEfshtx3OMLkkaHB4zev9lSzvtPa
	zyKig04DgYftNIlrm5S5Pq0unGd0Nq+e2MP9KDvcYRa0sxJGDHMHkt26WdsjPK7743KlcsLWv73
	1Vxwo7E87DMfvEySBqlnOAeWjYqqvlS7jgJMqHG/7bmRyyYi9xrb59jHZ8i18RzI=
X-Gm-Gg: AZFdTZd1hpBg3nw+eZuWX701ONYFes8eoX+wRIhkUKX9JFrD5sH2ZiJjT5l5UPTRQXC
	ztTx7fBTy0KJpESbjoDrMZmxa1f4cPHQ+hLlz3i4HlryfgfalNWyD9141qumc7dVv3kaxgEScDC
	iqJKbwJN+hiJIlMLecbYbgPonvAReTbxyn+o0cp5/9WtyKdG9CkeBMjRpmnMVDSdy5E708KvN13
	z16RCI8Rq+PwVX359A9OwhvJwcLrs2hRaGuWkTRT0NQV799V5jiLdbquAKwz/ERaQGus6N/ewHp
	6OLrUqfOLgTykwS/fG7ZtYV+5wtEmRtIe3iCmnR7FAz74AyfRW+j4TotUjicvrAiXidSVwRQhOL
	nV2YYBkIc9qJJeVRJ7q5opp4l/6+r2TZGM+WHVIS+Sq2a7fQC3Kdk65xPzdoCmt0Ftpo4VC0=
X-Received: by 2002:a05:622a:a8c3:20b0:55e:d23e:834f with SMTP id d75a77b69052e-560279ec443mr21397431cf.4.1797252170196;
        Mon, 14 Dec 2026 04:42:50 -0800 (PST)
X-Received: by 2002:a05:622a:a8c3:20b0:55e:d23e:834f with SMTP id d75a77b69052e-560279ec443mr21396901cf.4.1797252169732;
        Mon, 14 Dec 2026 04:42:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d5331dcsm2116998a12.18.2026.12.14.04.42.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 04:42:48 -0800 (PST)
Message-ID: <f1868d07-906f-41d3-a2cb-bba7f66f1c76@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:42:45 +0100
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
Subject: Re: [PATCH] clk: qcom: gcc-ipq5018: fix swapped MDIO clocks and
 resets
To: George Moussalem <george.moussalem@outlook.com>,
        =?UTF-8?Q?Dav=C3=AD=C3=B0_Steinn_Geirsson?= <david@dsg.is>,
        Jie Luo <jie.luo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Gokul Sriram Palanisamy <quic_gokulsri@quicinc.com>,
        Varadarajan Narayanan <quic_varada@quicinc.com>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112155801.610730-1-david@dsg.is>
 <LV2PR19MB7970413DF8BA90E631C5D6CD349D7C2@LV2PR19MB797041.namprd19.prod.outlook.com>
 <b586f418-a8e0-4502-9372-ed15d559305d@oss.qualcomm.com>
 <pYqXqvnKWNe70XfoCIw5qXcD5To1lzTA1BYdwXz72HfWGIGQZN6IENgVQxGr7Z0ueVHYs_kl6W5q18m70V1jj2F_nInBNewja7Ui7ks38es=@dsg.is>
 <LV2PR19MB797041C0715177372AFC317B5F9D452@LV2PR19MB797041.namprd19.prod.outlook.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <LV2PR19MB797041C0715177372AFC317B5F9D452@LV2PR19MB797041.namprd19.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fe44b cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=5jx55Q95V1mk8Mb48jQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: RNSeX1XvISDTFIVqUvITFlTnBGEJ_Yqb
X-Proofpoint-GUID: RNSeX1XvISDTFIVqUvITFlTnBGEJ_Yqb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX1K1htZ+JVVUr
 mJOdQ6IuTFSwTRx4Q4Y/wBkGn6bKvN/YHPrNKVD0U4YcadzWaAUAHniuYGs6sykJ8KMdTfWNHXG
 r+pIzdGs6nnoFWW9D5OS84N6lrrh/X1SO/r0+8wyXnxyfZebHxmJFTpNJG3MMDtPiphR4GZs3y5
 WCpg8oGycr7uZ1wDDr1/hxNVNM9A4u6rR9AYjRSoARAUZxzC6fK+VJS/eDzKa6ItwNMRapBcdIu
 ivYHaoySLLVNyMj/fPWgrYGEVIRh1DMyyKrxLMKjXPLw1HkkY3i9XOYq+BeOQIL3weXCtu3ILT6
 fGujqn9KvLfaGU1hCk23Zp1+ovC6eg18HVZz5GAE+GMuNVsk+NF6HdBXZJOzMwM8NDkjmfa7Bqz
 afWEkvyY7weC6eVsyIczpzgyJXrmSofgaiP6ohv+VJrgKKpJHmuff0yyxG/pjMgE+/ZWvjolITf
 kk+X1nMyv/a3n7/etrg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX4Zr/awZ9N3Bh
 +gaf7gx0g/O1oOIq8KEv9iXKn7IdPSqY+ztfSWvDsK5a1+286aXy8kMvdZZDqkYEEBzuC6hCvmg
 STSPu2kc95VBARsJxvXvNjnw8wEytN8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 11/23/26 5:57 AM, George Moussalem wrote:
> On 11/17/26 19:05, Davíð Steinn Geirsson wrote:
[...]

>>>>>  	[GCC_GMAC1_SYS_ARES] = { 0x68438, 1 },
>>>>>  	[GCC_IMEM_BCR] = { 0x0e000, 0 },
>>>>>  	[GCC_LPASS_BCR] = { 0x2e000, 0 },
>>>>> -	[GCC_MDIO0_BCR] = { 0x58000, 0 },
>>>>> -	[GCC_MDIO1_BCR] = { 0x58010, 0 },
>>>>> +	[GCC_MDIO0_BCR] = { 0x58010, 0 },
>>>>> +	[GCC_MDIO1_BCR] = { 0x58000, 0 },
>>>>>  	[GCC_MPM_BCR] = { 0x2c000, 0 },
>>>>>  	[GCC_PCIE0_BCR] = { 0x75004, 0 },
>>>>>  	[GCC_PCIE0_LINK_DOWN_BCR] = { 0x750a8, 0 },
>>>
>>> The GCC driver is correct here. GCC_MDIO0_AHB_CLK (0x58004) and
>>> GCC_MDIO1_AHB_CLK (0x58014), along with the matching BCRs, follow the
>>> IPQ5018 hardware register definitions. What is wrong is the clock
>>> assignment in ipq5018.dtsi: the MDIO controller at 0x88000 is clocked
>>> by GCC_MDIO1_AHB_CLK, and the controller at 0x90000 is clocked by
>>> GCC_MDIO0_AHB_CLK.
>>>
>>>
>>> Please drop this change and fix the DTS instead, for example:
>>
>> Understood, will do. I'll be traveling for a conference the rest of the week, so I'll prepare and submit the v2 sometime next week. If George or someone else wants to submit before then, that's also fine by me. :)
>>
>> Thanks,
>> Davíð
>>
>>
> 
> should the labels of the controllers be swapped too to align them to the
> clock names? Else you would have &mdio0 with the GCC_MDIO1_AHB_CLK assigned.
> If yes, it will require changes to board files that reference these
> labels too.

Docs call 0x88000 and 0x90000 "MDIO_GEPHY" and "MDIO_EXT" respectively
so I would assume the labels were mistaken indeed

Konrad
