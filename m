Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258799;
	b=vd71csBPTSut6q7wEI2siLYgqlrqNYjKyO7InNr/ankZs2vZQgJYuSDudLZ2/XfWQ/A8
	 xyMcmADr3WMQH0ysZLU+RVRR6AhJ6v44vJ0jpUrse/3saJ77azfif8j92WqHe+NAyd+C0
	 gQjyj3y62SOYby8LEOxA0UiVd7VHFCIJXr0MOehX2ZbSs62ctdE4dKBhwwdqy6xcn2iO0
	 QWbfNLqt5z73lvHbENsNfzowXo/mIc/gRpPDm/4w59cyyakWY63WyaPZF9oAHxWNxH8NC
	 kYc1CM57Ov1mbvtonvEoNJnF+ZfHLXjDW313F7QAzDSxuu0VbuvHVuZUa08yWVpzQvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258799;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X155E+/J/Zxmv2TRjCIbSx8MrM26BvrXlBDCMbYTAMk=;
	b=ej+FlJiI2nDqSXk+Umz/yoMtD7PsFtmbABfdNhN+45/R3ibHsOkyT14otyudIr08yDAM
	 9KxY+8CDX1N26MScJpzeXawiyr9xPhqadZqOTidFtGT5b0wEPlBAy+NjAmIpUeYjzvwKn
	 sTzkkBD/CZt3rHGYXZ7vLa9XBIotvxroFQqk4Dizysx5YRL+lID1yt3UrUeTVEtO+I8mB
	 p4L6QGdSESgLkex3IQ9SEHTq5T0hJ0VUfUfgSpwKQ+VZwhxU+et2cMo9h55ww2hJEWaKp
	 YSypKDmMtVkGoZjqHEAfwBwVq34LmLOnXQVo3+cxhS+DyRHG9NrgVjdisjYHo2zd2BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HioCQhXL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jQTSfdc2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A81EC606A695
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 14:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A81EC606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HioCQhXL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jQTSfdc2
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjt5k367553
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 14:33:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	X155E+/J/Zxmv2TRjCIbSx8MrM26BvrXlBDCMbYTAMk=; b=HioCQhXLQ10kzQqy
	2lPC2TeJ4Mdzuaiy7f/nuEJNFIylztsx0pc7Jc8/hoMAYfJ+3J6z5IoYVC0Nqsyi
	4LZfJVwmhTEBPiIaeWh+KHjhuI7Yv8722U/cKE1ivxVIYakCYFRO8jXYv+K/7seY
	aAFdlyB4DaeizhL/1TuYrpv+ipq1X7aiIu1m9rkNPTATfAk/IKfVIdEAFzX3qioP
	6BU1mF7JAG9pFXIRAulOeMDERqlBtt5zmmueZSTFteFUR+HTEHE524ZW/IzDRA2O
	KyTHBJAw7fse924c0YDoPeHPwnNgWeRy4mGZWEGaFD96/KszDkFgTQAC1P8YkyHW
	k+Mjmg==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2h7e9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 14:33:17 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1210f6638so132130e0c.0
        for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 06:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797258797; x=1797863597; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X155E+/J/Zxmv2TRjCIbSx8MrM26BvrXlBDCMbYTAMk=;
        b=jQTSfdc2ECQm3EcCWyju6Y+jn4f0UaS2tLBwg6rFFXBeXrcwUXzZzW7LksHMMtHY5x
         lnpv4/6ElplMRepSfdDXG/RYPLBO/1GBknj2lNDGdU0CWz+hs3N6BKxi7XVo33udq4tr
         bVom4+kBvMuZ+wtwq5YH8P5wasqnRfLFwdHWT6G+mbidra5RAik4eWpibFCxyFXpWURZ
         tkQr0gluX7lXiMwhYrALvjlnYKkWWgm7IU1A3iuh3ZGbu7mwzk816Yak2gINLD9sF6Co
         drFQvTeKZSCZGxuTYZYjdFNGuKljflR3kG9shOiAHVwGLKSWs+HG9Umt5daXY71WI7Ts
         mvbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258797; x=1797863597;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X155E+/J/Zxmv2TRjCIbSx8MrM26BvrXlBDCMbYTAMk=;
        b=HWka8QDEiq+uB4mLXXh2PpUEyf7pBRbOBL+jdWpa9/ywu8uuWuAdWmNLO/s+O3IgX0
         xwX8X2o176WGfHzkkLHR9x75ICf+sLbNTfNYzczmxJTXUKpnrlpbpjz0Sl/sJIh7e7v4
         fa7q5nECqvUpG+dlVN7k/kl5cAXxCTQHZ9WY7bRd9iIr02vDLrlQrK14pysDqqH6aBGe
         1NZMV9iFKSac9BQjmLUGHEKn4/8uAmbofDj+T124rP3Deveg3KoM8swDpAip9nwM4nqQ
         N7uynWnACgGL2rLr52nkZnvKCTh9dqZNs71tMxe5vI3J4A7pDlC0OTZBq70sNzOHU1Om
         D9cw==
X-Forwarded-Encrypted: i=1; AL+hErHH+9pPtPPe1DcrYUhQJNEp2FEsm3e2fum3pV6YQ93DVFAHgt2hymVEcOpXZ1U1JGL5R5AGGqfXh0M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHySvHWfKxJHkAQg+WzaeMb14fKIp9t7kV5igRqch8FYZAhEe7z
	MmqzEuzkSQ86OaN4g+5VlqUhYeEuyK0bwxysPl3zow14xXLMCeq3NHATK8vQi62nGOqUSEUzvqx
	OnVJzfdivrWqrRG3qEC6Aw4WcXa5rUc2FAZ7eOrtjgZiAw9i3FzesqkFwVD8Nu9A=
X-Gm-Gg: AZFdTZcUfjrMNWi0Z21Bd+tgq8680lvaB3OMQ3w1kaKayK5BLArnQin4lqiVRDKcIMR
	IjonMJu7hjSUcz38HrfTzkGYGY+CjeJsSpXbe55GuT2s8K1XoipSJ5A8XOvGjyvPoW3lwGXq2yr
	MheBaPD9ug2/XSlzSzq3rC9kOZhk1AOjXGguEsNiVUTQwxLzkCnkGaskwJrVmzDsDz8m/9kMXIl
	Mn63gvxn5QXCaPTWx2e8GAQ3iaOPcxom54pr8HVzcgERFV29Orl0dgM0M+5ypl821mh6P9vEqHf
	G02k62KZTmjldoUlJCwHkbeiW93KS4lPsig4xRkaKs6qVkGJ60tDEhkOIMC0pjVbG+oaufXQbAd
	0X7BAyEXPq0o5CYcK9eAd9cGYMJhdDQsxmWaxy8G3oowQG3BfBriOJo+sWcozwfIwpKnmBZU=
X-Received: by 2002:a05:6122:6844:20b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f06c0b0380mr4760427e0c.4.1797258796577;
        Mon, 14 Dec 2026 06:33:16 -0800 (PST)
X-Received: by 2002:a05:6122:6844:20b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f06c0b0380mr4760371e0c.4.1797258795951;
        Mon, 14 Dec 2026 06:33:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601817e57sm181398166b.83.2026.12.14.06.33.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 06:33:15 -0800 (PST)
Message-ID: <621aac6f-eb74-461b-afe3-092950b4617d@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:33:11 +0100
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
Subject: Re: [PATCH RFT v2] clk: qcom: clk-alpha-pll: Fix the rate of Zonda
 PLLs with a negative alpha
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
References: <20261207-clk-qcom-zonda-signed-alpha-v2-1-79b8bc894007@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-clk-qcom-zonda-signed-alpha-v2-1-79b8bc894007@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1ffe2d cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=b2FJ1yMV58xJQJOgxtUA:9
 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: _Lo8CNnJxynaXOu1Mkvqp3iZ7DU0nmfu
X-Proofpoint-GUID: _Lo8CNnJxynaXOu1Mkvqp3iZ7DU0nmfu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfX+0aL3TiU5TPH
 Loje2sQKy6bH+4LwwwT1aNf3iKoRa8Sy8ffx+zcU1YX24VbBhjtO86oHKF7MoJG+mC5hheDUatP
 pJNXxL+z+jdmOl1TAS42q7B1ySf0R7cKXbK1USnrnE4LXOfXl3+33SX0LZe6ZfYzn32/pl5ZBh2
 0vy5x9uyTHzNk1RMQntuZU9e481djdIC3gNe2ppgxa+y4v8jOiNU/yw9FfK5SXGpfpC68p856PR
 TZDZmrPe89uC84X0q2u7nLnf7q7FMjPHsWyGQUS4u3WXDER5DCcFeqyYUGSfvDLYogv6GYh32pi
 WP82FyvzE4hLyQ0Aa4Ou/N7KGDbzUIZI8wFhU8jOutx7vxuvkUpPIl6KxTWgYO1O0juSaVbRWF3
 PKA30Ur2yEMV7DXMWEF2mE9yKAT+JbGmJtCYQKRxbT6lanpTzUz4ipEUjAjIuzQ9vobRob/L3G5
 jks41N89hMpWltY6EHg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfX5P/RYCopYwTF
 Bk2JL7dxiQJIG5fHR02M70K6h0vlSBv8NSSWtS0ZYlFQvQMGa6W5YMESu/L9f27LUsfkzT5za+a
 OyUHb1qpgRYhhCFPc5dLzFafuR43mM4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140057

On 12/7/26 1:12 PM, Abel Vesa wrote:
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
> Tested on the X1E80100 CRD, which boots without new warnings, but does
> not exercise this change: the registers of gpu_cc_pll0 read as zero
> while the GX domain is off, so its rate is reported as 0 either way.

You should be able to test that on an x13s if you have one
(camcc pll2)

Otherwise this looks reasonable

Konrad
