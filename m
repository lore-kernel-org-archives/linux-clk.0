Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990507;
	b=O51PeiCyJLPp4JtKUq41dPZGOA9+K5t1FasYYULP9OkVwWVo429z6vDXcD3TkGCU98hb
	 sqNLM77cwli5gtSWfZ2GIjDKCSAxnCG9VZas6+3+JkWQ/rnPCTuL3gl7W8zm8qnF0igqJ
	 /yWVEp3ehOF+liSuSSAjgnQKKRDMYcTXexmFuRgj89JckFvv3diUowA2iKZSXb1d0EaiA
	 KrPAJ1dQ2+ZYgNri4OUJc4hEDlvtFxkGE+HBryWpNYRjsU85oGHqIT4yxoMGDSTOo9Mbc
	 JYTzLYDV46JDeA9TFJEqLRT87aXf77JZ+c1aiQjk72Jf835d024PW1Sdri4VSPCg3aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990507;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b1L3vE5xchL6HyhgSumBddpcaJ8SEffGa3pWasJQAcc=;
	b=GufNgc9oKoFsaAmrtGdYE40qlxuMM9nuRm+1WSDBO10MAFFa2Ze296fCTnl0U7YtTDFz
	 LO6RDR6enI1S1Ld9MsQPZatT7PNN83VGOn+KxC5J4yMObBal1JCJyiMDq5A55otv+RRPO
	 1UvN7c7/BndkLp9ca1Unj4JMhigKU/ESHxczw9NGv0gHTinkjQfC4LgpbQ1RuCvErDlgr
	 a5E8cmiWHvFRFEBakqcKUDj654AHMgfVA9llMmG4jjnziEulerjhn/gUv6UnrHK5/uDCP
	 Upct+rKetNaUJyTSYTD7cAJhCK7MsRBuEfmqc7yXqMICq1L90S8LYYZ1tJEg/+vDitw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SvMHLj0g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X78XPPcC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18FE6606A32E
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 12:01:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18FE6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SvMHLj0g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X78XPPcC
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pC9b2380312
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 12:01:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b1L3vE5xchL6HyhgSumBddpcaJ8SEffGa3pWasJQAcc=; b=SvMHLj0gq1gMwOup
	J38tsliYLDcqTOxIlXpIBz7t6SCpcpHixDrBjnlut8dga2kokI2xBsNK+7WixV22
	sm4ru28VTjLHnTIVLkDnpXu8MeQasGzxaSh46fRjLIsMP/mrn/BeChBICvSsy82Y
	jOIXLtHgGRvEowy36W5qJaBPSwq758BLPz1dGRk8VAWEvQ6gtRk++d8nVQCGRX/5
	PaDIt4sEsLWaJRRYjV8DsvMQl2QS2vT4ZquhaRF4fB7EEx2H+TgYKJQcSnlvySTR
	jX/GlOe6DeXJ3A8hFi6G6tGlHHVYoPDnLmpG8VIS4Asf/Pa3KK8Cs+14LmWu9go5
	aLSHYQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fba99u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 12:01:45 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f20fbb4420so6647995ad.1
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 04:01:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796990505; x=1797595305; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b1L3vE5xchL6HyhgSumBddpcaJ8SEffGa3pWasJQAcc=;
        b=X78XPPcCiQXsiIaeUh2WazATmZu/tAj1LyqW01rGvxzb7GxwXPq1a4CMn1BLmV+WlX
         StDYc1dhfQR7ZEy6/LIvouN8uSoFjdTo9xq5EY7bjE7xP7Or4mCraXEihznI8aNkfCdC
         YiNJ4PAwYE07UFjF1T06+BMcdQh+i0NcN5F/L+qCHjQ79T/dZyC+atiDvSn8+fHJeaIm
         O6dJAOR6nov9mk/CbzgY7oaHpZ2f4rx8+qE9kQW3/c14Ip4ZI8ednoBhlO+cgquI6XDz
         6fSdkOcYPngy+c7CkzfIyKoqhlEnbDqmeO9hIfUz5lv5RxrA1I4vODpUh2q2yObslteS
         7swQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990505; x=1797595305;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b1L3vE5xchL6HyhgSumBddpcaJ8SEffGa3pWasJQAcc=;
        b=oEk4OmbOZNKYEm7S70Z8Z3jDbzJPAhfB/wq0B+Qi1ITqXm53o0Zqc5WpKV1WBNrwxP
         zgUhRpZymvW2AYXpx851U+0/nEwIFIhjNouUi+wkIJSP4MbS+dKxBE5sV4SkcyV82fHQ
         zgbJxofZ7QxMd3bFhgL334rbYxHhL67Pncpv4FVCSBdYHDOUKwhfWxvYD8m6DfPhUiuL
         PaR7doxiH/UioJFLHeUCEyN/8PhewRiDaXcDebAbnwHOk/5WW/ZaU/K6T7uwnS+BVPUN
         fS33AeFgCe0q9usovNwa7WTNn1y/Z1eG90ruZZUrstL8WMDx1ExSM2aRvl9XvyzBrK3s
         L6cw==
X-Forwarded-Encrypted: i=1; AL+hErEuC4ON8/TZKb0m+wKL2uStk/cFl8UbVPOqmDpFlF06h/Sg/8eHXjkkluNPjULBvH7wSiPvoah2UQQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uECEnUZ9FULYuKYBGWxKxciwg6BvmK8CMuWYnHjxyAzLNjBrmka
	2qfCJVi21pfI3xB17n0Q/SIfimoBtIJ6Fk5p5z9HqX/ij/2QABuPDZU06ZSEY/aJhLDKy2zdD51
	8wLUKJLBcS1UvxwBgrHMgRcSGAJ4vnXV1rEDhMiDzJizuZxGBtu6oclRjGMJvp5c=
X-Gm-Gg: AZFdTZfRpPtu4IGlGu2j8T1EonWbULEKQOfFCVOzFckaiwDPNpa8Zx0ryXT7FHbW3d8
	VHSa2rd3og60r0uuGb/GOBBKTPhRLs6MN2FZGBRsyOttFSD8HIa6cnae4YUmFeG09T5fhuFDcN1
	cfPBBHX8NGz2xORlJ1/i5wdfHxA2kDYVFph1gGBBLz6lMema2rNJj/OZ42NosBV02nJ5Pcc/LAF
	N/UaB02zFAdEEa55pSDHA8RsBaL/TFNbC26K8Ashm1BPaU8sMa9ov57d7NP4OA2BvCABWcIAWzi
	fhK968yt3P/kCCVBTgAzTw+rsukoIn0ygk7g+YCkYxsFIR2Oq6OwXRhp6wxgj424nw/FlZp6KpS
	2VBzSZYRoB1mnr+w/qQHbXcxExhiR/Gb17Eh8y4XxEyvbaUuQEqwTavRU2MrC1XyzKR4atl7I/c
	mz6Q==
X-Received: by 2002:a17:902:7582:b0:2f0:d98e:b8cd with SMTP id d9443c01a7336-2f486b781a6mr6571965ad.7.1796990504494;
        Fri, 11 Dec 2026 04:01:44 -0800 (PST)
X-Received: by 2002:a17:902:7582:b0:2f0:d98e:b8cd with SMTP id d9443c01a7336-2f486b781a6mr6571735ad.7.1796990503928;
        Fri, 11 Dec 2026 04:01:43 -0800 (PST)
Received: from [10.217.216.70] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d0511sm16822655ad.5.2026.12.11.04.01.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:01:43 -0800 (PST)
Message-ID: <fde27af7-c5eb-4c66-8336-db5cfc360ca1@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 17:31:28 +0530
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
Subject: Re: [PATCH] clk: qcom: gcc-sm8750: Ignore PMU gating of PCIe0 master
 AXI clock
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Melody Olvera <quic_molvera@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
References: <20261208-b4-gcc_sm8750_pcie0_pmu-v1-1-c3b030c5956e@oss.qualcomm.com>
Content-Language: en-US
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
In-Reply-To: <20261208-b4-gcc_sm8750_pcie0_pmu-v1-1-c3b030c5956e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfXyEbGGXRjoY8j
 w2tmrVyGMymeYMceykQkoY/U5Hb2oZqVmRdkvUM8piTiKGt08o7IBtzC/hRCHy6Me6VyxVb9nNJ
 4JqG1yuQqtUK3sMJrjbQZfK0f6itY7A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX9BJkXuGvv0gM
 7l3hWj/F/CNYa2Jws6aArczekIqaE9jY1PbhADaadGFJ6NSqLGIHbsklZlNJ80fPQDWT+oL7X1q
 qT/8xO1ZhJp8ujgBXgK5eXk50iwX4yCwzUpSHkYTbcYh9pvcak+QsvyyqSnU6X2kK/vY9UuTQnE
 7Pvvg07gGMXkYrtVCvbVvLDTO4eZnElAIdTRaow8oP4NJDsgK+OkRE339OtVIfMx05gWy3epJzd
 NJVm+Bukd85TyPkUdV58RLoQBtLEda7l7X82pn+q70ho0QmacR2RN5ainbOi2UxcRdequvksbMF
 G8fE11ZvmW9ezk425nIZt6XbA3neReEitGHZvhVB4EyvcL6cDMRu8wMTxGyFNTP/cntkgKprtkO
 EI3H9db7TyCvK6/beXsfVPtJfNvmJ4ZsuuDwaRKB/O76j47zyqmTBOBJ845qOzlGeBNM3IG16F0
 AUiLmpq2eL0jbJk3sBg==
X-Proofpoint-ORIG-GUID: 3JiZclIAmm95zJQ847iupy0ueVzDTSsw
X-Proofpoint-GUID: 3JiZclIAmm95zJQ847iupy0ueVzDTSsw
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1be629 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=sJz4SpAV8H3t2npvi_MA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110047



On 08-12-2026 05:03 pm, Krishna Chaitanya Chundru wrote:
> The PMU can gate GCC_PCIE_0_MSTR_AXI_CLK on its own when the PCIe0 link
> enters L1ss.
> 
> Reading the link transition counters of the PCIe controller through
> debugfs while the clock is gated crashes the system, as the controller
> registers are accessed without the clock running.
> 
> Set IGNORE_PMU_CLK_DIS in the CBCR so the PMU does not gate the clock.

Ideally, the IGNORE_PMU_CLK_DIS bit should not be required to be
modified.

Could you please provide more details on the specific issue scenario?

> This keeps the clock running while the link is in L1ss.
> 
> Fixes: 3267c774f3ff ("clk: qcom: Add support for GCC on SM8750")
> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
> ---
>   drivers/clk/qcom/gcc-sm8750.c | 2 ++
>   1 file changed, 2 insertions(+)
> 

Thanks,
Imran
