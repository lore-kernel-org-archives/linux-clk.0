Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706556;
	b=tGwYRtqIVNs5g0ibRyoBu7sVg4IF6mUnc43CtGDLvezgn3CojB/zT+vEKW0ZXiIWgo15
	 haDXubkSawW1+ZJbsqsmafQo/S726rK13dqjV+5JOcWg7W3KcNYqSCOVXXftQXVctyG39
	 3nXlLEPOGpPytpTn62666S/HCs3iM4zlt97kceVkGdZI0QjqFkbod8GGufGaOW03M7uos
	 RbNkVGcilehNchAV6YoyLdcuQQ6FpmEI37+AtbcRLANIux+xuYp9A7+6XaVv1npjzbNFN
	 tbIKIBF7U6qL21otXspwhyiavKVqPhx0H1f2F5WKMKmki6pzEqEgLoUtQMzAA4nFeGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706556;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=u2pnX2h/DcVorKRucBymtR6qo2qxQN8NnjvCzFXeruo=;
	b=XseDQVD7VISmSX3H9Y6bWyvPK8X4u10kDBd9hPjUR3Ew64fLTZYFOE0A1M/Tvgl1VO7h
	 t5qfaVHu9KvbSlbv8alH9JuJrtrmq2AsY6yWcIg84mdoGfdd4ATp1mGiYLbZJ8TSdxVSD
	 EyIoP0bWXUmWW2VR3ugPImZ67j7+BFxUcuaQQdyzbcRSptlgpbbfXdDZru7ZLQ/ZhbMBZ
	 E/q7CJS2j/R7/eLJ6sPphnMGT6HrT0d6VKrsyncTRUvSCEZpyndZeYNXC4WBstA6EajQ5
	 c2Wqw+0IKycHf2BfFNDkFM0hGrsnVICE+HMOKjJOlhzG5WnrZUiE/I/WU3DU+mGTqhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LCB6TLGT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y7JJOYbb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C7F606A330
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 05:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C7F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LCB6TLGT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y7JJOYbb
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDLiI956176
	for <linux-clk@vger.kernel.org>; Tue, 8 Dec 2026 05:09:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u2pnX2h/DcVorKRucBymtR6qo2qxQN8NnjvCzFXeruo=; b=LCB6TLGTWPCmY9ST
	5TRKU5JI/x10/i8qQ8yFuICmmNYZ2whT34QImpbhjST5WEEB0hzLzb8kFLeiH0Vh
	pnD8YvhvyG+1rV7hwAjaAneXgkdsa6a3dahXy6gA/EIjwpkOerf06R3AE6NEkg+m
	k+pgLf1iJEF+uAy3QHnXK4XpBOWFaTFVfQ3SI/KwpkEW1d80BF+9V6ILHGMZhEkM
	FPLqcoDN60le6q/rAgAIXNhhXIOhnCNDBvetozgjbL1y8H1LK9f9ugSHDkRDbNaE
	8O4u/z9r9ahpgcoOizltFkfM8BQ4i6GWRvYgFZJbw5acA4B7VkCfc90A1KzNNrT8
	6uNNrg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcsgyp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 05:09:14 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b63224f15cso3370243a91.0
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 21:09:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796706553; x=1797311353; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u2pnX2h/DcVorKRucBymtR6qo2qxQN8NnjvCzFXeruo=;
        b=Y7JJOYbbHy3VnmO+rNnvV853Kz8wzKsHDwWMcrZOvTsGujeO6G6rwF0h3ZTqlYl4pm
         BZFxNeMYDQFN+CkRiogxTPP72+uDJVJi68JAYaFqiL3UItrcjwk2aLSO84TamSisxQ64
         wVsfisi3pQ/WWvrf0GNT80glYt3RzG7Cw4mwoAYNuBtcApwiavuSrcowqmYIrsQjXVvx
         aaJuPbxgm9Vs5w5Nz5PJEHkyqt5MBypSwEdvpKxmuNr78O3ZuchXc+CRpjuLVyWggxSk
         6w5qn+wMzoO76b1GRR/XmeMNO9NVJ8wqFBuzYTUgdyDSOggKZzto46O98ZYt9msdNYPj
         X3gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796706553; x=1797311353;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u2pnX2h/DcVorKRucBymtR6qo2qxQN8NnjvCzFXeruo=;
        b=CuzJoZ6oHVdWKFjo76ern0dBD8L3eidcA3t/pBeAGwG0p3VbNp8NzOWUSvyuscyFfZ
         Kf1COvG7h6KftCgJFPXmh5z3jfYkV2Q4mJQlZH8tinrqbbmLjSDMe5Kn3+s2DgvGYD3x
         3h/r6tzMaF5obS5xWTqZA/RRVlK8zV5aUn/F4AkT5A0JCai+g+ggNkr8S0YZ3L+3Qkw6
         +hJNGJsQ3cYaqE6T2Pae/RP4xofG+MZfszS11OpswQ8NuxMQAlc+7av1crJB6XDzhFiU
         pwAz67ti4QwR2cob3RCpUb8RbgMs2Anjq36g/cjGGko89XNeez9M7gTyRGD16VBDEoLp
         8o3A==
X-Forwarded-Encrypted: i=1; AL+hErEF7Z2eV89h9h3FRBUoZ7JC1N7A2nEYlfQE4bRWZC/U6pd/GsGXaXkX3r18ZO86k60Q5uJGrSHXLSE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFx0JqDbOy9qKkMpB6oWWgtk8ij7bqWXj4Izd2OH2phqHGDZaEO
	Mdge0UHJ1J0fyilFU6Wm19LbsLuOAPxNjw1bXyiz1QJnp5a0gaM6g93Gp8pB7cyVmutE0x2rfwz
	W3YURuNiRmWl3Li8jAJJTLVt/tT/05/s2M3p1Frp685MuN/JLlWBhVKvqa81UKwQ=
X-Gm-Gg: AZFdTZdjDpsPNNxHOHSwg4AaJ30yBCgZjPfTpaEw57+dFFKvNA4/z2YI9FLZVmVnQ2M
	lWjo5Lr85zWZBFNt9d3OqMj3ylSltV1Fkg8ECTrGmK7rP677xP0fKBAX/tC+qHud+MhPmxck/9c
	r9KGLNMQ/yBVhZBS0LHG8hXlFmJi/sUb0I8A1rTmDwm9Y+OBFH//bupqIjysjPZXGNSGXy03GHS
	LfA0YTvw8MA525Kqew/uYuPBNIM6gQ1WJWWvG0LeZJVIazDoG5DOwmoJ0k+ZLSTJGOWuThmriBZ
	JdynPS30pikb8JM8Jp78eaGda/gXAh27Ck1FjPn3UoO6CjKKawTF6T6Q6P0Y6FwaSdcxN+reqkd
	zRlW+sb3+H9evxQOM4PRe6+nNe7Bz22l74wifaNXTryJAw0MKdbyJlZkDNnzkZzDmrZNv
X-Received: by 2002:a17:90a:d646:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b5e0649444mr11951118a91.10.1796706553344;
        Mon, 07 Dec 2026 21:09:13 -0800 (PST)
X-Received: by 2002:a17:90a:d646:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b5e0649444mr11951089a91.10.1796706552870;
        Mon, 07 Dec 2026 21:09:12 -0800 (PST)
Received: from [10.235.8.108] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd21117sm2213416a91.8.2026.12.07.21.09.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 21:09:12 -0800 (PST)
Message-ID: <32e51ae4-3c60-4be5-aa01-c8b69abd5b4d@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 13:09:05 +0800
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
Subject: Re: [PATCH v2 1/2] clk: qcom: gcc-ipq5210: add UNIPHY XPCS reset
 entries
To: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Varadarajan Narayanan <quic_varada@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Gokul Sriram Palanisamy <quic_gokulsri@quicinc.com>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Kathiravan T <quic_kathirav@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
 <20261208-ipq_clk_changes-v2-1-0af7caf96086@oss.qualcomm.com>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <20261208-ipq_clk_changes-v2-1-0af7caf96086@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b1790fa cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=J7oy1vuObNtVuxo7EB8A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: Fdx1k6SET4OFhplQFRPTz2QesCGRsb3p
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMCBTYWx0ZWRfXxYIJDwusFGBB
 rsEi84juPtyoDpUsB3JxfDflndJJKZX9mQiCeutaOL21d7+ltcQ+cN0RFQdk2cY0AXa07R3zBpF
 1MAzh4VuAXlu+TvnlMGFp5XQBb28f+Wv3PWzuSInHbMUwdSRQWAFpweGSyTzopr2UdL8cuaNneL
 G9hQfFKcD5e+1u7U1gxNa9CKflj4iMhpIoMCtUMX1JxLzeKzvmaQ6oNzemW2QbttGhAdJ8IAVwR
 Pr0ycCchgyPezhBYa/WYxr+DDgL8f5t02KqbrTeFIQUHp5pYcxUHHhT0Hdo1Aag5zPYiNPfIhcr
 lN2J0S2ndBEDwRsknT+2M/Jqtz0rKr/LibqQwvaIzIeVMWz6QNXFFfXOKuQUBdp4dnsY1J7p8i0
 K5z2NBExoG0ZgwJAeVueBDdCfTFVCIvWZP5/pls87BFyecaIaAx2X4FOqRHWV4nYcB0qQFKAkEk
 vgFtX16sUKA6xYlQoJw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMCBTYWx0ZWRfX4pJvVIgFO4wk
 OrZ23hLjmw+GnJ/oNMnU+LhT0mUAtz+c9KWft2JNdLyK/WAShBUKX9afTfHOrTB5mfaWL7erA5h
 cvtVpYNMhLwXaOb69xqtmReKhsQC31I=
X-Proofpoint-GUID: Fdx1k6SET4OFhplQFRPTz2QesCGRsb3p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080020



On 12/8/2026 12:48 PM, Kathiravan Thirumoorthy wrote:
> Add reset entries for the UNIPHY0, UNIPHY1, and UNIPHY2 XPCS blocks.
> These resets are required by the NSS block for proper operation.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gcc-ipq5210.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/clk/qcom/gcc-ipq5210.c b/drivers/clk/qcom/gcc-ipq5210.c
> index 76adfa8bf2ad..d15bcfff1759 100644
> --- a/drivers/clk/qcom/gcc-ipq5210.c
> +++ b/drivers/clk/qcom/gcc-ipq5210.c
> @@ -2601,6 +2601,9 @@ static const struct qcom_reset_map gcc_ipq5210_resets[] = {
>  	[GCC_USB3PHY_0_PHY_BCR] = { 0x2c070 },
>  	[GCC_USB_BCR] = { 0x2c000 },
>  	[GCC_QDSS_BCR] = { 0x2d000 },
> +	[GCC_UNIPHY0_XPCS_ARES] = { 0x17050, 2 },
> +	[GCC_UNIPHY1_XPCS_ARES] = { 0x17060, 2 },
> +	[GCC_UNIPHY2_XPCS_ARES] = { 0x17070, 2 },
>  };
>  
>  static const struct of_device_id gcc_ipq5210_match_table[] = {
> 

Reviewed-by: Luo Jie <jie.luo@oss.qualcomm.com>
