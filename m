Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844879;
	b=kK5IGDW6FAG2XqfoZAjBNYy7I/1/hL09RW3cDTNNlyfU8hJVnvMYB25ENiibj8IA1vDU
	 +CHQmjU8Y34eKejbegSmoekqk3oGzTVi1rM/35Vt4qYWIkNfnSzuZREz4Oeu/bae1iubH
	 c1dlrB06JPxNpEPE+1HDiD9XfL8YkN/9xiicBn9PjuaiNXsaujaTYbtvjurs+zP5eCEsM
	 YAW3fzQ37SfEcTc4IOeJ45hTlS+zVRxdo491xmAEk0QT74NJO3nZlqwROUmjnzL11zedI
	 rhhW3SZEoUSiSoBx+0TWOKgj1PnJrxw6BBwJnScKrcnhUQ9cNEhatKYixDpfpFbldeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844879;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=;
	b=42AXNZTeQExVjPYH0fcTuqkCBEla3LDf/hIaJpt0PbQQCKR+0GFtMAimEbeRhGYOo6Sn
	 wiTC66pp9uVQIW8rNFO/LaSRhtvVtqyqkev2OLj+VhqAlDI1a7QIoNQjn9aUKjoOxakF+
	 v7OLvOy+DubJbol/rwYWo8X4g9MgkbQQw/qr3tNFFS87iZJK2Zoumu2fM1QWuI7f423No
	 SCzarapFaSUjBs8KEcvLedu4rAzln/+43etUhak00ZiaS5XBgENH/w1P5i/D07ssVysg8
	 bbxVO4G8UEJ1sX75BDIF9BBFtbtfQOoGerN9oLKNcmLra3BXCA0hyUR2WgR/7OqrbSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IC3qfmLs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JjkKR1hj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1D7606A332
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 09:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC1D7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IC3qfmLs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JjkKR1hj
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7p77u1846744
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 09:21:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=; b=IC3qfmLsEzJ9thK2
	4Zg6m4AmAYihYx/ddHc9NJW1yVKx41Wi9vjWZ8uCY4jzJrZ8ItX04F5CdOwNnPMi
	d1zx8Hx/ctKszBvvCwwcNVgLjPbNOS2qQdi6ncCqt/eldngY6K/n424UCHSvzRih
	xoIwoevTurb1N32s3Dk64VJtYwHxvqWuoXqG7FbBo25f8z+3QYqB52DVinQuzIoN
	uCDfby3uZUgM3oIrOkLCaZrRuCz+ZkxV6KdoiRvOC7zIhBh8qFI4OAf46vM9+YgR
	TrdrhSo2+I7zCcjADQrDgw7Ypg4E2cjgR/cOrB7BW1xIbl2NCXFtUl7ACmHWW8Ku
	nObXYg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j8jd7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 09:21:18 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-56075ab7cdbso4130481cf.3
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 01:21:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844877; x=1798449677; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=;
        b=JjkKR1hjVARlPOmGiYxCJsmMEmD93cXaggmjX0S7wHfycS9qCgFoa7g9KBfXKlCgHO
         c6e+wFHVQ0FiNH2PAYbpGlAEN5wftuiNxh7vJCLisEbQ4OncC9VKYwVqcGMO9GF7Pkyc
         XGH/vEYRPkB2qp5bfx9BE1VHtxUeHeuS0gOnBhCQmXP8SDAIbVkX9HiRmJf4Ps83rTif
         vDWLHHKooWPabABtrb6aJNc32QJK7JXXYQXGqA/EAwo1IpFKiTcUS99h3VkfTJIC3W1M
         gQjv8kRlAtoCLZ2L8mJhh8S1cx6+3IMXFMWIB5DJfQFh3sWc/G6oXS/vT2+oh0UxUwai
         SPsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844877; x=1798449677;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=;
        b=pmaTczW1CBW361TTYPNjl6bN0KeiZp8efQr+RLxW13eR+4IZn0hh0jdSWZ6AZN7qst
         9UVZssVdVVBzR04zhCF6nLodtN6eWylrQSs9BkpcxwYgvHl4ORUAKvZLunLxhUFnH1Mu
         PZKKNXt3OWWvnh6H0WMoFoB9s5sdhy1ax8o7PEbebOIdebM3ZJeJDMp001ZriLH5M83E
         RI5B9428lKCghlGl6V5aMcoroIIgH2itd6T/lAXWlAN4UTj7XLgt4LM1T7dVR9FEZYe9
         BARLSiSyEtOJqS18CZC2/kFecVV1Fd8myyAP2vrX8aDpx4ZkhE43wbBNoUgyCKk5uUjO
         bqGw==
X-Forwarded-Encrypted: i=1; AL+hErFBxmuLgU7V603Ii/U7YnCyfOWAda4fTKRb/XQ2VDK1e17ujit5YAT+b+5gdVOejOAZNt+whtuZpeI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVprour38I4J7p+NjKVUf1D/+FmA+Aw7OWn3jR2wKMyQoVW237
	q6+p4aRemsHRDj7m3hx/wXg0YkU7MyBemZLt3MTekMeaKFwnFFR4srM1ZrNzXXcwUJafnM7eZhU
	+8ieKXzH+uhPmmS83lIcCIW2+UZS/byBzgeziDG8hxLXKGNHNfvn095Q7fl2a/So=
X-Gm-Gg: AZFdTZcXyZoy7+ZSY3E7AYYcUdIJrbIBVJlLqveG0JqjodWZ6iMb/pnqAVbln6htvdR
	g5JHnwEs103u3rT6yzU/+HdRDfDUaoconCGYDvROpwYv44rE14bUZpThpND99aTCiKsxqtRDFaG
	y35HFrPJOf8YHijQM4YilKvulK5mkk1S7ToH7qDxj1tIWWjZIgKJ/xh7gPXS2fWM1FKAFhURNtI
	dObMvCiHVaNvrM4v8NSl8Szn+I8pQDDFYF+D8g7zcfd/l0OmFUDQl7djBeoY9tQKkg44kpXZRz/
	Urd09d/r7ngkTGI9O2gdWRSqqIgZaepvsxn7GCGmW5CQ7nnxPr7ELtP25aILdotU51q1bxwOtoc
	QY1tws18FmCfdsJ83ApaEp1n9QoDzQ8Jh3N803vCxAkP+aTn8WUCr9PPIIeVpfdhWABVcI5H054
	4dPygiqA==
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr123768911cf.0.1797844877157;
        Mon, 21 Dec 2026 01:21:17 -0800 (PST)
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr123768581cf.0.1797844876679;
        Mon, 21 Dec 2026 01:21:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm820365a12.25.2026.12.21.01.21.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:21:14 -0800 (PST)
Message-ID: <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:21:07 +0100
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
Subject: Re: [PATCH v16 58/70] arm64: dts: qcom: apq8096sg-db820c: raise the
 GPU rail limit
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX1pH4lNQlAcyG
 ghzIrnJV6dZ+p5Ga1ANa1GwAJSrBXUJURNrPViv6V17lyNPQR8e13f7aL8RSdDHtVGj2g2PiqJ/
 uaz8eiCxZqfjax9y/v3yXK2hZC8ACko=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX9cDEJzlC00P8
 Xp1cTJmeFeOx0xkGt434TFZbSrRQZJ3b9rQcqDcje1XJ5YoyQncwa85z1pu4kOT8KCu+vFS1v5p
 4+PRQqk/fGVg/Yh7vmh1OsQ3OGFE+XTSmiYbkGS9Bp1r9JQLXjLrWz2QFylaTUkyBsTkcPwRtiR
 5sMYaB2a0m2yiDNDy9e78Vl7dRIeGGaR/t8RZhUECBihgHaIDlkZciKzq5ITZn0HjrKrLbyLtbT
 LiZZ4nROQ1q/YEmIJb/MzkZ8ckq1BeskiRLOZEs82UOYXfLnQcyp37OXjWfUlbMOZmL8MQuq277
 cVZAtLjCfjYSUVBaC+HdFLiiW2BqAI3ULTLrjyeIk+Y3t/DSFySuhMKMz1a6378PyADDC/A+8eu
 MEDGQHoK34F+EwUHBQkS/9Zmmg57r2NaaIMQP5E2kyF6IykKeb0MCnPrO+56Q8EJZ+me8dFxH/B
 5GEH6I922+z/euXgaKQ==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28ef8e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=WDuCb9DdE7Rc0gkkoWoA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: 1-QvrpTia-QVPb44yVrTLDOSdFrYHIi-
X-Proofpoint-GUID: 1-QvrpTia-QVPb44yVrTLDOSdFrYHIi-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
> but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
> corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
> scales the rail, the top corner can ask for more than the regulator
> allows.
> 
> Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

This belongs in pro.dtsi instead

Konrad
