Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328024;
	b=Z45Wi3/D4dfzOWfzacGw0btvijJqjcx2VPkR6nAAbX9oPwZNpvFe82vIC0FtopDmYgoQ
	 b7m1ws35XE8oy+OLuI4vnRoZQk6HdsoK7+i2btKZbtwqZvHI3vLBKkJTeCwoRWV4yZJXI
	 GbsZgTgt7lOX6EGSb0lmVWD/64SjN5vfU0Fst9oBurrgHIFPfAjosH2LKIYAZEIZgbdv3
	 pZpvILs5ycyHtrfaymfuyhdjIsbRSeCHRRSVovxjagZ5bBlrXeamRokX7ALh68o1lkx8m
	 18DW2L/9/UemBdCG1ArzkA79/6ZJFsi7ZJCb90TPSpJ5E3J+adBTGiCrk1A0z9E8+CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328024;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=;
	b=TgimApFAOf1OjcVfkk+hxCiflJdcLcpIgYoxlgwSN3gSCZW9IZS2fE+bv67ZsorJxnv8
	 ox+9fa5VMWSl42OAjzratu3eQdinJVk1Mh9ryCREQPZXuvYeqx2lYSDPnqMf6ME0XHfEv
	 cCQVKR6S/Kf/V+t6XkaSe9ldc9ZzwG+52/EmUR+hgXMkum1AS6ArCLhe9QMdMlFF8DLIc
	 ovLYLD+/1mkI1hHY4cMtxOSI2Umv6uLe8b+6baHsbqbVMMql2qGk4UhOPjudGVCxV5wJb
	 5AszEoPrzwODegnDGI6W0C7NFx1U+E7bSREm72c91dEYveUptksL7NZQVElDm4/gVIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSRCJ0qy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="S/q59zJY";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFCD2606A692
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 09:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFCD2606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSRCJ0qy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S/q59zJY
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nOOA1749263
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 09:47:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=; b=MSRCJ0qyZmPy+DSu
	oj5kpeENZGagHjPhDJAPPavRkU9TuMMz0KhaGRHHKgMjS01im7ZkzAxR2sE5K3rI
	n3HcPhpHMLqc2rTePGWmbT8IBSN88o2mvyolUp09mryfsa1jRw0GTEgWF0qnI+y6
	OloLpQVav6FMhFGwbGkNMbtZAIHV6EwbG8VBf4B5SV42xA8PZWj9vMeV8xVaeTcH
	ac+pg3Bywyup7soR4414IvWs47vbP13GXkFVF7C2v+qpc4XbPUvnqyUWB0DkaDto
	ywWaaMVSwSfldhG81dE1R9l9wTyrrRHB960yizDpWcIMpc/uvAVgvD6YBUwxXaTd
	MCyOPw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma0svk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 09:47:00 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1374501cf.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 01:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797328020; x=1797932820; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=;
        b=S/q59zJYeT6lO5rEoN/B7yFg2Hti7V71+Jo55DGkwuUZroJsxZ2NEWNX+FIum3xyUq
         tDj5f0e6q0K+4/p+P/ORZxGVrHg/o9TWbsS71gR74CLIPtZgVO6TnOGMoVk0smTtPh6W
         ES3U353xS8DukuKhsnib8gfQxnb9W4Xg7kBrp11P7nzo4p1ZkwYNwMO4XJT7rIBxXzf7
         5a4ZJBBpu5SqJYHSCP85RIY9+RaQjsXx4ZDSSEnIDaPCd6KqBLGoVmC7DThLgLdu2/YY
         DZ2yhBdtKztPZ6toeZMBog3EzpUSh7ZFJkj0pCfCXfs1BCGF8e8ASNINeAffbl2XafEW
         XpeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328020; x=1797932820;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=;
        b=ojsjcZEWyXIMFhMA5IpLp4yJ36xxZSDhIy5eEUpyfdg73Ovf0gexRKDuAUFaacKh/R
         AoW7Xd2bZBjIkVrmUXgh6Mx9EQrP5arDFyGE/h8GUdH+kusUjIm2qnPi8PJvYXsxKW2h
         6rJ1/q+aCbCQkPGrbe+VRzZMbS3N4ST9xYGyErU4xhIZwbjpWfy4h1UU4fRHvGyLwy/Q
         689u13H31+rYVWpxKhWqsfZWMdlsOoU2319p/E9Ko1YvUaIVWGGgl91kpcF99v+avX+j
         laUP9Y5QNdP2HoXo8DXh0UZaaQIGcQuKA0sVGKC6f26un73uy9HAUxkRi87oXYvvzhxH
         e21g==
X-Forwarded-Encrypted: i=1; AL+hErFuurqjpBi/9PAGcO60UBZeKrXx3NuMbdsoEP4oKS40cUG8HqMeBLP99mhQPjW6NRm8dsG8sHwVUnk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lWCkSdTebdgDQWHUfVj+Ru2wpPqnKegbkCcnRfPNSS5a+R2+J
	/rpRyl8geZx4yvjq+hmWqrjUngr/Mwc7BFGE5Uv4rk5nSAvntrWoAkPCjM+RDDjTG2oUAqE64Af
	uewv4pKrLleqhqsh2rZoSy5P+j+wiF6CN3mVdPLQlcy3OShL282BDmJKsmRgl2OM=
X-Gm-Gg: AZFdTZfaEF+J4y/P+HM5bSxnem1HbIdnqmL3f+41I2fPkHwAwuVeHGjQl2nOsykZNvy
	wGqHMF5YPhxeHZl38xf6+96ybYJzRMFbZFtpz5D4eUkGJ7x8S/frovDfS7CTg2F/2WEgHXHWdgf
	hBn/OJUVrVKzLZpjJaT0wDAfKDugrdEnYTlY5IM8irub6RsRIZELC36x3OEDh7VMItKPnX3PW+z
	Qc0Jxnn0TCx4AnzDrB/kz+x2odEWw/pfBSs5U3XIbSD9dMdqpxqXIMVvenp8BMGQwdOqNssfXnA
	4GvAHkatc6bkUaZRNNXPvlZDswvFhdw4/iFUMNO3aeAHi0ZTiC+Y1dnTFCZViFYaHTeR3f2mV3+
	KTaDZf3mCTn5egPlUbOUF0x75+a9p0kFI8J+QcbmFqhZ/f0zSc8YfDhxON+0JBJtFBFcw0CA=
X-Received: by 2002:a05:622a:4d87:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-5602ff82c0amr35945531cf.5.1797328019993;
        Tue, 15 Dec 2026 01:46:59 -0800 (PST)
X-Received: by 2002:a05:622a:4d87:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-5602ff82c0amr35945071cf.5.1797328019478;
        Tue, 15 Dec 2026 01:46:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363e80sm39882566b.7.2026.12.15.01.46.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:46:58 -0800 (PST)
Message-ID: <b4d5a964-2f0a-4091-89bf-28b1b2287257@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:46:53 +0100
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
Subject: Re: [PATCH v9 7/8] arm64: dts: qcom: Add initial support for MSM8952
To: muzafferkadir@mainlining.org, "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar
 <jassisinghbrar@gmail.com>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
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
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
 <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b210c94 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=WdQf8cBVrmNyLlXc6-YA:9 a=QEXdDO2ut3YA:10
 a=TpgoBOgV9RAA:10 a=kacYvNCVWA4VmyqE58fU:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX2lkTpoO/S0ag
 NZSSVOvQvyYp7CNfbR0YMKM2dTtU06GaTdhFllcNoK9nJXKPwDv8ZvLK077RXuCfNt/YhwQgQeb
 y1M0J/QfmoMDd53H23Gq4dGpJF2CpACnsH3YaENI6QqkbysYh7dsDChqTVUPe/pSFk+mGTYV/rU
 S7tTV1ZpnhAlU9CHaYVwAazyvEcxN44ZEeEHqQP8D7hibHTqSK5N2TO8XCJe83HA9F5Inu3Afbg
 6hdYrOlqJ8YlmS7Bi9D5Eu9suY/ZIzPJhlqTjUF3f97p1sr8DJMEa0dvHnyMurUKuTasXGC97Vz
 UpnzlsULbvkFCrriZnrIfdWUYoorqA9dVSimxuskXgS8TwdubGf9jmH+LnsVrSsESMxws00p2S/
 2eqwynBNjYSP1fKfizBhzYCZHHZ09Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXyizZJJwcpkEm
 DBtA+c7tIzQtS4QNZRMUAtYvld8VeXWqGyFiLGuRQDtI6Tp2rJZ/WuHUCjKnoxdyERApYEGb2r8
 ifmF+UW1NukOsh0yj3dyE05jltH7iok=
X-Proofpoint-GUID: mzrpNtzOEAgbS3ezTaCLHPWq7AhXLn00
X-Proofpoint-ORIG-GUID: mzrpNtzOEAgbS3ezTaCLHPWq7AhXLn00
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 adultscore=0 bulkscore=0
 spamscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150038

On 12/1/26 8:43 PM, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add initial support for MSM8952 SoC.

With the other comments taken care of:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
