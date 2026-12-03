Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308997;
	b=2A08uyWQII6WR/ZSg2eiwYAUcg4sw589Pqrpp0hmTzO9wRCF4tz0wAR/LFMlKIAgaCcj
	 4EL6GblMDs3/7ewOYZfhav8MF/gRg/F+626BlKOFjvYi8h1m0DYVcQhFqKr3/IXu8TA26
	 HEwqhbhj2+Jf2s/WBSuwXELh5ng4P2SjmDbwqw/yY+T/LUCQyyqBYUSNcx15WWocXjJHr
	 Y2WBKOmaDBmo9NyVfSzktu0ImiyGkb7Ry3nrF2UKI+d/vnaZw4hgf1sqKlegRitCpq06H
	 Zdi2zsWCptF2aXUUqX6fueL4GYayd7dR0kgUpEiFPav940NdYXmIwAdpjx2w/kAm22A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308997;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=go4LKzu7wKhZJRfbhf1YOo/SsqcUfYwTVH2/ZYG+has=;
	b=BefU1EUwJT1RCxMeqgRh/i+idL7QM2gOpEyjWmJWdNXIIBAwh3Q6xlCa+8ITPLUMfR3s
	 LSP+5zeWix7n7SUgdGAeLWKE3vFKBZ8nAolgRcLGdICLeeOByAfyzzV4oqsQeYGApK75q
	 7Z/WkPaV9VhYsZKzZ+2QtxtGO1dF2yqq+zF34Z4cp19IA5MKy1jrvAcGpwG7giskun16i
	 mXiZncR5D4SGzyErqjg3Q5mqWsGAiOjx0ObmnOPjYnW+0XRkuu+qyphNLJmeZ7WYP4MZa
	 kvDtQsN/16sK4I8oPyOAg2L698q+e9S6xRHyo4M/UGlWG9QB0qEPX7m/MfFMxO09Ndw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gbj35c4Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OvkDc1E7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C44606A333
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 14:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93C44606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gbj35c4Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OvkDc1E7
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EYvMO1672995
	for <linux-clk@vger.kernel.org>; Thu, 3 Dec 2026 14:43:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=go4LKzu7wKhZJRfbhf1YOo/S
	sqcUfYwTVH2/ZYG+has=; b=gbj35c4YjIfM782MlF5IjWs37vJm/53YVtlKYTNH
	o9sx1A0OKA8ZCqQ2PNwc8sYUBAROdaQ1TNxMN+U5NtjyJed6kYQ1DnhYHGP/mn/5
	1OcrqCJz1ZZzy82fS840NFhC8DpcVX3K6+nCyANM8NVgU1RhKuEcO2s+NYvGxGqz
	+QGVzeVheYl6c0jMytVqR3as0a9278tpWqn+VDrKxkV/iL0K3xHnKkJQ0yOJWPZp
	4ypeZEgPz0T6j1+Ua3dI6nyLpy1BrDI6NQYk8HacKpTareew8z6UaQuuhrvAa36a
	NIW35CCmHDhXtIyX/UlLEwBMM6xVUCIn1+WDNXK0DwXDIQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdu1dk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 14:43:15 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921286add9fso169441426d6.3
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 06:43:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796308995; x=1796913795; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=go4LKzu7wKhZJRfbhf1YOo/SsqcUfYwTVH2/ZYG+has=;
        b=OvkDc1E7Y/LbuSulH4AbdRK2tZKU08t5rgdQ/Yd3uSKF59T8sYE0y1ynvqRhQMubMl
         7GulkMsWNn/w5C52YwoJpFx+Td64PLN1rTEL+SbZMx2HbNU8xKix3bis/EhuTQE8yRzL
         Nq99pnpKyj5gMQX8pqq5NZkhHAbJaTeuspDC1SsaLp3oz9mVshXH14a6eXfWirjybG6j
         7CJ4twcjLSp0/1Y59FKmsnTH+wXlzgaswJGzJ3c7WFhMKrvXzKt/wiEbB/5pNTX7FfcG
         mR9nqXsJ+9CqJq8P1ivdNOx1mX/HhlNdyPgEAgOi/xYKqaU2ivUi31cH1Rr6kyB7iwHK
         pK+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308995; x=1796913795;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=go4LKzu7wKhZJRfbhf1YOo/SsqcUfYwTVH2/ZYG+has=;
        b=sTl58H8vUgZIbP6HOkknAZWxnhNBvUJOhqbmGCZAZNIZIAG1aS8FDcJd4POK3NmAe4
         V4aFmlBgS83LFtA63xWw18mJ0sMJWcukQmtthhylOhQyOVZ63xXm66I3x8y5Pv/WTZGv
         GgsF906d1XA3AxCzg5k5qt4glNC+RLaU5PtSUUH3pWNnG8zwaqyIibC2tY0axquaO7mF
         OFvFHfB2X8gTKse/RNDXJcxt48sskvdpROniz4DZEEYbu+YwRjywzVe70rSHFkLX+syQ
         +bz6WEaWaFlNoL+FYhgav7di3vXqRbNl8BrwsXjVgdgT5sdzkQiu65bqWmqkc2zCmzU9
         t7iA==
X-Forwarded-Encrypted: i=1; AL+hErFZi/jTwCkrIlxLqB4Z7fW8ThIb7seSTHRWbm2J4zXbMK54vEMQ5VswPq8DX32k5Rg5fsz4hPULIV0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/k2o7WiA5XcvlluNm6PS9+LdfZ5nZkU0xqKU4J9GhYbUb13JkR
	coVBOx1cmNfSUAPrfKnKtFDLAdy6U/n4m8QTadqI1gBoFl+QnVlJ9sFTLWfLWbpMI+EQhyoFRK3
	t4MhYJm8m6vcvsgstVto3OcJK5EzZmGd3EkmWqVO1lk8q9z7Ps0sV7UwdiNndqk4=
X-Gm-Gg: AZFdTZdEI1eKj9OpwGKjsN2zisEIZrPSatMD7RjgKDQyc7fjEUhpSDaQYSBRs+q/GWM
	rUImDeoKVldD3fBFTvf6AoJ0S7A1WqsunlDra6Sp5JPm1FgtZt5Gbin8DoKuGCKNn81dPE6nvJG
	0iv7/zbiyIxHnqdNki1Tq5JTvnRepIjb4q3UNcg/tOoDGGHP2UG+ft4LO4jea0oHu/xX491Dyks
	GKMyfxemaX+z5eqfFy+CH2RtweO6CUZishmUwwgiN2xfehgmOPJ+sckfPz9mhzjfFZWXu+G3RYO
	fETtAQvzlSiW/Ey2RFHPKLGXqDe7SygFMF+VLDDiumQzSxkrhqfBcThyI794caYjDQaLfhVbGQo
	BC4ffqCxgTMbpS31GyGM0WRhshe7dgudAtO5TKHda6RjameopR96nzGkucmjJdE0=
X-Received: by 2002:a05:620a:5390:20b0:94a:11fe:4d50 with SMTP id af79cd13be357-94a11fe4dcemr3552747985a.44.1796308994546;
        Thu, 03 Dec 2026 06:43:14 -0800 (PST)
X-Received: by 2002:a05:620a:5390:20b0:94a:11fe:4d50 with SMTP id af79cd13be357-94a11fe4dcemr3552742385a.44.1796308993833;
        Thu, 03 Dec 2026 06:43:13 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.170.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm86905337f8f.8.2026.12.03.06.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:43:13 -0800 (PST)
Date: Thu, 3 Dec 2026 16:43:11 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: Re: [PATCH 2/6] clk: qcom: add the Global Clock Controller driver
 for Seca
Message-ID: <yeldfllsk457f4oy7wpf4ajx27u36qqtyopxkzvvob6cb7cjs3@ngzvlelwragl>
References: <20261127-seca-clocks-v1-0-1781298e658b@oss.qualcomm.com>
 <20261127-seca-clocks-v1-2-1781298e658b@oss.qualcomm.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-seca-clocks-v1-2-1781298e658b@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: a4BrLftJmFqlvSCJgE-_y3gkcN2ORsod
X-Proofpoint-GUID: a4BrLftJmFqlvSCJgE-_y3gkcN2ORsod
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b118003 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=bG8cwxxhOAmPmBb1SQcX1Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=KLbTmeROKpvlb28Wmn0A:9 a=CjuIK1q_8ugA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX7hlnRX0LN23b
 Ta9RThIKjAyi7HExlaljkzKS2OkB14WFJ79lCQvqBABuzaSV7eA0O471jL2Z7cKzUE7JQHDm6RB
 Sq0VVZqELmw3FChEZkP+M52sdTSvBTE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX63jh8b/BKWf8
 QmcAIeIhH/Os2wuk/7XqmU0CBzYUPX3yXU2GJtSwPZVKI/rcDorXlgm8ANZJtud0U7bDfsvYTcd
 D/SufspXIyLXlSraS7GMwdwWyveySv/3wiAWU6NcolxG2qeFbjvW1ctBgtz+VfQtaC1cYlyQhFU
 Vbl6ddpFh5wviP0fjejss9H7k7egAzVKstgBZGz9YgDnYwskmmAJV72T+FTHZlPBdgfzUj4Nab1
 54BldqtM8mVuFVG82tptdqqbvXoGKulUaVCLYkesgL4UMWLABHNLDYlThtc+nWRN3huI8eA/LNq
 G/5pAFN2uWAcITTJiWuCoopWlr4H8xLhjIZC9mPMKQE4X8rpLljGxFGT2MtOt4CgrYGbYzq7qTg
 dYIvI0powGXvKBtxjE56m/PqPAZC7CsdpvpjieZQ7HhcPddovKrzdkF2tYYmyknAVQaTvldlHJw
 +6WbtScNp/dCeDvQAvw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030057

On 26-11-27 12:41:31, Bartosz Golaszewski wrote:
> Add the driver for the North East and North West modules of the Global
> Clock Controller on the Qualcomm Seca SoC.
> 
> Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

LGTM, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
