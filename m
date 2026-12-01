Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133254;
	b=BJfWMuGaKmWZmzcWBZl0WeCcYz/cLn4+B+0PNfQUXQYrHmKdWdz99ocl2KGHeco4DPUZ
	 i987G0xPMl/OSSJ9/4QsQJI3rZJSfClbu+iy4Rey1Z9HDZRxREvYVh64qChwsExRwXVJy
	 d0lhzD7y91xwo6+QwBXtXBHwMvwU7CzVnmYzr3vo/LJS+kON88wJ2wf8Ve7D5Y/vGXMnn
	 hgvSgwnTojbx2cxZeWjs5qb5OaepXsQIfNGR+fDmzLSgCiPWHyGKtQp2Nq5h1v4Pj5Pae
	 1xZXC85ZvgQNmBMUBF2w+InRkUwSSR0s/+esjbyE/ysEJ1ckNZDjHvN6X553NCf50Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133254;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mq9F8EjeOYg0HlVB7qapOx6hN6+7F7lgRB08Qc3Wsug=;
	b=wBwU3nJQAQ2lSz/nPMnTZewL6xZeRGXrzjkQvfBjrlofFP1+gkQtJUP1YHrIEF0rx8MB
	 BDh9T78lGeneQ7pULu2xtaqIEJ2P0xrGy3hIxtkR/2Fl/4/Rtv6Wc5OVezMkpoYSoSOLF
	 X0MvMZGTZ3+BLLRAKSbMmeAEBmU/XPz/O3+PkpyX0Ui7Y/x2VbVD49AnnM1LFy6YgTLDR
	 t9ocuprXjnMZOBi8EsDNxfwUWijirSg621mIZQHgLPT4UzXrF4Vb7wTjuLwDDyzzsnivW
	 nIjCPROJS/O4e4SpMb4gr6TRzuBF7vv6NptR9PYfYhSBNZkKxfjPLeson/8foPm5sYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o71rAHSc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cY7LzScs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FBA8606A327
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 13:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FBA8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o71rAHSc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cY7LzScs
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1V7P1826058
	for <linux-clk@vger.kernel.org>; Tue, 1 Dec 2026 13:54:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mq9F8EjeOYg0HlVB7qapOx6hN6+7F7lgRB08Qc3Wsug=; b=o71rAHSckF2WRuki
	WgH/o+c8a1JavC9TQPzeW/DkGMt3t9LW6uo1iekUrK9C4XwNKz8LMk3sFG3uRhmu
	0r1kCdf7Y3uCuUXqbRLIXvEJ5fDdg6fwKVv9JG27tTV2EoFYE3IxfM83C1HMZNmH
	frn9DViAM4IZKokELcVET0Vuf68fXw1ZtjThyovUZlaAl4CEfTL7j6xqwUKfAjcz
	8yC30k8mDom9KdwjnEMNM5BrvGn+bjmuzD25MahcNvFTwxN9Yrpx60o2JtrZOrO+
	QZCAPL759gCZu4k+bQHy2K36qRrXkMQucBQs2aA3eqEp+0pqAx8aQmp6TkkIBeDr
	AMWBTQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4t4vf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 13:54:12 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f3960dca5so100576885a.0
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 05:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796133252; x=1796738052; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mq9F8EjeOYg0HlVB7qapOx6hN6+7F7lgRB08Qc3Wsug=;
        b=cY7LzScsIDpNtNXF9B2f8TH7DZ3dFwOHC1V1lqM8E6u0O4ix6TkNjpgz8UnORYuHqz
         LjtB+KBtwc4dcwmNA4khKVF5B9WluAFfnnhU6Z/oOaw6zoCrZXTTtWyVBP7GkhD7xjG9
         CNz8sWZbFqNPCg6l5U/wUZ6XKMqzBLmkOgw2qWsYMkSN1Zy6juRGeial+9VSB45B/27j
         JvWU/d42iktg5cKJ9JfkWR5IsDPClAZYiFuftjsJHcmDCurNIiPTMTQtv7D3yzmwx0S8
         rTWo/Nh8Y3jBT6NJVqKCDuYyntJoYMVng0wPZl2wCN93Zj4MI6eiEFms/Gu4oZvS/6as
         6Qdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133252; x=1796738052;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mq9F8EjeOYg0HlVB7qapOx6hN6+7F7lgRB08Qc3Wsug=;
        b=b+h60yGJHLbAkO3a3EJyYESefajn7XN8pnN9yTSdaUvUpgr5sjhOopkdOEKVTO19yY
         kyRILgbxoxtvrY454TVWfXuqGW3FfvGoacfFOhuyYsiQx2b4H7QxLhfvfMsWungxNPRG
         ZE7BhqdG7tD8+ziBpo0vsQMLpCAjiPg3VFAWoHaQjgo0+1K/oNlXVfQBr0YlZ58Lzvuw
         vEeBm06iMzJhoCxNNRneU9/5123MAUunpjpuIrELpzyQsh+nbDOpg2iB13VDf+bevWqG
         tz0r9lnSxPl0W+s3JGb6/i1Vs39rrcgsWDgUFlDO8nQ24a9//E3yhPZVmpVU8QNpNqMJ
         WL1g==
X-Forwarded-Encrypted: i=1; AL+hErEcCvu32xrpqNmRr818KyE6AHK+UxxZc3WivpmhB0VONk1zmvj2tyipXXKXcDlfLaII9a7cw4A0P9g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Vpi8ezBcRYiwu5tZCh7PgY17DapcabXZYzNZZaH9BhYRWelXE
	maUYDr+fTyQ0R75JzjIlS7rkCE+u2pkWhwsNG68qJGs4kud6HfkZ5iOQ2+0r5GYslLdlMJBqxzO
	pVUN3i4+NIpWumdvkNP1Swz8E4g/AnCsskgc0shORLrf7rwU9AU1GLGJNB44x1xQ=
X-Gm-Gg: AZFdTZehcTpi5nwY4K+siHVBNJG0iJbK+y+kaXxU7eRkedJerlDSSSRqlKIB6xOe1Ad
	9FeC4tagAVwesDE3MqW9I4DHPJ4PADaR+2ficgbuTzPf3VSg91j1WrMxOpwh4bGVKwurp6hDhUD
	DuhGQtovlJCHJPhyKWxKRrSPblccyyzh5J5+MSiDrB0J/s0UZvf85XWGfo6ltwTnoXCiYA8CZOl
	kwh8kkgJtUGQ9zjS3dHtpn9OOnXOhwZqqfG4Y0jyAfcmgRI6pmeImC4rKQ68k5VtmgO8f25OCV0
	bI1m5PbywmZ4J7dXsMNOMvIfMV3jjKKE8WQUprT85zWUiGEraoto4F8TWEMaCEj30B1rQdePxrF
	VTAPI+EHVuEANUp8RDdTz4xSXV9NX9fxNvjoLBduxzC3vgwthyhBZX81DWK3gwLl66OXGjw==
X-Received: by 2002:a05:620a:2310:10b0:944:12fe:c8f1 with SMTP id af79cd13be357-949ba68ae5amr6451535485a.0.1796133252188;
        Tue, 01 Dec 2026 05:54:12 -0800 (PST)
X-Received: by 2002:a05:620a:2310:10b0:944:12fe:c8f1 with SMTP id af79cd13be357-949ba68ae5amr6451529385a.0.1796133251674;
        Tue, 01 Dec 2026 05:54:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8dc60sm1246436366b.34.2026.12.01.05.54.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:54:10 -0800 (PST)
Message-ID: <20d3cba5-74b2-44d1-8465-eacac6096394@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:54:07 +0100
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
Subject: Re: [PATCH v17 0/8] Add initial support for Qualcomm SM7250 SoC
To: Sreeshankar K <sreeshankar0910@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Petr Vorel <pvorel@suse.cz>
References: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfX3OQGa6LCJUJ1
 rQMM9/4t2QVseQa6wLDUcwD0CcK7lMkST9TGZ1UTNsjKNzmrLx8oKO9t+Pb9R3rTytS1v8CIFFp
 2DWTu0vFs/fzHAh+wqEsNNAXxfqN9kNXna2Gke5+FoZHy0XWWo1rvXw+chMsLsgtXSJD5eWd4NX
 khLv1qO6zjIqtVdffHKZF/pw4RAQWmIGOq359q74suWsNEvKAM4FWp0VdaEfaJlFS77ErRWQKk+
 cxxTQioLg/ExLuDaE9ZD6dzgyjkuOzRBob57K6o0zdSpNwqQ39/IdW/MUR14j+ko3SMZrgT5O4K
 4L9PA2QitBbHvzB9+BxH5LfxbMUEl16nBS7z0RdGPelWHJIo4GkzMVdGLKY6oPF13JEiv6Kp8UF
 lLcyVk6YEyXMu4QdZkDQhWKuPFNY46mVn3+EcINyteJg5VXBXZnqouMDHd0YY3Tjjd4Ka1K3d6h
 mUS4DON6+ZZpoRIRH6g==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0ed184 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=Qef4VJCfpaz8FoOcX3kA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfX1nv8KeKO7hGQ
 44nqX8Tna+EM/7pMpDH7uWB1W+Fh7aY90px4p05eQFHdlfrK7tK0W3tRHOcnRqjN/Zk2Ul5WCPa
 K4LJrskrQyBK7Wjk4TvkrlGygQ+R0tA=
X-Proofpoint-GUID: QhF1-7cPVebQKgugeeRasOhG1HI6K8yl
X-Proofpoint-ORIG-GUID: QhF1-7cPVebQKgugeeRasOhG1HI6K8yl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010055

On 12/1/26 2:51 PM, Sreeshankar K wrote:
> This patchset introduces foundational upstream support for the Qualcomm SM7250
> SoC (internally codenamed Lito).
> 
> SM7250 is an ARMv8.2-A platform manufactured on a 7nm process, featuring an
> octa-core Kryo 475 CPU configuration (1x Prime Cortex-A76, 1x Gold Cortex-A76,
> and 6x Silver Cortex-A55) and Adreno 620 GPU.
> 
> This patchset is organized as follows:
>> Document relevant device tree bindings (SoC ID, Kryo 475 CPUs, SCM, PDC,
> RPMh clocks/power domains, GCC and cpufreq hardware).
>> Add driver support for SM7250 in socinfo, rpmh-clk, rpmhpd, and GCC.
>> Add the base SoC DTSI (sm7250.dtsi) defining the cpus, PSCI,
> interrupt controllers, clock providers, power domains, and reserved memory.

Please slow down with the new revisions

Konrad
