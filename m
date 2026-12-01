Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131308;
	b=RdCUzFG6nLfOw+8hHG3jHOqptEfuLnTL+TEy5SUJV858sYnFWps/P9WK3syEDWG8lnlF
	 gZpqIoRFOk92o9MOWLiyOEmWsLBOnDuZvcEglWleD0y1yUE6nWe05bdt5LV/6Ly4EHy3r
	 xNePjrIDZ60HeFeW/3uJgkkcNnkltvH3iUhPz0XxFQR4F/b7Y20bzOskPRHbLFlotmo7C
	 2VF3kfrIPDRpk1WMsVVqV38MZvdAfc9IE0tsalPxVo+fRU+gpuvHqcIsNs9ZgLJaRHoKO
	 HwFqL8apWAkjwAVJ17K6kmWy6bbTxE9LSqlDWgCL6zUIAizv7n4EokUDvaNEf+wYtoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131308;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GegIzo8PdSd7O1g4BO+6F/WNgMHKFn3mKqODycVKzmA=;
	b=PbLlj0LTrVrAsCeD21RfmwW6icLgP+vCn/GqoSoGkv6dgJyb5cfxQdpJKuiZpb/tUZuM
	 sW9HHjwb4OybxsLAwpQ98KifHaJqFBmN430nZlaIpH5iHno0o2DnbeucSVUwD6nLVq34R
	 3jxRfaUDnlYQeKvZ7m68dRf8xeqQyLO/3hbfxzsP3esHZ0rOBxoOVXaSzdSkxEmnq1n63
	 KgBv4j6vRF22xubE9uL2ucNuJZqVKuLV9Yl90ovrsK8ZJbqhIWOVOfYuRDqtL55GDu8u2
	 FFTbkXc4oBwlMJqptCDwNjgvrGNZ8QxxMyV9jde9gh7oN3h7HFPJIISAxjfPD0lAQ2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eQ0da9qb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YZSr92B0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5567606A329
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 13:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5567606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eQ0da9qb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YZSr92B0
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1T572072033
	for <linux-clk@vger.kernel.org>; Tue, 1 Dec 2026 13:21:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GegIzo8PdSd7O1g4BO+6F/WNgMHKFn3mKqODycVKzmA=; b=eQ0da9qbtPz5sEPr
	GhuIPt3z8c8l9Y7j+YVMU9e7G4HMi6H7MHzH9mNnlu0qXZ/qeognhhhtPkgYgxaQ
	TThuWm/JtrAYhlI1zEkm5v+/4hiUfcElTgjAMZh58FMiy1LhJ/urPUmI1fyYsxQg
	p36kvIKSnwyiXAjU4lc9hK3/INPKyemv4Ofzt6VOnrj02+pVc9Uu2slszo2grpdk
	7T0l9yT/A5BG8NB7T2Z2dtTQSOpYKbgDlXrTqogTh9ZspF2WOpjdTL9qIatfrtS8
	xrvYW8HydPpN9pO11H7TIzDAH/fwZszjF1LZOQcHJ25XPR0WUbTqIPUUgul5BxRk
	eDocXA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadhm74-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 13:21:47 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5edfa7703ffso617821e0c.2
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 05:21:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796131306; x=1796736106; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GegIzo8PdSd7O1g4BO+6F/WNgMHKFn3mKqODycVKzmA=;
        b=YZSr92B0+8/tNXzx9idLWHXqI0Di4yqi16qA4Jh0MmrRIcaHHzypGDsgQp4mPuOT4C
         JjKVaw+sICvqKFphEa75jhPbD5M7XIT76h+KkBnloYXPq0KVayuWQGkFOlB9grXlcar8
         n95d+OowmIue2XTtN6cx6bMK6bkr4Wz5zY1bbEnHoenS7tzm/vpywCWJHh7ekvbCqCy/
         +Yn1O82Eur0uxpqJV2j6KT9YAu+6zNkSahjhTr+ife0QB7ZsFTpGmTwvfkkZXnirk/Ai
         re4SBqX78DMDZNJ5Qj+6bUruTOC5VLikHtrTKDkL8kqCrLfHr8zEkIxhfavCcGPtthzM
         B0VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131306; x=1796736106;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GegIzo8PdSd7O1g4BO+6F/WNgMHKFn3mKqODycVKzmA=;
        b=IeRCIORvNdQIYzLSirS06Q2y2uMY/Owcn5bS/MU+SR5gLIXhv90XLyzdaL4Xtzhi+Z
         KOzvjSWOmNsBl+SJqwkGQK9C4lUQr/worXqXMK9PVADua3wuNg3w1L9qP1xtPM4mq2qt
         Yuuk7h88A4lTBGzvS3UT5SlE65hrpsmx9c8eshSRCl+3Li3MBB0AKlqoRHQheJz6PFbr
         yJckzmoI6mnhRhH1XDP5ffEtqXYIk/4a6VxptiNJCBZUWXyjWaYQzEFgOHv0pLN4aHeH
         QYbQZLiunw6tXQrLISa5vUNEfcoIyS2Vla5DhCa0NerVpTCuhGe4NwMe0YsNS2DYBUd7
         8Siw==
X-Forwarded-Encrypted: i=1; AL+hErGhPM8zEZpkLwlFDhIoxMNklE10VBUjTAU0XkBXsFspDLbgRXSogv/jPTSwItDzhUAVs9lKVCYvcJM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ArgYeHe3BadkAaReTfkdIyeqAxyvrhvr353ops3T1DXwCKWed
	X+ei3/yeYbr7Mmjb9kfkLYSxhi0jOuSzpRMGXf+QvO5Y/qqlxuoqTNyRRkqX0cKIhxhdmAfRSzc
	8XxrYQLqMj2bvWe/qSD+87XR3Lh3VSwYiqPfIifaYZ7UAZGZNo98vzzDoAFW6zLI=
X-Gm-Gg: AZFdTZdu35i/SIp2QHnq+t2yXix+XrXburmLGlxnxweS8c69f4XiIUA1eLAT9tMNj60
	yC3xA2jqMKWMG8DRaErxjj4eEq46PYyM6zHtals1I67bRzqfB3KZ/RuP5YEHNoP8DdtU9LTyb5x
	D1/XXO++b7GfBbymkT+IBttey42Xkl5W3ho9r131/QKHkE20wQ1MErcxgf27Q97XE6bX1dO7jde
	RVAaPkFySpplefYsq3MgHJpgqszoDMTG6cQIJxmfTXFN6LZhRwITwSorogHC8bD7OrcaE0NBTft
	PAt8EHdgSWvxpRuZBPN3LWJ54OJVsw/jC2njhH2xMkWcqtIE+32Ny5RRBuErLAkqGwTCo5u9tPy
	qFp6Gn7tLbRYgE24j69DxehQELLsp+QeREGJnaRfCxbl62AmtSxq+ycsaOYV8c7x/gJPJqg==
X-Received: by 2002:a05:6122:6846:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5ee8aeb50e2mr28223705e0c.3.1796131306242;
        Tue, 01 Dec 2026 05:21:46 -0800 (PST)
X-Received: by 2002:a05:6122:6846:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5ee8aeb50e2mr28223645e0c.3.1796131305748;
        Tue, 01 Dec 2026 05:21:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c32313f9a0sm5235530e87.58.2026.12.01.05.21.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:21:44 -0800 (PST)
Message-ID: <5f74fe6b-ecf0-4efe-96c0-30244841e499@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:21:41 +0100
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
Subject: Re: [PATCH v16 5/8] thermal/qcom/lmh: Add support for Qualcomm SM7250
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
 <20261201-sm7250-v16-5-ff2a373e16d3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-sm7250-v16-5-ff2a373e16d3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: XhEwM2OtrGzl4fGQ3qDlg-j5N-ZtFUq6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX9BASW0Z8SedO
 JEK4qiGByevJbiqoSyl3TpXTomFnoiLXWl2XD/zG42Td092mUhirpz+BWsyajIFDuXDYegPoMKI
 P60GJk+UVAg0Q5syaUIm3cT2AvY4gi4kPd4Zct71IH8JZl0kPpxeuE8F6ltzObinqxrK1oEurcl
 L5M0cIfBNgOOKmVHWn0CPRMrv14Eu6PSyU9NTJ20nxXbFBHzVLp1itESWx5O8eoHJlgVFYdb18r
 gk0sXzMZ9B9MlKf9K3EK7NbMr9XOxQgHo3BpxL5U+NVkKSy7n1Y03TrivlCR1jWajhBcnW6LZdR
 GTb7RlNdqQdv0e2bpMgxRxFCfRIT+G5ia7DibP80JJQPdHP3onBXrtRkPD9bn6WcySaiwNq5fXA
 IMSEYvDjIupwXqOn2jKS0UdR46tKP56yMWHDXPoJjR0d4+kZArKvORhfRtUZiTIoWLAcjk5Sndd
 cgavbXrWy/H5JoHOgUw==
X-Proofpoint-ORIG-GUID: XhEwM2OtrGzl4fGQ3qDlg-j5N-ZtFUq6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfXw8U5RHJIlW0m
 qwVWay6m68ldl7sZjTeMx4mk7ScCcrXqryU3xGoNBEu2/BrthNaxcK0M1hUTpXUABQ/fwxnSego
 RBOzgawnFp0+znwLiMauNjLkoCD9BbQ=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ec9eb cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=Q4R6WLpK51wB1Xrs0_kA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010053

On 12/1/26 1:37 PM, Sreeshankar K wrote:
> Qualcomm SM7250 features an asymmetric 6+2 core topology where the
> Silver cluster consists of CPU 0 to CPU 5 and the Gold/Prime cluster
> starts at logical CPU 6.
> 
> Add the SoC match data defining the CPU-to-node mapping (CPU 0 to
> LMH_CLUSTER0_NODE_ID, and CPU 6 to LMH_CLUSTER1_NODE_ID), and register
> the "qcom,sm7250-lmh" compatible string so both LMh cluster instances
> can probe and register their respective DCVSh interrupt domains.
> 
> Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
