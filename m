Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412557;
	b=GTqItVY50CJBtjg9dxHsbY01h9627CYCo1cERWoIUjSxNtUTk/ChyCObLK9HJYPVUoVp
	 3k5goVOImGcVb8jf2X4bbPqbkWkdeI57Kni1m1KrbXrP14ButVmhIlfFYEmCUmdQWBA1V
	 MUoaw8pzplKoPWCCc6T7OdY2080iX08b1AN7t77V7Ru9FhbHo0lesPh8syGEzvtMZP/lJ
	 0pjRsC98cNtTxcpnjAnS8EK/XuSbe/1zu84EfoyPzwjRMjegIrlqZF9GwB6Hfcek1rIzN
	 RcrNdMNCgdC6rpADOHwiuzBkgE0Gq6G7xT+TJaTLX14Ap2JhKMKrSKSKu/qdyaOnX0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412557;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qeNe7rYWZLHIWjn0KhSPe/n+z2vUNW0N+xCVUlTnxtc=;
	b=osxeZsTk6mERHPBsylHuf7xBVhCeFihcQC6FFKjoLddEyxSiw9kkqDc1Xw8DdOSsgFL1
	 uNnxLhNNRK4wwn8kpgMeBtZRBSPhc+9ETqvvTZpIYwGywV7QvMJ+7S7ClhakMP/AA6s06
	 aLIt5mA4QrXMzk1QuxsaTIiSBWgxK+7YxLZ0LtbPk98GUQLkiwIo5Sx78wmTCJBivO5Y6
	 IoAsaHUKEWFy2nSA3wPahB+tWivU6khYbEr8cCvsd4XPrRF+Zpakv+K+hYi+rnErGU2FL
	 9BshcsAR8/GlbigDbRgRSo7SlvOd1kwaeouc/PI6fL1aXdxmiN2G0L9bIAGLYDthf5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gq5znXbu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RdarjiSr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68BEE606A327
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 09:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68BEE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gq5znXbu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RdarjiSr
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8aShg2966282
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 09:15:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qeNe7rYWZLHIWjn0KhSPe/n+z2vUNW0N+xCVUlTnxtc=; b=Gq5znXbu2+kh4pCn
	hTdV/wzweLt4n3ZGmYsG0ewMQx1z9QJ/jTcLZfpI6TXft9aQmCzi5KrJ0/ts9zy8
	ZaZhOeDjCn2CrZJIKUpVHjqOoOybC64fRbl6Y4C5+Q5COAeewzuhWskZ3n1PEosJ
	2cnqGtGi414JrRvIMGRXLxPyP3eKpzzpJMBUvl3i/V/7PEkxfG/KPTPdA70UL3n1
	tVkEqr4VREpftSv+UdXJ23ogoQ37zGODpsFirKggGVTEPd9xqKLjzaWvPniCzQ5W
	UwwTog86Ap7n6dyCEi+ckF5J6meHKAgHmCrodACvsJ+jheTTt1Ouxnpx2ntJfkdC
	JeLSxA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a85wf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 09:15:56 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ece5baa1eso2272171cf.1
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 01:15:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797412556; x=1798017356; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qeNe7rYWZLHIWjn0KhSPe/n+z2vUNW0N+xCVUlTnxtc=;
        b=RdarjiSrn891ap5ngLYqTXLS5pDH+ACfMA6Z1+knxByba8LOCkYzw8Qlelz2K4qWHi
         qkFQ/8UmW2o/BCp9tDMZNZjgDYSnoiZ2BJhZVRSrrM1XvoyQ75zskSODb5SbZfcBXgNP
         5KWaqyTCijp6JfZMvQtQY5PsRpy6Hn5sjqUIrL3s32DtYI3AR5SpBwpHugAiQ43FFeeX
         MGAHLKErb/DRV1+U68SM6BhfWKhI6SJNDZS4Cge33PL+d29NceCdKcv6prA5tEAF0qZ7
         SHmMPK3MVEy4zQEu/aMBr5feFnEOpkiVBYxCQvWuLCh7J7r7L/AhI/RM4DeN9SA9qxOO
         N/Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412556; x=1798017356;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qeNe7rYWZLHIWjn0KhSPe/n+z2vUNW0N+xCVUlTnxtc=;
        b=ZrJz+8G3mknSG0pGa9Mn+wX9Ro4aI+UPNJa5H1Hq3BK8+yivxnZ+wPJDDoOHIshgl9
         3mdVOgkz1SZ76BthE/Dwe0lOoi77XrKWy13/MZHnjWf0NnM0puSC91+BXCORBwx3aCYT
         vLqIsKYIKhVa0zuOMzqAH6lzy5LXvEm3AvoE79271mgkqkeCNRfjW2Ij8VTQKMJNccVE
         /zREWIuKYEsB7ITkmw1IbWuXt3E2vPiqgL6I8cMyfL5lwU2Dl940i34IodGG0cxVOQtm
         ZJG5bUlbs4PN3m2F2E9e0B2X5h4SEwSVS/77ZpaG30shCX+d51LouDRidlCP2E9YEZqZ
         kfFQ==
X-Forwarded-Encrypted: i=1; AL+hErEdkELbm5QonBtCDAJ/8odMMiHg4Sdh/tzlkYMhzXSH20SLSUqayE9MZwwCa2/Hyrz8SuC24jNMpQY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvIcbC/q9RMxPAt/M1z/9aPmDzRBKhQgjA3h/DkGvqyyHd24lm
	Q5GtpDy7ZFDdfCSqfN4DQ/1dAQeBTjIxsb0PvbmR7PvbSSxsjvzTESHPOb5lqhudHn8fktJCXFn
	7u4+LnhDogtkrQdnR6wmFN/5EXp+O0Uu9X2Tc7d6jxyN28KlpubRvd+Inu6MydHk=
X-Gm-Gg: AZFdTZdLwysHOGynl7vZapkqfvvxxEjvl5qvmkI1SIVM0mIs1G8Kx02XTpUWXV2aEU+
	rO3JD8CCKVaNRAmd0ZzzFnH76LjTSq3eGrr6HGEu2/4HXUgSAIv4dopw+k3uZvZBNgQWkgd+KZt
	LEKc/YIK7SfAollI50c/Um1reOX4sneNftgpVG7dv39rXIE3ikxHkcg3WjB47ULmuFs8E7jcc5a
	HxjlwOHpoe8po3HUtanGR6veAGYBzwbIlIsTKaRLfLxmz9VWMv7xkqYc56m2h2gZ8HU2AFwea0J
	9Ydx3TJ7eYNkwrzprXMc2XDC6vAwgf7j4LU6p+33mNefMtAqYIZ1d8G8V7OV4WYUnrx4nEILKLj
	B2V+2HpHlfcmCQPniisDkg+vJ1DDCKJ+NPVpWQN8MEp8R3rqXQTx1NAJ0mKVQzoFIpcTB48PiXr
	qyJ8Sy1Q==
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr49978151cf.2.1797412555540;
        Wed, 16 Dec 2026 01:15:55 -0800 (PST)
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr49977771cf.2.1797412555007;
        Wed, 16 Dec 2026 01:15:55 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eceaa7sm63275166b.58.2026.12.16.01.15.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:15:54 -0800 (PST)
Message-ID: <73b14370-6722-435c-a8d1-70cabfcd27e8@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:15:51 +0100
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
Subject: Re: [PATCH v3] clk: qcom: clk-alpha-pll: Fix the rate of Zonda PLLs
 with a negative alpha
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Jonathan Marek <jonathan@marek.ca>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Satya Priya Kakitapalli <quic_skakitap@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>
References: <20261215-clk-qcom-zonda-signed-alpha-v3-1-3a7c622695ff@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-clk-qcom-zonda-signed-alpha-v3-1-3a7c622695ff@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b2256cc cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=b2FJ1yMV58xJQJOgxtUA:9
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: X6Pzc8u9KqcbRGfra9vhoGMm2Mj2BOTG
X-Proofpoint-GUID: X6Pzc8u9KqcbRGfra9vhoGMm2Mj2BOTG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNiBTYWx0ZWRfX1/WWAZ7N1AFO
 yJ7YXcklHr9Gq1Te9M//bHFoFCjQdoned8NlA4xZDPNG0xVzeOLebMxO1W2Y+Qd74vezNkOIpGb
 zs94R6wOzfmPSpnOWz9TjLfuXco+V2A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNiBTYWx0ZWRfX0fbtKejLMCrp
 3c4p6US0jDlKtHoRO3xWEBKZaPkESE5LoLO5h4PwuiUKYNOL0NPeeod322GiIjBnqFZPb/LuVsH
 dr+gGT6gmn2TSRmyvHuct/I0O35UOB5vR/e0KUlKV8+xZ+ik1sd5yrP8/UqbGBE7pO4v11bNxPM
 QYMnomCkxR9BxDFkMlycLrrBqemTtTJps7jxOY+atHFLaCXkIgELyXoq7r2hVOaLqKL34Du/2NE
 FIVax6GlIZ6kG7pHFBj6GMgouy5/H6BwLwZMwq+HW1n8aBIH/Yk45JrypD/veTjWBT2dOGXG2Pt
 7RKeg/uU29vwOgZp4n8fAYjNheTXbvCsb2A9CeE98fDhEArMgsxLKnfPXFhtBVIR4S00uHZyfuZ
 kbp3ZgoDAAzvArDsxAeKpn+11oLuFeg0HGZ+zwRj7Jho9IOVKmcoFPfpD/HocEhonEyY2XwcDrB
 nl8h7yyzSTZ+xXCho+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160036

On 12/15/26 4:29 PM, Abel Vesa wrote:
> The alpha value of the Zonda and Regera PLLs is a signed fraction.
> clk_zonda_pll_set_rate() accounts for that by programming L one higher
> whenever the alpha value has its MSB set, but both PLL types use
> clk_trion_pll_recalc_rate(), which takes the alpha value as unsigned.
> For such a configuration, the rate reported to the clock framework, and
> so to all the children of the PLL, is higher than the actual one by the
> parent rate.
> 
> Add a recalc_rate operation for these PLLs that takes the sign of the
> alpha value into account. Use the alpha width of the PLL to find the
> sign bit, so that this also covers the Zonda OLE PLLs with a 28-bit
> alpha value, which share the Zonda ops.
> 
> Fixes: f21b6bfecc27 ("clk: qcom: clk-alpha-pll: add support for zonda pll")
> Fixes: 0c31f6a3ab7f ("clk: qcom: clk-alpha-pll: Add support for Regera PLL ops")
> Cc: stable@vger.kernel.org
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-17339f1f-7afb-40a5-96cd-70361917e0f2
> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
