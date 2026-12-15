Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335918;
	b=TeuIOGl3sMLy7gXJ6ghYoMbUlH2rITtNu1dPMMD4dJMjZ7fMbdaZVeNBIWpeOSSxiela
	 BnzMb+gpAX3e78+INSbxz7uo7Q4YH3J68G+yWzGH4vSjDo6Ci9aNxG9+NkkeOQbiU1nE8
	 0UVOxkhsEQNB1GqQaMI6JsYBlMNRqPJrrnv4ZcL6/nnm+LVT+ELXTyHJe6Njutxeb936p
	 3a6pWkq31E5K+2TGcvG1hrL91NmVJgqrMO2ngyHuSKeA8HPl6EwKT6cyFFamqJ/i359cR
	 C3qMe7APbAphRMInjahfS/HqDcMhVSZVaaO4AfGYoiO6MnYRZruCE9cxOzu/5E3ay1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=n2zrFfiWPrRsFXjGbawHc2NbV517YWRELsN7t06QTNM=;
	b=PjomjmJWs5evDN0jDux556k+oSA4SMtXUd89MSK+WnBp7joKhUZ3/EGa8KIORtiKEWIW
	 oKPaa1M7ZUqU+eep5la1+sTigC9XpvCMvnu2Wv7JDpzhyAJgqWMlymnY3owXq2qfTK1r9
	 9VwtefR0qltE0lAKEHEZ4gmyxFVdt0gmM0kZJYBklziwwGdzPO4lTz/rAvLUlnte2/DFV
	 u/plXQ4xGVgbzVDbbfxMDkeISjrPSpZo0n/xe3ShnkI76PCnijcxWHMb22Y8fdcEqbCnf
	 nIk1gYmwpOrRgTQ75mGve35UBVTfaaE334xM4uFDKqgsIlb/M78+g81dSHgRbK3YVXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hgPWHq6s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aSd1GjZr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2137A606A699
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 11:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2137A606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hgPWHq6s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aSd1GjZr
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9DvpE2763120
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 11:58:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=n2zrFfiWPrRsFXjGbawHc2Nb
	V517YWRELsN7t06QTNM=; b=hgPWHq6sU78e7tUaRX6OwL41i4VQRt4KyQBU+uwz
	ncr5k8hXnCquRPfZKpdS4rplVA5ERJjTT5OaKrM58ZL08yf2PX/j/NuSGTNYOqPL
	qY2XwdyIOI57qV0VRkydbAVe848takCFVuZ8WT6CjeQThKsguDYZdw+VkuOko2TR
	IBugKIgxNXjqvTYVza2vEeMMEzEb2d0BrXRNK8TWyh9d+qVeIQ9TeZpKIf3rzAA3
	K/E4A0bp+xPG6GbQ26p5eCAHMsJhQMCenFjyyeEtCkmj7X2RBK3cnkYmZCuYrZ8O
	9rU/5bJyd3yrbiQSLpv5aFfvB6tx7s9482QzBtLIWLXT3w==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sb7h5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 11:58:37 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55eae7c48b3so8987301cf.3
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 03:58:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797335916; x=1797940716; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n2zrFfiWPrRsFXjGbawHc2NbV517YWRELsN7t06QTNM=;
        b=aSd1GjZrSnVK5c/LIoldpzJOgTwi1iig5CPzrRVfdBdwgNR2fvHPixMrDfxDz5vXlQ
         OKJAkXDwjVfnkpRcWKEqDWsAy6racnGuWUTQaU77wxPaGJOauz3FRLq5XNgl90tOM8t4
         Q765a6VGa/ehVf0ef64IO0UjY8Me4DYtUCrrcuMRX5+DTXQ0bvgSUyDCWDETVWT7F1bQ
         BbYbusDWu8BiTjJ0zQq2zsazshYMGRpYLnhL5wP7H8XCvrIadPRZqU87ZCm7xb9PiNT2
         EX4CqpV4P51qjIpaEDdvUjZYRptAEUjH4tyQgGzPKYmEbR1fGYJeZaGjNBnp9LghuM29
         7Ddw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335916; x=1797940716;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n2zrFfiWPrRsFXjGbawHc2NbV517YWRELsN7t06QTNM=;
        b=VbVupqil4WZKuuwcW4ZyBGM2PI9O8Mx/DnTEaot8SVon1yZqdazZHUKsXo8Vr5TLLP
         QqQgnOP3275SjsW6OS9V62An3j2z9NVUvHa7SMS8H4PKo9jJrKURSKKWW/wIrSIkfKh/
         ISmTpyNSWhV+5uhF10aGrVDiMMf5CAcl/aCITQkamyduKblwGi4yIODWWE6Cqj1JA89X
         q5EQjIdjJTsqE6hLs5N0wYCyGLsdMDdH6b6jo2/7aq4+Uuvczb2AbZlBdshmQVfq8ZnN
         C3W3L2XRJEfNiDgJaJ+Io3GFXY28ELIYAwXvt56ab5OfFrbvFX2QlLloCyjzjUKn9vjx
         3Ksg==
X-Forwarded-Encrypted: i=1; AL+hErG12LqSE1cqkYEqLDmgNT0CU3p++FJZT2ZEPFqUg36OZ3Vs5ep2NsZTsYGbvb3OMKkUdloDfC7SM/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEN6Ud1FlgTkzvPScx4d+xMF8TEGKV4mu700GXKsaKt5u5QnLNY
	Q2BvRrwowJisDkhK76x9Vr7WmEwDr4Go8RFlN0wvrsSyAwH89oW62vLya3N6slhFiJRPTi3EC+K
	Dk+H2imVgsddGUPuON8cUWUMuD2i+AGtP1UYGrnqHZBscVswMQH2o5Icd0Jo63PA=
X-Gm-Gg: AZFdTZfgjXaMFLXvDFVZkLf+G92gORRzDLO80p22Ylr2oV90cNtrW+L4um69+hYfy6h
	ASDRL3wNKJW6tbrbmk9x7f76/OGyj9I91ES8SNCD80XKU25PHq7ccDxCdZgpvaPtZuVVmmBRuou
	JjUS2IA1hlbpMxNXMG2Q7whIxxwI5emxnuR5ZH5Svln8YRPxKZaHo2DqRAbtfi6XEGA8lGuY+LN
	5blH0eK6ajYkKENJyiWG5LHM/FKsVekRq5AtQitYB3FBVjlfmfTjdsb5gJaJ3quJvv0EaftwL24
	SFTwMPdtzdtUV/0cusThXAVxhG/4kq4IXHLj320147/bYu0iTRUuXCGdjYPEJSpNLyF8PfQIOud
	P0RVfJX8eEpHtdri2DgPX5I5ENBljkSRsRkDOLv4zKzuTzeTMXcPlP4jGi4FuYgxDXw2DT5GB
X-Received: by 2002:a05:622a:14cf:b0:55f:b356:3c6e with SMTP id d75a77b69052e-55fb3563d95mr122061271cf.36.1797335916297;
        Tue, 15 Dec 2026 03:58:36 -0800 (PST)
X-Received: by 2002:a05:622a:14cf:b0:55f:b356:3c6e with SMTP id d75a77b69052e-55fb3563d95mr122060841cf.36.1797335915661;
        Tue, 15 Dec 2026 03:58:35 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f29591fsm3291177f8f.54.2026.12.15.03.58.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:58:35 -0800 (PST)
Date: Tue, 15 Dec 2026 13:58:33 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH 2/2] clk: qcom: tcsrcc-seca: rename the compatible to
 qcom,seca-tcsrcc
Message-ID: <5r2zeopwx3glovnc545g3wwk6uzch5omwom74ymjygavbsyrss@kq6tdam6bh6i>
References: <20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com>
 <20261215-seca-tcsrcc-fix-name-v1-2-a2106e51f378@oss.qualcomm.com>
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
In-Reply-To: <20261215-seca-tcsrcc-fix-name-v1-2-a2106e51f378@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX0u6yQcqyscxa
 llZLax8aUhXaIfmZq6i0p27+zw3Ah0k37EqwRYkGcSqcHW2azFLiIwkhvxQuU1L1fYkEdNUZpU5
 OO7eF++Ta6m+gNYVGJflupWTanqc9QM=
X-Proofpoint-GUID: RB_Y2r3UY-vdm-vm1H5AHmus9NaR-C7Z
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b212b6d cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=L4l6ovAdFBSSEn20aFIA:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: RB_Y2r3UY-vdm-vm1H5AHmus9NaR-C7Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX8M86JrBps+EP
 WhyGffh+TQTdmSwcqIStFZ3/QspQ20+dIhsu2VpKdsMS4eS2eYu2l/FhmUMEhGgk+2Fc3bescaJ
 ewvV5SWIXslZZnvG+Ykf6BxOIXLCYaDw0Kiy+SYo2H9X4uMtJ3sN3xHZahfXa/ILRKaAVGNiibt
 xzqU59emVf+eO7DGC5OPpRlLTSRJU41cwJfUsCHBGMnf8aM9gV27H3XXyp4XDkG8GDAzHNdCkHP
 RhEIRF1Fkcv4w80zPQG7aPZVCZ9H9fqgvmqh7pvYhkV+7ood7wl/QV4qa6VmnAYOD9dat5pUjdZ
 acsjSfFl+jL3udLQD4ZehlxKrJ5he1/4k6/8a0WK0HxkiYXZdP/hhwdZw4KgCAz0ejDUsCRSGhy
 wyrb0JMgya7xSellfdPKTT8eFZd9EL1YVYukSQSauwjo4myczLCmOgkT5sALgqsAKeumnBbQqwO
 D/vlK6lvYhotPeWR2Vw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150047

On 26-12-15 09:47:00, Bartosz Golaszewski wrote:
> The binding now uses qcom,seca-tcsrcc for the TCSR clock controller,
> the same as qcom,nord-tcsrcc on Nord. Update the driver to match.
> 
> Fixes: a222eaf811c9 ("clk: qcom: add the TCSR Clock Controller for Seca")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
