Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816876;
	b=EwjsZ+PJE9fZOF/h6m1iKVtOcOK+TbAv6Z4Cmy9a/hTN3t+70Q31z+S9k0vYKsI+bRxr
	 gjosfel/TuAOBU9l/iczXMSNREd7ZO2rs+hM3pl+803XVTBctyt4uFKrk3zBzmQ5fI85G
	 /PAoI0EfBvBuvmG5Kz5wD5+3Wdq6cxnd/qI8DvyiHiep3DrjAuR81HNyrsXIXgejD0iCy
	 Fa3ZOhveLoiJEfDirUlsaFV9GOeQjEsi1c1GLILggBBQUuAMIqrjf9opNl+5gwmxlUYsE
	 QWBgT2JPaG2ZeudJ+Szkm++4mGR/vNwN7hqzA6PsBlILUhJC0covCGKh7KzzpNqSKqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816876;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=axhMVLxC0PASKyzl+ZYx1BAlTqORexOKfg6B6p9lAI0=;
	b=LUfQBY6SB5loNHXmsCtrvIR/KHs2ooaLOuKWSbQivPv7QYrdFe2K3gAS68dmvRyz+R3e
	 ZyAk7IWPqO46G6rR9f0tF7MRmiDq3UDBmgfMVUKO6ch0Vyk95xZtMQVcs2hFYXgrOVBE6
	 7tGxW9k5xUkWUwQ9hMKnA4GC+PDiQPhm2UpJPUmuP1zexyTDw3yyqqS77XNJutbMdOUGn
	 /qpcdWPqEOb7fw0c8jRssthwkFoc4BC/ZpN9xxQxNl3NEMWOxfZIZRrt2yFwMzOHbpjHi
	 eqmz7P6SzQMvdF7Ys79GByHRGbpIJE4Fiq1rTwvSChKJ1KB6KpNwu6lS4mi4uLkjgKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nv1WAwke;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kvKuMPAA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E41606A32D
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 11:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4E41606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nv1WAwke;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kvKuMPAA
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASISK2324485
	for <linux-clk@vger.kernel.org>; Wed, 9 Dec 2026 11:47:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=axhMVLxC0PASKyzl+ZYx1BAl
	TqORexOKfg6B6p9lAI0=; b=nv1WAwkeYD8Qf5Y9lJm9xqX90ZObL7z9Xd7MSVM6
	xD61k7bUSOGujYmSQV48jU4jPg80N4jVyUtQVWd9pM1U2VLU6mSf6K5p2YUlG42R
	6j08Ej7vIP3u81HhW5VjWs20SuSul2wMds3yEYXaiH48xn2FeyILYkN1BqgIdW0S
	mg5u/bhvforbTZfFYFdrCLbVhqxyQOVxuSBcCbj1JncuY3rfKsFOjr2ccYA7PKoe
	IxyQ8LMxjQtBGpZcvWP2gr4Lbbi1Nh9tN95antTJcydCP4x0ocDH7IDRHljzlCTO
	RC1qBcXx8jv7zm43dmlCv+erb4tox2LEwhpOhj2SGnO6Tg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amh466-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 11:47:54 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e6eed6e76so20088361cf.1
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 03:47:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796816874; x=1797421674; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=axhMVLxC0PASKyzl+ZYx1BAlTqORexOKfg6B6p9lAI0=;
        b=kvKuMPAAyJRcramJ6Xr/gchu+2fU4E6hPyjN7b7aHn9UA+FC6Jm0+u6ZeAS8lLx9b3
         BJu/Klbr/Ue+V+vAkBMi16JUD4AP7AXjA7X35+Eyvzne4mjVQqZvUfAf5WpItNnb20yk
         DkU5SwHY4qF1Z2yKOjODkbarOX4svLLYJoIYiB4ULMIfjIGoNclRsyM9owLH1dahheA9
         uWVsyoTdnqYUsWMfqpZWonkAVi3WkerWYEEEc3NsWXU07KBj4ysKObJKtqBkarS1oJcl
         zX49QzT/RpMx5fq+fXu+dWg6qfP3NfXPIl7P89uWx/sELX7i4W/iXifF22iLLohBTvrp
         C4vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816874; x=1797421674;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=axhMVLxC0PASKyzl+ZYx1BAlTqORexOKfg6B6p9lAI0=;
        b=v1fFXoAyX/dGD5UAiQWXb2xuEfU6aNmGd8Y5zk9Aa5kIgILGFBpyJCfp668TBWeDEb
         iLrH92R6W60hYn5kYUA+S6EgmOZt0jhmvNYx9yyc0hIO2jg5TnYoQnBIWNbBMEukig0q
         CCyc2ylbyAUfKH8JDw1EtPncvJUWEQvSoYi08Ur34pwXXbvHZNs5WvaZJ6YsgDss1Mfi
         pYEu7ZXnfuREadgxeBYo+5CCZL+QO1/b8RtJdMnR+JqdvhRN8ODO8z8PTMyMQElETO0X
         5RBF9J7mduSwPDbP8JlBU69N/7Jt2X6nCfIYy0AFWKtIEaLlKobgh8Btffkw8HxuofkJ
         9XRA==
X-Forwarded-Encrypted: i=1; AL+hErGL3Mzx+yCsRx9s7WeUSK2+fMiNWRvt0k+1ItcVqt/zhL9SGhkipq02oRzKIJCc5A4HnL3qpOLc0bU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8O5ZXOMlDQSyqnHU6InTn9guRBHr8CUOvHmDUq8IO/gda+7gX6
	twmLVuJfdfjN9PbBnReoxZcomkfV2DS1M4Tzl/wjuEbOR9fEr3oFu9asHKw1LveGh44rGXHQ+DT
	GQ+2bJowvXbrybDwn9F7EtSkK6jxQK3KjRl3AuU3VxZtDhcdovTWXyOHiaFrWdmg=
X-Gm-Gg: AZFdTZezu1DqoYa4AMspGE/vrrvSV79PdbcDOfjJryJSOAeAVOQsR7iERhASXf/W6wg
	+dWQ+JhJS9sAFwBJeq5HqxcRJC9pCpnreztjX8jDBZHqo7825y2zDW9UYfw9ZxJJM06gSkiEjOG
	Hy3+idFHx9/tVb5Eu6K0hg8Cm2DR8Zy2D5C5GdsdC3bJok2AW0VJGROV8vwqgnMxATHS4yUu7rw
	g3Om4Mz9yAQJyMpK4z4IQ19S3EonZ8JnkmcxlsDZL2eKEhvUlUICrAeF9cpwYDRVMvdaOD7HXLH
	9SY8S41ny7R+hY4pkS9W1US33XxjTIxtZ28nwzszBSSbHwfYg1ck8/iE8qzztfGX4p73dBKMCTa
	aZkUyWkKOxvp+Q5rK2Hxwm5oUs1UjeYBT5ZehuqsWIRpY7zHHJy9qYuWUZbZZPw==
X-Received: by 2002:ac8:6542:0:b0:54f:863d:92c5 with SMTP id d75a77b69052e-55e7da92c91mr28890861cf.68.1796816873548;
        Wed, 09 Dec 2026 03:47:53 -0800 (PST)
X-Received: by 2002:ac8:6542:0:b0:54f:863d:92c5 with SMTP id d75a77b69052e-55e7da92c91mr28890571cf.68.1796816872759;
        Wed, 09 Dec 2026 03:47:52 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d3ee9dsm33196415e9.2.2026.12.09.03.47.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:47:52 -0800 (PST)
Date: Wed, 9 Dec 2026 13:47:50 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: zhongyuan026@gmail.com
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Subject: Re: [PATCH] clk: qcom: gcc-sm8550: Do not turn off USB GDSCs during
 gdsc_disable()
Message-ID: <dlwomsuxkvgpno4z3j76fms2tshk5sakookgdhh2ml4ddslu53@jnyiw5mgsbmj>
References: <20261208-upstream-sm8550-usb-gdsc-v1-1-2c458c26e366@gmail.com>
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
In-Reply-To: <20261208-upstream-sm8550-usb-gdsc-v1-1-2c458c26e366@gmail.com>
X-Proofpoint-ORIG-GUID: Tx_fvoE-PjF1e_EEkIB285K3YLwHVQDj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX0zwQJDh76HT5
 mL+dIim2rV1ym59plBTqzgdhuTJgI6VpB4ZO9sR0OOLifl06ONdg2dIVer06IzUStC6MKIjCzbm
 QGHWBOwIE18tJ3DREHK2SDYlH14B+h/xs+sUBXJ+RtnKYwWvBWoIXtQLmT8qwzTP7ruBFlf4GVW
 u52/EZMDwfyGjwIGs9CP4vPUxWZ+rPTs04jiNqGo5RjARzxHwVuGMcpnczITGUxAL0QBawXTR/W
 VRUMpI42ukGwQAFc3DMVO2UsMf1HfmlSk2Il60pQ+aAT1ZKkrdB2bPRd7UeVseHhFJgjKrKS51K
 mOA4OYnSDv7AWqGsS1YCeRpiBzBx4ejHAkR9JMEQiWqrGcfuZLsdmoK+oG8lNvjJnBI/RENhtN8
 xY9VIKaeTBrkzhA5hXNZxJncwd8fR8E02kXxDjc+2TrpLB+0pmnGltzhIf1172LtPUUjE6BAAm4
 dw8bRfEkiUsoic/eFeQ==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b193fea cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=gRXxPLpjTuWgyAaeHogA:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: Tx_fvoE-PjF1e_EEkIB285K3YLwHVQDj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX/u4Szhd0xuzQ
 bYjOVXoobJ9xz/8JvIZ2bCg54O6vJdL+rcj8riIMGP0d+c+aiZ6vVNI7AkMkBAMhoUV78za79fS
 c5KZsh0AalkRg95uYSL8/kbWtcxny0E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090043

On 26-12-08 18:41:53, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> With PWRSTS_OFF_ON, the USB controller and USB3 PHY power domains are
> switched off during system suspend when USB wakeup is not enabled. The
> controller comes back with its flops retained (RETAIN_FF_ENABLE) but its
> memories cleared: on resume in host mode it issues a DMA write to an
> unmapped address (arm-smmu context fault on the USB controller's stream
> ID), xHCI reports a Host System Error, and every device behind the root
> port is lost until the cable is plugged in again.
> 
> Keep both domains in retention, as commit 8b75c2973997 ("clk: qcom:
> gcc-sm8650: Do not turn off USB GDSCs during gdsc_disable()") did for
> SM8650 and as SC8280XP and X1E80100 already do.
> 
> Tested on the Xiaomi 13 Ultra (SM8550; v7.4-rc5 with out-of-tree board
> support, gcc-sm8550.c is unchanged in linux-next) with a USB hub behind
> a USB-C DisplayPort monitor: without this change the hub and its devices
> are gone after a 15 s s2idle suspend; with it they stay enumerated.
> 
> Fixes: 955f2ea3b9e9 ("clk: qcom: Add GCC driver for SM8550")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
