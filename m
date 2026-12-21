Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848802;
	b=E2puII4rvYk1tAFiTJ15S5RKMnH3Ns5/0PxBHUo+xnDO8weHwbtfufWsOU0ZJd4toxvN
	 ZRyFlIJbPwCdStbdFmp/+TjLCCk/xemYmY+kdLDoitK8eG0D3LvFGcVLxoIXntt816Cv+
	 Op6mWFOqqz5Lef0/Jhe6kIoRpRDCpwpQ8OtfOX7Ut1TdMi3pUeQCgN7lVxUDA1peLXMMy
	 7L+Br244ujGFJFTJTup9Fs3D/45frYKaEc6lVdsmHV+IYgdWdz+mML9h/7rBkRPvl/a41
	 qZJozEifb4bF5Gf918LBqHgtTfYaex4nY4paCXoG9B1rWl6Yi2ItfSmq9V7FDOHb3Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rJsdOQvB8/QWLE6snes6Ei4t5pEN7TiF/6YrSAGQsrM=;
	b=OnREoezMU4Fs7yung9knAEDKExAgq2oHprdfxCAgy/3lGvtXb/vgQMiuHLM5vnthDrya
	 XSxW6G0yB6RxcWdPzjLjrrRBngvKz31VpGLz4yroWglKbGWlibWD0rW8dAdjL62eQ/j2H
	 l3szSfVwfcpQhSZws4hAw4x+YTF6cdSCcDcM4mjWEf1Wb/CV7U4m0zQEPc4IK4GbO6Jhu
	 BXSngELCP7C10d2NPHCqr/bH1zryYCQBKbdv17HS7HEqOOLTTEfRf+kAQDPLIulg3J1YA
	 8E0rlEl0vXG5Yc6icO4y1D12/tqOdjYKXUqtSQtkhKdoKvSnvxp5BCXFfDoVyN6hpvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dED6vbwu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FsLSZqRM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86350606A335
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 10:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86350606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dED6vbwu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FsLSZqRM
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nb5o3015877
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 10:26:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rJsdOQvB8/QWLE6snes6Ei4t5pEN7TiF/6YrSAGQsrM=; b=dED6vbwuQysv878o
	26f8dZg97mgaivbw36c0ir5ShgVbuOALlT5mJYoJ3kRqjw62Vgw3MLXu9wjH0bnu
	mXGWScnDvS2uQVYpoyB8MPcHW8IIYauIKPbOccTAotwGGAw9/H6P5kB6PvKyMzYG
	CObR+v5LxRGJjwQ3PICOWvqe1PVDnr60YlAdfbxxc/1xjT6iUoqpWwUHtciJMxa4
	1IOSJYMT/9v8kQOBgsJsp3nhYXbirrCn6MuX9oakzcY9voBkppIlw888WQtCheP3
	pv9G2MgphswS2hrupn5P4CQv4fziiZZennjbAYPzbH+SKTZmMD9BM/A61Fy2pnPP
	OCquDg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy188tes-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 10:26:41 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9537116a6dfso39596785a.3
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 02:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848801; x=1798453601; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rJsdOQvB8/QWLE6snes6Ei4t5pEN7TiF/6YrSAGQsrM=;
        b=FsLSZqRM7s31kGLnYMKqCfDZbw8b2FvWlDeLjiQhDsd91jcXoE1/cRzXR6otH8mk9C
         SbR0sMWuPtbsYrzcbioiVCqTmj2/pPZ3I5vJRjBNnxVhlL4OO0Mc8uTxLgCVr7N3Qbdv
         AIjEhTJNt+ntq8diZvK7soknNmr+3eZC+LtYxpJwCHPt4jwfKnB8mx33dSoikRFzO8qi
         M9CCiAB1RNeQ+r3TKAOJmw/xSyXutx+XbqaVwU43Ef29G9mIITciXmx2FJE/UuBiAAJ+
         dynta0qh13tyZNuiyrKX5QhdFpyZdvUtMNb7N2754kphq5eEm5AcEa4IzXoHElsoyiR8
         2SFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848801; x=1798453601;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJsdOQvB8/QWLE6snes6Ei4t5pEN7TiF/6YrSAGQsrM=;
        b=svKaSh8+UcrYZek2nJhnQzMxuXfjX/voU/Zub6J1vtUvdgziGZV79f8Ep+QG9gO5bP
         3ZhClrKVzUtAbOQS987FQYL/mqaJdkvzGjkuFeFbqTA9XZM1scfeAn8OsD2QrGB7Qsdk
         rqOZkJJ51My/RdsPBdlaS2EUI+a7pqwkFF0W9hbZ1Zs2E6ykKVhJOQ1ljL/mGt+HlEcb
         iHrNprkDWA92mdEFiZr6LLjOVvJC1zVi7shzZJ5nzTYOUwwzU/7Cny8OjXFkdv0mX1lo
         EVozwubodVhwe4T+A1rM1y2QKnMwgBHxiNepZTWCY2njpWaXlngBJfe67CKhL4rwn3WV
         O/rg==
X-Forwarded-Encrypted: i=1; AL+hErFBmp6+MPBBMU/T1gi9NkcE8nJV7IfrZUx6szbZEpSxwOr9yRXLSeboLszqREt4XMUmh092rFyVxIY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtQWza6TxWk7aNn8Cb9LFHKfFo1sAYpOsiQCbNzPp2QMdBa8A7
	K36g2eTtG9kg932+QwMmDVw5f1dW48LRdqfZum6206vG6K2ojWu+dIPmIAzuStOf2T7EaoPgqkF
	shNpnFzH7n0p9eYms2h239IpKPtfquebM2jWNf4US4i6nFx4dZaY+sDHmZfeVSVw=
X-Gm-Gg: AZFdTZed/m5CvJ0Nq3nMRFjSPCY0qX3W5SF8Xdy7HEhTLBLrrUhUZ4UMh4qdqfVcXDU
	Z2hMtlhPnX9YBo/ZABXV3h/7Rs02puKmjbYU8pphwUC+JRHEyHSeFPV3QD8uzROx8IyvbKkb6dY
	ygIr3XDUd9A3Tg4NejDOWy4q2IFL9RqjvzTzFeD93uM5gGtI6wMAr2r585h3zx/P4Sy2OJMtI44
	qbS2n5M8z+vczxfJHTBJJEOsiqJG3EB1U+Mou6ASvvr38k8l41AgCd10mEB1F4oSnLN5dBY9Yvh
	wg1ZzZR0li3XARgINLM8lW3bKFfZUyQEAGN7ZoX9QsqYioxiJ4wyxVsD3a2C1aDJHR5Mzh+L0Er
	0085XUgMM4uRTq5hW7iE4kypLpbwWIDSFvNGlXCwKkCCxX5i2wm7k2WhsBQENDJ2eUyedIYk6Be
	FJaW0K+A==
X-Received: by 2002:a05:622a:7bc9:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-5606a467ef5mr122281481cf.0.1797848800856;
        Mon, 21 Dec 2026 02:26:40 -0800 (PST)
X-Received: by 2002:a05:622a:7bc9:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-5606a467ef5mr122281251cf.0.1797848800370;
        Mon, 21 Dec 2026 02:26:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1c41a565bsm200789a12.21.2026.12.21.02.26.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:26:38 -0800 (PST)
Message-ID: <bd8ff62f-3bf7-4506-9bd5-553f2b9693c5@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:26:36 +0100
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
Subject: Re: [PATCH DNM v2 9/9] arm64: dts: qcom: msm8996: drop the assigned
 PLL rates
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
 <20261219-fix-8996-venus-v2-9-ad8a4f82ac14@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-9-ad8a4f82ac14@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 0rUgJHHaqCB_joXW6usICJDl14jz0RXb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX9tg3Yyt/puCT
 kb0pZcGMj5mHYPWNY/xJltNjeBM/H9hj8RNK5pxIcM6z99RDv9ZbRnnHdUOtatHqxY03PiZ0hLA
 zWobU8GszpDjNsFEMrLNTOQKwz58/VA=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b28fee1 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=rWradBSKijr3mg8Xr78A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 0rUgJHHaqCB_joXW6usICJDl14jz0RXb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfXwTUI6ifgz/rm
 +fmH/wAcZC4lPZN+kwXKls8thjFpa5HdHXaTNCxaZ9x+Pt54XZjT+nmygyTkilj2ic7xcxvm4lU
 nfSGvQ9W6k0+HIKg9ki9X4KqdbLSfypnqVhK2uKG93WyzQ5CHbK2LEDAY9dSpC851qXICPuKCq7
 z8IC7gBm3w7EuQGABVEHwVI50v8wF7LaXRyR8ezLkPWcGDlWrNeBi4N9XL6TgW75/+BPnu1FjaC
 NhzN6QcJh9cNqdbOGu2zFfGfRxjWqn1s9gD4HG+hllJDYk3IiRkhxtwOe6mBYb83S48I00fbAK9
 YaJrl77RPLoRPMcCQXQerHddDYB5v4GzgfxcuA2GxF6qn2OLZ6vx88XBOsNkvVMeoB5T4oijyen
 fH37Uz/ZjP7sFRu40knQmlo4raGci3kdIruJsZ0BXOSHpZykECjQakLK4oXNhcYsdTuFZh5h9S2
 zCJ8S+syfu/G7fk0fnQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210027

On 12/19/26 12:14 PM, Dmitry Baryshkov wrote:
> The MMCC driver programs its PLLs at probe now, at the rates the mmcc
> node assigns, and MMPLL1 is set up by the bootloader, so the
> assigned-clock-rates are no longer needed.
> 
> Not to be merged together with this series: the clock patch must land
> first, older kernels still depend on these assignments.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
