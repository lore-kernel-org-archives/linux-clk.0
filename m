Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515271;
	b=Td3cZi96GGJdf6cqf6c3tvRjuBMc5lmCyYKreKeuGxojFSPMCLu3pzMFOfhhcv3DQl4P
	 44Q6eGjDF0FukpaUNvOv8G39w7CgD59IuAjM5wzR/cESpY6F2uGSm2H7WFWtD0tESN4E3
	 u1Rr1PiWSL6Fo7g6Id1an45YVj7c49NtfDsVOrF4BYrzQEZ0Q3EvBWXmxF7PfmhXiBxOI
	 LcyoKCuV5Fhk3+OedhuPvo8ArIV/0ZTZUzyJeprLrg8SqPPGbXwIG5yHjvnAaI8mqktqJ
	 nwlVH2juGx+/kIJbwyEj6gm7NGdunQwCT7wHa1i65iFhyifc+Yv0hyUEKDl9znwwRXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515271;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=38GYWbRUmxnwuAq1s6kUbtm3VEjnOknysimWuyH2Q+E=;
	b=NGAfftwbOdKIXqTx1PMO+amjHrcpOEiJ4CoTBGU3K0VFrIdjjCEkj4V5SHobfwJqEyx/
	 C6DHFLv0uUwuB9iGlxnTSK2FNSKHH4+2gVUWmQeLLEvxpqNyC3iu8yFX0qzO1avVJd1x0
	 yp6jjtFiyRfBHEX7XvcxnY6T1XQJ/SyRX3bLdK281AivbQ6T/QpXzVM8m6SGdlL21iRb2
	 cPB/ekMuHNalQQajXfehfhybKpBRcTb8301ETaSDNpcv6a9ePdpQScZJ00CytHNMCwDQw
	 LP9kNS/dY65kqDpwUqw1I3YyvUugVmZN3jSUkvtjizg88x3UHjmL0dBd3Mja/LrhMnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R0vJRbCa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bbMpB3Ql;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B94606A32C
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B94606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R0vJRbCa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bbMpB3Ql
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQM0Y1322285
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:47:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=38GYWbRUmxnwuAq1s6kUbtm3
	VEjnOknysimWuyH2Q+E=; b=R0vJRbCaPPPT0YQizLzRxJlwLUfdmvJrk8/PSzn3
	j3L8pOgt4zH8NQdQAFEv822GpTEaMeSGHq1l6nMfDlfdyO6j4akk95FIqY3sgeOZ
	E7jgiW7g/HdG5timHXJY6pcL92ntu89QLqa91b6VX0hW+HzA1qLnMqjaDG6bntU/
	0cFgoDfFF8ImOhJOeg1eV9LpvhFuX9leMbfOzmA0vgerV0LMFluaQAmCqIA3MXhG
	tBAo97zUbHGIqknta1/oTyC13GS2tJulQztc+2xOGCmnn+nWMx8icxo/EV7czcEN
	8kDO/c8PvNBdJ7HF/cyXtv9OCSKxV2RGcUMFi+WTFOOG/w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvegygh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:47:49 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b0b5cdadfso172929185a.1
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 05:47:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515268; x=1798120068; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=38GYWbRUmxnwuAq1s6kUbtm3VEjnOknysimWuyH2Q+E=;
        b=bbMpB3QlDb54Or9kB8zL0aTDbbx44NyXJBM1bxW7jTZU4TiWnilXzR6taFwstGTl/0
         CExNoNpeIs0FI1tb8eDh6Arq/F0wvbVEunyy92NXv6TDGnrPRSjNecsjrhboEh9PIAzn
         lMwgQdpiJrcMO4KtLD5pASW3k1Tldd0NxNn5n+r3tKEQ8CSXe+w8rQ6rFJDcmnPNPnNB
         SCnzYJ/g3Rj4g47pXI15CzDPF93kA6XNcWugdOQldJz4f4mtOCLj8aS0kK6AGvGu0T0W
         x/xQaM0tHnVkDcx6y0W4yI8/zhv/Y265iwJsCFQbztF8FArKInUVHpw8t32pDBp+3r68
         69Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515268; x=1798120068;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=38GYWbRUmxnwuAq1s6kUbtm3VEjnOknysimWuyH2Q+E=;
        b=E4Mw/wT+G/cu2zS05VWjYNTNHKjE1FEAQP/+VUuw59gTsenHmG0VG4h2RlW1s+l3pa
         IzVseHS93WEb9sTfd4z28EyEdfQD+0aQMZlNNadLXqNGtdgg5HKCnRZCdjqtXStfPZW8
         Yz6fi+P/ck4o2WA2gb54d25uuKph+60RbkWfPpYCx53occGpsRcvgWJUpL7Y7wFAophc
         pacA3KNF4l6gbc72ujlYO8v5m4mZXNlcjm14wKlaYSZR6RCl2KC/Qt9KSQltsRRajYQ3
         SCJapx4u3ebKQmBdLWtyPFQHoj3cznvBZi1fnL/ZOKJTiCyLgXZ3B+dUe6wFSBuMJbJp
         ao9Q==
X-Forwarded-Encrypted: i=1; AL+hErGCqOQldj+kggPm1zLHUPdbMG0+wVjvrPQIBPCjhLuZBhb7O7n22sd3snEj5cXbtTIThaJ1usotDRs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhVMCuAEQX8Ba0/w6UZq7tjqrDMl2HgVqb/QyRN9nvH7LzwbsI
	fGTCE72+7dKtYzV9MIwvWgmqii6ymtsC0rurL4Bdo/fXjT3yeXZ30x/vDzkNzBg6IJJc8XokFmC
	JfoysaOBcCNJofBjeV1azzChdC1wMhNICL/lyjvkhQvNt+8X+H1xWXiWyGbCKZmA=
X-Gm-Gg: AZFdTZdJ/ts9O2SqtkNwML5Rh90a+j176cAhijRz/8opL9iKlB6bgpg5Pg+hKDLhd3H
	ATAJCWZLrSrGgKg8n4fl1IaVWFz0ubPNRgKS/3la2/aUYdumyH8OiX/wJet1rnXfhdYWY16hBiQ
	kwbab+QQVZmnAjUaNlZNaUh6qwOsR56/oaG60HoxbNX25fxRvY8BnXdBhGBfEQRadgqgzy3wcg/
	FhyE75nnO1OwzRPftYaRiH5CsXEcZtdLNWYaVCkMh0Qcae+chNCrFNkxveSSHKAni1xKtbWVAJm
	czc509DD9hBmxXHfVpB0DhxvpO9wacHt0/Qa5moEdikbpLKE+WDrPBnLdTh+uOGyvNlfYKFEWoF
	JHV8V34GfMm2GW/X16sN+EG5q8wVpMXN/pvMvAg6asGYCTYUlVCj8vyN+8PZbHk4Enp838FVDz3
	eK
X-Received: by 2002:a05:620a:179f:b0:949:b99e:1d6f with SMTP id af79cd13be357-94e664122abmr634926485a.0.1797515268444;
        Thu, 17 Dec 2026 05:47:48 -0800 (PST)
X-Received: by 2002:a05:620a:179f:b0:949:b99e:1d6f with SMTP id af79cd13be357-94e664122abmr634920285a.0.1797515267844;
        Thu, 17 Dec 2026 05:47:47 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm220304595e9.3.2026.12.17.05.47.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:47:47 -0800 (PST)
Date: Thu, 17 Dec 2026 15:47:45 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
Subject: Re: [PATCH 5/7] clk: qcom: mmcc-msm8996: enable runtime PM
Message-ID: <fqp4vyb3yl5hzsho7hxjailoa4nywr6eefozcba2n7ec2tes4p@7adhw6te7j5r>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
 <20261217-fix-8996-venus-v1-5-f84dc98cad59@oss.qualcomm.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-fix-8996-venus-v1-5-f84dc98cad59@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX3sLhzcLwlnnu
 PtXtIE/YpUOzNLCMapLTUfHcujExpPzfi22ZjbuzRYkrbsOdTgSS9ppis2ytyLwl55XdVo1tXB4
 6R/TS5g6flAiP58OGvQWO6FS2uk8tEY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX5FFmD/tjOhqK
 IoO1F3WB7DAjn4FFBBo6FDlLwRaitrTg9Q4hdi2Iq9PG9qSV2UBrPJz0G1o6IsjR0wA0vwhI4mj
 +N45Qy2gukusPAmQTDsuNQxDmBpyilP1XJSRnBxjVO5AKUq/9tplWlyFrb0RS4TTDuQH/Hxxx+N
 tYTw/xw43w7weWojjjxukiGFSuvngotLPXbDh9XcdQKVybShM8rE25yM11nNHNJg2P6q07zJ5F1
 kSAiDAnFPGcyA/9fHZZo45z3khHbZjtgm7LCk/PERAmraiHJmL6JZwx7/MOdijFgaHU/X3SNsCs
 xLVfX7UOt9KDLgoV4RJfadXWxTRqhn/HqZT7xpSbywO2TjRGItYIMWTnmM1nptkV0R4Ie+N4qTK
 Rhv2yCDrwrQoGBwCbGWFfAOkQgtNSn5AcI9piWQwd/l8wP9mreAmgweh8ZYOZ3PEpmR5vdSB+1+
 LjZ9peaOAdshXwgz3PQ==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23e805 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Y0N--b1nxQ2MQVehcAEA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: 6ACHzcDJF1yQrWu8FL36DN-UpCT-62We
X-Proofpoint-ORIG-GUID: 6ACHzcDJF1yQrWu8FL36DN-UpCT-62We
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

On 26-12-17 15:35:26, Dmitry Baryshkov wrote:
> A performance state the video codec asks for travels up from VENUS_GDSC
> through MMAGIC_VIDEO_GDSC to the power domain of the MMSS clock
> controller, but the controller does not use runtime PM, so it never
> holds that domain itself and the vote does not reach the CX rail.
> 
> Enable runtime PM for it, like the newer Qualcomm clock controllers.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
