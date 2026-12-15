Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346635;
	b=Y4SMktZfn/Xri4sAPcLXRmFEwTUxEVi69GAmpfpIqFciBk/cYBvUsBcjdqAixsi5j45p
	 h8zTWqzZMi7Iz7vwDMyxyY7iA2nRQKRN6LAqYxI1bH37LjEMa6gsjRMBNeidi6O8spHkT
	 5s8BKGL2nDNpZzj1Llyrb6l62lfpRVrIzpZFFUQZ/zvd/tqUWCJD4Ts5l5V+SWqh/hhZo
	 nBnthTPcQXQMa8JrZHbNKsWDyhsGVExHfbCVysIqIpXTiG++zNIp6CMV76kzU16/xtaJl
	 t0UzVwXlEYGyH004h/4T0FEGks325z9iKtgujIJoBmuvE6FtFyht5L8jHoQHlRC6Wyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346635;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9Lee/hSAfavKEZVTKl+wY6Kizsv3YbUwjBDOgWzhiog=;
	b=d5uTfUIs7Tf4STccjewaGo9Wo9LKX7u7WA3taYpfNLXmLcgMW3IxJ2IZpjeSJ7imYe6h
	 zpwfCm8JPU1GzdZvEqCePadzjs5nzrTXKS7Ls0OF833yov7KPZ8sDNaznI+3GFyTI3oJD
	 r8x/EOG3tHz2uQYyeEGAmUygMsNyPLlAEpOKeD7pGaYRKp41bNBDWZ+V8WhqCPScwXTpt
	 AdLZIED7rGBx/QxBlp3oXCTMDg9Nd7xm1EQMyGIez/GTL0/4kjiciKSUiI0XXrM7PSPge
	 mpibX3Oy30py8XlZ5nvC8j6IVDu7Or5sepO+b4Sj0DXfIRi0sEQdFHFDp2t58kzFCBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ltw8I9Iv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F6UVRx5Z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39914606A681
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 14:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39914606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ltw8I9Iv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F6UVRx5Z
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1fuc867153
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 14:57:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9Lee/hSAfavKEZVTKl+wY6Kizsv3YbUwjBDOgWzhiog=; b=ltw8I9IvKvtnF9GM
	7LfdkZhk4MNJYuQFHPTQJrH91arjIoglEMxOYwSpbu3L2lbx4IiTS0Wd9xr3B/1W
	zxsYeVEWb1ZATkXdaFNHln/N5FxUrtSyP2jcKyDHVB0FjC4ZyWG7afSFQhkkK6uY
	08fMpjo7Nt8hU0X5pTDyZ2JNOkUK6R1uTI7a1yZPZ/Yj6Nl44yzhzNGQXv7SCiLF
	RojLRBQFft28cxI6pa5rtb8EYV28pkEgB3eVUzWRU2kkhKAoivEjO0vANB4aNi5a
	/mHHoQQzrTTTBQtqcsdqpWmwCWpCMxBpLzTWbdDQow2CxY5cGOQBkPsMfV+4EEcg
	u/K6QQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0adw9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 14:57:13 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55eac84f7b7so1796631cf.1
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 06:57:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797346632; x=1797951432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Lee/hSAfavKEZVTKl+wY6Kizsv3YbUwjBDOgWzhiog=;
        b=F6UVRx5ZB+GR56ASwrPQ1sqxl8+vOxr9PybM0VAWnJY0IecEgTJR83BA0svLLf1UF2
         JGINGY8lzarFIUqwLy8K4w8GebvC5mn5w1jBFwKHG81j+7JcXgOOJP4zLWB2YpxibABt
         qAcqcbcBPxpwOJ1MZ9X1SEDmVuUEPzY7KyhbKKhaXi5iduD+2+/8JuGzlSqdUC1fUM3m
         80adDfbIomOLwy7GHUL/YiHo2RnQ5ZcLyRG63QdhZzgMvziOj0Y0PWeYnipjP3lzOayB
         Lnkfnc9TtBIrEjn8lRGxPgR4XhSjpXHDDAVMywOTiWsEbn7sY8l3dxr81mPwC7u3QAc/
         n0dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346632; x=1797951432;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Lee/hSAfavKEZVTKl+wY6Kizsv3YbUwjBDOgWzhiog=;
        b=0hmFltPWIT37BEfRFNlKaVaV8QtffIExGyp54XJe790C9eM4jknmEv714veypQGhU7
         TmsIU6/dlSYWB/Y/KeQ+vaCj+MOMjI0dx5tSgHHSQHC+BDxQq+cE6dSEPx+ooRwtCxKh
         bxKSl8KVz0MtUwYqXn2dpcP66jmwL0B6XHcEvr8+wub7WdqKYFjCBRjfg24N9dcXRqH6
         wd1P1t5/68K79rBIXDozDPCo4ev28HjW6QVOlXXypthbqQjtcFQmOo5Qhou8yejxK9nQ
         +7AU5DIPKX3wQbzsnLFKvYJUZDWLJ9uGkSloeLw2kYe2sKWjpMKLZ1kF7QsRE5CBYpJg
         7hIw==
X-Forwarded-Encrypted: i=1; AL+hErFy8vBODZTww9LhUZuNqKyr/3sn1sIXMCfa3zQB22G6a0eRecpDf4bHSFGntOV61gvTIHdUy87SNwI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZRmEUxiJfgXf9a3jE2Pk3NpGNoPN4g2VZWvOZU2ddkpgND3IW
	a3uIdA547YHdfztGUW+MSzIjBi5+w6SceVjP9HqHMrWyvJFsZH5nIcXfjDpXzcZoxosJKigaRTZ
	vb1sBO8Pj9IRjUxp9FFzV7XDS4+remW/GGcoppNkdMUZL1ybwMhkXZAvxoaU4ysE=
X-Gm-Gg: AZFdTZdvV0enlWY3xoetFabgCL5ngEm1egBXv+US2WYHD4IBup40l1yXMxwhtPzRQmp
	/rrq9FMrZAmW/KNVZrAlJ4tTIpk1u1lzjSJ8D6fHtrlzDik6uUPxEOlExkOwVTTTF5+Nl744DDu
	GGijYb5EQuoyLx3FwkxFffvTpXTDlOfpv67Ab86h50Wvlh+nlysMxxg1du/mfZ040YNgswbrtWD
	kAZ9Ksq6uhF7tobK67W8wOElPQ3WYVqiP4xX9SGmCmSm9sOF8WfiXypY10ke++F2JIskmQhnm/s
	LDroPxfw4XqycRNRnQthNM2fTC9UqQ6JohLqW1hVsT9MsL4O7z0duPHUrwooqPNyVTcqik8gngX
	bYegSBFL8RRecjLpjzOg68kJ4usJUB8lamVKV/bJnMdJ6efZx82omCza+z9pU3KN+35Jc1eE=
X-Received: by 2002:a05:622a:a909:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-5603018877emr42666571cf.1.1797346632434;
        Tue, 15 Dec 2026 06:57:12 -0800 (PST)
X-Received: by 2002:a05:622a:a909:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-5603018877emr42666161cf.1.1797346631807;
        Tue, 15 Dec 2026 06:57:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657367282sm70741766b.8.2026.12.15.06.57.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:57:11 -0800 (PST)
Message-ID: <f2475507-82ad-4ea7-a653-42012cee0add@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:57:06 +0100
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
Subject: Re: [PATCH v2 04/17] drm/msm/a6xx: Reject malformed GBX RPMH tables
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-4-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-4-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX2n6JGSmESkd8
 3T/hDsRYV99fka1RQk4vpjRpeZxQEQL/5PEaEQ4GA1O22Dt/4fXEiT4Ap1QyZRsGiMWxkVu93hL
 BVJUyrrJ76DdxpfRtslbun9dItCIisqQe4krdH3HHp1NDkBJF8hhckqjUOEnUMKd2PjtWgNAjw1
 HOsyzmgZI68PJYSPrTDTodcu2gVrZ/lU/Wqi5cjeqwiqM/1J7TQYWCiNNY35x77y/wUE1LBuSS0
 ArfxgY5TJIE1xfe2lN+GQ8/h2z+8G8vvZXBMqHkdztEMKU6+8pcbs2TZrC/o207z1m+G4kqiWbt
 WdRVgc+D1ZSsuxAlGcfOVPL2x/9FVKsJ7k1jBM4ahX4z96QEKQq14bGt/TiHf2O49/twJVkOvAE
 wbR5oRSG3YcE6ULDoodwdsENaSkfnmlGdgiFedkvd4wa3FGBlUvUrMrsQEpKPVcQLXBWO1kK/UM
 N49ft+IGkDEVqquW74Q==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b215549 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=D2fHGdhFf6W2W7X0VRwA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX9Fj4KqXVm7Sz
 wYhiiQEIcoVtu5+hw9ABpAh3MeVdwsmlyY5VfHOitwQ3DAnWYdLaS6wnixCz20y7cWP49uq/NVw
 G3SgeTqg6JcODi7rjPCmABx2ZAHBlsw=
X-Proofpoint-ORIG-GUID: o6mIfucFeARjbkDJ5UUr069t38osBDF_
X-Proofpoint-GUID: o6mIfucFeARjbkDJ5UUr069t38osBDF_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150059

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> An error reading gbx.lvl currently disables BX voting silently which can
> lead to hard to root cause issues. So, skip BX voting only in case of
> -ENODEV. Log and propagate all other errors.
> 
> Fixes: 020b8eaa1db8 ("drm/msm/a6xx: Add BX rail support to GMU dependency votes")
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
