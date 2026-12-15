Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347387;
	b=cAVOl0oSC9ZGuOX8hIUFGEGPi5oxgJVHlEeIF03IYGwZAVUPRLQsgbfR/jzC3ABtz6aq
	 EN1luMqgDz7AyVEpHmtIyGcxOPZSAWe3zPD+/zymof4eX1UEYbzRSohdMUk9MH/jr1XIe
	 9niDJG/q1Z6HHIJ2VBbc3NTxdredo5UpkotOwVt8gFHmO4r0oJ3G/Nci8VNQPmKG1cscd
	 xdl1/qmNOLFJrw0StpMBG08Fx4wdokQBTrgspHPcibUSwlGXF2MGbxvaZdIPnk15ZiaZF
	 wnHA+PC9XF9PS7LWg20gfWFTxEUJ/w9wj+frRl0Rljll+JCsKPVnMThNeL3Xzt76LBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347387;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lapq2Y7XwpB1mVjYSDRMePs/fjRH1necAe1tv1Lk9kU=;
	b=LGo1EqOXikC//hmf4WK9LDlT/LWq4V/O8WYDHtZAhZB+R0UqHABagp4kOSoJo0WjoEnt
	 OGEu2VW3TCP95+DZnKQWvooPBdIkmzdW/HFzW2h0Afyz9MNHWb7BJhvC2L2ddV6xUHYPK
	 v9ACVaJ7jKdNzQPl9nfmxEYl+FWxDU/8VakcwEjeCDS6wzkHJxGVo8yoa361SuscfnnnX
	 8la3FkoaXfMRp7qMhQmG5zTkmWDeO1vjBqGSlxRfIrL8QV8EYWjrMPfDqWUtRIZ6E5kKN
	 5BdKb3APcnalUwL8SbFlGIZ4CLyGdKk+FOm/G2rujHPxeEpjP5tqDVkmeUGM1WS/5XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRArzLP8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SlcIN9mk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB676606A321
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB676606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRArzLP8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SlcIN9mk
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1RNm351298
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:09:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lapq2Y7XwpB1mVjYSDRMePs/fjRH1necAe1tv1Lk9kU=; b=nRArzLP8m2kms6WM
	Ej3vfZKwwKxqOursklTz8K3wOaIOnvvHG6o9G0sloxjsOOiyzbonisxdP6CEEqn4
	kfu+5DjxT9Pe7BrqC/wKoKX0iNEyoaUQiTEYwLWgZmgALF40WGizcDv7gnaIj0du
	E83R01X3aXBzlaKrom2eGT+OU6uqn5X85nyXNAyZHmYK24ryypK2qsy690S4LyDe
	KO74UkDT+5OZZ1De6aeRJdGtCMCIbPwxmH0Kk19Yloyh6U09GXfNBSI05u1U0icp
	y5RnhoS4bdBlbyxSEb+Eac0Coha4sOuWnpxKP3EgZA9iS3zFChptQNtwuouKMC6t
	hRPGaw==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gv1fq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:09:45 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-864da3bbac9so32806a34.2
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 07:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347384; x=1797952184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lapq2Y7XwpB1mVjYSDRMePs/fjRH1necAe1tv1Lk9kU=;
        b=SlcIN9mkFV0OiDLIS7wGZekVC8dbPmZ9Bu7XV6h8KmzMWC1NxK2MFobVCDCcKQl+eJ
         Tr/y3nk6KmWoC8dZtZVAQxfHlh/kniEzMtZW2SO1rBTkQCSbsB2/qKv6Pc8+8sFL+mqO
         2C4Q6KM7JPGM247ajd3BW4PeSUUPZycI9i9JTnrx1C4BQbd+TkFxaXPjv1brpHylHj/U
         qwP+83FYyezTYivW4x8CymJy+JZyfmWYXKWuKTwbCf6WwUWRZ+0OuYzKsdyWWQwsOeg3
         9A/n9lE11SbVr8489Lntt7/E+Mi8Qbo7MRr7W9xsxX9gOtX9hPGSJFBza14Ar3dCmRLw
         MtKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347384; x=1797952184;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lapq2Y7XwpB1mVjYSDRMePs/fjRH1necAe1tv1Lk9kU=;
        b=UZywD5fmSt0fRaZOjJ7gALJIAXkbzzOFX4Arv5HrgKTfP87X94x6WrZTtqcfeX1ZOj
         YhEb1EnrPxfkvCYtrLtMHnKNSEu367h7JpN6CTuPmy1lADTiP1YrcEDVj8827XMoQOZI
         kuhl9kD8R3j7i1KnS3sxaYHtfdK5YT9acs0yqOzPoqI2jR0Rl/3nvwmd5gwpsn7hK+3T
         0gDiuXiIF58vf4NEM+S5GlZE6trJTvrFdvmVUOX9N9SIXUiCMhmjgTrtCiX9MuFEkIwo
         /t6ESs1iTgw/t2PGvfgduM4iZkMe+Ep5qqSZYV+8ja+qHAwtlFMSkRvgLFZO5YCOpdzf
         YyDQ==
X-Forwarded-Encrypted: i=1; AL+hErExaiEI7uUDIBkSKIxsstOSEZ75Uev2f41RHPJ8xwm70oLkHXkKbMRrWKcb6ZOyWFvTuDe1GeJay3o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoEq+tau3s1mgUKlpGdPnlOU9CYkYiYMOV5rz2TmtwlV2cxMGL
	slVJsmy9NCqSJLb6h89Q9cgFN63HfMUReIr5+FlcNyuofJd0tC5USR4IWHaXmF8+GlLUE4DKcPC
	/OcWCP2O6mJWN9JpWPIB4XcxEfFPvRxcPAs/sUvPyxCsNXpYZzw9C4vgYU6A89XA=
X-Gm-Gg: AZFdTZdczKxqqGFhTFKOUV10DvnjqWgYrOAPUFcrbpuWmGqR/S9YtXSHhDmXPNYx7FZ
	Zx4ZZhGFoNXYimRCTHkz1ybJodjbln8A61DVGmDDR+XwhmABryZ/AagrLbmT54s1Dfpe5zNWL5W
	6zwnBLJQXmnwm4R4z/YUb3Ebp2CwQPdIR7p5LEULrHFePdJJscbDvmrUCxSSMhm4tdCHxwPJwPy
	Z2ihsTTJyuYVSlVl/zbdi6o5OZp0gtFbK25n5OReK8Fd22QVGDtfn3yLoLUKukA/1Ru7G7uhwc7
	t9gYipHx8Xc3nElY/Rha6Lw4owt/hBTPzmyIeQ+Llv7VL6TSYqANjqd4K7xrZicqqezDGlVwH33
	DIFp+YjYVwyp5jsaM7Ut6hkL1+WJ9cLY33gXHcRPIZQ3k3ptr8tNb9boRPLbv7kH41rG+yNc=
X-Received: by 2002:a05:6820:c2cd:20b0:71a:ed80:f0 with SMTP id 006d021491bc7-71dfa12f405mr1954008eaf.2.1797347384314;
        Tue, 15 Dec 2026 07:09:44 -0800 (PST)
X-Received: by 2002:a05:6820:c2cd:20b0:71a:ed80:f0 with SMTP id 006d021491bc7-71dfa12f405mr1953963eaf.2.1797347383850;
        Tue, 15 Dec 2026 07:09:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578943f5sm68264666b.63.2026.12.15.07.09.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:09:43 -0800 (PST)
Message-ID: <17f843ab-3a85-4cd0-80e4-fc117c676014@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:09:38 +0100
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
Subject: Re: [PATCH v2 08/17] drm/msm/a8xx: Enable CLX feature on A845
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-8-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-8-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXwnYwpJ//cSqD
 MWLrKAVxaLoPXFAZcjOMJKY/nBPv8DmMw93KMbuvE7jv7aGGBwUZpzlavKO4Psnb17ep8geH4RA
 fcxrV9MOvCgofje+FYCEnzD2I539tPo=
X-Proofpoint-ORIG-GUID: -gv3eytRuPUGvcr5caqAxzz04E1Zry5i
X-Proofpoint-GUID: -gv3eytRuPUGvcr5caqAxzz04E1Zry5i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX992SN6Yq0TcN
 JLV+8OFsQt106E9Ma7CoJy/VGwxtI9sZrFMjgyvLHLvhKpv+sSariFCldSWnfHdqLYF9s8QmPm3
 413fWQ5T9lTx7bLH6FHnTwYQIh6cohyxkJvWlzTPAWVp5P7yN13Bw6eDAz4eMdR+ZnalMkM8qTR
 95yF0+PZuQCVGSLUC3b/hZGYWUdVRyIesGB/Kc2itKKulHGZ4q5DEco/iM216JyWu2eZN5yyE7F
 UIvRZWHfvKhtIOeAo4HE38Ru0+wKPegQmVQx+SL/1aFRZvuWuxCQaq7wJpvwOEuixkNynhYxnhj
 bEKKG8iWIAl1STspkknfhBDCeo2sJ4JysZv9VAOhKwrSSAUcsJ8ZDa/PpsKxpoPZ/E+er4UcACP
 6cxKik3a3APXB5b/JJ97kr9arnxuhvh8A1VlQNhbd3oxjLb0Imf5w8zs30qGS7y1x6lVVRCzY1e
 nyVSP/6CIqzLyygegtA==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b215839 cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Eal5563yRDCgSl6DJigA:9 a=QEXdDO2ut3YA:10
 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> Add the A845 CLX domain table and the IFF/PCLX limits table to the
> catalog. With the HFI plumbing in place, this enables the Current Limit
> Extension (CLX) feature on Adreno 845.
> 
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

same as p7

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
