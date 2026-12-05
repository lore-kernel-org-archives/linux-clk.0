Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508326;
	b=dWqFLP4W4ztp/EC7jSzoTISyTbeGfIfEXOS1Y5acPaETkTIgI9TI0E0rhjgoeyrGaICx
	 trT1JANguecWghOHUcTGb+7CjkLvPIA4sbme8f9g93my1KDfRu7MwBILcc6TLMPk+HMUg
	 wVEtkDkvFDq/Bjf/OOhxD3Fw4t48v1V7Ukk/auX+HvRfIn8qgFAq7pmo+mjuA23brSIFK
	 BEdnmYvJe1vlOAWoWlRkHq1maVI2vOz+sIHi+QUnh+BAfK3Y5ecYLPW0XA/Qmzv5XhEeU
	 vbux+7Egm/trMJokOzrKnVZiInf0zcjQJT0O4ZK0t4ppMJT8MKZc9Y1tqrmbPeYg50A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508326;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VC6yDV+evKcn3rA1priGDEuZbaqZOsKrtXD3/IPiQHA=;
	b=lkG4wTvl9C+jsFjNJeo70DU1R1/ALrsZBsIF6Pq+hZ+5UjTM3Wpm+k3EB+MePiX5TLoy
	 xGc7Fo+1fhYvmWknHjUb1PHC5Dn4s/FCLGnJ039jg/5k0oBBZTUf4FrBf6WBRRh9iXPIA
	 th/XuMGLiXXCOD7QxN+6im1jsVt5D9bPPgsGZLFpdjQGlmG9xK0f0MgO0tdUD9Ne+qz8E
	 TNKVjtQNTR1ZfANbZm5polkLZHpkOcP7YEJdPL+AYXTdb/V/0yHwQXTz/656bkupjZzRq
	 EaSUR4em3tEJb0Z6Rp4RVEbJ0dWpGpfMFGdIV/uP28ITR1iytqGvYqjlmGiQNjUGePQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E1qIYyV8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ao8teZT3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70120606A330
	for <linux-clk@vger.kernel.org>; Sat,  5 Dec 2026 22:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70120606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E1qIYyV8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ao8teZT3
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K61GX3617048
	for <linux-clk@vger.kernel.org>; Sat, 5 Dec 2026 22:05:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VC6yDV+evKcn3rA1priGDEuZbaqZOsKrtXD3/IPiQHA=; b=E1qIYyV8cztPLJ8E
	Q2NEUAu7F2UosiZo4ngNaho2z5HqbKpFi8dW73GnpR960XNTD9wZTkVvQnr4kJsk
	pUQMN6O4GFks3VUYDq4WYZ0enGph1q3LGIqx6Ol5TEhZ0vw440LYwSgFBtWiK+fv
	5yxHxkm+gifLoAFh++8yc1ziN/BFU0OHHelYrvNXrTPyhjgVlSqMRv0Cys25qm4A
	15lZ+ncXQfE48BrB/3lQOhcsTnNkefM7cUJW5P6UzMNGMUWhR9hJ7GADQxFpOxx3
	RemCaTptcvoQpoufmtLV6iYfYCPY+KzWyw1jBeLHJXIk6gfj4B/FmqNHxoGj8j+s
	xfe85Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh27ex-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 05 Dec 2026 22:05:25 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a75bc3ba8so339838085a.0
        for <linux-clk@vger.kernel.org>; Sat, 05 Dec 2026 14:05:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796508323; x=1797113123; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VC6yDV+evKcn3rA1priGDEuZbaqZOsKrtXD3/IPiQHA=;
        b=Ao8teZT3bJW5QC2Jj+RoIvgne8sPYILN6Dll9ADCDnPGYejzA0C2nrWx7bjqjN6ReX
         kUmoHbDnYqiBl75Sk1/faeiHhA729KTkqMoHX4YoaWqgJGSDGnr0UXKtcwU5RvnJcWd1
         LAy8VwR9kYhf87NLvk88QsOO8KLCKZdEWoTlLNWfAlwtHNmMsZc3CPrqWhblgf/eLBvg
         Y33NnYYbFinLyvQmo7MDxNsN7D3VXK4AfexrQ9u1pTitPGkJ7Tk69LEjgeeEtG1oYBPQ
         Hje41eWaJJqDLbeY4p6pFXUa+z1iX0YvKpZ3kDnIdzCltTyEbVYemHaFrO+94x8Fvufb
         UL7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508323; x=1797113123;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VC6yDV+evKcn3rA1priGDEuZbaqZOsKrtXD3/IPiQHA=;
        b=aUD87ahw6hgLfFh1R7WQw1XglfoFQ2Cisuv8UTRMmS7JzuCcnu4zmkKOpwIJyRBHsG
         iCKSksTRjdQWlXvoePclH4CWy/uak4rEqC/pQHI2W/j/vuPH9lX399P2VzPZRjK18K93
         2aw+n42SetPGJ95wFbWSIXEtmR5tBbS+vjH0zy7kiI466mP6v/CmPGR5UVZrhelJOq/4
         H91hU7lMr7x+liphAwM0n2G8B5QPU80XPDmj7ryYP3UkP3bE90PF3kPbu4BENW893c74
         XwWjsTb+l+RFekhG5ZMD6KM1zJ4xSdEls9J8RolbNN5CNjRqQalHHPzfG0BEG5JIsobd
         oPlw==
X-Forwarded-Encrypted: i=1; AL+hErE5biJAxAEu4INMUNi5v7uZZry1gwW1z9nRZTxBxeXEXDqiSIaPiaAYcF9oekH4MfnmNVrl4/SFttc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/cn0vJIBMkyMyUOOiJAr5ku0nPSixUrXw3ayJZms5gS9R2n04J
	1b4RO9Y8wPqGsjsjE0CIEJzFJmwhHd0pBj4wnPuhEHcBVwgq87fu9hC3zbYLceeFewp/PL1VJml
	svzBhJPkA7qM5x9/Ua7woGsiI+nL2faPlTELqihVc849pZJrg/zAs57lH2LcmhEA=
X-Gm-Gg: AZFdTZeHSb4k52sDjeNDfgOsQDCMfT8ThYO/U8RBug0n/kCuWMM3m6Dg4IZBL4u8cXs
	64BLG3UjICnuniS4aNVNo3E0EgW2Ro4A9u4k/q5H+saRoBVMy7adDeqb+wKxHuBlz5dseXTaWQl
	SK97B19eAyJCmG5jSmxHpL44wUOmDvKZ7su53s9IPmmImiFmNr1cKvAQiaUxRhXoP+xt0mX8e/W
	FmQVUhBwCJ0E+iwUnZ5zPGlsxVBrMzt2mjCXlDTMtboBVTErGAKVes7nX11DJBmo9nob8VS0DzN
	ymgtuXPXQgMRu/KxXHoiDdv/tXfriqt23f7vTgRNVNVteDZ5GB+yCpfb2Cf2nu0Z3Cb2XZconHA
	F9+fj8q9x3C0EINtTr7UsEO/E4M2LFJJie9jEiLlhS+hbA+GPnZuRwq6hO1qgb61cnYLvhiPegg
	==
X-Received: by 2002:a05:620a:4444:b0:939:6de9:4cff with SMTP id af79cd13be357-94a827db0damr999178985a.45.1796508323406;
        Sat, 05 Dec 2026 14:05:23 -0800 (PST)
X-Received: by 2002:a05:620a:4444:b0:939:6de9:4cff with SMTP id af79cd13be357-94a827db0damr999175785a.45.1796508322852;
        Sat, 05 Dec 2026 14:05:22 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeeef5176sm132467025e9.0.2026.12.05.14.05.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:05:22 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: abelvesa@kernel.org, Pengpeng Hou <hppiscas@163.com>
Cc: peng.fan@nxp.com, sboyd@kernel.org, bmasney+clk@redhat.com,
        jbrunet+clk@baylibre.com, Frank.Li@nxp.com, s.hauer@pengutronix.de,
        kernel@pengutronix.de, festevam@gmail.com, linux-clk@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: imx8ulp: select REGMAP_MMIO
Date: Sun,  6 Dec 2026 00:05:13 +0200
Message-ID: <179650806958.1763228.16220871399445074441.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130130348.78719-1-hppiscas@163.com>
References: <20261130130348.78719-1-hppiscas@163.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA4NyBTYWx0ZWRfXx7umbQSNB8gv
 M7IT8mU0bYUseWbbq0vfEKMjJYASIcaVXf8L/+ZVZAKXj+SOn/6veb93MTm+Au3UnOwbxPoeKNs
 p/0mCw3Fg7nhkI6GQWpkBlKsYbOkpM7VMmAIpO35gswW/pwAcUOeOLkWY2F+kBWbaz+4dZSudlP
 Ukl05x6EGodtEyQVcgFM8ieZhwo5atAVOK15Z0aFIQxMzSjtqhy2JV9colEupe8s05zKsS6+M8S
 j0/2H7fJ2ijIT2gLXwM84N3UuE7idlYdJEdx2JOl0z+dIPhF35oOC7cSxh8Vb6vHJDpPMGD2VXe
 JYsXjDZfrDpAXkPqZ5S0Lc+Ps78YSlRIh6LOEc+st6VzOf+h6FXHqvr2+Vm6OwRhv+T78udN8Jk
 s4D+mQUHfAB6K5wxdhUZoEITU4Uk4NRrGm64FPder8jzzkOAT0letL13i/H4L8Sgqmn+cMIdWZF
 80c5OER7VIRVMBOX0+A==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b148aa5 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=Yhi1oHZ5zbdxLsb3pL0A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: gMKfzF0wlzXOHFFZH3f1rAwWLDQxEN7J
X-Proofpoint-GUID: gMKfzF0wlzXOHFFZH3f1rAwWLDQxEN7J
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA4NyBTYWx0ZWRfX6B3qGl9VhA4Q
 W68LiYW/Ye2kcY+Cck/jKr4eB1BZkZP4HNmOYUzAMJme9Qh1GJqgWbzw4JIj6kbbDxzHCZh6Sf9
 SfEWw71FwRofS4SXo9z2lJD7FXhN+B4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050087


On Mon, 30 Nov 2026 21:03:48 +0800, Pengpeng Hou wrote:
> clk-imx8ulp-sim-lpav.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but CLK_IMX8ULP does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> [...]

Applied, thanks!

[1/1] clk: imx: imx8ulp: select REGMAP_MMIO
      commit: ef22a96a4d7de7d67e91a766f1b47b40f25b1f57

Best regards,
-- 

Abel

