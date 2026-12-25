Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176595;
	b=mPpe3uQHTkku5s1DwEx13x7uk5tOm81V9SNl1YJaRwlwMpO+PzkEgTLy9xVufLhvB6Il
	 84TvL0RK13OUM4t2RBfPambN7X91nCrWakGqyBC/XkLDvP3cnb6JOilu+IKHU9E4crQAx
	 cS/6NzCSbI8Qr2jXBQZ6lRJMy9dqM9Dr7Ct7rWxH1em0JMqkqwR7PU+XzxIJf3n1QyI7R
	 hvVAyPk/lz9Z0F6NEsAe85qOuaoJeNl7XYoo524T5+n3BfobewML7cwPwQIObN3oyFUj4
	 S/xRD/WTdQlxwYXiAOwgYjfmDcPEgbEqRalKlBeczHEoLo4ZPOZeuahnZFkarHa7Frg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176595;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XaNMq2YeudOTWHf4wQJKiFl73vwEQber8qYuiM8lE9A=;
	b=Cl91bu6UiPDQzIgqY6fUysi7KkZuD9dGmC5T/2aqnrDrF2bfu8CjdsRvu4CZwv5vFxHJ
	 A+IRch+Rpoae28gNUGuFgqDqYhfBXmGYG8hjjhVWdbbpOQSaOPNnmypd+Edr1YW2EqUje
	 m87T3pzpFmJBVBFscF/XWbhPT0581a3YqrqDPs2udn81PpTjcJSWgv+Pyw2V8PvbXJzPo
	 tA3sPAaERUX5xgbxKUCqptyy7//fR4tDoS2PyR4XwrANrgBm1Sm11jw9hRXquscDspJoe
	 oI6mW+/J7cganhRtEO5b0CIAURONiv8TS+pDsjMhS9TsCiAlJXiMmyD9Fw9CBWGBzCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GuqCfgHz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ki1HyZwC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 764AF606A322
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 05:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 764AF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GuqCfgHz;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ki1HyZwC
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP41N0w1497354
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 05:29:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=XaNMq2YeudOTWHf4wQJKiFl73vwEQber8qYuiM8lE9A=; b=Gu
	qCfgHz1DnajqOLCo5oBM4nDA7RsZUJYBbnmlclsVopeS1zAcza7A0h0ZZl7Kqk78
	na9LRk2LaMyczbATnaKFhfO8Eor2uQiUDRLC2d5RRKIW7xNSv4Vib+72hWyNwBtl
	uRoyMNGQbtBOiAV2bhDj5Rp7puSYbsYGE397sRgjYtCzR9ii+LIuGU8JOQ249Drj
	qGuqlKnTjSdZ98HHGguYBcsYh92xcxiunFCQi1T6OcAaRsdZu+f3IJOa9VTR3px8
	WiFahqXslcPaoldCjXdTPMBWjhrs7Sm8YE0ybloqxq03l8nHHu5aoFtY0KuUNQMU
	3C44ylp2MXAT667DXQ8Q==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js992s2md-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 05:29:54 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-68203cb4641so4971071d50.2
        for <linux-clk@vger.kernel.org>; Thu, 24 Dec 2026 21:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798176594; x=1798781394; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XaNMq2YeudOTWHf4wQJKiFl73vwEQber8qYuiM8lE9A=;
        b=ki1HyZwCwTxvQD5wl9wois+1AvlqvcbyVVRRsd0GG+dlJz2AV0kpd/6Yh3uVEZ3/T4
         FtntRrgIUexyphw0c9wOUzPABM9jvWQoVQ8P2uy4KtJEcu9bqGZgu71T/v+X1xnMx0sH
         DejJVXdzQQpGia+T/WX5RQ4Pj7iEdR1L7hWUY34Q5zGrZcJp+eE9y30+ldE+YAOJUt41
         5CLw8B/D4dXBiNcq9s1jrR/6gp5ZyuUn63BKk6bAaj63bhCHRugeyBlg16RUoC5Y7/Ux
         8Dj9Kwk394SGjwcHiKv4TAxEEr74j92VasXpL2l9P4WgaipMtlZ/RgtDx32o2NElX782
         KOWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798176594; x=1798781394;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XaNMq2YeudOTWHf4wQJKiFl73vwEQber8qYuiM8lE9A=;
        b=sH1pHSNdVwNp3eKZtwjD13MC+X/VVJosHHN5xIV4W+jeljQrCpr1KLFd/mx9ArYlZw
         g2AFW/o94hO+kg4Ci43DU/6tmlM6espvt1Jz/Cw1rYwXgbmXC07hVDJH9hM8q/AyFOvf
         xxzzCIBsuNXnuiAbXYz1aVg1FkoVchQ4yZOh/txLGcMFJ/5NKjVlGICEFXePes8fbuKb
         R8KUfk8d0WbEk/iP23IxhxRqBqKilXYYXxpLA7CKZWESJsA6nVxNNpInmamHD1ehmmuN
         sx/SxsC/aH9TCzAPBQYL0SwvgpB5aM5Qd6A4qqWVbaw2UkwFfRVxoYklk4MiCrDhFbbq
         HG8w==
X-Forwarded-Encrypted: i=1; AL+hErFv18NpPtmi3kCPFP/UCLNRADHH0RJhxDhmIIKvP+S6SBfIPEY7ysK7EXaAQt5T24P1St+rrsdfbqE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOn+dDA5uDfM/4nK6IWqiOajLKc7P0miToyHbEA8q5SIk+9Uez
	E8SKowM2EsqDC4bjrnzKINwPyVyTKmyZyGH2QDG8NDBptBoPB2mTMmmDz3rkHI2nw6SwebWmQZh
	mH8gIcINOrU7KAqVMd5L0provCmSx41cg7TkFmHoEMnNhfoy4doRJ3DIqr1+L4M4=
X-Gm-Gg: AZFdTZdqE+o1W1JQ5YWjpX+JxMGIvfMURlHwEA9CN+0t/ut5O0GugXRI07u8dw27+CA
	cwEGGraAqx0dFrpqy2AOeNOxRUrvT1vW3dGAfJSbuWmtTk8HkwQ1QKXrPxQ7EA6dY6sOIyPO3G5
	XOfP9A0PSA3vzjU+SkGovWwlJg8gRNmt9Kvc2saoc/NZoFRneWR0D8jzOZpl3k1KDp4URjhMNrz
	rmvqS8MagLweJ+gToC6LT5VPf3/E/xrNINLIwU4nWFYLXHc7zbZ0lgBj6kXzLsqMJwN+awiRl/g
	8wYiRLUTy6lCQxYLPWHYgEfvaWeQefsahpL4JEgf1qszfd9yFqrWyYhNKB+o2HrCgB+ciOCaFZ8
	8vNzj7gtI3z2ia9OIbYY/Jyp9yweO2PRub0XFgJp8tDRKwn5dINLMokBdX6koKzTgA5H/IBNx/t
	j3LDmCOhk1vxCQEQ26rXnyzDvuhhQllxmfwoHCFUy8w/z/eCM2USbMlqA=
X-Received: by 2002:a05:690e:12cd:b0:682:418:4207 with SMTP id 956f58d0204a3-6820eb44feemr4095912d50.51.1798176593625;
        Thu, 24 Dec 2026 21:29:53 -0800 (PST)
X-Received: by 2002:a05:690e:12cd:b0:682:418:4207 with SMTP id 956f58d0204a3-6820eb44feemr4095898d50.51.1798176593046;
        Thu, 24 Dec 2026 21:29:53 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681ee1bb648sm7097036d50.12.2026.12.24.21.29.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:29:52 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 16/17] arm64: dts: qcom: maili: Add GPU cooling
In-Reply-To: <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com> <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 00:29:49 -0500
Message-ID: <179817658984.88008.7536500238491000394@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: yo0-voyNRlB06zoX5anJb3H8_8P0Ccpz
X-Authority-Analysis: v=2.4 cv=cdtHPXDM c=1 sm=1 tr=0 ts=6b2dff52 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=6jbKIeu7AAAA:8
 a=EUspDBNiAAAA:8 a=fR5yhG-y66bDnAyuGj4A:9 a=Epx66wHExT0cjJnnR-oj:22
 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAyMSBTYWx0ZWRfX/g0yFZkOp7qX
 tzUaxnrM65UpX3BIkNuH/9tV2TPpjyL/Z1vRBOhirO93AfXHeehCtxfwa8rhPeSRKSA9Wj/ITPF
 wb7W3bcO2p26KnSYWc/YIj+PKbmvrIY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAyMSBTYWx0ZWRfX4WDHX7V34uEa
 nPofSywyMGFGCkmB8Ju7HDnAMxMOHURH4y4dnt3uHIZp637/gez0mavhkYnMAUh/t8TuVdU7Nin
 tKMxIvtT+4HG1eUlxy4i29omBUDegrC0zTXAKju66cGzFy/eEOazaIZliUsOw57+N/QZvyouPZo
 UImMVe2L4FXp0BJ1Q22BdrNPZBwSbNQh5miQ28uXAZjZAR+eXUBLEo8qTRwtQy1uNs6e8ZdFY2b
 eBMvQZHSJT1i+B5Pi3bJzvdZPb64mknyT+KimT8Phwt6WCHdwFUx7FuuVwQTPYpL9DnGhJte3Fu
 0ecKPXwext8P3uE0xoFd2jaa1lX24AGwGNsDQDDKhOxGRRJ8LiMddYbXEH7DbsszG4fH+vUvVAP
 zhTSIvc1yvLlToCCyw3RhloFbnbwG+aczkbwF+evutLaaPXdRjbfGl5gh5VZModTTyygzfBbPRs
 ozX2/aLtyHPP1Ip/NcA==
X-Proofpoint-GUID: yo0-voyNRlB06zoX5anJb3H8_8P0Ccpz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0
 phishscore=0 clxscore=1011 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250021
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

On Tue, Dec 15, 2026 at 07:00:41PM +0530, Akhil P Oommen wrote:
> [...]
> Unlike the CPU, the GPU does not throttle its speed
> automatically when it reaches high temperatures.

Without this the Maili MTP shuts down under GPU load [1], with it the
GPU throttles and the board stays up [2].

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>

[1] https://lava.infra.foundries.io/scheduler/job/749763#L24303
[2] https://lava.infra.foundries.io/scheduler/job/750723#L2885
