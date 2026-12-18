Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590257;
	b=xE1yXyXeHbF400aGffW6AwAJdOtDVLQO3D1rZktj7pVwVdcu7arw/w5ehp0GImqS4VGZ
	 HgWs6Hqa+0Gf5ftSdiKst6lT3JUaqrTLvnCgpuXO2OMRCHY5GNGTKNaQCShc6XXwSC5zK
	 374Oc2D4MBlN7HfYOnG0uZfaHkn7nhBxv0xPXI3gzDuGZzkr8dVZwFCB1yEN8/Xxaf6Yx
	 7C7RkXzCR7bcknLTSWS7Jw6NQI2O8RqB5ZLVLae2tcwr2Ju8z8bzO318YsRkIaDLBeuPu
	 wh+v0iX9z9piY2Lmzt9xDgsdJ/gXrGid/0W1SsWOnfdWdq7sLxrWa7D3F3boXF1hIKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590257;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=soFXvMsqJSfQshWMJ3itZrb7BCzesD+QBUxKlHIY04s=;
	b=AO1hBWbAopuvxjJFSHa/h/cP/t/BVJFwUrcxv2kFXw3zUYh+FN/lkGFiQfNgMWFSsVl5
	 afrvRoyfLsN7D9IuKVi1xfOUvg99eu/rQ9XEdO8DZUh7fMZ29h3xxNI5gLVv94BNltqc5
	 izkmAqYEtYWf0PN2cUGjqWfWZZtiBWLg1bsM9JNRxWySRU2uOzL5vEARnnS8FQ/Uct+uw
	 DBS5gIIoxIDTgmkgcWsAv3Cqn8Q0ZvMS3noqR+W+3DOTsDIuhhS/kjEQ/nGXb/KMh2M9/
	 6fQlL1qsvqYQrYvQfDHWzja2GT1INsbHTqBI7ZCfr8Q7tW/Yj7pEIbSkoZc9IifgwCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SU2pMz7q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vl0wUvjH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF8D606A32E
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CF8D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SU2pMz7q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vl0wUvjH
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PtWB2852081
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:37:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	soFXvMsqJSfQshWMJ3itZrb7BCzesD+QBUxKlHIY04s=; b=SU2pMz7qEZoMMWEZ
	bOtba31LuEERgSlAfQliq8HnwAcGyRtOYXzo8cGcIxdIxaU0to6k3GBnIJimVxd0
	jBb/JtwC52cflP5/EeXBTOnBXWzMXlSWv1XbNQWSufOHilErLWvDdsGl3omMcCYI
	3/n585vGm1zoeOcm8bSoKracvQzD/GJPJk8KIA0qPUuga7KMKtbp65Ren0+mxyfd
	J+u6qq4iC5d9c98FuadNL2ZyCHLhsy8kLQgG1HvzDTSD8eAi+7oHQRsi/otC6HLA
	5QsqA6hWYRCJdr9V5jr17l9lgdRK4iOequyYrMo0Ov3YbgIjg+7dmYN4tEEW9GBF
	rpKPew==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb90qc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:37:36 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94fb7740639so22836885a.2
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:37:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590256; x=1798195056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=soFXvMsqJSfQshWMJ3itZrb7BCzesD+QBUxKlHIY04s=;
        b=Vl0wUvjHfINEORCJMiOPpus6G2K61yNnAtaaNSx8ocvYTHMIty6gEr7PcM/RU10LFX
         EQLHHL1/RyGRNQay4g+X4skSWjUaF71fAK1u0O6JUkqTjuZ29sBlsPKBbd6Ra/gD2XfP
         BC3ghb0mcY4NPa6sbO+6+n8L57GFdDTDwIaLSpPrU5vxjvY/yLJgUnR9zcpPgyJ9tDiZ
         lgtCFriT29TTWcnMAtM8mONfN612uXQy9Qai5bl7dYqXcDquoiNAlHZA+vJdOYOTcwHr
         HybP6q+i07xFNSG6o944o9LU4EUZo8sGLw2jKW0++pAuVFk5X46GYKxDKILwk8sTjjdV
         FkCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590256; x=1798195056;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=soFXvMsqJSfQshWMJ3itZrb7BCzesD+QBUxKlHIY04s=;
        b=XCc0mUgscUR87PE91qpLIHs2yhg3r9RltLgJoA4DMSl/66F6+wvlCu0jX2xi9hHepU
         DVzp2Igdt3bboNi0UXvo/lO8iPhrQKQpp9x9u7Ev8oyZNNWtrts7TjZPyubD+iBLFQ7K
         Pdj+QNAZEV+tbaQ4wbeXA4yAB2b6WTPxujKBMg3MJzEqZVHCaAu3ZnTTj7TZ1uhrNm5h
         tLo3IbYPusKi1JNC055SzNyr2g/u13uiI7BbeJykS7Ne2skUpZ0HTBmVYSj3+aYKVEy8
         +SGOwSmSXT0IWmZ1r7WV3auNNoi38fclczXHOa4k6Km/TgMdw6JEj52nPsg67LLf/GVg
         DYKA==
X-Forwarded-Encrypted: i=1; AL+hErEFiDQ1A+B+sTOkZcC1s2g8jXxtHGBb0h4JYfzpSo0uBxbjWQZb3H0FMe5xcmiBb3JM6PHvY7UnpDY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYCL7V3MUcS2DKmkI8ImYFGTegZqKEwJKkhxGd4jx5Zwagb20z
	gKDZeKtQYPz51Qyz43PNFLfNHzsk+SUZkwggGWg+uSk4Z/WAEywK8mZ49qfvlv0sfLSEJbQZypa
	yCvn4T+WfuzQc57KlNGhtXxWvMsqiKFveVt9NVXubgiJkthrMIgY8qEaJYfLwhFs=
X-Gm-Gg: AZFdTZeky2Woboz7QyaVVrlqNh6nG48uXlxxnMQY3VvtqREf1mn2Cz01lfnWN1Usp1K
	MiikyXirOAqO7dKtvIbbvitcRL+JWEUu4BNafHIRjtnIVXQzUAZ3phwTOLfi232VLGqedE+v7lr
	tBihi9LXyJdDxQN9WoAd85e32+tqt6K0onwbc9/QVd1Z7bx28mfHb201rurQrgvj11QbiCzmAP3
	tysVF5lof0Tv/Snwxg7Jzroz/tZ0S37aaCwbuO/MW2p53g/Ubmv9T3n/0eWkoseh3dw72j1B9c2
	MqpsOo0+iOYi6Gj4Mtktd/gqnITB8BZf4pNkT1pQYYySmhwNq2cRodz9IS0T08RS84OJYuzYtzv
	EoX84RWq7pDFRC19iaVy6/Jos21vT52aN9s2VL3vOPXva6artqtwE8XMWXJqI0xOwauwesAa2o7
	1T+5ARSg==
X-Received: by 2002:a05:620a:170d:b0:94c:9538:2f0d with SMTP id af79cd13be357-94f12f86843mr1110669285a.4.1797590255795;
        Fri, 18 Dec 2026 02:37:35 -0800 (PST)
X-Received: by 2002:a05:620a:170d:b0:94c:9538:2f0d with SMTP id af79cd13be357-94f12f86843mr1110664285a.4.1797590255259;
        Fri, 18 Dec 2026 02:37:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb4305f290sm1553922a12.28.2026.12.18.02.37.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:37:34 -0800 (PST)
Message-ID: <b12e6efb-2e47-4e7a-8449-5042e2f7d462@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:37:31 +0100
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
Subject: Re: [PATCH v2 1/2] pmdomain: core: Add devm_pm_genpd_init()
To: Jesse Casco <jesse.casco@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Abel Vesa <abelvesa@kernel.org>, "Rafael J . Wysocki"
 <rafael@kernel.org>,
        Herman van Hazendonk <github.com@herrie.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261217204223.54227-1-jesse.casco@gmail.com>
 <20261217204223.54227-2-jesse.casco@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217204223.54227-2-jesse.casco@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 7FmgdZGnKd-XqAwZt8zN0yBVMULafg4B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfX0TUa/969rqWc
 icG/8VPQe0SgGbBZ81v5/cKZvMVEFD/dTl9ZRcgn+OTl1UC9XSYyhSdVA7ZEQcOqNcam6HLEWxO
 VKRN249hhOZ8UxCO3f+WHiVM7tufRnQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfXypY87OgwSVf7
 d8xRA7dh41+KnUI10yspXqHlC1ByeFCytR13PLUwzt53ZIw2tMAiPBIzOqRmsDxvTMJMoia2TDn
 Sn8uJIGyJbZk14RWMVoIaKW1KF1tRS5DaNMmGUU0KtHPEFZpFuFnuYB5uRzDz2GkpefvE28qikX
 BVDWtJnhI30pnVuYPnOLDDFcz9sXfZBnu/b+Ym18u9r/4mQ614D+L5fie1b6lMVZ087gu0mBX+b
 cKY+7vaooQGS6xN6MyIl4PIK5Vhy7GSysecg/4gwlXkv3NozfnKC+sjSCRsy9nzjaFZHDV8PeM1
 n2+cR5omZULQsSWscuEO4EtKbp/uIBWerxNBrf8kljGo0rDdB/oNpTa53U6sksT0uQy1Vfri1bN
 aG/vnE3TMsEggVXyHW4jqrtuNaOBn7gtfkKPrZbtpuEXfBcRlFJcGT/i+AL355i5stUngq5nrDd
 ZHpGXXnOV4b6HnsKNGA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b250cf0 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=6_NylIQNqh7gXqHMozwA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 7FmgdZGnKd-XqAwZt8zN0yBVMULafg4B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180042

On 12/17/26 9:42 PM, Jesse Casco wrote:
> Drivers that register several PM domains have to call pm_genpd_remove() on
> each of them when probe fails, and again on unbind. Add a resource-managed
> variant of pm_genpd_init() to take care of both.
> 
> Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Assisted-by: Claude:claude-opus-5-5

Note: this tag has been deprecated for a while

> Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
