Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211562;
	b=kPVCoiGCh1dzALIJfajZhyJ/+57r3ub+/g5yN2vcKZrUn/hsP3b5wq1VjiJJ9SPpIA0h
	 D4OIK14ZrgPncRe/0FVkrHK+ATDyLceppghB4xRKrBadx5Tx+ra4AknKakmS6wIjQQN6E
	 YpPgFyY//nb3gpR6MLBItTtk1TyXwtSSUVIZY1wdezfkrnj6WIvhpHB81mKoLklgfgB2V
	 P1WK9kLZR3c7b1aWvRb7Z2C94jK9zH5oWp0T7Ctee/1BCbc8ZOWZpsZ0WTm4+CoCAFpEs
	 lZrrwC1r7BqMmcvn/sqgdbtdQLSrbfCK3V36NAKnD8a4J3WEdPkb0IXuBNoB88ixgQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211562;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mOzjkULak+RQZcyn1BhLGKx9+35uErIkB9hLm0XIi98=;
	b=3C3jsFY0yZQzoscq+ITY8YUFl5J4/J8vyFmleyZSAQJddPCu6LG2xAOVdhPPlEX5a8kJ
	 XGuYgavDz0gdzOXWNyKcTSYyaUZqf2nGKdAkwa9m0B+18JrQub+C3T787u1EGRDsIpLlL
	 NqpQA9aCcexusXGwzcNe5pXXVDGKk06VtuuSFuH7OmfAQwPvjH/jTQgh/JF81XBbcPZYa
	 OOv04MgCMrw4LtfjSKQ3vakOJku+5i7eadBijVUhyN7Ova0eJL/wVFlYbOk3tU4ihbtHV
	 fe6/rhWNfTT38tDznZEDgkw0y+WYyHL5figtLVxZZdUfJDLJEEdJrsqY94SMKruoYAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpEjI9sd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OzPk2bRn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D1C606A333
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 11:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78D1C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpEjI9sd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OzPk2bRn
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B50NH2143197
	for <linux-clk@vger.kernel.org>; Wed, 2 Dec 2026 11:39:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mOzjkULak+RQZcyn1BhLGKx9+35uErIkB9hLm0XIi98=; b=ZpEjI9sdn/iUUXti
	JiVLug3cHYF3jvq+KBhnjyVsdO3a5oRjSn67CvstP9iGkjzuVyKXMyI/fGvR+GFB
	93IvfxRnwzWBAuiWsaJXdt/lB+WUR2PKdJL7G7q1p6s+ApAvicjJ+x8UhhYmFogJ
	IfiLFYQWkzKSRKGRKypx9h0QT1ul9jtpynw+6dw0ledMpFcANnCDpyNJOIBWQnhT
	60u/I/B0WBKRZXl21UFoom1TD/eNKb+asp5q2PxGX4k5U8rC1CeJ6ZM+0kum3o+k
	bUgS7zlq84ZO5jss/529gKevPt/Rfem4ebTGODNNoSb3fTvTGU1CoMotRDq56ffV
	icjtew==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj56g3hf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 11:39:20 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d2d54356fso35870251cf.1
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 03:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796211560; x=1796816360; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mOzjkULak+RQZcyn1BhLGKx9+35uErIkB9hLm0XIi98=;
        b=OzPk2bRninRNPoZoCUGyTBkFsRsk0Ezac6V9sNPq/+CCRtcfXfpGDsm17kqxbniQG+
         J74tWLtcmMUUM4bDpmLES9NQbNfVyhQtbOMuNWayhdU++QM4xzoaIfrToMEjRYeQcXe9
         yzME/RZGHoertvEYXvYX52VOBes116kIpaLUQxVRlSQ4le7EVokqOqtITdzkUVfZhxs0
         Uil8ha1jKM8ZLvh9toMjHoSY0pSQ0tDSfCBrWxXG9mLBL6U0Zof2/z3c+QvpvvP/tYFJ
         VfZFHk66g6hMBRiwGDUTkT8plhUV9+6+DbYwoL6WeR/yUn/RNX4RzQoayYkwd/y5ahtA
         K/ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211560; x=1796816360;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mOzjkULak+RQZcyn1BhLGKx9+35uErIkB9hLm0XIi98=;
        b=LrRBePKBetXNaX4e/JEv9vH+UYd+tIA85e8lGo0d33o/YRCrA8/+UH6kcDfYmh2n4C
         vYVyMXH/eYqLXnCxXRr7MPyAIIAVylSNITDClX43yg5UBX2ITvckLPnmqNx8Pa8sUb97
         U2Tf3Luh7jlR3cAM9g304YYtAdyZqo3i/i7C/rUYVFYAK6py7lJbVig0WEB+2dRDvHGx
         50FkATczncdtpXueIy/D4Vq93M68IdCu0PCn5eESKhGOMhjPRqrSYtyqPsZreI7ItiAy
         +WKeI9zinD05/PaC2mLTM445jL+76czdo+c0CplxX1Fj8eVp8B1391mMSgMj/oh0pLy9
         D7lQ==
X-Forwarded-Encrypted: i=1; AL+hErG5Ry9EILYkYuH2dARtqswjfsCRA+Upf0tbW1lWeteB+HzHebKNqTKUinz/SXl7vHoDdnUc6BYyJqc=@vger.kernel.org
X-Gm-Message-State: APuU4Z95wrGz9E0Xfu4PnHSHkDog/Ox4Ksds6Zoib3n7eiPT/YQGiye+
	m0Aix3vBnMxJl4+8Lb1MS5LCszXkLLA29J6FQBAKV3zIR6rsBrksvNNJ39nb+Ar/PJmTKt14gVE
	/fEV2SWo/nI+uDsDMqtmqNopJ9wPEaX6mZFYybFCXc2qDA9dwrJDYGfDKjykQTCP2jETIffc=
X-Gm-Gg: AZFdTZeyDj4GLMFKhyifi7RvjE2xREo0SDzEARrZhduw0ddjLYFD4jpTb6jC7fXQv/c
	ey06SSQsXTxhtDlbVSeYt1G1wWFb2MXXqQmKPAgrdcQQgM1fYpnLCIIQNDjALcNInNI9A4/SwRt
	iqAlrIXo1zvmYIBBoxYDaXNG26bFTsOmxtkokNivYkJlspAXlNpn+YQY1PiGfIe5xqNGIcs0Gkw
	zC2nfRlDLBZxK1LRMUWxobhVtNX6yI1d3woE5MpjhJswI3hC16GAJ0Ee4NagQhpanUXysdGA/NR
	pISaBt4+JHxJnL7Xkx62KxGldfUk0eUcxtVWCEHEkQfwCm0fmvtBOCaPMYAqLBADejUJtZsm5jS
	bvlEAHskxjraTEe8WMw+1ixw8ugkZo3E/sNHh/+Nii9OHphnC90WpXZuR6BRGNcFuUZsklQ==
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr685425441cf.3.1796211559514;
        Wed, 02 Dec 2026 03:39:19 -0800 (PST)
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr685424871cf.3.1796211559061;
        Wed, 02 Dec 2026 03:39:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1317105466b.37.2026.12.02.03.39.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:39:18 -0800 (PST)
Message-ID: <6af5da6d-28b5-4cfe-af44-85ff1034bb29@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:39:14 +0100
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
Subject: Re: [PATCH v3 03/10] clk: qcom: Add a driver for PDM GP_MN fractional
 clock divider
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran
 <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org
References: <20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com>
 <20261124-b4-pdm_clk_gp_mnd_v2-v3-3-98db26a87500@oss.qualcomm.com>
 <6we47fk45276tlk6xnfbwytrnhxbfs6jld7ywtkcqa5yoqcpn4@g4ixfloipunm>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <6we47fk45276tlk6xnfbwytrnhxbfs6jld7ywtkcqa5yoqcpn4@g4ixfloipunm>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfXxVgFQ/LtG/dJ
 rRE6njVCNx6cpoXVh0rSex14avFG/9hjlfoTaN5LiT3e3sFjIEPSdPScW7ctAxCKNF6Efcqo8Vd
 edSx8g2E5EnDUx5ZVDPEq6SyFLJOqv8en1VRZIHkfCE7wn0CalNysIfoGAGA8v0QzZDLny5Sl+y
 nr1xcFzY9nFzupnIsAfns38ZYvZW9Iz+djrgpRo7hOuDD7gA1jssYtmD+OxJZG0ie+l2WeHRr8I
 zDnUFx77Cs7+eZtsodwmCbJOFcVlKT3L0pYfGK4NUwUprZuESQYx29IW87vAQuQpjZj7nak+ZFM
 qoIsGdeuuRx4dMmAuh38mrgaEM0v6DUv6addO6GehLSW83ZhJGl16d+MMeLKRY/UUDppsJWCgSh
 lLZL3ft0Un+manFhZMiNfAkg3wOnIZxSg0LdDmTEGv6sOSIhGFfDPX/SUuatvGOidmShHXmNGeP
 yRA3DecnOw7cIkTXeFw==
X-Authority-Analysis: v=2.4 cv=OtXaWC/t c=1 sm=1 tr=0 ts=6b100368 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=DmLa_iL47MCeHTWdcScA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: 6EEoGSI_B5pFOgNkBNTIgBJGG_Tzwao3
X-Proofpoint-ORIG-GUID: 6EEoGSI_B5pFOgNkBNTIgBJGG_Tzwao3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX9ezNq7U5AaQn
 QnjsH7zPX+eOgqrR19erj1jVG+JV9Qg42K1q5+OcY4eMjByiUkEhbIpqsc9eI3AfBdj6FDKbu0R
 2jk86nnUZUGw05O/Dj4i2KBeUMv0v1o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020046

On 11/24/26 6:54 AM, Abel Vesa wrote:
> On 26-11-24 01:21:34, Taniya Das wrote:
>> The PDM (Pulse Density Modulation) hardware block on Qualcomm SoCs
>> contains a GP_MN clock divider that produces a fractional output
>> frequency from a fixed input clock (typically TCXO4):

[...]

>> +	/* Set default rate if not already configured */
>> +	if (!clk_get_rate(clk)) {
>> +		ret = clk_set_rate(clk, 19200000);
>> +		if (ret)
>> +			dev_warn(dev, "failed to set default pdm clock rate\n");
>> +	}
> 
> Why are we setting the parent clock rate from here ?
> 
> And then we just don't do anything with it.
> 
> I think this bypasses CCF clock tree and that's not good.

Right, isn't this just CLK_SET_RATE_PARENT?

Konrad
