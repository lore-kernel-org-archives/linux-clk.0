Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640162;
	b=b9bSr2asFRWFhkUZmklWY1H6rET8NaspCeIGgDnhTBo1tKYgwO6zeZMkc/wCufW6DIds
	 vIi+2SKIN65rHutfwM0BRcaUa8FKuNhenxVVfi2qGc4IIORxzNZ9ODnSkcoO+qOLqwSzN
	 7YRoIIV2Q9CLwwxB/w0ueTXe5dQX4sqrwkHyNmEGTc2qSV5n5rRxSkmU9TzPkuPs+IXyD
	 /FHHAo5F9GTFlzQ8k4yB1JtG2jqIp4NlzzI+yVV1lpD/cFBFC5GXiWTmivrAYhgMphGdH
	 a0wxdaugnY7hMOuRDHGJejahKuOtr5p/DLNWioxI5O1sr71GhDCk4mXE8YFklzXBdtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640162;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9ZfWM7eQd41eIExeTwjU9bVfL2uhU5451pP+GWDEySI=;
	b=Xx6KZ8HSnPOJUWtiu+cjZOgs2zajpAp1xzyR8NdhsgG8GPXesbUqfiiaAlA17ca6YvbB
	 BHaSZwYubbIpJ+RE/8GlYK+dxXleiDBNDVigTslNyNfk4OQOwNA4IlIQ4YP3vGcVHHb+J
	 7ifxjvC3Kzb8pktlGXk411cFlXmHtctUj8pMV/U4YHauwCENnfFEopuHEp9igOqZHR+gT
	 UP+SmQKNnwbIqw/Tz5LQzEHm2nJLT0tb1pimvzmSNu5gLUDtZVSpFtXSJo7HJUj8rSbQ0
	 43kHG1l3PjbXstBbUquqyoIkGKgJjcFmwEfRTQbYMKGBYUJoKKgI0ftKPFl47Mot3kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J5ezGntg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BghokcL8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3AD1606A332
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 10:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3AD1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J5ezGntg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BghokcL8
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR73e840457
	for <linux-clk@vger.kernel.org>; Mon, 7 Dec 2026 10:42:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9ZfWM7eQd41eIExeTwjU9bVfL2uhU5451pP+GWDEySI=; b=J5ezGntgiimO3Ty0
	amLRa0DPxhrzNJC0VjloDh85Bd2cCISmpBIVJXpQtt+QPlLPIspWsn9mYr6CkZIi
	Hbt8vd4g9N2+wLHc8yni6K9ZgO/zu6P+5ghMh3dgSbDivaJIpBGQrCxVAcAgGpMy
	e70yRch79h/zMfjQOcvC2PJsaPiAILayDJtJF2c+sLy13jjcjx2yKyQDrMRd/gEM
	zLW7IEMlDgFjl+o7OxdLdPPAHpIyLAzfYIfwkZTODFyqugE853SGAnW7oNCoBklt
	2JB4D4f4Rc0S8idEYEOPWFtriCC3ckGJ6l5F79hePNvGHWGfVQcnXWLASGpVNzbD
	8RDV0A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9h354-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 10:42:40 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dc6fc65ebso6236301cf.3
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 02:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796640160; x=1797244960; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ZfWM7eQd41eIExeTwjU9bVfL2uhU5451pP+GWDEySI=;
        b=BghokcL8O6hhx0ua6DlJpa9l5ojJxoEPmFpTQLfof83rdjFadOojZmhKAW9QK2GUfC
         bgCL+w4tHrese3QRH99We74VWwip6krQbwgmLLfIiiDVK5x6e6mLwULWNfGupVaOM+We
         8FGKLD1ecqZQG2AkLumedIDYaLZDcEecvWM8WVqpvndP5Du3Rt+wFVX/tCNgqcGm+Ao4
         FDxB62GsHQm4DVzMueLXDSKKG+cMUDRROxdqWu1cBMK6Eb8BRL6Zhh5VjU0ErIt9GZLV
         1KedJDE9f3ir0yi8hj90yOe2ehAhfSKg5XrwMt8gtPeZqhVrdcU8+IZWuQ9yqecsxshU
         JNYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640160; x=1797244960;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ZfWM7eQd41eIExeTwjU9bVfL2uhU5451pP+GWDEySI=;
        b=TVo3IGr8gMBAQhDouFjylE9kOCTGsLx60o6hhbBSIZp81g3U0yJEXeRu4X7KnASzUT
         hofvA/w6ZKl3Tj01bfGMRyD8RBKf0Rj9/OEWzmGkvbykLDDZ0Gkr0nqeagujvbCav6kd
         15J415wEl9rCfrEzVInVicWHl9VQiHHZkdKwq1bTkMvu0fX5ixYRKmpaNyDywjSuLJka
         WLNf5H8Fno1U3L2uVR8P52NCWU5hsGcP1i5M178gCCHeuJrQyYXMhVoBZ8W3nFCBkjkP
         X8fejcV7DoEZGQO8/xF0NxirqKIhEZECvem7HsoyX5CAph/mh4yZ8o2MqTOn8MeneMKM
         FJRA==
X-Forwarded-Encrypted: i=1; AL+hErFq+oq0RWkCNdWt+B2MF6gudzPjwM4hTCs9LUgmmb37briav2Xu+i/fYxFY2tVRj6aXOtkVRgKnOYI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eLXrZL2PgjMwG9GGM4PLfzv8DwEXIrpUoty+/Vc8VnUiX39Gg
	uDWPOuEq8TNJGRW4itJCCqd2JNiNxyOFn2sCn4DGD4H3hnqL8KfJUmsEntoLs+zEtghmswzxvzE
	Lt87h5XqlIZQW6lfSdwJ5shT0awHxYoyBDvm0uNmKQKmKOD6ZSmCTAa92x5q2rN8=
X-Gm-Gg: AZFdTZclwyFIbbbA4Z7NPvBS/Yhu+f+O4ZpIgI48UdJhWueY1KEu3KE5zy/A9yFSFA8
	URIdld36ImGhGvHw5rFVHy/90Y4K3HjjG9H1ITedS6cnsp9c/q7Hzyarydmv7QCVuAAJOhuSAHN
	guU2uAw9ZBkXTOJ2/L8jmdI0NQZmVotg2SX007HnOAxvQuzWKa0VYNgHadFbwVKmWAmiqC+Xkqh
	rITubWThWQ7HZ9P+YD9OmZN6+rc9S3kIi0JIlJAPY9laGWIXu3g0iUgzGVM2tAMsi4/tzvt3S2j
	XDhNpoTBre/4wNlD1cF8u/11uf34SwiS/iXqoMiXfY6HtjMTwNxghLoyTIhF3LoCsIFaCwMz/18
	LfAlip2OmSTWt5m2OOPiEwpSX241PpmGyJ+t9cqWEoX4WIXKZHBKwXnnHEGoeKawRV61Qcg==
X-Received: by 2002:a05:622b:25c:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e46005685mr109876861cf.2.1796640159891;
        Mon, 07 Dec 2026 02:42:39 -0800 (PST)
X-Received: by 2002:a05:622b:25c:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e46005685mr109876701cf.2.1796640159473;
        Mon, 07 Dec 2026 02:42:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c556503e637sm57587166b.14.2026.12.07.02.42.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:42:38 -0800 (PST)
Message-ID: <f19246d7-da9a-46bd-b7c8-fa24082b7f16@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:42:36 +0100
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
Subject: Re: [PATCH v2 1/4] clk: qcom: camcc-sm8750: Declare icc path
 dependency for TITAN_TOP_GDSC
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
 <20261203-camcc-fix-v2-1-9c7616480ce9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-camcc-fix-v2-1-9c7616480ce9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX2RtFEUFCGNIQ
 RVNGp7iO29fU+0BRJjuHAQj4D6QKnj1A0g5kTLrYoqwxWo/dTzFtosWdok1LS1QM1Pn294jQ0Tg
 jERrRMsUYUkOVENE8Y5K87vwhBcY8DljNBWkx/EZzbUE5CYyj4dtaap6b4Lpmr4YJ0lH8gQHK8I
 Ox2CwV4JDW0RhbfLY4IzlQ0RgKOSH0zqFA78ccth/aTca1T4eKc9s52yjcq/Ua1uHe6LtgLPy9J
 p8rCgBduId8Y6t8nKtbFtljWZZ/xLZ65ZxUbG+b3kJsuiGntIqsTSvZ/Ci3Jsm4nAR8GEOrvpg4
 yvJWdQIF2DdEf6nQi552/jKYpHr9kNvheSyubY7g6sOFZMi8xLNNAhRDqAfdf/gSVGr5wwd+rob
 kG6HikvLa+x5kq0NFmPjRryM6stAYQp7XgicETXK55rqJFwd9BjalhUW9Ac2XKb8rGCo9V2g2a1
 2SGXhaLzmTlcaYFQGfQ==
X-Proofpoint-ORIG-GUID: oQWODdHNPqS1rpdKjVn_rJGWpRw8j1Tx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX2hGoAB1eCMGm
 yyyy4LSFLfQbEWF4sQZQ8nIfrN2JlBXYx+ifmn48LHDKv31BeI2Im8fuzSHeWvoDuKlp8ErpXZ+
 klE/72BkRYlFs2C7bdkGX8QoQEIudXw=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b168da0 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=eIcfODX2x5EmyAWHZnAA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: oQWODdHNPqS1rpdKjVn_rJGWpRw8j1Tx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070032

On 12/3/26 10:03 AM, Wenmeng Liu wrote:
> The TITAN_TOP GDSC hosts the camera NoC (camnoc). If MMNOC is left
> without any client vote while TITAN_TOP is still on, MMNOC attempts a
> power collapse while camnoc may still be active (QACTIVE high). The
> power collapse then gets stuck, and so does the MMNOC BCM, so any later
> bandwidth request through it times out in RPMh:
> 
>   Error sending AMC RPMH requests (-110)
> 
> Declare the interconnect path for TITAN_TOP_GDSC, so that MMNOC is kept
> voted for as long as the GDSC is on.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

I have the bad feeling that this will concern even more SoCs..

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
