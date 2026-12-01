Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123258;
	b=NMySVk7I9Quz7h6YH8UaNsEGEL3z7jaKGIfBgauDgO6jGyzPVoyUIjAfXqk/ur49bTZS
	 pXRM6GcJIeQ9QCt0JWGvkrt7tX+nzdDXdfHoQPLPjMw7MTOx5qudlPw94iqWJB4mP7GLA
	 aAy/xnzyLvQTEXNTzD/Ka0mvNxOvyszZioOBMrZJETEebRg9E0Vwkp4Po5XOpoPBfsey1
	 LPNd/28wFZKo97Kajwm0zNayvYG+dJQOme/BMP8qR/XAPXHRY+TkhHzuHAO65ovV5Fuzn
	 bmgBDG+rS2SSTbRDD7FgnfYEciDZK3gMUgv9dLF8/AsYhre3UZEPWyhDwDnN/Gn/AeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W9pxmJDLK0odQ+Eq+mS+g9msQZPeSYUysHmLhrKhwFU=;
	b=l/Y/IsBNlikhhXEgmmXvXbNE+K9qaj6roeH+oIJpVvwHIN3ZMg0RlPHF2fP/qunSVJvl
	 naKeUFGZkBF2EJFSazdHffOYZxsHxvdloMxA1eJ6W6DeSpC0z6Qt8w+FKmfcNLx+jjYF2
	 XHN4Ewtx2QY8d+n2eOyAvLv6CIyD1w+aLIL0e99NO6qqqfuphPv/wi6uGLMQSkNv4nHdE
	 XKIqd9DLQSaN2JlmZgrHArTlewQ49Yl+znJnIYJOBis556V8yPWdLU5EcBrJDQsVh9yOk
	 EgeL/EPp+05dOLCB9kZAn6IrFoiDprJXs1S/3BgsA1A6LU+Ww5ToQQF5Bbei67qdBqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XRpzWsxt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=buCDskch;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8772606A325
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 11:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8772606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XRpzWsxt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=buCDskch
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQXnH1484008
	for <linux-clk@vger.kernel.org>; Tue, 1 Dec 2026 11:07:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W9pxmJDLK0odQ+Eq+mS+g9msQZPeSYUysHmLhrKhwFU=; b=XRpzWsxtB4ChM3ST
	1AjXZmDVTT+sCkas52JJi7oKz1oOMQVCunpKmzJTffA9sq3WMgXJIsY3P8tKrS5R
	1VAKk8v5u7GO4cKLs2voLEwR98YCoAQqqBP4NYHBaIkUcLjfL862g24mpVRNP5Q9
	RyKPMyTdnVMRAY7VHAesXQbpxBvxGHsif/SekosxuBIy4/KK8PEu4bIZAZeyNi5I
	xwHcFA2OL/GnArYBrnFw8uNLCaar0ROHCaFrzM9ubb9QIKndparg7/EtrsHrV3/n
	28cirutzNZKhME5TV+qTq+AMf8O4SW8ier5J6YO6h/yQ3chhVASBaWT8usshjw9W
	J304uA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4sgsc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 11:07:35 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso3658554a91.0
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 03:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796123254; x=1796728054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W9pxmJDLK0odQ+Eq+mS+g9msQZPeSYUysHmLhrKhwFU=;
        b=buCDskchMigUl+agpaVqX4Dq9F9PBt1NC7tO4eiJ765u0zX6SfFR2xKlhTr0cfSYfa
         Xn+fhetMiK5Qpz3q6IDpmdEcF9flJPe7SiT8xnujg5blqLQ2fc79EYCdhG09jg9F/nGB
         W/1xrJN1dMag6QIBfDdIjwwRrcbAb5eRo3216kCewHkLtr/3/EF/3k3c7woUFskLDEWg
         66l5T4ZltGmjZkGzYssnFr1piUxa4N5RKs+JqwB17qVoceIgSJDI2f6naKp4QsV+lvF9
         kxXIca05kdJuYdsdnt9B7ftiP6ixo0XTLOS6NUSLxq7cfkNShE0PpT6/sY7IVB9A1r9l
         7fHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123254; x=1796728054;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W9pxmJDLK0odQ+Eq+mS+g9msQZPeSYUysHmLhrKhwFU=;
        b=xzpcOCeu2NVLXY+Uhlg1OYQXClO/16FbcEwlXpXsV4uGLKO95Gl5xJseDxNH5zw2uV
         9u3PreN7rZDxlgsMsqzt054S8awejoZDe1odgMQZ93hoG3SHTtDUIa2H0uWSc5iPOZzb
         THoEIM8HMFXDFHFihI1j86+u+y9U/jWae85st0MoDL6947iIinLNLgG7DPqMmBzt+d+Y
         MGkKDTtSkelC0Eyap3w59ZA06WmiTK+F5GSkpUVGuI4s8hLCp2RHPwcczBLTUEJDRLNP
         UFKNEhxPYvOFVE7JBwYUJ9LTWIEK+o5GZE16nihlq0yZHfPXz3NB+B6KjpdVwF/axODn
         EP4g==
X-Forwarded-Encrypted: i=1; AL+hErHj15xw3nz/8irbDRMKf9n8m6LFcrGfAjywQf3zAzPX76o/DkS1TdYhApCKEuMQDgxo0kPF2KNJxmU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DMLaz9aBspxX29oIkIlQ8vBlL3sKQdUSSKnF2eZgFws2O8aPI
	f0WICS/KQ+sOA5DeQYZv/paT3vBQdO6LUA/j8Ytu3iV7v8NnIKr2FWH6D6juu5CsP8Uy6U5btTH
	PjoR486kmx6pv3LTnQVUkD3004m6FGK2TFAs8WBjZMeXQhGp+7ON83EzBZ6DBVXo=
X-Gm-Gg: AZFdTZfBM66j8YMhcijVEqycKhLjyyelAXJNon7cnesesc7Z2sseTrFuk36IYISe46Z
	RjRu4LEUOW/Izr3rh73K4AsQiV3wOtkfrQ+ZdaXh75cI6Sce+RajJqjpbwetr9Rh4+xnUVCjQpl
	B3UOGeALb1YZFvba2kG65JGs1dTtLOXpQhMEp5zarnyUkfshzK1O0lMfl2V8UUs0TwdfHNRUD66
	+88JiU4xUakR15L2gfivBeS7u3n92EQ/g3qQm0yF914t93ZseYrXMAwMcV/LFXUA94ew1JkRZUd
	gT2kHuDcsq5OEFCczQOLoU+lOokvYsvZyTvt9YW5uJWBmtkPqnS+Nk4nd88V70U+PKyDMnKpL4L
	REIu/YCObD23iwVe/2ayoW2LSMoZciOnWhHYgHRj5lCO7D8dpIeNfBOEY/uloS5gU/JgOitU4Yr
	Y=
X-Received: by 2002:a17:90b:4ec4:b0:3b3:bf8f:9ccb with SMTP id 98e67ed59e1d1-3b41c8ffa94mr33068238a91.18.1796123254501;
        Tue, 01 Dec 2026 03:07:34 -0800 (PST)
X-Received: by 2002:a17:90b:4ec4:b0:3b3:bf8f:9ccb with SMTP id 98e67ed59e1d1-3b41c8ffa94mr33068217a91.18.1796123254081;
        Tue, 01 Dec 2026 03:07:34 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d97356sm59153567a91.13.2026.12.01.03.07.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 03:07:33 -0800 (PST)
Message-ID: <267ff915-0966-42d9-abb6-40730fec29cf@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:37:28 +0530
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
Subject: Re: [PATCH] clk: qcom: camcc-x1e80100: Use clk_rcg2_shared_ops for
 PLL sourced RCGs
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        stable@vger.kernel.org
References: <20261201-hamoa-clk-fix-v1-1-5d38c3cdfa16@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261201-hamoa-clk-fix-v1-1-5d38c3cdfa16@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NCBTYWx0ZWRfX7GpdL2R7jh5N
 QVdCrwwp8xYpNrH1wZjrhkjiCuKaYOyX/u0i6Sp9Bs1Lr1fGaBIQANu4pclY+0mt4r7nPA3NE4n
 TU8vYWjTx4vOiOwjul+7m21iwTJU6KrJBTlS1nsks950QdAV7Jb0bUZVgoFdth5BgMO2MoHj6j1
 TNCQ8+74GAwdc2CyL6T9z2TU4RjmrQkjqZaRSqeTYtgPe/j5kfCziFj38NaGF1fUsOcHFMLHBJA
 8mrAdLemwEvWv73XbHDij7I5K9JFQw+mQaDJALxp6iXoHvsCZlkpw/SLl0psAbuHwPG2soBER+3
 DPi7DbkxE1En3t/zUnX3UU6JbvM8DWyf0xXxiwvwHSqDUJAGY8+aLoizW2dBvRbjnr4DU0BpGEp
 aAP7QEl43bo8xWxAFl1T9tkzppjTMLn8rd+F5Po873q+ZN/MbI89uQrSi6DX7/qNL+OA6R4o2th
 /HAO1W/4KKG2O0ygDQw==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0eaa77 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=YK93jURMWYL9mPBofB0A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NCBTYWx0ZWRfXzARLanpadIrQ
 i9sfTO4TQzFWrP3Ym1Sfr+7hlew6HI+Y+OBM6i8sPOTOkHXwheXmO2HAH5u2MX+RHehX/dPWL0e
 FxywKIxNIoIWVXwHvvGsbrD6tOi91Do=
X-Proofpoint-GUID: IqZGXjlfW6yeRAX10eTXK96EsSTcyY8x
X-Proofpoint-ORIG-GUID: IqZGXjlfW6yeRAX10eTXK96EsSTcyY8x
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010044



On 12/1/2026 2:54 PM, Wenmeng Liu wrote:
> The camera RCGs fed by the camera PLLs use clk_rcg2_ops, so they stay
> parented to their PLL after being disabled. Once that PLL is off and the
> clock controller has runtime suspended, they are not restored on the
> next use.
> 
> Use clk_rcg2_shared_ops for them, so they are parked on XO while
> disabled, matching the other PLL sourced RCGs in this driver and the
> same clocks in the X1P42100 camcc driver.
> 
> Fixes: 76126a5129b5 ("clk: qcom: Add camcc clock driver for x1e80100")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/camcc-x1e80100.c | 34 +++++++++++++++++-----------------
>  1 file changed, 17 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/clk/qcom/camcc-x1e80100.c b/drivers/clk/qcom/camcc-x1e80100.c
> index 2bfd42904a293255bcc31a239b0078751c444014..b8d66db0bd65f1b5afa26055f093f54d9e566e1f 100644
> --- a/drivers/clk/qcom/camcc-x1e80100.c
> +++ b/drivers/clk/qcom/camcc-x1e80100.c


Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>

-- 
Thanks,
Taniya Das

