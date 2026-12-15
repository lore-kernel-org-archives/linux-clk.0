Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342915;
	b=zbXTEf0M5ET4ORZlUoCak+r6oNv0ljaZ6l/kjg6a8oQKZtvx9t6HyDoh8wE+RIvuYduT
	 027dpDTXg66U3+uN7SPwLWpXKepkf71Hf8xPkmu/h0RT7y/s3JX7Sd1vSQu8P/O0kM7Ct
	 WZT3HT+NjBibumNhvmDrEp9nLKGqLNmDVORrGYZoR5BIWOnLVEDVlzDzhD1rBblzWNSB5
	 DWStm5xwOwCImBgb9QsIgiVZomCXASOgizcjtE91DPZBR4Wla8IC2lI9CUovgopVpgjAn
	 ZjCzVPB5S6Aoexnm2m1hPuMNrSVJN2pN+/B0I69KBwMaRRe+dARwJ5nImX5NvVkX/0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342915;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KtmRToqlzQ5uk+5mDamRyPE33FgDRAQqytFkICtu4dQ=;
	b=q/jdknLR55r8NOfjv2NW2DZwrS0jmrufN+CGzhGinVGAzTsjkrzEBMwvSuPnmHBcSJjY
	 24nAohq+VtlX2GWRwXbXFbnY1N0f7GzLYLLhljGS88vvZcd57V1bGxgEiQp6x1b1PUrkZ
	 QRG0ZsYBFK0vqdCBS88YpnOdwjeGX6q2Wp9HBrev5Z2IMBwVT/eVMVEM7eu1ojNzHV66z
	 7GE9iSzCww695gP7X/QAau5V0tYGd9LmuA/b1kWh+QFAjLPfA3b/x6mJrvPIZet2Asngp
	 uMMYTP1S8SCzAaicNjXzUDJKMPAnO7dGupBt8ltM4k0wSafrg3euOpE0FcKc0jxx8Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dVIeLvG2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gDIrZcOd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8BDB606A322
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8BDB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dVIeLvG2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gDIrZcOd
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1SqU351306
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:55:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KtmRToqlzQ5uk+5mDamRyPE33FgDRAQqytFkICtu4dQ=; b=dVIeLvG2zE88z0MG
	F5yJIIJHp2+EOm1YN3lhtLZGoWvoDx/k5ZM1FXg2I0JBHEg1I3rkUrp6+MgpSK+o
	ab3iSc53Ls5xSzjuMh317ZhoG6rHnFc6MhvKuYqhaWYbusa4J4MqIEe+tsmznLi0
	gaU8n0NhOyHkmJWKLb1goGraLBFj4UwYGs5f28i+J8rqQh7k52K6SXsdPhx6VmKj
	7ml3Hee99/V0DiVKVifOO1H8PnZ8GXl342QijPQv91qKvafB/D+ULd9GHyB8Uebr
	l6qsn0OqnMJwcV+8OeVFUt3teUENDPdQsgoVkZlfceE6W6J6i7dZat9r+4aqkD7s
	F92j+Q==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gup4p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:55:14 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53657d237ddso1768231cf.2
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 05:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797342913; x=1797947713; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KtmRToqlzQ5uk+5mDamRyPE33FgDRAQqytFkICtu4dQ=;
        b=gDIrZcOdNVwm2LldetJqarrM7SdSun3ZN1CvY/fbkIjXiM8ww3R98Yk3m4zaoBkBvd
         5E6K7ciZIBhbsgmuKM4P7nw2iRHWg4oxkVc0SQiBoHQ3qaaUH/Hibl+XkwxkNjD9ma6r
         MenCgSZ6z+lcCcNP91oJPNgFQhBAvs/xc40aaJmh6nBBifk9XCKlWKJhnnlZVD4hCwLY
         cofcm4sD6wgjbQn5ATi84LGe/oea5GNDRJt6/a+TQhVgNDp+VieRD0y+K3LrKAtAlNzb
         69CfsSvt3USZWENLB+9cFnb08sjCgMn0SPMkBX4b+4Jw2/kPDI44a82yvzqba6ZYJbrJ
         9qhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342913; x=1797947713;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KtmRToqlzQ5uk+5mDamRyPE33FgDRAQqytFkICtu4dQ=;
        b=Jw/KpEZufv7c0OET9CUyEOvM9CUg87SEXg0UdYdbz6CVXzA35yzf88YF9/ld4ucrzX
         8IA6SDu1bHfA4aA/7cfSGHvrg3kx2BT4Vbv2UpANo4jWYC1QvFpyvYbmw9sQvmwM6nr9
         Os/JR2xrB9iG5aOAziVEttNq4oCwjNkXCmnFhc2UMNoD4oh7ewtVg2XtQ65bkxzKqSSi
         VGxopBjhWDmv2N+X990Pl6x6fd9suTCqpKhppxIieSYCN0E1Lx3XpssaT4+NKnAez119
         FsiDiN1o7wn53XOvLL/Vdc41s19fv3xpV/6lG1fmv3CLLQBQbIVJkHrHVdqzgL/MhU5N
         o5TQ==
X-Forwarded-Encrypted: i=1; AL+hErGGwsrJ0VXV1P8vX5h+xXLhbddJvrVdN3IiBO9tsd0IVNWcH572WTdfdd5wRNNFmYQXVkw5VQiXki4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpgvuRCUIzFVRwD73jrOfX87UhmQiSp87SQkEEutDoNoCGKgSg
	RWyFPeF6xnDqNmo7wtRugZvlx6NIT6eXOmPpYgdd6t1WSBoSlZRc9hoUwogl19E1aKsoQPS17U2
	6ECX8MSElBJdFCx0Sz5o5TmJN6bb0isO6x9Nryq34Jl6UMQVBVaYJjEn/DUlB3bI=
X-Gm-Gg: AZFdTZcY0XPfFh+oBl84oq1esnaJqJ8+bhnqgYMFRUfXiGMqxm9/gA3Cq6KFSUsebAg
	VZsZTXXKZs4K489+nqjmZ15GGb/Q9XNp1sNSw0jrnHrNTeHa0iVeyAyoG/zivfLNf6X2+nCgy6A
	TG7cC+qbxPYpy2Gjxb+psW1IV2Of2vXfb1loJrvvwyTs/gEChe1yjYNLlukv1skZVX+xMhTabby
	E3EOpUDHlcKTfeF6okm/J4i2LZZNxq+fvA7dCKqi7xquCbI11gfIyhuis6wcw/jpl/VT+yX+DC/
	EMPNMrpseYfeQ8s2Tlx6ScIVvBmBTYQcgcXYPI1c5NjiMZWoTZvQNdvZm1lZD/YnUCwwNuuHuXv
	BSLsDEWTPBwnXhPxeLQGMUFTxlvK7yh5O8g+RNNRfXCSXfWyBKoO8RPSfOXJZp0GHN0sU2aw=
X-Received: by 2002:a05:622a:5013:b0:55f:df53:2577 with SMTP id d75a77b69052e-5603054a328mr41816841cf.5.1797342913032;
        Tue, 15 Dec 2026 05:55:13 -0800 (PST)
X-Received: by 2002:a05:622a:5013:b0:55f:df53:2577 with SMTP id d75a77b69052e-5603054a328mr41816321cf.5.1797342912402;
        Tue, 15 Dec 2026 05:55:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8005cb5d7sm742863a12.0.2026.12.15.05.55.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:55:11 -0800 (PST)
Message-ID: <ecb7e579-9f0d-41c1-81c8-d05da9722222@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:55:09 +0100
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
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Jonathan Marek <jonathan@marek.ca>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Satya Priya Kakitapalli <quic_skakitap@quicinc.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>
References: <20261207-clk-qcom-zonda-signed-alpha-v2-1-79b8bc894007@oss.qualcomm.com>
 <621aac6f-eb74-461b-afe3-092950b4617d@oss.qualcomm.com>
 <wznsbx5rpqyidsnfespfkhrbmwcgu2jdrfqskathrlx66dkunl@m5kducjqfpg6>
 <54166774-d513-4bc3-8984-725ef02986fe@oss.qualcomm.com>
 <reml5cnvvv7c7hqmrogsz3g7nwkskchy6lmawrsjgyfv3oor4f@oetxgyoj4a3o>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <reml5cnvvv7c7hqmrogsz3g7nwkskchy6lmawrsjgyfv3oor4f@oetxgyoj4a3o>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX2FpRqK7osNP0
 lZtAxQqean9yQV9X43X2pnqeuH9ZOxVVTkKK25qL7+me0Kq5CaVfol15StsHXGFILAFzE3Ub5b0
 DnkB+rldJiWAeDbrMQS5h+pwTX277c0=
X-Proofpoint-ORIG-GUID: OTSdvGaV0ozN-zZXWyAw373u3kcfscPo
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b2146c2 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=8BLFrtxI4C2ipGD1exsA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: OTSdvGaV0ozN-zZXWyAw373u3kcfscPo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX69HPBam7tt5A
 IKoR3NskXX1T4iXZ19ayrZyXCpIkOEIaR3njZH4mXoj6bmIvjY5YexH+6xlcA7tlle9sQFOoRRe
 ZlnxNaBDB0uCG2bDkTW0MP9MlyNt734ONWdN0AzyifZUrVNkFxzG347KDIln7BT10DigmzjveUY
 VL69MnKn2QH6usOeG3fTEnNv+s0HltrpY8ohGZrZs/3zifvIR2XsNhkJ1EX3snJhUHssrqXpfCc
 AjpJJ1O5BzQaJccTspfEFxnW/mEyBxE4bBhMBNr+hPFvsSgZdy6FeRwme1eRBMixrkGk7kvvWRp
 +YnFoZdWgqJlyUtLfirIVlpnmKYHlBHvrwEpcodb44Ngfhrg71ci3UdsGJWHVkGPmwCdyNeCwt+
 PMnmzKPJUP/zbKjtU4svH3H7mkTFTQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 spamscore=0
 adultscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150055

On 12/15/26 2:37 PM, Abel Vesa wrote:
> On 26-12-15 13:27:26, Konrad Dybcio wrote:
>> On 12/14/26 10:47 PM, Abel Vesa wrote:
>>> On 26-12-14 15:33:11, Konrad Dybcio wrote:
>>>> On 12/7/26 1:12 PM, Abel Vesa wrote:
[...]

>   without this patch: 993600000
>   with this patch:    974400000
> 
> So without it, the rate is off by exactly the parent rate, as described
> in the commit message.
> 
> The mclk3 RCG still stays on TCXO though, since the sensor driver never
> calls set_rate (19.2 MHz is already the rate it reads back), so pll2
> itself never gets enabled. But the recalc is what this patch changes,
> and that is exercised either way, since the PLL is configured at probe.
> 
> So I'll respin and drop the RFT.

Nice, thanks!

Konrad
