Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036302;
	b=h5qMJvVe9p2ueR16doYQ4dXmiN+765ifJXa43WOR02AJDf6STMEL72Ob294ylnLL5wf+
	 /00UqDj2JjLlpVsItBhiqwtvlpLbcJdOywWQFzlEqGn0dxvkCVySmxcnjJYXBzoNI8fCJ
	 H169uWFDKFG7jWdhq9ssHVKnE9dVMHnc1XLWqyannwgWVc20fDixkVTSjHpv0s0tBXZTt
	 uNJYJ4AgFkcmyxF7axXxxNydlM7AJzzb1hYwI6Rgbm2LHETBd6HhaRNff3AFUav4bQLas
	 TtLrCupqNGHu48Y/MLgcbzLmYZXLeetR1w8CS3sq6WIlZK7Ph0kiqt5f3wbEtAehhSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036302;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/0W6wgQEiBpM994RSPgW1RLTp3fh9e6iorfCOuHiwH4=;
	b=au5Wdlq4Vzt0UpOn48s34cRK+pnmoNpCeqGthADLQbqyN4veskmvX/XIiUP+vca5oGYQ
	 2+6SqJjMHGvcGQ9UZSM3MAPb/coM+mVpgFLX3pL7ZmJUpsKh6HfPS+nOB6PT5w7KhbN/0
	 sMxBq0SHbwrLDB0poeaBA3r/0FzGyu6OIq5Mph7rjn1bm1cGmvy+y1d1eBYDB2I4e4n/O
	 8HTFXK8XpCn+F+mI1RXNB9tR9Jhx5UbJnoiIcbpgPdY3Ek1yZKu7N0JDgX0YlIIUJ5c3I
	 OYIpYlOZ6T85KyFJSey5d9L62l5MpharZTt8YlCD3ZUVO6EgRmK+CFmTrp26hEqWAvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PReOmHST;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BnGAehEu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3764A606A32D
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 10:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3764A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PReOmHST;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BnGAehEu
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UsTW576009
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 10:58:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/0W6wgQEiBpM994RSPgW1RLTp3fh9e6iorfCOuHiwH4=; b=PReOmHSTDn30+us1
	JK/UULDkaaVSmb/3CyPDnI8wrGqLTyyF0n513Ij6yep9+275Pn0psVDuZS8Q5H9z
	SV/LIkrLB6WI0OSuvk7/HIqesZh4ua4ENEnUuTGeoPOYe8i8drzYp5ntIq+d9QNY
	X6ef6PsLuZsfjUbXMKyQOzYYSQGSgLhncmtO6DFSOdzbJfldAojDyc7ej0iyI6bD
	l+/+cGLkH29lqtLdObwHpyLpnIbyEJa1QqLWDWsPBxM2Him4e2rZA4Z6lSpFyTHh
	s3CczyVRimYjk1F+0u0IZ8Sh2rX59/IfLLTZ7roMk1JbpeSTFx+cmhcOEevpZgrn
	Q+gEZA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrgvu4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 10:58:21 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3960dca5so83865285a.0
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 02:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796036300; x=1796641100; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/0W6wgQEiBpM994RSPgW1RLTp3fh9e6iorfCOuHiwH4=;
        b=BnGAehEuiHfrIQab16o7BQyK/mWcVaOImy5woPIE7sAEWI97dAjrnI8OXbuFJb3P4o
         /FPUydRojfjuCT0gHHXf9pgqXWczdGgvqBvri6f3gcEZh1dLtGAcm1iXLAIvvID+7nJl
         H0eWP0liwvX7orSnKbmjdnb/2gOaIP7c0st7se3ZcyRTEijlgadz2oEytuy/EHhP2bX5
         RjQoxVKsX8jhXLGR2kj+A2TIRXoFKZiTBSuKWTKMkz5ykE5xDJAZDBpHAXVvpG7GwSCK
         n7QXMbWAtbvmHMjwOFZ+2nsB5qaegYbDbg5FWu7hgTlE17T3IwBYSL9ctRnBfwW106pb
         fWsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036300; x=1796641100;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/0W6wgQEiBpM994RSPgW1RLTp3fh9e6iorfCOuHiwH4=;
        b=L0VPs7iZe39IBQr6VMkoa1ux6+Lnt2aknMj7Rjjr1ups5z2Av5ACoT57EFA3PlbjNE
         8FGUtsFbxgbbmAKkb/nysC+h+pJzN79qRWlMrtVGLn71s9DcqMFc8LaD2Vv4iepx9WEd
         wvvn6k+RsEyaBPDlUNudi3Uvi1w2fDzM8bQFzPmqxHBWXxff/OWdbHBlJDb8OGQ5k6w6
         rKCoM/4ej03WH5H3vT/cL50Jgi48NVhXtyysARkyL/8iWx/kf256mMp8gZG4z8yvtUdZ
         DlGt7oD5KnLzZoUF42S7Bbh9ZQXXL1jXfiNpmkcvZNjkUPLcRdHYqkPGiDixSg18+/M5
         ANRA==
X-Forwarded-Encrypted: i=1; AL+hErEJm1S5o8d3GpqM4hdke/z1g1xi8jGAvxI/M7yZRa7H74wrOiN331Cb4xOPOJssNbBlIE6+qPlPqE8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qxjJrt+hKg64eM360PaRpsVwQ3UMQcrp7ABo5uS7udqRQ1ocp
	T6sjvRCbFExKGP4tBSET8canzL7yfyerFcmQu4gl/OS75M0PAMEPj6qufqlfh0spqWs0HP5FDsO
	fQyhWs3CMaBS283jbDh4/lSXKcHSJ7sbRnThHqnZU15jBjJPR3BrZ0C6BgHqoe6M=
X-Gm-Gg: AZFdTZexHbXxxRopLczCiFXWYT83LsiFUq3DD+Up04NGfKI7EsKI2+BbEsKVCfVZyhC
	btHk32q0yLwR5GJnsQwgnh31F7HtVnkL7CJO+o5fgxs25ff6LLnvOzN/6MFSIqwIE0t+i4QHkYb
	qt22l4tqmc2XhxVnu0lpApRLJQVbPhxYlttFMyvNkb5V2dOTozPxrjXBMEdwRjT5QOxgOnc0N3L
	v1zFEDD+K27bR8EfpmH3VNf+uRUF9ZbjSVu6FXKqnMtu7C88amR7C12Iivhr8IfS6UBZeVpbip6
	IWfZNCJQZqEGmLJOJYcAdsdqmc+ZhWSmUUakHSIV2942sist13IIjTatlJHZHyERlYI4baL36sg
	VKH7/STW15q1yrdHBYd6Sea9cb4gS0ULmHz92Nr9WicULNJosfRcpPSSa1J1RNC33sA5IN/s=
X-Received: by 2002:a05:620a:a78d:b0:945:c5b3:6356 with SMTP id af79cd13be357-949ba8aecbfmr5334211985a.2.1796036300557;
        Mon, 30 Nov 2026 02:58:20 -0800 (PST)
X-Received: by 2002:a05:620a:a78d:b0:945:c5b3:6356 with SMTP id af79cd13be357-949ba8aecbfmr5334208585a.2.1796036300124;
        Mon, 30 Nov 2026 02:58:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afed51asm1124105666b.76.2026.11.30.02.58.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 02:58:19 -0800 (PST)
Message-ID: <7f451048-a676-472d-a10d-5ef99785b2cb@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:58:16 +0100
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
Subject: Re: [PATCH 1/2] clk: qcom: Configure SC8280XP Lucid 5LPE PLLs
 properly
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
References: <20261125211315.1437946-1-vladimir.zapolskiy@linaro.org>
 <20261125211315.1437946-2-vladimir.zapolskiy@linaro.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125211315.1437946-2-vladimir.zapolskiy@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MyBTYWx0ZWRfX+SziWelmJGxo
 okZjFrCZ3R5uAJCfJTes1l1OecbmmDNeHFkr09Uf6KjdmvdzLWcjbgftqqeDCLTFyUbJ7Q1J+cB
 T2sVmzGxdXMXeFasBpnptocEwFh2WqIz+UhYAWMa2fuuChkqkUsosoni+nP8Jah4wbnLKD/LF1d
 dSEFbVsxo4LQY2eogIKuExdO7LiG2kntaddChlePKE8ySRs8M8vW9jh6if3zolgeQM9YmPx0mYR
 ajcodhzbiMi5yLylG8r4UxdSp4/70m4PYWNuGiYsWaFGSfr6Vb0hrw9oZ1h74rbS09Npj7YpGkw
 rAAApfZM7py5H39NNV0MEY/HAgwaHjO2CJsPCcMMjy1dS+bazTFjCa/PbFdg6SUdLOJyGKknhN3
 bN3yPS2YY1El+M6X4YNJapl9+gjoV0dNSJJFSJ2m+pjf8BWmk6nppQRoGSwF/KvBY+aST1GJsaf
 HTtAEpNhaw/4aEPlzFw==
X-Proofpoint-ORIG-GUID: -BKXuMt7QwhtmMC4_te66heM6mzEkc6s
X-Proofpoint-GUID: -BKXuMt7QwhtmMC4_te66heM6mzEkc6s
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d56cd cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=WDUNEcPOvHOxH1KOe34A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MyBTYWx0ZWRfXzit56npZL9OU
 e0idyenF4iJ2cKtSHJua/+Dm05sQvqhYHD9eOVvq6biIMmhctmX1J/Bb60288pr41Rr/obGHGJZ
 AzK/4zq1XjsGSq9BMejAKmocngZnjvg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300043

On 11/25/26 10:13 PM, Vladimir Zapolskiy wrote:
> The SC8280XP camera, display and GPU clock controller Lucid 5LPE PLLs
> are configured as Lucid PLLs, however clk_lucid_pll_configure() is
> a macro for clk_trion_pll_configure(), which sets PLL_UPDATE_BYPASS bit,
> while clk_lucid_5lpe_pll_configure() does not do it. Configure the PLLs
> by the Lucid 5LPE specific function and describe the PLLs and their post
> dividers by the Lucid 5LPE PLL type expectedly.
> 
> Suggested-by: Konrad Dybcio <konradybcio@kernel.org>
> Signed-off-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> ---

[...]


> -	clk_lucid_pll_configure(&camcc_pll0, regmap, &camcc_pll0_config);
> -	clk_lucid_pll_configure(&camcc_pll1, regmap, &camcc_pll1_config);
> +	clk_lucid_5lpe_pll_configure(&camcc_pll0, regmap, &camcc_pll0_config);
> +	clk_lucid_5lpe_pll_configure(&camcc_pll1, regmap, &camcc_pll1_config);
>  	clk_zonda_pll_configure(&camcc_pll2, regmap, &camcc_pll2_config);
> -	clk_lucid_pll_configure(&camcc_pll3, regmap, &camcc_pll3_config);
> -	clk_lucid_pll_configure(&camcc_pll4, regmap, &camcc_pll4_config);
> -	clk_lucid_pll_configure(&camcc_pll5, regmap, &camcc_pll5_config);
> -	clk_lucid_pll_configure(&camcc_pll6, regmap, &camcc_pll6_config);
> -	clk_lucid_pll_configure(&camcc_pll7, regmap, &camcc_pll7_config);
> +	clk_lucid_5lpe_pll_configure(&camcc_pll3, regmap, &camcc_pll3_config);
> +	clk_lucid_5lpe_pll_configure(&camcc_pll4, regmap, &camcc_pll4_config);
> +	clk_lucid_5lpe_pll_configure(&camcc_pll5, regmap, &camcc_pll5_config);
> +	clk_lucid_5lpe_pll_configure(&camcc_pll6, regmap, &camcc_pll6_config);
> +	clk_lucid_5lpe_pll_configure(&camcc_pll7, regmap, &camcc_pll7_config);

Please also move this to qcom_cc_driver_data->alpha_plls

Konrad
