Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347003;
	b=hdGJk6flXuaSSUhAwayLuN50JaJmJctJ+xB++Xte9dmRzlce1LpU4zw8z+kGAVZfv5qb
	 Jeon39vcl90jed0n4EHvfb6Y9Mo+GyGwACMeT39IKUeKhhu1PeBhlHDvMSRFgLeofJ8Bk
	 G4C7+L/e1zdNfWpImedmsskS/J3zdu4JC2MgEfAo4ecFquAYpvbVRswzoaCOdL2VH3usP
	 5OdHR3AgVgnfY6pXV7xUjGLTov8a/PIMcvZf0EU+3AHbeSY3OvtiH35bGSDSXLTY+js6T
	 HeWvtbswBQipBg7grhl697ZKLZ5O1A3XjV8dx3swHA29OkCkO3BTzEIH8q2amAY1yow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fwuKgRp/UmUI+OievHRa3tGid3O9ZiTPGNh6kw5dB5U=;
	b=4KoI/9/tua0Oe7cvns8tAFDp0aK+XyQkwq9Lc/RaMS5WM2A31BeYKEZDaQYi14GI+YVv
	 UlUpGbg8m4MpvtzoO32jY39aZjiM127Sij1ilII8CNm1zlSbocfsm5qgH2L0yp9SB5wri
	 BarpdLT2XUMCe3bS7nJHvbv2z+N+nWyhFqXNXW5T4nOtCj/FLvnFWIAImw6FBU2vzVrto
	 QilKJN7BMVeWUiySckeu6gASNkhQlmXoOvr04XnvvFjahpyHrkNP4V95NKAKPd1+qVwV+
	 Sl3bGUKykPF9CPhP2v1mpVwxw1g+SG4nyCh80WX0LSVeDF+NCCXMk3dTBjqYG3iXMgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FM67ic86;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y2xKf5pM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DBCC606A321
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DBCC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FM67ic86;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y2xKf5pM
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1bfn4090808
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:03:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fwuKgRp/UmUI+OievHRa3tGid3O9ZiTPGNh6kw5dB5U=; b=FM67ic86SOa5eZ+g
	rVrTXAc0jXPB3jVMsweTxWSF98xK9vDwxze6s0e69eQtt7bTIJZO6+EgytjQLAwL
	eyE9O8EeGPbA9tBt6P4b4dIRDxjL0erQp2LBZTIWeLCnxlGHuv6fG4s1h0t+U5Y7
	CloehuwG9KHvAs74iTzOXnBSrxlvpOIGxgQyX9LDgLewUbs8zuqXSd7wkGXHbHLf
	T1rLxePmpqD2GN74CCWQ4xX4nNDEEdg0tspcne4sYkbcwAaixzVxZkTVCHa7eDjv
	YC/fVDe0hnfXMMEHyYWR04vAVw6KZQ5yDgUuDVRehwT0NzRiE2vXIIhLH8tCTLP/
	i01NeQ==
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbykk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:03:21 +0000 (GMT)
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71dfc4dfea8so11080eaf.2
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 07:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347001; x=1797951801; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fwuKgRp/UmUI+OievHRa3tGid3O9ZiTPGNh6kw5dB5U=;
        b=Y2xKf5pMFkEWKYmyYjV8a6MfBy0cLJp6VdBXGFHS/P8d2d5/S+A2qgM9LOFelGctXR
         dtBAxtbWqzQFJXDWdwAtwAxt7OuXlmzHDX7Pj3cuRW2rmCuixNSPoMCDjSCYR6ZcH/Um
         fpSmoALntnzZYnyO3zegywiHhjfSRvgB3GXWGjR3ig9vWxYLbdBV4rWxJ4ZErMF1/dTd
         OGhTb7tVyEDd66QTb6lwfOHJVbPa5N1tsUMKmPkbDkTrt3qDK5xtLPOCaHmrU3GZkxmD
         pMG1N4GmT6kPvJQwNDgnxeSn6kj4U+/rwuA+gPlj1C+6NHZUG4531pZh2zFPHDenlmuD
         jdRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347001; x=1797951801;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fwuKgRp/UmUI+OievHRa3tGid3O9ZiTPGNh6kw5dB5U=;
        b=phQ8q/psRQYmC2yfUQFIhivA8NoFclUrc7APqPZPDVsK/XKvN021047T8kQAbY+16v
         SHWFpAWoQy5XF61fO0CBKlfm3NQoWfc41FQjtffTLzxqgcnp2DV120p9YW6Y4amqFH0C
         0aw4UCCfPfWoDrDazJc7++7lapc8JoP5z5HJaUBDNqdxjtxZgDAQP4mLhRw81RVFbIjh
         YeuRXkZY7S19CkjwHUX/mCqGBWrYU8CdAkWghMfFanmjByNbqPdEuQ+MGeHYUqyNnn4e
         rmeFnj+99/vk7YwPQLx2AHU/o4Tca2hpJoMdv29XHDPEVMZYcK1t5LfsgYV2mTt8MAAW
         7iUQ==
X-Forwarded-Encrypted: i=1; AL+hErGqlO8oRuNlQ3/Pc29A2HBKT3QmAHra+p0Rup/30fH/K0gxQZnYhLxFrZrIbKmeClos8jQ40bRAh5c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSvJmQCvXVJFQu5ZUI146oUKFjPirvOQiU7IhgBqtxiy6Xj4g+
	sbUBdf5TG7MggFG1iqWLyNDFasyIV/YH0HajT5p88rDxp6ZUcx0ns8bmiGj/8T9SXuO+Qek1gHM
	x259OI+O5H9Aksw7oOh+AJ0i3tQteXtSFleoJLkzQZrwl8xpShjg7o3inrDfA/Yo=
X-Gm-Gg: AZFdTZcMnnYcryAH3EblBddx7t14XlnNaSsrms0yVwrctgtVZBxqeJ7MVMuOErn2ocB
	dKna7GdKIkANduXTd0q/9QyqWxI/g7UPTAmC9Lz8u60KeAV0Zbc/m8RF4RzKInRVyotsK4Z4XKq
	L7AI6TDSrfic46E7TSIRjW2PERiyjpLp3QNViQ42TPVLk5Bf/Gsl8uITFgRTEn9NP2Y7I140HR+
	cx4BKdHXQQEWCm6SVcSbvOZODCP4GkqhfYltwmAgAMsyIxiB+8h4Qb0EMthhGULhSw0G/Ov6SGi
	i86WI4tKL/UAf2utTwNOyyS0JnWCQLyW7QnMOzWvIDHk27aX57XeAiQ4ItyxX/8Qe3TAf5UyN7U
	62QmGDeHLFS8HIxTOmQ0z1NJEU0nqDjCTwIVSw8vWo9m9SOTsb5K/qpOc8j2py569+89MKxc=
X-Received: by 2002:a05:6820:338a:20b0:71d:bb09:6578 with SMTP id 006d021491bc7-71dfa16084amr1900239eaf.2.1797347001230;
        Tue, 15 Dec 2026 07:03:21 -0800 (PST)
X-Received: by 2002:a05:6820:338a:20b0:71d:bb09:6578 with SMTP id 006d021491bc7-71dfa16084amr1900154eaf.2.1797347000480;
        Tue, 15 Dec 2026 07:03:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f9080sm70888466b.16.2026.12.15.07.03.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:03:19 -0800 (PST)
Message-ID: <fdf02377-b229-45a9-aa1b-8ed2f06e57f7@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:03:15 +0100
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
Subject: Re: [PATCH v2 06/17] drm/msm/a6xx: Rename "gmu_mx" power domain to
 "mxg"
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
 <20261215-hawi-gpu-v2-6-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-6-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfXwBK1ExXBw31g
 qHiBziTjuGZlaWhEZHNhllBLIIlyBXFlClcFrzzhjT4HmrQhh9Pb3YwUDMT4IQwsxoUUzHIzA3k
 A6SvAB1yeF9v9tWTuhgL71ptOZjTA88=
X-Proofpoint-GUID: _50J9_d-2LEEZDqnvRprqrMSIOq1pZrv
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b2156b9 cx=c_pps
 a=lkkFf9KBb43tY3aOjL++dA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=51HODuyaohO2EVbHQWcA:9 a=QEXdDO2ut3YA:10 a=k4UEASGLJojhI9HsvVT1:22
X-Proofpoint-ORIG-GUID: _50J9_d-2LEEZDqnvRprqrMSIOq1pZrv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfXyyy6Kh1v/D+m
 8F/DCcNoP+EIdwx7ecb8u8LBgq8hRWA+yaIXLBbEeT9ZQp1mWr1Rb7yB3Js7VY6hbQmt5830ZDp
 TkOz+unHOdWOxIEjaeBfkdhBw6hnC3WYUQKYCfnKyaQwuCCrGefM9P/qL2gBVKRxTpJDI66ykV1
 7RZ740SJqxSwXGvTBfElGB3e/MjeUHy3c5blbDY6g6E16n8uJPUnlH9ndQCQq0ylRWLXMBkT3bJ
 VTV69z/MdWIH4duYBOk03R57R+lVRy0fCwrz7+lP/ePV9PAnkrQbDHC6gob9snGrnbbOT2GDTUQ
 8j3XePu/UL6mhuwi6x6sijWc3+N1hN18FVVdGyZ2PtnR9ydTCJO78Z2uBNyfEisLTh+INeylSzW
 ciRGIvxAoJnFUSpbmVx0AhZzWVFTdVwVrVtncKcUT9gJrOTSIdJAOF0K/KfXgRGEZ/etwOJxy/6
 wM07IVykVcKjDcpbTPg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150059

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> DT bindings for Hawi/Maili is now updated to rename "gmu_mx" power domain
> to "mxg". Follow the same on the driver side and also update related
> variables to match it.
> 
> While we are at it, add DL_FLAG_STATELESS to mxg_link like cx_link.

No, the commit title is "rename", so this must be separate.

Konrad
