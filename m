Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349334;
	b=5W2gNyXbhfasyu2eW7aicesdoO2Bx/2tyAa8qrmQOI90sEjfQ1gQJDpJ4/mxvnDqu76i
	 7rZ+mZL1kex1JiYhZQshQ2H5H/UDIWspGdJjLjS7fkjHfSC8hdcvCh7BXCdJl770rHLbi
	 LlcMNRFslH5VUHAJrSRhYSAO3BnduZVhziwvDLFX28z2ooFOXO1MVKCmbcTr4Wxk/umN2
	 zvB6vYsLqIZQ++eMVVaqAJAWeNvetgZVUYi7ezbJZAKXZogtqljdexDXuZZomNd8eX+gk
	 esBH5RpCmaoWzg/vta6IqLOnbOoDml7Tsfd7aQrJ57ZiVb2Ud+RRHzs/YNp3kg7Nr3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349334;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Xwq4e6zGK5jWFr/XVbcrdkXsT1dvicNWCw9RZ8AYZcM=;
	b=apzBlZsVxsTvUqqj17t/hXqO+YneHwU7UJiFGqMh+mzReiFsMzCig7aprxG1Fe4hwIQa
	 dJ66zcFPGQdjyveqDY7uCAqj0j29T6nDFs6lEtbgVY2yxThipBhzV2jvbs6ilyl4Tpyd0
	 bzWQf3nt1BgWxBAmftt+Buu/EkwyqpyLfXOy/E/iq40p3PWPcLkNVur6m70P6/KIJpj7W
	 fnAzpF8OSeA3Of0y8aV8LLcbeCuuhQbnePtqf/s92Y2LR6j27E+Cyg0vL9cUTcJIrvgiv
	 +VEEdVS/ncWyi6jnbeNEXbY7HK0VBQEPWUiYyw0yAMPEklR92dIEfseihNCK9Tx06Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OeKeR+Nb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KHzCPtLs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B542606A31F
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B542606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OeKeR+Nb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KHzCPtLs
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1UBw065276
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:42:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xwq4e6zGK5jWFr/XVbcrdkXsT1dvicNWCw9RZ8AYZcM=; b=OeKeR+Nb6TVEJI0c
	O4ZIA/4TyKc0I6zc3mn6NwZp2zei6XII7J/pJ522F573oJO3BtTq9KCWKlZ3t7Bc
	Kqh6hzJ9uTlgiwE0jVvTJd9VB11vxsrzAz9hTHFX4RuFVFuNeWvOPRPOxoVJhbGx
	XkQ4EqnhkPOOl+5n6J/Gal7TOU2VvJIRtAnfXmQ8Stitod+X9PNpIfdP0mkKjfrM
	9qcGBGRztzIonyhPbMrTs39PXVXQQ0qzlr1oQbQaomKczKCiy7hGf6bpPXRpgmcv
	p2JAW1VvGxUzWhICyzyGiVmbFQr8KCrB5Yfk+hi6f3TFeeLjnlH95hzNNXDd5hgq
	ARILmg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd5334d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:42:12 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f0282786c5so56919e0c.2
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 07:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797349332; x=1797954132; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xwq4e6zGK5jWFr/XVbcrdkXsT1dvicNWCw9RZ8AYZcM=;
        b=KHzCPtLsDnw5DR8SSoyo1F3s7PvskYqBb2drjJT7VVfOjOOUcVHnQAua19nWvkXnjO
         lF/dGym980oNNXRhP1kYWtAoDaN51xI41r6dfni8hWrNZSZ19gCz2OOoN7fElpHC8azq
         /7E5XDpPlx9M1cj6XN1IhkS+uJo1a1F3LNXoj3BfcIKBIkGt7jgBzuUvFEm3YIAq5qEM
         lXgtLezl0XKgW52rqxNrozh93p9BsHgwWZY3pwEIoHHo5BQlOz3kkHSxK5tgGlMBdgMQ
         225phS0Y/7OUci3zyfsBxucTh6TGo0Os+NJtFbhqn2zXKiXTxESEz8GFghf7ZhPhirmq
         OGfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349332; x=1797954132;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xwq4e6zGK5jWFr/XVbcrdkXsT1dvicNWCw9RZ8AYZcM=;
        b=y5IrJmdTh2jlq0vwhNSpBGjKC6PQk+zZBQIE2jN38KSwqKEqnBONHtkI6ZQxKGfZ2u
         tSTYCXny5ykHmfL+7eWxWDlE+41oHb6uYKiSrDACrz0GZbebD2IreJnGIJ3Xx6fcubyR
         hYbYxmoB4vIrmGRz8DTNpfzPyZywdxl8Xg/27RyrzfHUfIcPAl7StZgtKfM/iykh69F0
         kRaXHDZrUPMBPZMcO5XgzdduD1ZAUaOLn6oTCeIHl9cP5QkUESQIWeLVmN8VqYxirkKL
         mofpnqcAy2BIQnvoOe2ALd4JjEo5v8T2lCt1SjKA3iieRHVTVRCKQaQCeWB9xwuM1hN6
         ApFQ==
X-Forwarded-Encrypted: i=1; AL+hErFK2IhsDSVZqzxMSc6IURPRsBmeLar5v52h4LZCzvMIgrWaxZ1iunH9R1BBZvY0vePF8SdqDyT130E=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6ZRMFoJrxUcfeuemvyt9JzgQAuGJt35X0Wi0g7hlBOW4uxFTN
	FQ4MhVyLHgLzf6Q4kYGo5/24EPMj11/r1S8UyyZUPhr2X0Y7J/MpuQtVz6LZAzHBEpYBnsHW9vZ
	HJdyVn0f5qZT66MYaIjl8c1EzzoOooG5VsM4ydPGjoCGocsr8m5xfafQ8Os/4AM0=
X-Gm-Gg: AZFdTZeVAXhGjC1AViBRURNBBPiJWQH82vZY8CguS7ZjH8Az/FlcJqpFu50sE8NRgu4
	fiBjJC6yyBEgVIWBAcH8WdCx6+VzyjcPvSpqUR1RqgnuBFoKlFp3YkwCtxZmqJBKg3JCIDPPHH3
	qzIUZICYDbc0mIBSbQsX+h0k/3ec3OgAaS/kcKcqhLZLk6RxzTYBzlMOdBIbrVdJ8xsOh6HV2Ch
	XuMCJ/6dEGv0UzbUfhAn0W2Zq71GiIaXhApvpUC1ildAkPfMyIuuCNROqHIG0Qr7s2kbflCzqJR
	A0HZ266Y7zKo4ekfm6mDHdO4nReWKCa5r4azwb5jrXVFLmyt5vrOf9pEg8EWq1uexS3kt0Ft1kZ
	59fKMwEZaS1058HdBElmbghikFv7wwsbv3Tj+u4gMV9G4r6tcGugP+5h+V77v7Qa6PUTtmx8=
X-Received: by 2002:a05:6102:6219:20b0:7db:f8e:69ee with SMTP id ada2fe7eead31-7db7c0ce964mr6837807137.0.1797349331639;
        Tue, 15 Dec 2026 07:42:11 -0800 (PST)
X-Received: by 2002:a05:6102:6219:20b0:7db:f8e:69ee with SMTP id ada2fe7eead31-7db7c0ce964mr6837797137.0.1797349331216;
        Tue, 15 Dec 2026 07:42:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8060f8c32sm838625a12.28.2026.12.15.07.42.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:42:10 -0800 (PST)
Message-ID: <78d5ee66-9747-4138-8f7f-28091310d19d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:42:06 +0100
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
Subject: Re: [PATCH v2 15/17] arm64: dts: qcom: maili: Add GPU support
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
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-15-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-15-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b215fd4 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=vvAB8UJDfwUDwcetaRYA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX/SFmR5HJCbNM
 tndCbr/GL5qz3i4CkRIUkuyHpoW/8MNm/M2IVd0+EEOmecjEAqfyTsv0hO2pgYp3OjDzXvt6CiC
 WGAXOH7P7Bd2m3Wrw4eLmLurYN00HR9a7hT/5Cokj9FOV1WYTINa4Ko7qFIOaHmjcZhRF68lJMp
 /2JX4FbNUqveNb2rVEYTwwXC4pls0VtAVa8LgAjfPjbVGNiqHo69Q4N5qUTgoQBmWwUxlrzfCic
 P6VppSnXuBnbmQTTV3qIS1p2/1P/C78Q8otzwpDhq6BMV9nb5jnVqg364gdjyBJzVu3QWTij4EY
 B0D1mTeDkL3Q5UY07OdOQCRna0pUSX2tNRoGMjTCqjrRt1rAs8flMcP+77bw4qpABwt2v9OXxRa
 TgnQkm0YOxlcorkMa+L8+RCkC3HoPQNOZHYrvNyy0aS1XrtC3bSrZK7/5JFUyYMu0aLu9hQ9hnk
 M0VLW2PtIhu+dIRgodQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX5KPRB4s01uNy
 yyiBQx6BncoNF8GycvbobKgvzowgIvw/VcHzzxS3pfSZ8hHkhyb/rFHxEF0LErEc/27aX9JMcLQ
 S8gWEUYxgnkcjVlRw1jh2J8jEm176pk=
X-Proofpoint-ORIG-GUID: wfF_HqYZOYIdfntORztQSLpPhEZC_xKx
X-Proofpoint-GUID: wfF_HqYZOYIdfntORztQSLpPhEZC_xKx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150062

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> From: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
> 
> Add the GPU and GMU nodes describing the register maps, interrupts,
> clocks, power domains, IOMMU, interconnect paths and the OPP tables.
> The GPU node is left disabled here and is enabled by the board
> devicetrees.

[...]

> +				opp-1450000000 {
> +					opp-hz = /bits/ 64 <1450000000>;
> +					opp-level = <RPMH_REGULATOR_LEVEL_TURBO_L3_1>;
> +					opp-peak-kBps = <20832031>;
> +					opp-supported-hw = <0x0f>;
> +					qcom,opp-acd-level = <0x88295ffd>;
> +				};

Sashiko is concerned about all bins having all frequencies
available on all speedbins

Konrad
