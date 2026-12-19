Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679069;
	b=N7E/tk0cSDI8DD5z2zpD+SOM44ilIMUdlgXm6DYICly1vy3iteVqI1arJWQn8VhrKQH8
	 syVAj2gUrhyIe1apREvq7wXSltBSlAfbgLmBD2OjrcrUnHyt8OZMn5hlY3iyZhOkAFV4D
	 k7Ts4JJexAqhCTwC9maMSZ68CCuNTKMYj3+TuywbcZzneJRHgi96o43el7HjfAVZC7mhE
	 3ZOYOIOB53NhJpOZXbg8TJmqM9X4cyXyQmrGuxs2wlhe/NPgaAB+oroDSWUlrwPuyzoHT
	 7loXh3Ixxu+Bf5dOUc+VU8tnNVnbvd4Gkkt9/kYKKLRzxHUcqMPudfEfXd69Ub9/iZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=;
	b=HFUz+vvY9bnfVltGl/dj7zd0JcqOUe/N8zvqJXZDvJmsN7ABIaJKdWyxn0pey6w92ewi
	 xZe5K3NPQ5wFr+CxQoPIHG3x4Sv+7+BMRN+hDnRPxqFA7A20xlGC50fmEb5s+RZPnlc62
	 219Oy5r8W30lOuFuLbCoByXsXiztnfPvhh+J5VTtyV0tngLbKsoDWx2I+AYUJcmZZRReJ
	 PdeOnv+c/GdJ5L/KzPDmSiu7VoTsR9pTPa5Nh9GwbecF3sWT3XulJ+T7vYv1wXe7jmQPa
	 fq4+YN7PoWiXjMV6OaKCzL82JHLBmJaDQoYSXoLBFbVNWa8MU8pz9ZPjUdE5n3nu2aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohcA7jIn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PlV+jpB0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF3D606A334
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DF3D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohcA7jIn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PlV+jpB0
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6ts5g771814
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:17:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=; b=ohcA7jIngBc72mAx
	qmG0Y9GpZrPy5hOKkuO7J2Vxz+Ek9h7xSaaDjSe5zk8pd33csT/4WgFyfSJT5npl
	6Cze6fHB55j1fDI4hS1foTQacyED/rR/bU/lk0qn0g4zeQkR8bfav2E+NP4U2G8r
	BF486a4Xc7gzDBlEOJUu8NLZpNef0zUHQqSovOsa2bgkinbrc/mF/0tnFmaBVYkJ
	c3rvmavugUBcBtqsmg0soHtgdai9emAEqiujX15z6lEY5w7ozcZYRTXBeyyj1rv9
	T9ksIuVochMaDiFZJ141xhdJsTDqkdiAr00xW5ucoc5+nCXJguQ9aoepWxLdLheh
	yPIGtQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes544-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:17:47 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-943fffbc5dbso66466585a.0
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 03:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679067; x=1798283867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=;
        b=PlV+jpB08DSIxbAc4yq+4WA1m6ft8Cf86jHO7/IBazBoO/biTslnw9QThfmmAxceTn
         UfscnY8wSjtd2O9bQg5AfhIEzakHQgzcIQJxCHe/5OE4dAZe/QrUGU9qkIIxpWiSN0JI
         MDMXFqRJ3bjKNqEaKlU6M0ftcgeIwazRR8/+qu0iJSTEe68GyLS5tamHOpYP6qjYOtcu
         FCeLloA36t27OGfQuafZ8lTs1mfYW8ZQV1gWqQ54vDnv+eihiOKe6HAHqaKKs5OdL0ON
         dsJUADOWfGU4EogLwPIiPs0RLcl/nnt46NErDSHYOjGZRne0LLY/ngWZRweZ5b+6Vyjl
         qEpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679067; x=1798283867;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=;
        b=pZ09taLP7TFr+fGNtXbdvnWYe/FdhH6eP5uacmHDl3m0s0o5DctXdGmAlfBAU+orA7
         ntiJbp6DZH2LO5rXRkuHr+fJvpoDcsRMhm4FS5Y4sNMWbm41Y3p7TQmQ84lcgma+P25c
         tDPd43wR41PRpsAjE2ZCY+Q7rsNkoTINrzpOeXcyna999DHdCCEyApHeUsj1SS+UNfxa
         DvEUIsQN9Qtlor+zMI78gQiLdNMtFHtruR8FznAA8nJMRqna2UzL0CarYa4duEtqSBMo
         GYzq5Hx9KyYGrNMQim1rIPYo4N6BzR6E3dHmjFytnpD5LCRaUsdD6bW6XycNFObDDemn
         Paqw==
X-Forwarded-Encrypted: i=1; AL+hErFpxQio+3cXW2cn0POJCmR0u0RLoEPbTOKameI9JMCreIhJiJibhvIJkhglJDhVaj7rJAbgfbor60c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoJ3hU7UMnkLQ2gKp4Ei0+Vr/tQACgFtkeNGy4/oExs5oQyL3K
	OOIL+VJfzxJfepOXT/Yf+Hz+p/3KSGpVQdp3+HsM0dnA7H3JEXzgAyeDGksgW4ySHPDMuqJWsTW
	Whw6hPfg0XxRWoak1qgecpVZvcpNFG4qhFZ/gdBYp8CruacgKwJg0kzaGG3aRBrs=
X-Gm-Gg: AZFdTZcr5ll9Ph8lFpUzgOkd0FW6ic25F42vDvI+VuIyGrMmC/MwqZLXaHDElxxHXqU
	nVQ4dn6OiEF583mYtGSCswa8YtJbhm2E5KEKZNMCq4Y87Ne0nS7zR37KUiXd5BZVn6r88i1AXEm
	3Lv9cuL0hX4bl/5yXwI1j7XcsxVIHXoulZG/DTHgCeJVlJLH7kFH695cIcx6eDvvH1JlEOpWJUB
	ix59tm3/gVMovDDF+MUcNUY7GqeE3awQbr50qY8I7/+Xf8aLLQL0Zk2P20RSfHAQKy4KsSlKeAG
	eZKRG+pNtdF9PI3rSdXIn5dJY4ZghKJWFOAfF6qp/zQpOm9vkFaEgb1YtiK6rXE3o3HylKhGYtL
	RM++e7Afu405ieKleJK02yO+Lxeg7aoSF99AL0XQIhuOLMK+DvxXovI2eSsMlhiPKqfCJU4tsEY
	fJ7SAJOA==
X-Received: by 2002:a05:620a:a194:20b0:94a:fdd6:11c0 with SMTP id af79cd13be357-951df04c60dmr222033585a.6.1797679066960;
        Sat, 19 Dec 2026 03:17:46 -0800 (PST)
X-Received: by 2002:a05:620a:a194:20b0:94a:fdd6:11c0 with SMTP id af79cd13be357-951df04c60dmr222029685a.6.1797679066406;
        Sat, 19 Dec 2026 03:17:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e2fsm34087666b.5.2026.12.19.03.17.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:17:45 -0800 (PST)
Message-ID: <a53f0283-526b-4add-9309-b6a86f236a9d@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:17:40 +0100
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
Subject: Re: [PATCH v16 01/70] drm/msm/a5xx: power the GPU down again when its
 resume fails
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
 <20261219-cpr3-gfx-v16-1-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-1-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 8MlSg1IX8TuEc67Mu-154J_iyHjU6zgK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX8PolC+in6Dsw
 9j0deh3+tfy8C59HBI+jIyr8AxW/9uP8+EWFnyGb8z5MtTEdES0KahnPpl61hacSa0dlYqsIXOH
 g5B00TOGzYun773OqZ695nZEfT0qOvTkQsiKhOvYiMj8FTsn9Oa3YqqlOkp/BO0Z1XrZYO+1HVS
 yJ3L7aRQVE6znA1dWyXNZDBgRB+wsh1LoxP3l8AXeoK5sbQK3LSMKOvvaRH36XlJz0QKc5M0t3j
 uFra+r9JToZm5sdr2swLrnCNeAkDNzp6xQlFJuKq30e69NHYi1Z7Hr35Wvrt4f7n2iYHtnD9uv8
 I/llNL1eZIDesW2oPMEhH0l51X3An/d+ZzmXPNkCKeM3LYKwZkRwGEblELzTuDSnx7bzIWOC2hS
 hGuBHQ/azHhSvNbT4vr9MWvv1M3EtKcU4l8UIawmfRJJGLn/FrHY0DFSVtKGKEzCHMrKntnolb4
 JASHZsE+okx2eZz3Aaw==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b2667db cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=dWMOtqYE5K2LGFHnKUcA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 8MlSg1IX8TuEc67Mu-154J_iyHjU6zgK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXx8AcFzikrK8t
 ajjxEcty0cQlbPeDYeHddV1ud+D7HHdbZSSQ0n2XTOLlYtQ6+DEqzXJRJUbGB8vZ2lrrLiN+O2E
 QlP4eTQhfxIR1bWEGFgX2Uv7ZpRgce8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> When the RBCCU or SP power domain does not come up, a5xx_pm_resume()
> returns an error with the core clocks and regulators still on. The
> runtime PM core then considers the GPU suspended and never calls the
> suspend callback, so they stay on for good.
> 
> Undo msm_gpu_pm_resume() on these errors.
> 
> Fixes: 2401a0084614 ("drm/msm: gpu: Add support for the GPMU")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Sashiko suggests we need to fix this harder

Konrad
