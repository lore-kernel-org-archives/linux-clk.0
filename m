Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588438;
	b=UECKFwDXZdKt4Y647+mogWIN+BKjO+XjPeViScUUqjnzZmy54B0t/HfZRa06+V92V5MM
	 gM72NixOGw9GYKDooC6OYq5KzoJW8vjKlGrQVQ1tuo67GVs21qVgS28uv/b41eTcccBAc
	 KJPCDNXs0JS2n03wiGtroH+Oku6fpXXm1UtbQ3hq63H0jaUP07uyvjixdq0fdMINPV+aa
	 iXzQmJPI+/JFBgsI6+gWPAzcUjs5V485g+RCtOgFWmFYE0HGlXM54CHgLNHW/7PcWqRLr
	 4NFlaOKHZHdJ6HyL51AeClm802E9SWhhnQM78sfXSefRTTbkIbhDzm9nwQe1LbH4wkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588438;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Xwb6k5saQO405/R0nc3h28phMsNVuL7yDRoZ1xXv46M=;
	b=lfqTUlGhQK3Sa8hQ8ZYACJNdHIklNZfhXzfbDZ0gQGXE/wlamT3VXr5Bav2Iu4aJzCax
	 lRTvW/BYO724aDloA/rg6/2/N56dZq8gTjTg/3ypmYwGIW3HUhV4IA83fzvlW413RQbop
	 rrwBibA4Ub9yTk92pvrPss3bfkPVbx0SfWmkk+iWivM/TtS9PbhGoh7eFGaRezAbcR20k
	 mjwT1xzwQzsFkthU+kM7L5ES0XE7W6lqjlzGV6dPjv2GI0Zfi/C/khtlvHK6f2biYy/g3
	 1z0bdAsY1Yo4odKGjoRkLBVycnb5CO/JGVsZvMT5dQ6MFjMcbe5dhrPWSpo26Eonh/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="cBx+P3/y";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JMJw0r1x;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4ECA606A32E
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4ECA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cBx+P3/y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JMJw0r1x
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QhQo3768045
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:07:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xwb6k5saQO405/R0nc3h28phMsNVuL7yDRoZ1xXv46M=; b=cBx+P3/yUJ7sWo6Q
	sauD3iSsk0BTSjMS/OyVwadID+Zz9mh7uWrIuTfxAGtXFH8PBhHOkh8+AfkDsJm5
	sY0Au8yqrVI86SzetlF9I8uBdbgCn/kOKqDmndx/e2WSPf5OyCtUpriCv2U4sMc6
	LaT7/bLB3CLH4OyGaisI2YpXS2/1efIk0rhtzm5Tam5Anlty3BGK/M3qo1uMFC3n
	Pb+k9keI5umRhK9s0Z+XLSCUin8dOnS1qbJ6GCNCKBA+hGKO+5sAymKmmfQvqPEn
	hGREcMx8+cSXs2i15x4tyFGJRUCftUx9f4eCuxzdZSaWDJAL+4uwGCiENj1b/HQG
	PaKY3A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90v726-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:07:17 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41b099809so1460092a91.1
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588436; x=1798193236; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xwb6k5saQO405/R0nc3h28phMsNVuL7yDRoZ1xXv46M=;
        b=JMJw0r1x4Mzlh7px3Z2/d6ZCo0mE8mw5TonU929qJ26aE7DOaQIgtH2WLOWhtZIKeC
         fhcsSrcbcmKGAN9ra2t+1Jwk7kbHBdlSbuUDVdiPU15GifBenjAWpFow0WjUAE68ZDhT
         0RKIykKu/8ICjQrbFaYYMK9/b6GG7cb+Zv/0FU6ma5DeIsvM2ngNmJxK4hilI35juB3o
         Qt3wY/DIgx0pL+9xv9C2bzXrEuYeNzG1UpGkkeL/pjFxxdKi6YbhtCGD+j368BfQXD0M
         0lDn8mWNURt8te1DvSXyNUrrmeGCw5CT8crRZc9w9feZgmzw93B0SIXeYDwaqH3woYzi
         Ea+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588436; x=1798193236;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xwb6k5saQO405/R0nc3h28phMsNVuL7yDRoZ1xXv46M=;
        b=E/gYug75X2Kr9wIIkPL0Tk5WGQ23YvQ9WJPgoK39uqJpkl65XGkrvMYeu2xRjn0ngn
         EPSHzRx7LuXexgF2v6lGmO0SRX83Y6iZiq6VyZHoTYdWX8Tz85uqJzgXGBLlPICnnWPS
         gxSAoTCxSVfqWe8LFc/WZl0Uz5Gt0Yo90bVZklWa5unMmMejmrhWWZmbCzSzdjZeY7po
         1l3KuaDeG9gxSqj0Wpa/ia0lOK6kwPYY6PNTzO14lEL7EhEbnjkNzzabb/LIolZKsYna
         3D+PW/SsSqyxr66IV+RUdT+MUpPBWkFDd5ud70NJjDRgpHAE5EAEbSZ7ZKwJHoD8GyJ9
         xsbQ==
X-Forwarded-Encrypted: i=1; AL+hErEaoXq/UR14AAS0KOmFRVdFpPIR37YYavUfbB6Bevpnh+4hc5NYKTN7dzGE7BNrVGhwjZpg2yKfLFc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgRsP41X0kCZiNPTN+sy70N+ZxYzTEWMBR+7g8aMHgjuLQDCnH
	+BYXfKj523OpVK7e0lbDGHcUCQaUuDq4+QHez/DyvChDF3ENoeHQII5cHk+w9TXjNIYc8SpAPfd
	udlQrz8Sw4At1TP/AP+dSIhCtlyw3WL52uV2ZErEqiJTib6hAdLGA33QRaEZ5QSI=
X-Gm-Gg: AZFdTZdwlL5y35I4MuS1v4iS/wux+efT7wiRLUfbByXF2oeZbStt+hHt18E9eY/Y6md
	/NfV26v21yvZ0hGZ0MkqU7fqABnMTlThD/sNJw/0O34XO2JDUAJKG6fPGFntjpyQEPifuEfgHwd
	9IOwxE+BDhClFJ4ak6lEO5btu0Y9Dapvh1JxnrYFgyQ/QM4qABdeMbqCsNGyS4kCMQkHulkrjJw
	zzty92JwIq2jN6VJX0/Ua1S6Kn0hU90OI4QYIRJl2M5Y0M2HQv5I542NC/kivoZqQGOpMAnW65e
	TT8BNpxcUEZZMYsAsz3xwMO28eOKSuoV5U0CGdox5rwP896IDDOYOtv6x5SE4NKlu7Ec+VVHWRA
	U3TVlDkte1xPcuQkLaI7+vJU7hTH7RVCFPy4HlFt/0vj/kzj+9q/ymDbeEM//yzqvhZ1xiwXlIi
	QeMlNQvabVhfs=
X-Received: by 2002:a17:90b:1dc8:b0:3b4:d4a3:3639 with SMTP id 98e67ed59e1d1-3b97013b580mr3909062a91.62.1797588436302;
        Fri, 18 Dec 2026 02:07:16 -0800 (PST)
X-Received: by 2002:a17:90b:1dc8:b0:3b4:d4a3:3639 with SMTP id 98e67ed59e1d1-3b97013b580mr3909028a91.62.1797588435758;
        Fri, 18 Dec 2026 02:07:15 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531975csm21212413a91.15.2026.12.18.02.07.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:07:15 -0800 (PST)
Message-ID: <e7d77d85-9027-47e2-b028-f4c2d4f9d1dc@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:37:05 +0530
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
Subject: Re: [PATCH v2 02/17] clk: qcom: Add Hawi GXCLKCTL support
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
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
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
 <3be6b24d-2711-416b-a378-d87bc023fedb@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <3be6b24d-2711-416b-a378-d87bc023fedb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: vss_d5HnkQ_qPbNVzihKBR-X8WZChNHF
X-Proofpoint-GUID: vss_d5HnkQ_qPbNVzihKBR-X8WZChNHF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX7asZUm+F6Ms2
 r81GOuZrSBBzD6bMxa6v3Rei6nDEaWjj8UyVbABwjMRhEFnjK41HqQ/IQCi/S+em9acBHrtX13M
 9xXs0GaL1WZMbjCkYi7T2hajsS6O+hJ90PSu8F7DeEkyDYpme/YetAeq3eCMdg+Lv8T3XHMfYwe
 4VnmTM7cc3/c90lU/M2tBqKQOI6Y94hO4kmXPX6T7A+r2ha/V+K26mpxLqg05pblcuIvni298fX
 6R/iOggylIMj5EjcEqMRrkCY/yOR3eaAgCF7hsF+ef5cf4+VM7/KUtxryAi3fKSXpa+7lAnhrBe
 uDBeNhLF2zV3P8fiC39DMpLbKaT3y7GqAhPigcQfznnMTOZXhsfP+/WtcaSX7xUQv/FtUoBVRgv
 NynqmyhLVSlBhJy/uUbhTRA1JsEqOzNYDrVrOg2JIA5aB14RUVwNuNsUOpBpXiecIy39Z8hnhQf
 Lna80aPn5r6V8QjF/WQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXwDEw4icpNDiK
 5o9p7JCL83QwlOX2nFt7a7clNCJ86fktYUnqHPkr81H61k+2Lm8PBnxWfUGqT4r/AUvLqaobxer
 oJrJ/4E1em41QJ6pHRbT/iGMF0voB1w=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b2505d5 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=xzrjMoarT9B4oULE4vgA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040



On 12/15/2026 8:48 PM, Konrad Dybcio wrote:
>>  static int gx_clkctl_kaanapali_probe(struct platform_device *pdev)
>>  {
>> +	const struct qcom_cc_desc *desc;
>>  	int ret;
>>  
>> -	ret = qcom_cc_probe(pdev, &gx_clkctl_kaanapali_desc);
>> +	desc = of_device_get_match_data(&pdev->dev);
> Since it looks like a v3 is coming, please add a 
> 
> if (!desc)
> 	return dev_err_probe(&pdev->dev, -EINVAL, "Missing match data\n");
> 

Will take care in next patch.


-- 
Thanks,
Taniya Das

