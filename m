Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347408;
	b=mrrgyUGc8+glHZf3UFpp2UaV4oKCuNleAbRlRarYbyENc4wQ3N+1kN7yLrhYkDeTED+C
	 0H3BcDcQwzjwTTQSfx++3s+Ege9wY54W8QqZ68nqFe5lSZoMrDpwhLN1e3nFz/jeGSjR7
	 lnKPj+FdEtCRh1wKQ3O1N6eOSwRLis/M1KBsl285a+e74WcVUVTqHGlicZnFnw+Tkt/qa
	 JmVBYwv4KDvK+igfLxqUVQaIVP3bOzVTflT5cGZwS5dmEufvrzAAVvFp0o7b4CtXyWhQC
	 JwpLqlKq1t1IQLPRyn2VQjF+jA5yQikJKVqvj+b6MwLUVdOeIsvL/CWhphvUKyu5gIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347408;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d1JPFpOFg2FuifGrhssBJjkFRIQujX5Vlx5tazhw8bk=;
	b=sFycH6L1WOWhQgterNZCR/BEPOpIYP+WdX2Er4H8vvfsyyWXR3INMAxuuvQAzG2TtnoT
	 I7uI0qEKn09wPCcCvOviPDNcF8RZhdy0pFEKJ+gd28zIhX9n+X4iH1DX8pL2dbrmzIOHe
	 0vQGVx72L8eeoooaQNiOSTNqw+DCSptGfMz136rOZQf9iF8m9NJAHldjHrU8uoT2qkvvA
	 G4IlbyR/N3UcU2vJKF45fSzch4xRn+J3lY9cw/JQCo4V/4mlhtgbKd6OpapRvZtz7IJds
	 QnSq3K9PDo8sfFtfIPwfnf49qzqK3i5R9YMs+sKPaXcbH+K0HbXIkajHF7mXnCY/Niw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvYkl02w;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fqOMJkEc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7A1606A322
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D7A1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvYkl02w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fqOMJkEc
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1vxV3493912
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:10:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d1JPFpOFg2FuifGrhssBJjkFRIQujX5Vlx5tazhw8bk=; b=BvYkl02wFA8PJX5v
	3nUJB3UEhxQRlmUgHPMAeY29FdrFqjldDzmrCLJVNrwHc96rP8Yyy+zCslcMI+Fg
	Gg32Ap55Nw+YJbbC9jWc4a7dPgSGeZZIX8iNyNrv5bj0BH8rfyxxDxZ+2udRtJBY
	UIzoeCaP2HlwEsxDTUn3tyXsBO1jHIRAslAcKvnBtdkeaB3+FrCBakcKvaP4EMx/
	MXtdYNAILXYB+Zs0eYXI2Pwr5+nIME7O5BC6q0B0ZZ1fKqU6iR/PgE271rPXnsU9
	nYgF2r1LXtDICpTxF3aAMb3cnoMhEA2xBTBABxBQ+NRrLYlEg3ooKEWBxdx6uxfh
	PL+7uw==
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjab2md-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:10:07 +0000 (GMT)
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71dfcd9fa83so69781eaf.1
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 07:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347406; x=1797952206; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d1JPFpOFg2FuifGrhssBJjkFRIQujX5Vlx5tazhw8bk=;
        b=fqOMJkEcqRA2twVNKh5pj8cQWjPyCeIojYF+4QyWBU4XSFJi3Xv8MFIYavkDys/2V7
         ZHZaIlQeHoJz1O7PZn6OW4/AVW6vWXzFXRXJpSNlx6f0pJNxnm6hR4OffNszpQZ7T+MP
         XL1rzXlDNF+1DMt9118RqigAoAulWXTbhscadY+qIo2uhN0vwM6k+Uk7FA9fn+ptP+wF
         lx9M0JPk63T4OK0wstLJbEMxZ0qtpd8rNVpyAT6TermtNvIfEbkNZA9iTnFihHKpMGd4
         ybxKOOignUizVSphPQDeGoLmoa+w5Gb/jOyCZU2QpkIbt89hCRMdpPcI8Km01QRsYkDV
         KrUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347406; x=1797952206;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d1JPFpOFg2FuifGrhssBJjkFRIQujX5Vlx5tazhw8bk=;
        b=wGyApzF+m8eutyQ9LGvPe0cHFtE50yNoRb+VozxFqqLjQVvLfpKvJEa6Y+i1J3LfFz
         f0YMW0YJeI/HxvHpkDgMrUq2FYIE3bYT8VYjk17mUxvNdxGkuLdNrSYcSxayChU174Bz
         mOJ88jXlawN8ejV8OI71jPBbVkpJ9ZOarpOJwRbRoaIn/DbqJT3wm9oyiXipxiJveFYF
         f2IR1J/qghAyQa5IJb/OPpAxo4UtHcazgs9YCYQnco+uWVfaIddOfseWwMoDnMuzrVfx
         75YfPZi8ps3H3wxYr2ha8BqECkl1uwmOINF2TWykALUPdG2a/Zi63mTldEGNRVe+truY
         NJkA==
X-Forwarded-Encrypted: i=1; AL+hErGtPhuopbyWdNg8HQeqwSP++yukf9hGQhNZlZPhENZsxEzk177w3c+5c//4fYp1DXWUqvS6ZEg5dyw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHttG5G2ZVo8IRbCQztalZAZwwToWw9ROGFReSzMHwlJ6CmJ3g9
	Ne3E+4Wj9Km3uRXdyhe/XCVYYNaFrkgP41sB4Oyf6WyGiq0C8wzI99BduPPwK+7USJP2oWUehUM
	LXYIh5tSf9UPbQpISqJFbr/v+lK+nFuw793cUu8KHg6jVE5zYFzmxbxt+5XF7OvA=
X-Gm-Gg: AZFdTZfF0/QNXnW90jqWoAXDtYW8Pyx+Xz64BcPKCKSW905CphnP44HTEGyjSf1Fp8N
	qzMlvL3juPWewGHHCHWQieY5XTfJKgvpxiwJVyFD3jzEpX+8gyXjga8Ju6RsiA1upiXLREm4p+l
	HSANHPYaEo0BSCpmln+qxe9/bzthZcMeq26toXXVVc4q0le4wWGey4cTH3OU8Bdhu50t4BwI+mb
	9odm8phCjwA6U5QbHcU2hHP1EZbWivgHtnTr2gLcENI+ZciZhp1Xh6c6Q2TYAJOOR6sVZDioA/H
	T3PYEdzmBXzaRiuiWNFIt9nCa8uazfqXuNSyeduKsQCw6IrEqWHWXJvhRSPgVTMtKBIoVUQJAmD
	Vh6MvS6cQa7kazkdd3dR0Wp3gJvXQRcd9T00SjSBMJHLFk/tkJ9d5bO7GmXsvhMimeeFuJVc=
X-Received: by 2002:a05:6820:f1b9:b0:71e:322:a632 with SMTP id 006d021491bc7-71e0322b5cemr1087062eaf.2.1797347406524;
        Tue, 15 Dec 2026 07:10:06 -0800 (PST)
X-Received: by 2002:a05:6820:f1b9:b0:71e:322:a632 with SMTP id 006d021491bc7-71e0322b5cemr1086981eaf.2.1797347406048;
        Tue, 15 Dec 2026 07:10:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657892c4csm71293266b.60.2026.12.15.07.10.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:10:05 -0800 (PST)
Message-ID: <8d4f0df7-6173-4b44-abea-9ae7f5992bf8@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:10:00 +0100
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
Subject: Re: [PATCH v2 17/17] arm64: dts: qcom: maili-mtp: Enable GPU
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
 <20261215-hawi-gpu-v2-17-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-17-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX1B90kZwSP83U
 2+RnCch3Us0VS/ZDuchAmgVPhX6PiJ/X2PMvNYmf66mgToZvd+sfMCeX/YzlDGf6/X2/9blZf6l
 rSOM+NnXLTAEOPb/xLnvg+CRZGTNrKU=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b21584f cx=c_pps
 a=V4L7fE8DliODT/OoDI2WOg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=LSAq4bDrDtTXHLkA6dQA:9 a=QEXdDO2ut3YA:10
 a=WZGXeFmKUf7gPmL3hEjn:22
X-Proofpoint-ORIG-GUID: Tl6ogYIZWQBHH9KeKmLHkdi4oUfV4wtV
X-Proofpoint-GUID: Tl6ogYIZWQBHH9KeKmLHkdi4oUfV4wtV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX3XwQPQYITyEB
 fVrH52yJkwj2n7WkcgcFqSpOUOep2yoNBYjHudHnTVASBC7Jcuzi8ibuTMV+tVu7e7EkfPH29d4
 rzvvXEasPwY770jUeR15UyXKiFLLNbBDvj4MhGMDdA7/EkSvkRMRLUWHpI6YNA+EJlaj5QtGjT4
 AYbGhq7leFwcywkVSzC7eeJhXj3fj0yT+jdMnsiL0qAjXSup+wzmN/+P7BEBtItUL4zofJSr5O/
 /83L/lc7SXVcNOXTLLgBaPvDHO0DWdVo4tXBHPzbJe9SD3KQUrFAlQnBgiuoCrX4dH4aORcv9Cu
 Y/7sT3O5Tt6hIS5LBmsACm6jJaE8iuo+6oQORX+sA2asqc+5MJZzprrBA6n809wIBqSgRjVoiti
 Lr+Kg/fOhNPFoyLIMyBf+8i5nuQpYlxIpy448xDMdUpez7Km6brpBYimaYrlxsu513mNChR+uNH
 kZKnt5casI04H8WJcXg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> From: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
> 
> Add the secure firmware name property and enable GPU support on
> Maili MTP device.
> 
> Signed-off-by: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
