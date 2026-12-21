Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848412;
	b=irJ6KXiamVENBPWgO1zwIu0oz2HCzu2czHNnF0DWyOEQPvdBe6Z+eoAUNFKndoWw1+4J
	 Yl24N3eAJ0lfNTwJyiY9s0T6mccD02vdluFo1e4cHxSKFx8F/g0pj+6qy8HyrL7KItYul
	 EyMv52lnFMhgt501VwOnjDQb/UVOtdkxSbDhZ+Cl7YFwk6kUc2BciDXSibDWl7CTPe0uQ
	 /3mHkDuIutE/AV5xTee2rtulegKL1L0166hSG0Mei11p09+FNUMsLWybIY3zc/aEwOa8Y
	 gixZbqKYZCe7vdrQcK+VR4AuGKHywHFjsJ/oPtGPVFEFFq63eF2WTEUKjaShTaUIlSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848412;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/RBJaTUsu86hlQqzlyu1XYN++SMo8R1x1qD+mZq6d+M=;
	b=ka5zZ3zWvZzRHW0LOos8K0EJctDUlksGMzmaib21C3sSvVRQJmCtd5Bfq/osBh9fCCRQ
	 AlCXz+4NbK7EW/Zexiv5vwxGeQko6fAfwNQxMhhkG4XGvLe2zhX6+UvFpqyFSfSEP24m8
	 pXynuBX+fY4gLYgSLPRGCFxGA5sn8ieFagGuQU1EWKcBNKpImfufFwGXWMyUnwuV1Ff01
	 YmUCeceUoF1m0XNeW/EhLOLlm8BoGvzIZTX+MlNmMbXSCDjgh1yT2papmfkOONqm1MlD9
	 6b6bk7Jk/sKZxbBxlXu/zcEZPptdZTGgWi0C++mCncjQJ2/2Jd/d2ErRkdkdGIWzZeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KzBTRvHd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TD7aFqxQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF73F606A335
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 10:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF73F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KzBTRvHd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TD7aFqxQ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9npWZ804311
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 10:20:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/RBJaTUsu86hlQqzlyu1XYN++SMo8R1x1qD+mZq6d+M=; b=KzBTRvHdAPLbIual
	mINHZ2yXGAd3W+kegGD+M2V+1QrLH3nVFs8Lv81pVtQeUZvHnJKuO/pVRxM3Ar8A
	0l7XNxbgUCigpts+oOWIk/a1UjHfq/5dffUILjSasmsrSMvCmM2JQY6TQ6HarR7E
	CkekTYCvzp6GcjoUTnLWP8ul6kPhiFn+K+dRu9VCoTuzwI3h2VOr6yvLARNNVSIi
	wUcWdn5OxnciOYu0JxSlauoIcI8aSnL/fAVcSFlHVtCpruoeKz+PrormtOiHDjOC
	34gznD2cvYfcb0Az93VNHUR2HvKaBpUC2vcGTk6U5o0KmAn9wn8Myv99AOOVLPHd
	VhoJ7Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rgrqg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 10:20:10 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-953bed2266cso29032985a.0
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 02:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848410; x=1798453210; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/RBJaTUsu86hlQqzlyu1XYN++SMo8R1x1qD+mZq6d+M=;
        b=TD7aFqxQvCtvX2cvNdwBOjqmmmQxsmGY0MBvtcukS7CQ+PN37ffSzJaRFvvpvsSVjo
         iOxTTmIIGLMzjI/qQl2s/QApjSJJOmgFZMmaXI4zT720tYTPG0smr2PU3NbnJbbOt86K
         oZVHjzLK3HdSnZx/omEoRFx6OjTUkSH8kqoFj/8MU2loJ2ZWhGC7LsN0mhpj3jT0YXtU
         NCRXHID0EmPnGCZ9uNCG3egL1S0nSPvNHLQvuAvJ8PJYMtpB97owIz8LQVunUh41Lyit
         Vc7DBQeu2/ubXiK043LtNMXKQKMUUi3VKTgyt4UMfsRjrLIRLwsbAmOZQzVFXHhLKyd/
         0DcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848410; x=1798453210;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/RBJaTUsu86hlQqzlyu1XYN++SMo8R1x1qD+mZq6d+M=;
        b=0f/c1UdFIciIki/yHQWO6CjD8gyQKwuGmjXVjkPTClCrUN5hYXz1gBDlmjkpARv32P
         YkYiU4Jmfn/kl2A5YPryPcJM8FHLCzU+mHAfwa7ZBl5JRktFqHc5zCAwz2ReKKijld3/
         IaKFeHyrQZbMIhs2T8wBzcf/TzsJ8nEFsO5y+0IGhY5lY0HgQmCI3QaOdC71Qkvfw6g0
         jYy/UUxXI09XK1ZaGsLQfEpLw4/ev6oFCHBHwP14cyoa5WSvr6+RalnUQyufyiKxcd62
         K6Pb5fl+6Zb3rnEuEFYw39PYvqPvf3ZB8fNcqWcdA38uD6b1SffZEsAiTIkr06sJGh9F
         yjcA==
X-Forwarded-Encrypted: i=1; AL+hErEF2Uj3K1rBC7K63eElu7Fssaonw219arnkNCuH1S/3r/qsBp95xSW1u4NidptMTbheaJgHJHiuUi0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdhofzuSohsGMcWudg2/98EcJCEGQ3rW6X/vxKq60E196/Ynux
	jAZvDJoWwKtxepRbFdHYCPZwQ/X1OuoYxEWxcJjQ4d+RQK6yaYup0JfMAxFoiqqH//fYbWRKOuF
	sQqxQsKFKKEyhq6+NWhGCX3YLxI98oaVHAI9EARv5WABcyQucJ4DSj1CMhFFKbgA=
X-Gm-Gg: AZFdTZcSSTcWdVY1qEfnzjmd56zdNEHbuaqMnQYlgeKVpN7/+1AAb+Q58wR0yoOahwR
	QA1NM3JiT9+z5njHM3dlawSbyYIBCP9HU9S9kNwIma86OaR+4TfAWIBGQsKzQ1T+2iHY1OYKGjz
	1UQcHSuJ0l2SrIOX8WcNVz+a4tEEv0tIshczLd/wUEs20mLl/kZ5ylcmj2GUeP6rKy8bvr1aFtw
	E7aGe4Km8JuvwXzg2bpw91fCjXHhsHTX4/B1fs26RedyGhSV88rxz/nOVJsdsdvP+V3rojbvqlr
	470ezcRh+Xzo/73kw5Vu/k5C1j9TLYU/bhH/hv57KaSj/blyeJ0pr0prPlqX/L+kSTmXObkGt2h
	+Gb4okY2wpDk9YdqE7jljT8z449eoOmXU33E4I8HUywxNoD181Gekmmuif8uLUM5FdGm18RIrfG
	KQPa76sQ==
X-Received: by 2002:ad4:5cee:0:b0:921:11d5:cb93 with SMTP id 6a1803df08f44-9246edc1409mr160476076d6.4.1797848409739;
        Mon, 21 Dec 2026 02:20:09 -0800 (PST)
X-Received: by 2002:ad4:5cee:0:b0:921:11d5:cb93 with SMTP id 6a1803df08f44-9246edc1409mr160475376d6.4.1797848409206;
        Mon, 21 Dec 2026 02:20:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c8eb6sm161280966b.22.2026.12.21.02.20.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:20:08 -0800 (PST)
Message-ID: <34f33e82-4700-43b7-98d6-a4b99bfeb9e2@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:20:04 +0100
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
Subject: Re: [PATCH v2 2/9] media: venus: add a bandwidth table for MSM8996
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
 <20261219-fix-8996-venus-v2-2-ad8a4f82ac14@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-2-ad8a4f82ac14@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX+n18Cgw78/Gn
 c1NLA9lUOQ6xgM3GNiKrqwBUthztTo8zrBV6gKKFQgmSt1uZn/5wdoJlBbtlWA3xeZBmCIiblMG
 RnQECf2zCWKe8IM4kRHWacnAitKLF5tVC9y9VvbnlfiFQAJoAres2QmmnrEaTByx8yoLTYHGjpE
 pFqgMOzdSu6GKxldVMR2sQ+2HkZg7a0UVFLeiAUSvYx1DP/qAQ0s2KM3GxZZAbRCik/5zY/k/9N
 2irjzC7t0cQSV1Ml9kHpW2vKZJzjlBV2Rfrz2pqC5ZxldPcx7Z6p8w7OL1de5HoBTeh6rPC6V9Q
 FMh7NWrV6TGF0OqJL3Uo3DRcxG385svWkYDH1wfe/MLfXjMJIGDm75iiK+hcWP9uVLZo0zCW4MH
 vM/eU4wivbwQtt9ooRk43IHa29jWAxsnWZ1XAEeCHQT8NM9NUIoE4XWVpERcude1Jt7HDCfWWgG
 iC9ioOvnwhp1C1RI2lA==
X-Proofpoint-GUID: ydv-qVLsDpQxl_RTuowUOgWVIBNTAGDm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXzbOBD5tM7jM4
 YcUm/3lZ1ArlHMLjAGurZBe7V/tmpGnWeevuIPUq9lIferb1LlqzSCsce5JTl3rug1eWgU9CzDT
 kU5ONtaOy5vjxZ8uwLND/5SKDD5p9gI=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b28fd5a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=-i4dUb4qX26E9a3rkJQA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: ydv-qVLsDpQxl_RTuowUOgWVIBNTAGDm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/19/26 12:13 PM, Dmitry Baryshkov wrote:
> MSM8996 has no bandwidth table, so mbs_to_bw() never produces a value and
> load_scale_bw() falls back to its kbps_to_icc(1000) floor for every load.
> That floor is not merely low, it is a regression against the vote the
> driver has already made: venus_runtime_resume() requests
> kbps_to_icc(20000) and the first venus_pm_load_scale() of a session -
> called from vdec_start_capture() just before decoding starts - drops the
> "video-mem" path back to a twentieth of that, where it stays for the
> whole session.  A 4096x2304 decode therefore runs with 1000 kbps voted.
> 
> Add a decoder bandwidth table.  The values were computed by running the
> downstream msm-vidc-ddr dynamic bus governor
> (drivers/media/platform/msm/vidc/governors/msm_vidc_dyn_gov.c from the
> msm-3.18 vendor tree, which is the tree matching this SoC) over the
> operating points below.  Two adjustments were made for upstream: the
> model's hardcoded 512 kB of VMEM was set to zero, because upstream has no
> VMEM driver for MSM8996 and so cannot offload reference traffic on-chip,
> and the DPB/OPB split was described as the driver actually configures it
> - a UBWC DPB with a linear OPB above 1920x1088 and a single linear buffer
> below.  As a cross-check the same harness reproduces the 1920x1088 rows
> of the existing sdm845 table to within 2%.  Like downstream, which clamps
> every venus-ddr vote to qcom,bus-range-kbps = <1000 3388000>, values
> above 3388000 are capped at that maximum.
> 
> No encoder table is added: the governor's encoder model does not produce
> usable numbers at 4K with the VMEM size set to zero, and an absent table
> leaves encoding exactly as it behaves today.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
