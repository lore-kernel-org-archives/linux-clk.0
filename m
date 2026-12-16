Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420638;
	b=UKP/GNIBJu2y9CjOcrCEnhZk+YrvhDMed/sW+uCRmsOhm7SXyTKB3b5Of2T9m3Hx2+aR
	 OFxaQcaA2aXYH48QpXiG9i7fVJGX9s8o0bSQFkuUsK8p54YosA3C6q/Zfwo3j4gB16efv
	 fBMIeJ/20MVSU7nxvvDiFyTGfHzN8tLKuiVrLVEqmDX9nHILioyBE/s/bePGWp1jTqxDM
	 4qObTFsgdq3VxP0bDpicZdS4IHP18eO6UHc2vg36woXIn/klbB3BqWFBSAoKcWa4fQBEW
	 NYB3UAWym2BQJQMGgs5/5pfKj4w77/voTB1i+tJJzPZtYjfekZ2LsV5oedHHecEYHzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420638;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rCHI1iQnAnft+j3WCql4QxZC6f8WLapSskjeW29MzAA=;
	b=bxNKACFhYOvHuNIkV+crD3rUrI7RQxV3bt8aJ6c5A1EaP8vZG4G+8K3rHl6O4oSyky9X
	 gdfd0d99JpwpBj/1g7cjqyAMYkKjOHp/1WN2KfON5fb6aer35qkQYMA3uCXaQbmq4Reto
	 hchZe+U+xKKRRJrWMOU4EV2FlW2EAUDEFWhALivb96Q59AzIopWzj9WmEhxQZHJq3Ycma
	 dhiq5/7v49pkA/8DxMMDW0RsxHva0l2rEviqDxoeWzDzxhc8zlJYwIvKKPAEy2ctAwdCD
	 bmeIFi8NYoLL2O7/jFkbqudF9ICQp0Ldu3j9dt+jx03KQpIrJins/QLwwUmmxUe9s7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyLYWfS6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cN8dFq7p;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C892F606A326
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 11:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C892F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyLYWfS6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cN8dFq7p
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9qBFX009105
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 11:30:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=rCHI1iQnAnft+j3WCql4QxZC
	6f8WLapSskjeW29MzAA=; b=FyLYWfS6gdEzTnhdLQF79vtN6qQO6UoFzn/Ut+2c
	TIKdFaEUdvia+FJ2jzq1eN5o5lkWcVRDkJN20Z324oWQu8aVjkbbcfDgNziwqIrb
	Lvq1OjPG/wXoICwRmR8l3FLne9QB4OjQLQbwspO4uCzP8YVOKKBlSnI+YHhBpDeL
	K+Evo9lbqKDC6WcTNqLymvW9LrSY2QoGwAdnwpjKK6QBfIjWO2Yti4neKeZMxoZ/
	yKvr7oeFOea23gj8kBpohNDweEtsdjrUfiJtsX+gtbfu+i+/QqyiEcQalTPWT7h2
	x5R1H7NzGfnTYX0/4FAE0bKAqjjW/hXOVsyyGBzUrWj/Qg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0ggdu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 11:30:36 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5383d650f2dso30230971cf.0
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 03:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420636; x=1798025436; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rCHI1iQnAnft+j3WCql4QxZC6f8WLapSskjeW29MzAA=;
        b=cN8dFq7pb3tcPeDqpRBSzojRjj23ilTW8mUxztkkHdFn4DfzsgESIQIVA1feP65dkM
         l4Segz6tLtepT5MfiJThoLSm8iyEXfhXXyv9pWIlnVa06NXtFCn+1qFV44nHaK20/0/z
         NG/aoE2auU0QWzY3jZActszd+hLf0fUbVz9xn+P/Gk1jI/Sgbve30gHZW9NtqnG5W8wz
         WOAZ62zUI1lyNlY9OxZYTvUsKk/BF8UDyLX8vOD6JhvZbumCFfMuvk1aqjWchQFZvFdN
         IIsscEwz/FJZ0GIaGTfcBKxd+z5iUQSH7+O2Abt+tPQdXeyoKH6Yad/A//5XR9je0ZJw
         065A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420636; x=1798025436;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCHI1iQnAnft+j3WCql4QxZC6f8WLapSskjeW29MzAA=;
        b=R2s+XUwfTw4Xl3OapRKLtMVdDUinycHyCm3Gw23i92yXsOcCy0B5qZI9F///dRvYNA
         rYGWGQ2Rs8lDyBZEf5CuDdNeSW72JhmursY/gOY5pJNIBX75aNySjpObSIqK/74+ac9Q
         yD9/8IqxD4nsp7YWS/j653qiVXCyCUThIEFQQJrNVGCzSFIjWeexn+NmWdbdlTjQYEor
         dUY7jDgbYUmRvs8NyxzrG50CCO37YojZiiTSS5zJPG1lqlfxWTJ9gW9DfcYNQDPEMeVW
         tycPOWEGJt4megi7hg8kifgMjzNDWWTkpjg1scFR8h8hSNPHSHnLPrywf7hpiUer588i
         i4oA==
X-Forwarded-Encrypted: i=1; AL+hErGB6VwTAVAI+WAhzEMJcfLz+V5sVnnz2oKDIGZy5Lm55dj00FsWQ1unoFL9uGxQTUx2CSuDysnXPNE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVs6hJfA5zNvL1GuSlzD2pMT9xspQPREialm9S/gFu1SkX/a6G
	dTcXt7j1MiCJiijm0JY2eN/pRRX+8DJIrnwzVKZKVYGwxMs+DWPPh8xokGtC/tLMI+H/g4aA5/Y
	s6WE0PNDcBUvIjK/66vt0wmhae5v+jPqJZ3hSVNCYf8xeFTrAuKZBu1x9BuQoWwQ=
X-Gm-Gg: AZFdTZf9wUioX3d2QJAO5o2uWEwIznQKnhy6wW1kYpSDapHLM+b6VruN5P3p9eU5W0N
	JfugjRV5d5zrLDJ90SSYabedkMwzIW0Mdzg37eWTY0AfGrGGvNtCt5cGW4OVG4T+NGDQ29Rg/BA
	Gu95CJM/jEbznY0ETh9IozstVjJeEFRXt1XnUJc+jOUvWfLGtB9rFVNCdJRImjcpKCk7BuDrTRQ
	aB3OOpB3LwRpRFpFKDVj+8zNM2sA/j4xIXlIi2kO4smCrggr3J3UibC0iqEJs47anhuOii9apwh
	KtHJwkZ2q/upsSlI2kS6iin2mxPsOKZCgYGGNuJUPYhE2b7fIMh+U4PYf1q/P9tKsttlhd6QXHt
	x9lvxkl2wQ0ZbggEslNqLWPgBmSCTaO0Tym+F9dhmml10VYtjvDCELXgrrvv5+ku9oN3SIbwoag
	s=
X-Received: by 2002:a05:622a:1aa3:b0:560:3e17:2d41 with SMTP id d75a77b69052e-5603fd75f88mr27300421cf.7.1797420635646;
        Wed, 16 Dec 2026 03:30:35 -0800 (PST)
X-Received: by 2002:a05:622a:1aa3:b0:560:3e17:2d41 with SMTP id d75a77b69052e-5603fd75f88mr27299821cf.7.1797420635041;
        Wed, 16 Dec 2026 03:30:35 -0800 (PST)
Received: from oss.qualcomm.com ([209.198.149.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm5286958f8f.56.2026.12.16.03.30.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:30:34 -0800 (PST)
Date: Wed, 16 Dec 2026 13:30:31 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>
Subject: Re: [PATCH v2 3/8] clk: qcom: gcc-msm8974: attach the CX power domain
Message-ID: <grruv3l7hacrkc67eqw5d72g6yveh4vcuxmvxmdrlyhvxmcfmx@rso5tp3sbtdf>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-3-f0ecf46d43bb@oss.qualcomm.com>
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
In-Reply-To: <20261215-msm8974-usb-hsic-v2-3-f0ecf46d43bb@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: Q3gZSA4aBm57KxRX8nhEUGiT7frpMz9R
X-Proofpoint-GUID: Q3gZSA4aBm57KxRX8nhEUGiT7frpMz9R
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22765c cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=nW3Zyfb0vyv1VB91SdDDGA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=xILP1kl06CNe8KIXFOYA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXwB28mh+U7ix8
 /j09xQllb22HerPDyFKGDAqD3uX9yA5oSrAin6dEquOFGRR49MXH1EQ2wbFcCz37osvtg56FXn4
 K+laR3WrXi+CWrnFThZdxx7v+4jDe5U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXyYHkUjYC0YC+
 hb2I9coj1Y8meS6XwY3JNKhoNxhSx3rqJCPFluCEeomdaornjlKE5zxDEl/KDSntmlAaYLb2U6l
 5LTVIdHsP6vqTPAtdPxyKKfPuGXtilG6AqXu71y9fKe/P7YzbsD0G8G0HjKBEIwyJH/PG6C8GK2
 INjd1fPB6Z+CpLtZ7nRfH8+knqtEcgAIXnsRhQrkNBEy6Hu9g6DFId7d+kU85RxEtNVtwrOV0uX
 BKs2lSt2xZZFglup6mlhMPCvA1j7wGyM6xa7Q6D4TMkLZABcKDCUaaU4ZWVDAZFy7PPZG+nJm3U
 GThXIruZzUAL98FrX+s+siRQnPwR4OZtyGkn5s6eE49fHyxJaafdPeC+tCk/ZJRYxLVK7Y9Ff5F
 Wlz1HsdFXBBOChN9ucu+o4xGftxVG7/fo24tNY8qY37G3pilGjqjzYJ5iwUgRYkedw99NlvBF73
 bQdsDsRxRiJ6SVFMY8A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On 26-12-15 20:51:40, Dmitry Baryshkov wrote:
> The USB HS HSIC GDSC sits in the VDDCX power domain and its consumer
> requires the CX corner at nominal or above while operating. Set
> use_rpm so the common probe attaches the power domain described on
> the clock controller node and the GDSCs register as its subdomains,
> letting the genpd core propagate consumer performance-state votes up
> to CX.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
