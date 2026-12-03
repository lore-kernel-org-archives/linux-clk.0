Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308449;
	b=tJcLKBXjlf+wYU35HL6JQfXyagpYa+lvNVQlhOoUNW8s/xo3iQ13DU0FguZiYDmr4Uko
	 SxlxFHhE3YkXQJwN5KIgryEH7D7o2OTE145s1hbSnI17HeD0XFr/4bQei9+Yz2YBOO2YI
	 ECDROSmJpcHBc0s4c90rjCN2CCW4g8xHMZZQfNyIHvo/VhKPTKHOQiBt9cGs5N4bbY0eS
	 RomPIm/PDoNZFvIkAyYXunAnIF8b5xpfCFIuo0EGTw3Dl3Ilar82JyCodXrjlNQUFb7Sg
	 1evW32JNzxQHLN6NFzYk5BfDU/iKnl1/LQ4R2KtwHO8Auc4A5EyEWQN+kvU78AvIZNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308449;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uepZO9qhq4m7oHBlerZAg+mUA6x2kV7LS68XhZhS2pk=;
	b=ig2yUBGwxydibZXdZE37LIh2S2Lg3JNtDdGLM78Tv9ME+ngzAOuhNhx5ij4dSUn0MYrP
	 kguzUFi4XddrGLkcEizS75vge0Vs7tRmcRLB5ss37Kse6yvj336R3GEpfx09lTBKaH8Aj
	 c7UvNDPaOaPuSa5HGff8nh/RTuDOGYyg4zbO0x5eT/WRl0fjgr53Pn69/gU9cIe+IdtDo
	 AD9wKS6rEfjzQMJ/d53L26GYmGYU587v4dX9JhFIXE+aDBbYMIIFqdX7nchqsqmFzmazM
	 LTX0lLDPfBEhRv7GWXFW2g9VktS854/UMiymrCj1+Ur3CgzN/yEWHRuOR/Gz71wFaUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jglHm0Ut;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P5xSGOHg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D69606A335
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 14:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91D69606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jglHm0Ut;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P5xSGOHg
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EBMCe1619908
	for <linux-clk@vger.kernel.org>; Thu, 3 Dec 2026 14:34:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=uepZO9qhq4m7oHBlerZAg+mU
	A6x2kV7LS68XhZhS2pk=; b=jglHm0UtPBr6JP8fAtA3oXKfay9y4aRVq6B3QpdV
	OeM8cQfSUgr0oinq4eDQkXi6HY7Jrmzc1cfoGRQ3QfAmbZ1i9QlHWjo5ym1lqH/r
	12pC/Bq/JShw8a+i98fuJMxBv+jYEkZVPRBpcw52r/m0eaMXVsRGPf+Zv4Qvo7px
	ne6EnnhNp9HiTjxPtCsAR2gYF/5ZtTE9dwmzfPF/rWVLqo/7gVjy+o044OQMxqaf
	E2eqIo8VgiDbDK13Q6J0kGLMexSsyU5JCMcau1g0BP7rTMyXS/lKn/acb7gTY+k/
	5dQNc5ulsJz5vPr6l+hR/B3yGVfwrmrny9Wd2dEwTRF9Ag==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdu0b9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 14:34:07 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4ed72293aso210566557b3.2
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 06:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796308447; x=1796913247; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uepZO9qhq4m7oHBlerZAg+mUA6x2kV7LS68XhZhS2pk=;
        b=P5xSGOHgYz3asS2BV5puPrVOBT3xaIgzD+85jizJ0gktx5I2kSvkUZ8Zmo6+2JmXcK
         rHvVpknew35TbPux0aw++DQDVTmAWES07rI/vIsl5ooQHucXN5yRnnPo6rLgQyzbYXMk
         ZVYIzrAtZc1S4XrQqH4+rL7BEaikqoFa/pzmgN2kRT0lWj11P4AzVtl0P81YVY50HQ9g
         s4X5uh0SzeVYO1RDXq88tVBQ3/Y/g+gF9XfX365Ryjg8WxahHJXyYqIdG0yL7BoivawR
         2BwSsFOsTyEH+VgX66E1uaI1gucf3HJfu1oeEHT/Z7+2gvQR/HkWf3YRBOCJqVTq5JCy
         apLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308447; x=1796913247;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uepZO9qhq4m7oHBlerZAg+mUA6x2kV7LS68XhZhS2pk=;
        b=fBsLyCGyq5pp9Si0bvpLseA6kkXROx88WleaHJTLNc0T7SH2qepg/dd5GyEsr4AAmM
         DMy/o/DxwFoQqaZ9/05dn/p7Z8TWUXitAUsogMrV/6g5AuPM9Hxj+Wh+FoMH1nqT6rRG
         L3WEdqSy6mKKMja5O3zWNeMhfp1cvlYLfVNhq2BBVYssXy5nI91WozW6/MxFDMCWIa6j
         AhzBslZLgEXFZuoCVgaP0p6Jdybj6YUoI6GphEJ7KA3oJqxwQzeI5dYjVIM/UT7GzSfj
         ZyRsLBl45Snlw1uGNtE1q3tYyktQCQrv15tQNqtuQvPc78dyos++NpKKsnd7tvXC/pna
         Y2Pw==
X-Forwarded-Encrypted: i=1; AL+hErF/TxIVcReuT7L0Ww3xl1PD4vx9YrBrjAfT13Mka8GOD26p2La9sC+1aGSdjiffMqq6Ir1XNXQmlXc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4wWz7nqqTUcdV9tmlCkIbQ/8H+JPkYIJek9bMpW05W1ADrmdb
	C5hApSs1hXkV0ymQbZj4YNtmthfIPxx74mt/loOQWgfMBKsEbDBQ+VUY3UIuYvIoiphZ67/ClEy
	+urFbITzHWtkYhXbLnLIOEu+cikcNcP8Rut/RhrQA4fmonovDUJtpmbHQ6+53cOUgkUt2JG1zQQ
	==
X-Gm-Gg: AZFdTZd19LNCnGoqS+vpWdpBWLzkjulEqemgXZUSz7h9fOfMFPkYWxPYLZdeSqKW/ib
	vFz97SW/ljDmohrZNg1p9wJrXztAlFo7CnGWCwBTk8j1o/0c90k5h9Y9Kwmxr4jkHycKBY3OTV1
	thJzUcG15QbpqlETMJoiLodgWwmzPNNI7rx8obfPKETd++VjN9CNuuvLKXQhUVyRk+fk/9fMtYU
	A0+j/t3TZi/35OWjcrnVB+Dmc4fBc2UtrdDeBpBnsBWsrZLR6fAL8ti8X0brP2O35nVfxNDXwqL
	QtwTEM/v7e7m925cyv3+QK3wgAGTpoDzGwBYX96iYxv4jWJeFii2d5B4jgWlOyiwldicnA9bSpF
	nUuzrnX1QDtp31BDh3s9fO7KfpSw0swaiTgAQDguVs+aw/BxW6Pp0EPg0MbIqlyE=
X-Received: by 2002:a05:690c:6e0b:b0:8b5:f6bc:d6f8 with SMTP id 00721157ae682-8b5f6bcd7a7mr9625997b3.51.1796308446678;
        Thu, 03 Dec 2026 06:34:06 -0800 (PST)
X-Received: by 2002:a05:690c:6e0b:b0:8b5:f6bc:d6f8 with SMTP id 00721157ae682-8b5f6bcd7a7mr9625817b3.51.1796308446057;
        Thu, 03 Dec 2026 06:34:06 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.170.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b205443sm90101027f8f.39.2026.12.03.06.34.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:34:05 -0800 (PST)
Date: Thu, 3 Dec 2026 16:33:59 +0200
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
Subject: Re: [PATCH 6/6] clk: qcom: rpmh: add RPMh clocks for Seca
Message-ID: <tcdn7twf5oyoq6iee7nlra5caucvs3evdeh6hzsrjnmubb2yr7@e6khc4cq52ol>
References: <20261127-seca-clocks-v1-0-1781298e658b@oss.qualcomm.com>
 <20261127-seca-clocks-v1-6-1781298e658b@oss.qualcomm.com>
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
In-Reply-To: <20261127-seca-clocks-v1-6-1781298e658b@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: zGJ_lywBPclpVw_vuZ-zW_4y2xn2p2Wr
X-Proofpoint-GUID: zGJ_lywBPclpVw_vuZ-zW_4y2xn2p2Wr
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b117ddf cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=bG8cwxxhOAmPmBb1SQcX1Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=8J9WDd655L4JG9hY7V4A:9 a=CjuIK1q_8ugA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfXyWC+qA4WZXjl
 ibo5yuo9G+ItOOw5wA3ICZT3utiZyyapKFGwxETp0Fwa151cz6T+iRiUJDDWT6K9OYbyqo16iW7
 WTb1FFBLqH9WvLK1D1VfRr91/J0m4BY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX+JcrhLOyYmWg
 IM3I7xt02vi3VaZDL8sWxxv+zZ+p+8gk8LSMq+0ist3zJQqL5MCDa22eviq1wgouZGY5TKesXbJ
 I1UwwXtqAT6fB3kRM/2Aj7bdR8Vc4h/e1DVFDfZDt02b4xmhzMPIsGWBjoTqKRYf8Oy5o3D6j/R
 TCl8mEQuBe65Rb3kaFJ7hVaLEhsMAUHFcZ2ZqsxKWrfSKCVyk07O3g/QV0ox0pHD/7uZbWox+8J
 Pi4A7FLT4/kXkvxTBxyxtIYHi7yx5ouSqiLDaajOIHWV3pXIqeSEN0AS1daVopobXAIRQ9puCWj
 gSezPN01yQsvZdhhe4mT4fhL51Ab0NCfBC30Qk4uqiukdh8seLwO0KzBnJoYBvzipgt+/cxSrvN
 DLm2/jxQapkiTws5eu3zx3kYiI7ubMIQVIcvhDeWO3ADmcRzX2EgGT3yVnzqHf7hX0b0MKbTysg
 wzalZxthQqly6Qd0AMQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030057

On 26-11-27 12:41:35, Bartosz Golaszewski wrote:
> Add the RPMh clocks present on the Qualcomm Seca SoC.
> 
> Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
