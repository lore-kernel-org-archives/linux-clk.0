Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349361;
	b=1aE2mQq8IgQM00XGv52PDEaeKof4bMM0/e/pXHL8rcA6m8XltW9moTgFu+v1ZVHdvdMK
	 b+aO8ZH2rYerjtDvzcn8uEhtEB0bqdDz8BojmckytCVnbnEA1AWSfthPcR5jRHgtUqZPF
	 IpCd9R3SOP+DKNuGozo1Foob0ndmgL/vfPRBquExNNRUZoY3D3cn92WlxLBFvweD5Q+nW
	 yr6kn2NVYMcKBKMQv3oqgOOso1d7UawaFmXm6PJM2/oMxmuYf5WQpqsLf5G6g29JcZxtp
	 5a6Vd5G1+Ya7r5OpUm67FGC0SwsbCipi8iUS+XRP3C8uMdZaACZkFue+ba/SH7vQobg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349361;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
	b=p5b9EdLqAS9b5BK8+HwOIWdWANe2S7NQ/kLFLUSBMKARhRZxTeVUcdpUPl3K8PAQj8nU
	 fh+xaofxGm15cPeXhdNDsLOFko/8qfPAOL8+TROLS67fI1SCHjZYo8R2R5722vPPOf6jj
	 7+TsJ8A9rBioyA5fpoaRxwEvi7n4T29Q/8nxCY/Zijwe0wqXhdnUlWB9WzRGO6g/f5xPF
	 CrVuyXIHEGDWGDvgALCGfgEkwsF14YYeWeZyLE7vB5yJ+lmL6P0wU2bA1er9GSIFsHhgp
	 oD15l9Gnx4FVuqojersozw0PAQcUso4+OUw86ylxrDCssPEft7bl2MbbJ3yw3pK5tpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J31iz1hI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cpohncGD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6214606A322
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6214606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J31iz1hI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cpohncGD
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1tvQ3493832
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:42:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=; b=J31iz1hItGzccXpO
	oF27UsPerLzqS6I6S2KgqifM3Yd96IRdeG1VoN35XKt32fEjidzUAfjR4tJRpEsf
	r9/FyYA+CZ5tkC1uoLIEIZQCsuK1fl0MpL51xz0PSDhvSkZOtrLecvtEJpWhGZT/
	J3pfJPRStNgO5mLIUQ6ak6TV/BMoxKGIJTgPWithUzfx+VuROrg006ckaYQhydSJ
	WZ2dITu23kZF4IdDT6IAdXAadMn7Ckr2bKCqnpiFZzX/uiqBiLqD0uMGP3C4NNLC
	l5bI0ilTPoyq3K7bL9jXvc/OsWghCumC9ZRERlt1kL/H7yxfQn9R6aiOGqCNOMsi
	EY999w==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjab7a4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:42:40 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db061f9f1eso15302137.1
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 07:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797349359; x=1797954159; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
        b=cpohncGDnw+FNkC8Hlx1ungwL+CdvfQ85p8OJavt5dUDTYZ/TZnBGVkQBOQeyS89UD
         ilpOo3rfP5C1GtjXdMZdu6NYbQaDYQyUYizF6sHXhXT4wSTnDCaiYXRw8U9UF+pMQszM
         Cp/iLGRjeISAQVQITj/IF2POoiHuWUOp9ksnwCFdlSb4L/kakr/6DM/hd3vL/TDDAfLx
         thReHf1T+eoC/ZDdIAfdM8ule1k7jl8OzOyxZ+K88ll1uWllDc5i6dK1pBP5K+4MHiYL
         8Uick3Mzo4sENprSoynKTTOr+4JvIG3SQPlnNjOqB7COrKLbw7HLD9K2FOQO0Y55U5bz
         cEtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349359; x=1797954159;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
        b=FN7gA1E+UBFUprUlscF3Y1m3dmWXpV0z231hCaIMtRmYgk97UdX4zadYEK5q1KBkts
         EFJ8mlpFh9Tkor/Ip/phKbLpRjOHnfjYSeoXikcH3oTlfqolaMBAd53++vL231NumpfE
         I8yBfNX6kaHajJZ45SGiC4kjK6qtM3PhiceIh/jqOWC6XUxx16EowsLOe9GrLHIc/Rr9
         VsQIMqTxpAs5FJ3hKOZfLF40eXcrRHKAMkTjQVG71QeJ9OuKTwJQZ9LajFDLvLa9XXjA
         setja/lDcQfsR06kPr2PN8Kexg0DETAhD4l/2rgyz6n2JLtY3xnYdTOJ/kweqPZ5znJ9
         E2wg==
X-Forwarded-Encrypted: i=1; AL+hErFa9WdpLL6slIy+z4AHPujOdG07b3HLx0kcaASbgxqJU2hcKWUByRLg8r5HCUf99GN+cjDa2Rg0vaM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFp7wilpjbLtKt9MJoOmMiKt5XmauT43HFRCPwWLDc1UGipQ6u4
	c1suk2PfdI6ji/yLy6yoPpmt4Z42jxb+wzrsawbJT7ALw4C8QnqaRdSHxW5ngq+dFZ56RAArItc
	SC/SUS4GN9KUxAlcEtp3jNIzhxAkX/WxT1j/xBSKuV1XBB/wEGSjUsBT0ZspVKrI=
X-Gm-Gg: AZFdTZfj282jFYDP8R0HjUYR2VEWFk0UhasN4QlADC4OTTy+RLzmim/N2KhlCKJj8AD
	XFDTqT4VqqJ2bwSYNg2qyi79C1rpReiLognx3h9wD7RRFiS3FFOZk9FE76Lwy4sg+nXuxxYrpS+
	ZGYbtWttLukuYONrPQM+usJTEtcaKildxtT0+EdLRd+xYFmJ70AiKy6tUmlA2JiJW0LYMecZSTO
	njOq25i7pJtazp/rxWGEbCad8hBsp+SMUh9nLITdvQ7oltfYI5i8j3ltqPc6PF6aaMk3oCDZ8Vp
	dbr9tLoTmI+FbJEKl2mu9H51EVw3I1sWCrw8MCpnqgEnD5Sz16ikHuF9tduNCyfhx6nZVxTo5Qo
	S2+m6E+4R+Ki8HxfPTvZkwWQqdKAlQaOdBf3ADR0V9KiP40nR4OFLII58lh0d9882hWCvqjY=
X-Received: by 2002:a05:6102:818d:10b0:7db:bbe5:8ec0 with SMTP id ada2fe7eead31-7dbbf31d6famr1102412137.3.1797349358883;
        Tue, 15 Dec 2026 07:42:38 -0800 (PST)
X-Received: by 2002:a05:6102:818d:10b0:7db:bbe5:8ec0 with SMTP id ada2fe7eead31-7dbbf31d6famr1102364137.3.1797349358136;
        Tue, 15 Dec 2026 07:42:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650e85sm794696a12.6.2026.12.15.07.42.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:42:37 -0800 (PST)
Message-ID: <33c75507-a34c-445e-ac41-5159305151cb@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:42:31 +0100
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
Subject: Re: [PATCH v2 16/17] arm64: dts: qcom: maili: Add GPU cooling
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
        Haritha S K <haritha.k@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX8xxiyerWJQCJ
 u8yDHQd9ixG8RLH8JfmVZTWVG+w0ulT8QDkVqc3iHH1YNr3Q2R26HnXKI0r1u7XGp/qqXarHuH3
 D3/7OOjW8XOQOkiMRr/QGScGpYc8wWA=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b215ff0 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=3W1yRxDTcY_M_aWfLUwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: JaQMgifqzWdDgCRcICuvAAAtkqRp2rVO
X-Proofpoint-GUID: JaQMgifqzWdDgCRcICuvAAAtkqRp2rVO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX7YmLvBRPSZVL
 BJ7O4KYAvRK3Nomggq261oNmiFS62n+2WtnsSSALcOO8SrDoTXj3rqRyhIyzB08/GG5d3+DD0Hc
 2uQ1XJJrckn3FkaKICCjO3xddOjFkmT2bkE/CNFe5nglqjkQfyxneDRz4BoCkQIJzYMb2hn/Nx+
 l4SJKkoV2u5HPycLu64WX+dpFKrSkdUJIIsg0S+Wf8yAE/r6bEsYGzW+YRU3ryahJZjmVBf5Rh2
 ErT+VPylvYLzEvKDCxynQUQUSBX5/e96v99PuK9PSsMyVEdXWqQlHrH8SHGqIqc+X8BXxLQKwbL
 dwHbV+ms1AliN/UnKhiV097FcW3I8MfobfigRz7eAyQ8LfXc6EmaWlyMRXeguY109LHcqZSW0Q6
 RuCU9nCxLbW3Su84bvkp+RXt7s4sVLdfw5twWUFm+BLKzOFDB1OTBVHxk7H1V7Ir8Khl7rY5ltR
 dmvlzbM7AOyhThX73AQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150062

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> From: Haritha S K <haritha.k@oss.qualcomm.com>
> 
> Unlike the CPU, the GPU does not throttle its speed
> automatically when it reaches high temperatures.
> 
> Set up GPU cooling by throttling the GPU speed
> when reaching 105°C.
> 
> Introduce a passive polling delay to ensure more than one "passive"
> thermal point is considered when throttling the GPU thermal zones.
> 
> Signed-off-by: Haritha S K <haritha.k@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
