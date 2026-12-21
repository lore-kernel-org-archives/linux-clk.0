Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848505;
	b=fN5rV1vAbM4ZFptlbSISvYI3ZuzlgyKyAAQIa1l84M6suv18KmVvC4ralDiRIbdBVYr9
	 J9hy0UI4jc2J3CjMIy8DGkSrMY9gv5gBCk4QTCeVbyJ4LgmDiiJEdsmfqLp88AgZZuRVS
	 xfvjyYBfvb7zVwCvNN3eZZ82bfHr6bxccQwAm32fZ+YUA+7HEDioc656dtPSCJFbgrYX6
	 KJtj5OJ0WbWj5Qpix6AO+Wdq8Ec4ADkK6zi5+bIvxnB/U3N6kydEbR4TpPOpEumrZDgHZ
	 YXXzKdSTfptkBcXR3LWlLAi2USFUupd139gENbMGx/K48o6Z5FAlRoKAmQ5DueYVBfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848505;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=++xfCjnby+gpnhi9+40kIYLOM1vqyIEKy2VpjfzA8Tc=;
	b=ckySBVkDDiNVJrbOeZleU5PRQHBulTdHQzaBKIfU8OApf9jhFVDpEFxgn9Zw1z3e++xs
	 ocuO1SLabd/r8w/zNjZnhSTYcLWyP7vEZNME2VFgz3B6tnCvvOeziFHR3LQbwdbqsy6rH
	 fvJ/Uryul16ipR0LuZi/1PmGjwKyqlXfJ32Gyi0vxKJUS9+qGBVzAGCglv3h/dhkmtmlA
	 83VHvf4kY3ZWl0M2UTI/w6OGbXcpvtNOcSrnRS3fywTMKosUZV341B+8tKxox9D4a9Ck2
	 nbLcQ+kp/kag7bE44sCFN6uCcsSpY7N6ufciX06C3v7cc/YZW1fI1LNbsl/wgNuJNlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NaT4ZKP0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KAN1xHP1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215D1606A334
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 10:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 215D1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NaT4ZKP0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KAN1xHP1
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9ngQh2695711
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 10:21:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	++xfCjnby+gpnhi9+40kIYLOM1vqyIEKy2VpjfzA8Tc=; b=NaT4ZKP0nM6hb/ab
	KkcRrDX3qHtUMkPWOQ3fsCF4FEJ8Ktmb+Co3hFLSY/Q4c35cxJdr0XV/HTshG4Tj
	aHBM/LVgT/rTk9pnNq0Oo7SmxBNcfbn2sBbnOSwZ9huiF7jNlFo+PW+iHc1kI8zm
	NLze0f7LbzKyevkzjWlxq0ceGpYZFv3QKumy1V6MhrbD9poq5QK6CD6eXtAgAI8v
	apYZW5Km3w9p7e+BTRsr3wQMhvNjpZxuzJJOH3HWSK9rTQXpKRTNF3SGxL4JSNPW
	BK1LIdxcNiny59X+W0hedCURukoOxOtxaGnCa0Ov7PJsVBKEGQfM3YjBrPHZqG7j
	/4u85w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jrsef-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 10:21:44 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9533f80dad2so10516585a.0
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 02:21:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848503; x=1798453303; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=++xfCjnby+gpnhi9+40kIYLOM1vqyIEKy2VpjfzA8Tc=;
        b=KAN1xHP1Ny+8x1L3Rr0lsWCjcNxehT5d5zVG9vaO7qMviswWzXdqnwC6qtYma8yATD
         4olY5okK0JAjNMGg3McySD+ZY8/1PcCwbrKlPQUSYIo4wFhDyS7WcrnGyDeh2bDCvtNc
         GPHkpC8/eMelMwd2Uv0NgVKB4Iyy5YDYcoJ2+1hbAXhVsZYOrQQz8OqpvxEJwH2wmpar
         BeF4gg4Mz3XJ/XQlvG7RwfwmRSdRDh/cw+I6WJH/EtHNkMSljvabPyaOp/StCELrRCfX
         CfoBcDMNCQNw5NTqlq2aF7V+QMgVFuFFG/e8WQAAcP2o8gCsVeqjhqxZigLxe/bvToWD
         DrHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848503; x=1798453303;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=++xfCjnby+gpnhi9+40kIYLOM1vqyIEKy2VpjfzA8Tc=;
        b=uLjvlJxfuY/SDdroRNDs5YOXZvlhpWCs9b4eiBeK5Tpv3WlN2OU5dMzzlP+P4zo0yw
         j8ZoB7jsm9rYlLQCD91PPvjNVTm2ZXClyxR+BKwzxISFPQYCPIVZOhpill7xRai71QRi
         nfblw2uTw/6IGYIb9cefSY2AMneGWarlJ/kuKeYSoO7JSXdg3u7KvOX3ed3TVdhTP/lM
         OCqwFGi/M0N8yknyCmY8MYc0q5vOIGIUU2NAvb4qJGjJkYbWCQVRFmWrd5mIV3bsnROM
         N/TcRnUR0/JWn/SliWDxutNXrLxJ/5R9l6wDxbiJbA92cN7zV0J8pjnJdIQxDOEniWEv
         9K9Q==
X-Forwarded-Encrypted: i=1; AL+hErEKeYYqSjt8Wsavov4L85Di6wfOxns31Q0Rfm+YVj0nzvTw8PGncxlbKfAuxV8BCw8VMV9u5xankdQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXJdIOT+waSuRfrv/Hm6wyHqTTcN1Wydz9BwM4UlLcSRHniOL2
	9m3fc/e7JS3Oijeto8kjJpBeD48PsiLiv/CR8w4otrjNG79pDivw41Cu7qAVEjZA3lxXUUnbAVP
	fmDq5VtgKl3lPLmFIzquYITUj2pTH/4XkBQy+PwuwiVF+iz2ZKR7Xbt0r/167wmw=
X-Gm-Gg: AZFdTZdCA+a+1TwSLPzUkehH1ohnMbJG51b3KNPft4Htimr/SQxxBnvKnv+Tn6g966E
	N0EF67s8J669DZbo2/LWN7Q0d6XGhK163LuZDUxtoK6zZw+itjW1hQoLNQz1NapqvM7NkZT5qsL
	nNAXJABoJ5UDl4WC9VvKqDhJF7lDi/xWJHXUAHnylaPgqCw9ggt+hPTUkfEOsFAYTIAN/mH46z3
	scUVh28YwiAi0wDp1Vz+IaG0tetBzxbR8IOltfeq/ckuhk1zuk0m/hw/IQvt6LsjzFsALwwpyWR
	kMjuPr/+sj9qO9ARziSed6mDIIoZiGUYmpPrm2d3zVI7XbReTaCeZm75Btdxs/krunRULFHfphb
	fzohvioT4UvVsjgFSVEi70Ej5hMJ6fWY6ZLXHmaT2PlGESvaCLioQlodXBik2Hv95xn1hZ9MtMR
	oNtZm8Vw==
X-Received: by 2002:ac8:7653:0:b0:55c:c4:1f20 with SMTP id d75a77b69052e-5606a52326fmr119238661cf.4.1797848503341;
        Mon, 21 Dec 2026 02:21:43 -0800 (PST)
X-Received: by 2002:ac8:7653:0:b0:55c:c4:1f20 with SMTP id d75a77b69052e-5606a52326fmr119238341cf.4.1797848502814;
        Mon, 21 Dec 2026 02:21:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f292csm166692866b.31.2026.12.21.02.21.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:21:41 -0800 (PST)
Message-ID: <11911f3c-15e3-4e1b-b643-aaaad522da86@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:21:39 +0100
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
Subject: Re: [PATCH v2 3/9] media: venus: lower the subcore clocks before the
 core clock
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
 <20261219-fix-8996-venus-v2-3-ad8a4f82ac14@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-3-ad8a4f82ac14@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: QOXITb52fjIOc0fZk7jrBm2YKf7_XL76
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX3o8yKIvNZzmN
 tAL9UgGKFs3ZZzT3LbhHHabdwhby69+X5W8mtukZ8AJgnJCzb459PJztq80mcQ73EVqpD1XFRPz
 V9pebBWgaUq+o4Ejpnu0DkebIT3Lkz0=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28fdb8 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=VyDapPC-cjC9BGaOTyUA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: QOXITb52fjIOc0fZk7jrBm2YKf7_XL76
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfXyCknHuK+na9b
 HhFpQjK5xIX9VLL2r6IDFaltTv80MWcMFk+zb9aqZIfZsBELDI7UbHZJ6B55UV4nXiEBqTJ1mL/
 d47asRgkmW98kpKRjOt4w2u/w+njwtGmYxPxxgwncbcpSuDrj9VOKx/ZF1R6kxz7lce1sxO2iMT
 qDb4s2hIo6q5ZZmf/EDt51PyBJkAmV708dE8tSAUOICRSjGLz8xiiY4EApE4AlimAbgl9YgRPjP
 PPSGlLccnALkoOOTF3Mjj+s6mmkHQeXE83PDU05owycbSsM9jZ4BnvbouYJ0+ZpC7PuLRSyfdVa
 lv+zt1dJV8pXDgS8TXgjLmnmWoxc3me6WF8qQYlwwRGYfs8dVIVJi28XhCH3ldXRo5wSgh4OOGf
 3ayMJQV/aC1EZsU7S+ZTcrZA647eA/wuAcCZ61yU9POOVp96HCpDvOwBtF7tFQJD8keZAZP4INH
 qWqe8w75sH17eibe73w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210027

On 12/19/26 12:13 PM, Dmitry Baryshkov wrote:
> On MSM8996 the two video subcore clocks are generated by RCGs of their
> own and run at the same rate as the venus core clock. core_clks_set_rate()
> sets the core clock through dev_pm_opp_set_rate() first and the subcore
> clocks afterwards. Once the core clock rate also selects a CX corner
> through the OPP table, scaling down drops the corner before the subcores
> are slowed down, leaving them at the old rate on a voltage meant for the
> new one until their clk_set_rate() calls complete.
> 
> When lowering the rate, set the subcore clocks first and the core clock,
> together with its corner, last. When raising it, keep the current order,
> so that the corner goes up before any clock speeds up.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Sashiko has concerns

Konrad
