Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811589;
	b=pYjsnan3lZoAVIrf5DxXKd6J41hjJyjH1YSYA6ILD4cqgPlnVAD53H2H2+yJI2cfwSUQ
	 jNWHJZzA+XbyBmM0TiR2KbVEfhtJmDlfyO1ICaK1E/2VQCJmIO8I/KLlKKPFkbY31ZiW4
	 Th5c8o9BrvbySF29eysBq0hpKPpFZyNvetWCE7xkoxHPwIf4exVBAZl7FLdP+C1bw3C25
	 lcpaCemKJbly4RYOUyrMFJ6yIL8VC/fdNoWN+ODK1CJC0vEL4NQKxoYbpr9/uQk9ZAVql
	 CIC5HbsN83fpIR4k9tHQzq2EIzt+Fwa+ZIFGkQaZfrwJ4kmGAznGuNOxwv99FNBOulQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811589;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=a2BJaPYRT2s9TEr7hMywJXm1kr+W/Y4VjCKpa/guzQg=;
	b=0bq7BHr4rwLonNm1tBtgSVQSFTosNuazZybVZnHCIPsIbllGAWZ7Za5WlOWmkf/AfOhF
	 JF4eGNw1MZM4o1q84DMxKef48HJnI04axXP8ByS+V2VqMQFx2u2RlYz2FaXVOCbICds9y
	 7vW4IkYkxuPkL4mw0Da4unBqX4DRWwGGpEsxb6T7IPVULoaIgOqqh4TZNjUDXQWnYYw4g
	 LaxPwRxuhtJpBMwu4HZuO7lYctJUuC85Mn5dcAPVlO/El3AbdoTH9UVZ6YcxpzxCbLFnx
	 nyvuK1fsMbxiqfCDLXBEEomHRPr5HVOHzuc9ZJb50Fx4qGmxkaUmNq3ja8unBAJJoww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UKyYxW4N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dsB2aogI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F27E606A335
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 00:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F27E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UKyYxW4N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dsB2aogI
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKLBYUs1039931
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 00:06:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=a2BJaPYRT2s9TEr7hMywJXm1
	kr+W/Y4VjCKpa/guzQg=; b=UKyYxW4N5btyL/nlOso23LC450djxjvPnLNWFrTm
	wUB9bhsimEhrCLN6/Hm6zrzkAZhlmk3VW/rGp9eL6l4WAIgOPFk0bxfLELY12bgo
	cBZQjsCWzY+Ssq9fAbIEqU9tbo3Nrc9dfATnMO8hIihSQwwg85rYYjDY2Hyn114a
	4X9ckJQRyyk/HApqIEEgAq6FSMI+nkMypWAQIKiImvXPLoHNZzGkU5inx26dTmSR
	PflYuJ1u2nzmboY67kHmiFPUFQoNTlQuCdXM7zZEFCopDAKF9Ngw0fRI9ImHYkNU
	jUNuXERLrfVX9Vpj1peG93VoGMUPq3LyRvPrYpWkt/DJFw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrv8y6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 00:06:23 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93909014c85so813223685a.0
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 16:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797811582; x=1798416382; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a2BJaPYRT2s9TEr7hMywJXm1kr+W/Y4VjCKpa/guzQg=;
        b=dsB2aogIl26TQWuZ4Pwj9ckhrAys0+oSnaKFNQPgGZoLgQF+DCgtzHESE4NRncOB42
         CRsIdSqE7CwnS3x3tRupYtGUdxJtsRTGXdO80y4+F/+Ej8rlpGGLqDCOqmK8l8nub1PX
         5MHRbVOiW6POqCzKdJDtkvFmT1FoZfSiGbIeR9/B+EFxQGssOYZternDfez+M83At2Ul
         NwVSXfqbJT2hQyBJrvZJ39UugH0zCQB1wsy2ySbtPQQLDPWOx9imcLV7BwXNzLHU0N4X
         1dC9nzQKx2+ge9n0urM0qeyg7GeLwuDy+M4swA+cI6lWEkSvS9dtwNT/iyCnkUbwrdnT
         bFmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811582; x=1798416382;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a2BJaPYRT2s9TEr7hMywJXm1kr+W/Y4VjCKpa/guzQg=;
        b=lWV/OMKTmRYswaiYVj6YExbAXzTtVrfCDZZegFO0zCVKWAAm47S46qkxmoBXVPSWli
         AmGMJrakiTurMBn4GG8XOqXXLDUKicIe7B4wGVDA5QNj6uFsWyD/V060vQIMwROjz3VF
         EEbq9YhqDmXUyEpmZ+plgtcqqxjguB8tRsEwAJ3QTNhlFCWtQqSrgoSL31NoZeMwgGKh
         Q/Z0hh7TCIim7R2AF5NO3a/JOMEDHe0WEWUXpJID2q7Zoj6ZYGgK3R6a5QA8+RukR3x4
         rd/Aq8NnXDvQiZROJ7Gye38BsCydKzstC9M8RRtwttySwsPTOUQWajld491177V/Tz43
         uTvw==
X-Forwarded-Encrypted: i=1; AL+hErE2jPknotvL/n7Vv/J1fUabiJ3IW0oKRQUEmmF5VntUmBdJLhgtA07tB2I1BNC1VBgtwFg7UwyhW0s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzke69b6OfumEhZ+hEoy5A2y4xVziZQ38zu+l93oUVIQdoFvDx
	mqlj4QodRFyeU9QgJ1Yr1vt0yMgLcSEg1Dau1VRjktQGFG0N/wTsj6Fuhya8NpOcxea7CNeBezd
	ibCDqQYi87VBKAAMC8Ss2Mjh8O731WX/Qb4XR5/mq7i0c2ov46fcIcXOZvPYdttM=
X-Gm-Gg: AZFdTZdrRlUURT7V3KNR+cK12HrsAeYogX3q+2ONsU8PQHFiMOITNwsVsbF2Q7Kkot0
	dbe0xQaxe+4q50Z2RknE3tX/l5eac3MgmtlmTJQGBfBKUEIjLhGbfqifl/lIGZplYt54BN84aIa
	AO6WVb25o9FfLC0Qivl3eU2y3iFGms+tBkTrODBOnCyEl4IbLvcwAiqLsC3KkSzNAvHJ+sobV6h
	44MAugSyQXqWqLInGHC4nKufI3pHhBzlQfX4fRRBexQP9NzFpyW+m98mvUZiDqOV/qOBM4IYNU8
	DWKQOaeb3hbXbpneK3mpaTuTCI+piZLenO/VOiny9lacW1sdlM/Anl7ZaFBE43a6hiTqvgKeeHD
	o+8wRjFx9DnxL4aJtSGaRg/4UpINIw/6f3UzBnvXW2HOcTYBCetj4S3aEnmBRY3nQnt8TDRM0iL
	yQdsqi8f36vqtDbU2UvjC9nqzXJNkyJ4CCXDl0o61t7mfEMTkKhQJxvSX4y2jfghH4Qxc6/Nst
X-Received: by 2002:a05:620a:4002:b0:93f:3120:6c82 with SMTP id af79cd13be357-951de57ebd9mr917167485a.78.1797811582306;
        Sun, 20 Dec 2026 16:06:22 -0800 (PST)
X-Received: by 2002:a05:620a:4002:b0:93f:3120:6c82 with SMTP id af79cd13be357-951de57ebd9mr917162385a.78.1797811581692;
        Sun, 20 Dec 2026 16:06:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e941sm15398261fa.23.2026.12.20.16.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:06:20 -0800 (PST)
Date: Mon, 21 Dec 2026 02:06:18 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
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
        Liam Girdwood <lgirdwood@gmail.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH v16 00/70] Qualcomm CPR3/CPR4/CPRh support for MSM8996,
 MSM8998 and SDM630/660
Message-ID: <4nopnh44tqeb4s54vmlfsghm5omzldxc24snswqdywqvq6bnop@66rvxpm6u7ho>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <414f2a1d-e443-4b10-bee6-24e6305eb17c@sirena.org.uk>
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
In-Reply-To: <414f2a1d-e443-4b10-bee6-24e6305eb17c@sirena.org.uk>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAwMCBTYWx0ZWRfX14floy22oHSl
 /OfohQCHF8+GzTGUVRo6TnUkxFHSoeKFwbJut6AgUzpOiN21ctzMQl7jN+0J8Jd7grfWFry/rwu
 OT7qiJ6bAlTYgmM4yLaG/+qUri6cKYnX11HW+7+up1UEOeilDpP9qbX+pqZiooBxbN9icz9FHUr
 Wl6xSb65iVqkNUIFUqk35/rFr906ST0YP2jlxgW/sIxxaJCJh2KgwxibAumxhveNBhYxVpvMgj8
 g/asdMrFp7AuRXsLApJpf2jTJYKmjnAShPIEOmr43s6QwDxISr+ba/miVVNmvmdF6M6Zz+i4biq
 GcGkvGtwXRggrceRKDHpj5bZZlJW1BOCy8RrOEY9nDSbZ9dLTLsZyphSYIXF2+YfBKnBNUz9Dje
 E/LwTbwJfc5jeGn1EsbSbbgTJWKx4OGAaJyHU80LnlKm4kkEJ6/QIZlcWSJ5WhdazCxL3G+I30C
 l5HhW2739ZG3UrWWP1g==
X-Proofpoint-GUID: 2EbpuKFbWz0ZVBPMiogolhrs-GDFrBpi
X-Proofpoint-ORIG-GUID: 2EbpuKFbWz0ZVBPMiogolhrs-GDFrBpi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAwMCBTYWx0ZWRfX28+R+HW9VOOo
 t7AAfaObr76fXiYfyjwcxcECHxICR55sP74wxaElYFbVt4g/jW//FGA0yBMarSvCHxZTi30hgFX
 I/cv48IWVi2UCJ58RYJ49dlb8yLVS6U=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b286d7f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=_9tNHBskTWTUD-rCyrkA:9
 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210000

On Sun, Dec 20, 2026 at 12:42:56PM +0000, Mark Brown wrote:
> On Sat, Dec 19, 2026 at 01:11:26AM +0200, Dmitry Baryshkov via B4 Relay wrote:
> > The CPU and GPU rails of MSM8996, MSM8998 and SDM630/660 are factory
> > characterised, but upstream ignores those fuses. The rails run at
> > board-fixed voltages chosen to be safe for the worst part, or, on
> > MSM8998 and SDM630/660, the CPUs never leave the frequency the
> > bootloader left, because nothing programs the OSM and the CPRh it
> 
> You sent another v16 about 10 minutes before this one?

My machine crashed while sending and I didn't notice that the first part
went to the list. SOrry for the double-spamming.

-- 
With best wishes
Dmitry
