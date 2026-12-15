Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335890;
	b=YkNYUwO2SQZsG6PQoFrLHNkdtZK4aZjk1UkQkfQj64CdG+P5Ed2BhOMVyN+3XCKVxqvn
	 bKcyHqhhmwU198a/TR4k8jCTvs8GdJ4YldxAOXQDbv/SmkormPvfFR26DXdz+/A3DB3IN
	 36pUG35warWfCzEEFXa651qayIMoenCm28vKAUREWse4cyvyGrdZDlqyVQg/73DE8+Zwy
	 zP58SDviUbcGTEsm8LbK1DvgQ4YihqzhmpVc1NtyURO5A1RBCNRKVb2oegkssyotraYFw
	 jGANviCPFEfR0YgR9O69DKRDcppCe1Ewb3GQFfkP0YquKdcahwiw/n7kwNqWMzaRg4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335890;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zxMQPxaLN3xRtrROAQdusBD375YsMEoV/6Osbmcvbg0=;
	b=xfwvG+eSZZUyVw238yeLKBDyX78CrfuDjUl2D4AQp/LcxbawoVMnCKKb3NRPgQm1j3Cx
	 wkso9/LU2Kdqn5pllkE2ujWXwXqaVj9l1zrOA8eQuQiAzn+4tk1O+VlLefBzk50Q4aBdh
	 gMQ/MmGchpQlvqKWu0mi4OZHwLOoky+sO9LhOBaugSGdrX6x3UgcH3MJ2iCn48FB+EsFZ
	 UkZN8TnrV1z31K4Yd7T4+j2QA/DHGTW/uW+uuXSX1bd80U+xJFRYzGgRjuf7nQ5lN/HO/
	 QemaFUIrTv6h14bBYVyPprKTFIro7LWFuVu184CecyJbd1mneE5OTKhbpnsaIOzj8jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZuzikiOW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NFXLqr2y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1887F606A33F
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 11:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1887F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZuzikiOW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NFXLqr2y
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7ck5J3917482
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 11:58:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zxMQPxaLN3xRtrROAQdusBD3
	75YsMEoV/6Osbmcvbg0=; b=ZuzikiOWEBNNg4gZsWbyDDJ7La9lPljnbye9/S1p
	W1of3V5tgo3ZBn+fE3YRe+FKCc+XcspG6hXlXoqks2hSqrOzalwa8MIVHyYUXsi2
	HJZK/5w77f5HEkZqlYTilC8Ukw4TnrlSKBzADOVmUGyueC/DM7+gnmQTXe0fjYwy
	eBJUpSCAXr16Efww9zE4tl34tEF16o+Uo1eMDyn7SK/IdWzptkCq7wssw6Q373xI
	IiN1UMSJzCErgF1sCqg/ySeewIFbFaboEH9Mu+EAgRogLkOzA3iWOsEieE8UDfI9
	dtYQCTPEXhGl49x1Ydef7kOi1iR8mJnGSTVJLD+OWIhgwA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgs6yn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 11:58:09 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5363763b556so10396931cf.3
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 03:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797335888; x=1797940688; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zxMQPxaLN3xRtrROAQdusBD375YsMEoV/6Osbmcvbg0=;
        b=NFXLqr2yqakBh9DsdHSePi2V7IRHoOdDUg3+mLN/vpCqzaGRXVttaW68uy4154kGFw
         BH8tJqF42SPcSuprMzfmPv3sl7wMZq0KUnCkcTm6us9KEcupuyJhtz3v+uvjR4FAoZca
         Jk/odq1bxjUi5jr7tr2j0uaJ18lUQXzqG0GcqfSORUM5TrbI+gQnpkUZs9nXvamUtEWz
         E8MGiB1zmLeHChmhMl1n00zfYGRJYJzL/bB5FxKUkVBtI3zPFaUcH+ZI49STqjzqvZNe
         ZN8MtWOvXRqDSopGJJua86r/YfYpDFRkExtsLnQiLVlLYY0DWsBtOR+Cj5no7H0zMuKc
         SrYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335888; x=1797940688;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zxMQPxaLN3xRtrROAQdusBD375YsMEoV/6Osbmcvbg0=;
        b=E6pB+xBwKaL9WTCxWjMvJi7NCm9J5oJCy0cEc4+vc0Wd9HG4l0B4Kpvrr3QhabqbnB
         afzSq1hF+0ZoB/ePs8zqZrea/P/4eZEC58ULxFECGohW7gud5ac3p7J9QQIVUJAvefYH
         SytlD6hhAGPo+NbMTWjl0qiXXn0gXOXIX304ckrUMbgYTbtmgQIbHNkskfN3zRnknpM7
         OzpteYoPWy9WGeWiBHrgIk/cr2P4i8Zh2PifCtz0/bpwXZGbcTHYc1MIkYP7yrpvqgzG
         GODgoJqKqTsYSYX6nlkRiXKctMwUVb4e64lGORoE7F2uMrA/49PWHeAdeP1wBwLEoIjP
         LiQA==
X-Forwarded-Encrypted: i=1; AL+hErFBBkAi6EbZAyc9MVvqG3A1HiF2gKcQ4mz4FzYHbgONiVp6uF0QKAjIdRz+RuGrR2/U9e/pF6F4xMQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHR3DJtZU/iv+sNi8lEfRmbbZWZx7IT6yO+wnlEEX4Qt1Jj4skd
	fxc60UEznScThsCWHZO0lr9Q/8DRstfoj3iMjpyR/l1gqGdSeWpVWd2iMAzPJuoBvlCg/yFr4c6
	6QbAy0s1kc3wSvrROM7n8YLI8SCkoF1O/kqgWLYN1XCcgy6lu3k8bQF37yqVHCW4=
X-Gm-Gg: AZFdTZfAXo9+WjLMVGuoTsiwhcO9T4HW9dE0yeX96dxtb8EWzUYQJzCiiEpn/1a/x26
	JuKH0OZMZLl5SFJx6O5xpT66hjbTI/OUpfpHLYSthbf8QNIXkak6qVGwpvu5/m34Y8sN0m/7B4F
	J4AkVxOUjNaycwfjeASWh6/AMrS7Z1lsY+ZdsrGDWYrTPQGsYUy86uGIACV/CbYCFj2Ml/ajnke
	kaF7L74dS6ljd2tBpLA5Uj8HEtn/ueRXcDAZIuDsi3PG7keBEl59mEgFcslxiuoARjEMSZpG5D1
	xX4zsrNlAF6ToAmOrp/TnU/e6JgcTEzBQtF23VNVQwi2OfWH+a2A8tenq3AdO3d4zcFwpvh4XSV
	xe2yqz32OgZ4VWAmxeHCe8FvoGa8/2Qw923IR7+Qv8Zi7eGc51rtRuQyDb9nffd41zqg+7me3GA
	==
X-Received: by 2002:a05:622a:c86:b0:530:ea8c:1b6b with SMTP id d75a77b69052e-55eab4d1f0amr159503761cf.3.1797335887700;
        Tue, 15 Dec 2026 03:58:07 -0800 (PST)
X-Received: by 2002:a05:622a:c86:b0:530:ea8c:1b6b with SMTP id d75a77b69052e-55eab4d1f0amr159503061cf.3.1797335887092;
        Tue, 15 Dec 2026 03:58:07 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fe0esm3295644f8f.2.2026.12.15.03.58.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:58:06 -0800 (PST)
Date: Tue, 15 Dec 2026 13:58:03 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: muzafferkadir@mainlining.org
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
        David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v9 8/8] arm64: dts: qcom: generalmobile-shamrock: new
 device
Message-ID: <sl5vcu5qbw5h3vouacwvi7fdcx4eeuz32h63zrmahppyetqokz@6z3htns6eu4a>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
 <20261201-msm8952-initial-support-v9-8-06eea7c97f69@mainlining.org>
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
In-Reply-To: <20261201-msm8952-initial-support-v9-8-06eea7c97f69@mainlining.org>
X-Proofpoint-GUID: LkLogCgNnhmrja0h8xzZHQlJe98yMMSj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfXz6DiVyh5oxeC
 aGov6sSMWTHBjOk/t9VSwemZP5xQToia9cZcIUT8E7z1LR7Tqeqg9XbsE4D3Sm76HciFvRp6Lbc
 QobCOZN3PmcyYAYJkPJMqgDnc9PwIBc=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b212b51 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=NCdQflJRAAAA:20 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=gPgdecO3v_1KJYKv7AYA:9
 a=CjuIK1q_8ugA:10 a=kacYvNCVWA4VmyqE58fU:22 a=AKGiAy9iJ-JzxKVHQNES:22
 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfXz1eexS0xAUkB
 ZEeitqKZR5bbNiRd+NkM3ssazlB4WFI9Q0xPmb/5s7OFfniSqOoa5ADkB7IkiF49xpqAwqEQEfI
 JILhk+zRNdkq3v2knhHsAkVB24ZWyARbwS3rBggwVHVYTuse9yt0vqpi5SQS50CSzk1XQY6b+ZH
 TqlVmVFNd7K/wrgtz97f7+EF6H5J2ialhD6v1onHuE6g4bpICJzADS6cPJf5kmuphZafZiXYOvV
 2h9eecGoOFBTVhfHkTa2T0ZOPQjj2baJxPXmut1UrWkVz6FcBJmo+okjKguSNQ3KgFNBI+0qaKP
 L0kNRCx7cVu1yneUhjhDJozhTy+35XDiKviRrwV3N+S0Q0aMlokRfwDtFWIcxUT43q4Jl1l//jy
 PnlAt6/tR7USNiMfae3kOQsBdCDfyLnz+9g8A+Vigw//YlvdcTGmi8bRxii0ud+96j2zhsJdNKC
 /vTNUGhf8A2VYydfWiw==
X-Proofpoint-ORIG-GUID: LkLogCgNnhmrja0h8xzZHQlJe98yMMSj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150047

On 26-12-01 22:43:50, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add General Mobile Shamrock (GM 5 Plus). Shamrock is designed
> similar to L9300. Downstream reference is [1].
> 
> [1] https://github.com/Asderdd/android_kernel_generalmobile_shamrock/blob/cm-14.1/arch/arm/boot/dts/qcom/msm8952-l9300.dtsi
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>

I'd change the Subject line to something like:

arm64: dts: qcom: msm8952: Add General Mobile Shamrock
