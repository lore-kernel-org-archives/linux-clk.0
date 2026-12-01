Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131298;
	b=CN9VRTyPaFmJ0/ij75gjeGb83YVumUviN0UeCnbUAnqgJbO+7f/a8h90wKoKfpbJfxy/
	 i0BJ3pR9yOHEvAFAXlt0YRGhTwHJaxQ8j5URIQCHo4dfOXWDW/AL12gFqHGhD/jBcw+aH
	 5SgG8OhmC0+ZEX1DrsVkpnBFK45JvjW9T72aeR3G0Xk8HKe4zX6uiwQdzlIUOKyDpdjPW
	 YTlDVseBoaAn5omq6IGW3bKCa6xJc8nV1jw3UfwEI7wBf69cGuSfgri5nTegsoaQrQSO2
	 gsxvh1VOljp9PoUnvw1i6FEt1uI4K0O8MrbCnnRt1BXgCOHvQLAT2rq0Xr9N3d0uY6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131298;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pEmzToDGhtXntfbBBE6s9bV8saKjWvezCpScmGMaxYA=;
	b=Mox16PisVtTLmv9Ekt5hIaApbt/95zjZpRFLQxNdR0hOO6WSzYQmhzs27Ru7syMp8WY6
	 +iQSZ5lhJ1OJuoVReBTuYhmmF7jT+EPcCOQ2m2IP+iLbUzBE2GbPzRo4IoROcsyu4m8Pf
	 Sp9sPfRsARPEfaI3xf6QYgSU9X94MDe9IDW3prrVVNlZZKNq83GjATivE5qsEYnUAGi1b
	 U7l4zHYPmKlRKzM9a7fGBzOS3nvnKwSE/o4qnxH8cbe+RNdlW16cP8kKhB9Nd9EQ98j4j
	 4/h2+hTPtnDllrWLmHNC3Ens64WOF+9RH1nXlVmAOKu/ynsHdcqAHRBYBfMvlaPMmlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="YxKr/csq";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ud5OqP+J;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2305A606A32D
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 13:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2305A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YxKr/csq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ud5OqP+J
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1cxT1172527
	for <linux-clk@vger.kernel.org>; Tue, 1 Dec 2026 13:21:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pEmzToDGhtXntfbBBE6s9bV8saKjWvezCpScmGMaxYA=; b=YxKr/csq1ZpmjMRg
	8DZ18sGCb91+jKzGNftqOGaE/gwhI8sL23ESS23FrXshocBQlQPfzm9vHyZqKwtJ
	d8TIIOqe+uJaRnQRhb1cR+/5ezMMMbONMMbDXGuxYLUv+OWTJz/fG6xBIbJd443b
	rcB/JwAZmv3OhiECt6DQncL40yVn7new5EklTO+fmRZZbDA5Y+qhmGo53gY9ZiyC
	0XkAj9oI7KeFjbRxVILhzRM10P6PaCWSQJYTLhyvN/CfLELOKQbNO/A/YIrcwlV3
	1A/5PiZW+DNVdESVKXiAegq7sF8stLoJEYbOjkiVKF4KjQRbHyPVJVzkuByHsT4M
	rKBlHA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts26p0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 13:21:36 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5ecba171914so599407e0c.3
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 05:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796131295; x=1796736095; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pEmzToDGhtXntfbBBE6s9bV8saKjWvezCpScmGMaxYA=;
        b=Ud5OqP+JqvPvNa93X0gDb4qnW9TvuDiEc4grZGhls9Gxycfci6H1qdPgIpBP7HDQSv
         BOPHhUnI/nqMtZP2a5Rg+58PkeEk1V0WQgvBcnSWg+T4PNjj9hfy2BAwsA0xiPiJ8yzi
         AOaujaS+hczO/DQDnepZWVCH6BfREUSxiL+r+ULzWU8Rz6onVUbQqlVreNDBx/q9Rrb2
         m6B8QlgBQvK8tN4BcFBjogUxdpV/nOwskzC/VYaKgn3I3HH3lclybDXdtMicRgvwmXdX
         v1mtPqKFAdhWfugeIGDn1C4P6R46Gj1aawihltJ35gFXOVOhzGTZJi0TMj8zTXdnRzsW
         Dndw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131295; x=1796736095;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pEmzToDGhtXntfbBBE6s9bV8saKjWvezCpScmGMaxYA=;
        b=Ag86ztD5KOPyaORkg+E7FbG2rnfqE3Z2I3GZ0zdspPansHVJ2JCXst1ffQPwQ40J+X
         PL3FN215zDx3Qi6ACMNpRvPH3SqpMaalv2ZtQSdY69xwDr+trQpMDjv9KwjxQpNWQPkQ
         WeqLGXxvu1s4t7Q7LKSRKUttsHUS3i3fZJyvMUVztzhpkufjLw9LDj1auKpm84KOepe3
         cMPL1sUCp3GEDYd0y86yEluHpi8YhGeMuoF7yh3TtRSZrXXuJXwiV9qltGZOWk2z7yvQ
         T6Rz8EdZJXWTGeIJKnSKBruCgFF/oq4kE38TXStELcdg0T7lMOS2E/QqYVhURnZ/IMrf
         EIiQ==
X-Forwarded-Encrypted: i=1; AL+hErE9d42gdVH4vpaftqC0CikYoBILqU5aSoU/TeyfJVv8On9OC/DLBnz+8wzB4XoBloKWXTlRGCpjaOo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AEEpsgJ2Ktbs7Fsl40EMIrGBIoBbIhqKIeYBw9fuN2YW4GNBs
	+P7Iv0qhVCFQlfZhaRmjEB+gfNHjJlH4y4hfxuOEr9/KErcmMlhXJvAnxidCkKIQIjq0ugwjAGN
	Oc4s2eoSWo5VgFJjzQloMudMN2AEQhm3wH7S5KPZrMZCwAUKDRKjGG4JGdaEZo3k=
X-Gm-Gg: AZFdTZctAHeX5mtpJ3TUvKtRGM5mpbENoTUAW8JGpUo7eCRZTVa36dwr20BosFTyI0t
	hgGjJokK1V9k/cRww/CUB6/4PgAPFNqo+rbPMbxPGRlerHoNjPQbrCzEqB39ajTckQLqJZ/lAWK
	KlIcRyWWuCPPDd2DKUC/ptTtpBdretWuY73eZXoEn5SmFnRnavWACM6TFSKk/GWCSWSPWrCEhyJ
	uophfnRoMpAPbmkNPnC9PZKqz8rogyFss6IYPP6XvmlupfySi84CJ1cIhqhn0NLSE08u4NIVZAZ
	b2d1eMHNWAx2aJCZAAgqt3idKJUkn0UKz3+h4wASHYi22CfaGdUfCIrbnahKxfnHf5LFtg3Fdzb
	WMRIqby83PtmClXCH5oI5OlrMIgE7woHQxKNW6S0v/FTVUwNHKopVcMXJLXgA45vMZTbZ0A==
X-Received: by 2002:a05:6122:3a19:b0:5ea:c3bc:c584 with SMTP id 71dfb90a1353d-5ee8ade9b2bmr32975022e0c.1.1796131295244;
        Tue, 01 Dec 2026 05:21:35 -0800 (PST)
X-Received: by 2002:a05:6122:3a19:b0:5ea:c3bc:c584 with SMTP id 71dfb90a1353d-5ee8ade9b2bmr32974963e0c.1.1796131294772;
        Tue, 01 Dec 2026 05:21:34 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0776edsm9409918e87.73.2026.12.01.05.21.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:21:33 -0800 (PST)
Message-ID: <d6ce195a-b384-418e-b1ac-df6f5d96ab26@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:21:30 +0100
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
Subject: Re: [PATCH v16 3/8] thermal/qcom/lmh: Switch to match data for SoC
 CPU-to-node mappings
To: Sreeshankar K <sreeshankar0910@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org
References: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
 <20261201-sm7250-v16-3-ff2a373e16d3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-sm7250-v16-3-ff2a373e16d3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX8SW6E7wpKLbK
 C3y8G1V21+RM+pA2YmWN2CI7QroKCX0IaLjvoGyicBpPJte2JWBrFTCWiAr5YLjfL+Pj0wXwUEj
 5mI844URhi/pnoWp80nPRDiF8w+oHYEK9pxUv+cgjETHuSBLDBDhIpL0mbKjaJay6P0fOP0JSBe
 Df/rGS54zXrWlO5792sjLp+az++z07VFLn749A9EE2aQ+bE+kxH9fDUFSveZ8/pbzj82j8j80eC
 Iwm+EZfwfEWBkX8AfZBYFZfTbgF7MyrdLquhfVI4W3LWBJysHqSEzrmp6Iki+UJ/aEIrP2U1ajp
 ZJveyVPeLQETLab+UtiS99d5GDyQuQYTueN1Ue0p7dFglFoPH8TyPXzuulAPjaqHHh7mO2Ar5sd
 ALYODA23KlILllTlqSuQogDIJwfl8xnlP/fYI5glM9lbhZD9xiCdSZRGqZhzwF++rbCFMmnZ5p1
 uj+IUVKOjx88ioHEXKw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX73q6JJGi0L6o
 T0OErgV43SA1ZKTFhDVdu2BzlFmnOT3YgTJKku6lU8c5/XpWqqELecSos2eW+fCJtt++j4LceC1
 OWP0GCQni8AfFMHtMvr9qmKV6L5Va9k=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ec9e0 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=-0unf_D2tE5ZuV_aO3wA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: WTm94pNOpEclvhg7wFjTVf6aVwwoz8N0
X-Proofpoint-GUID: WTm94pNOpEclvhg7wFjTVf6aVwwoz8N0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010053

On 12/1/26 1:37 PM, Sreeshankar K wrote:
> lmh_probe() hardcodes the mapping of logical CPU IDs to LMh hardware
> cluster node IDs: CPU 0 maps to LMH_CLUSTER0_NODE_ID, and CPU 4 maps to
> LMH_CLUSTER1_NODE_ID.
> 
> This assumption only holds true for 4+4 big.LITTLE architectures like
> SDM845 and SM8150. On platforms with asymmetric cluster layouts, such
> as the 6+2 topology on SM7250 where the big cluster starts at CPU 6,
> lmh_probe() fails with -EINVAL. Consequently, the second LMh node does
> not register its interrupt domain, which in turn causes dependent
> drivers like qcom-cpufreq-hw to fail or indefinitely defer probing via
> fw_devlink.
> 
> Address this by introducing an SoC descriptor structure (struct
> lmh_soc_data) and an explicit mapping table (struct lmh_soc_map)
> associated with of_device_id match data. This encapsulates both the
> algorithm enable flags and the CPU-to-node mappings per compatible
> string.
> 
> Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
