Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635257;
	b=zbHsEzWs3FvBfA0Oz62mKCDfz/ZPcqViYrXnWHOG+pdH2S0Md6BLprHnesKc+RAPy6+9
	 tZElSTyAVor7Xkjqhbs+n/B6BR5mFEPvxXpYlUQzskHIA4oOb35NT0Rm5QOUqkqGhriJY
	 YGqgYGCtfUm7HEKUSQyFa4EQT9vCGEcpJcXIhanY9zR2ml/Xns49pNPq2w7DRAsbWpGFQ
	 XGjSj0WAzEInd7ZmNwLhALhHq7F900Ex0wRVltILGR85zdqUTD8VWIQlA89yzEW4IPFbh
	 OH9k/GWuWoDejWzfS2LvXYCPxDBofsbXzUuWQ3J1ah7+wwi42oNbBggeo9SNkmXs3Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635257;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nqudcQB7uUJ8zGuOk9xK9a5w0Vw9Npr+XUnM297xUks=;
	b=UWgWuwjp3IGiLY1hp8XbHOOp2DS8TW1ITGWomhs98Az/f4pBD/4P01C8exQNvUEI7teX
	 FdEgVYKI0wtvR4Dn8heFFew9hLBtBbkwDWXIrgSOU2gWX49Ew7PlnvdX6OAgN0izIlr5P
	 3tvVqsqpEMV2Yh6T8bm8wYME+GDHW3HDvoYbOUJnF9JS1mkD9onFdjJ98RqDv+aytB0ZL
	 RYSMuxPHtpDlpf1x3DoS0xw/q/pY1LGzj84jC0cln6eosCdIaRJsZph+C8ehzJZ82eGKT
	 NdiLLhSc0CJRf6Zu0T+KElD+s+0yY1gD35fsl5S1v4NjXta+vK6WddgY6qVKBMXxGQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gzYiqzHt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SIRcVVmf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B989606A6AA
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B989606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gzYiqzHt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SIRcVVmf
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQTDE3678689
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:07:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nqudcQB7uUJ8zGuOk9xK9a5w0Vw9Npr+XUnM297xUks=; b=gzYiqzHtZMa+Ozqh
	54lCKSVYEBG4g53cbQfSJyTk4k3BFPKIlbvRL8VWZu1HcmqdfrEXf+PQzNkzsK0P
	Wg/F/aLoQm1SLMp/ykFCTvePwjp0T/37ypy/I3ii/XqYD1NyLo2uCxTfl19nEG+x
	YuAQugACCObQX2xqgSTes72EH4QmbTAagN8kg/VJlnU4Igmh0BEvJ6hpkfPQDiCP
	LDSjj0Re7BzT3TL25BDSZgWpcFAEoqQIdjgfj69S8VVJHbaItX5Bl+VEBJBmGv+A
	+kIMuBVFwoFYv1IW1UXWc+CDoVAg9obXyKp/jRFyhMLqb0cXOpVR0rtAca8SPyzz
	zDj/Jg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn8hf1893-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:07:34 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-946038e22f5so591669685a.0
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 15:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635253; x=1798240053; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nqudcQB7uUJ8zGuOk9xK9a5w0Vw9Npr+XUnM297xUks=;
        b=SIRcVVmfuFxyVAbOc7frBt+9WxWkbbqbwXJrfAZwd5SKtfuIFvBzzCuB0bh1xXY6GE
         a457zwW/hMXAvi848FEb7yD8nCaJjfX++EwVj1Fjof8yArTyibxlDR/Ny/diPR2PlAW2
         69sgb59DmdlkSlGjRHoAtVUmyMKJmPuhN6f0TsXJWMzVJrJZxygQkXrRq8nMLPmLuchT
         G8MNbi/hh6E4Pawyp+YYjx6Uojtx0My1B4ij+bY5olU5oZFHeAPwYIVGGqq7SvaFAweq
         OJtihhP/sscfh0lRtWVjBiVTEnMHI64oG53DHjGIDqA8MOLn2QW88CuZ5dwkd2yKd/OT
         zlMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635253; x=1798240053;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nqudcQB7uUJ8zGuOk9xK9a5w0Vw9Npr+XUnM297xUks=;
        b=v8o2eUA8gTL6lNT2QEDnOmkMku1uJnE1Nn9LRPRWkiiBGMAiamv0nIuRoRDK+QPFLT
         RWDdSzmbZB5H+6guaBP4vnMSzaKGJRyx3lKGaezcTqjUYJ7FtBlMqVWvZizM68CExmXi
         x9L87j8dhfm2ugZzPiPZcWMfHzwJUbJkfdTSlejj7nQzCOQYRq1oxIW+VlKAvZUVF5HF
         WfdytmYSNJDd2neYVNh8clBskuo+edcKoIGI6efC4RYHhnPA8xFK05EU2zu6WFoC8y+u
         /cvdvh1yTpQPMV/ri7ruxOMeeuNx/FMsz7Q2VMDgV/0DOZ1IByfSpEZxS5u7WC/5/LRq
         vOAA==
X-Forwarded-Encrypted: i=1; AL+hErESOz/HZZg5dAQ9tvwfLMNRbqIDrcfddiZmRBuMIOQd3XUhVYoeCToqck/sOzEFLRe7J7HoGDuRWVA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUgKBG2VWjE9hidhy7feqbhwQKv65IMP3BGlgFOg41yZ1CKAor
	5Ng0ERllpLQgL/m+eEn7U/Qz2WSSU+QvcIHr2HXMSQogsjUJpATb/03l3Y78XXTZRz1zVdFfFqZ
	9KAdrHtvV7vzJZnqbdg0erwP8m/oRSZ6XtD0QLYr0UMQLs3qXu8PoKdmmM1tozJI=
X-Gm-Gg: AZFdTZdS5VZOghJNhGwbV0dx6UAiHi36vJbYXCbkfif0SmMcRBL7wrR7+5osux6MX1a
	0IguZFjEkKV8GMj4CCrOclzMrED6p4LVTsSVpZcktRYVV3jPfAVfBRj9+JwPA4rhqxolEFUdmD9
	9eZyjttepvTzEbJnIQf940ZOr5OoQABOfQZjNbJ4vGYky8oYQ3vd32KjCRalI3Lo/0uGAniFOfG
	+SO0x+SQnNa+09dKZqpgao36Cfk+LdgNHYhJYu0TneMhjGu7J6DzTW5p/0A4NizChYN3Dh4FRnj
	ctDQ5CUcmVduR1Jz5Cr5YTytKUIR411zJZvhpF/ulgdTyQBIiXovTa/CdOtoF10otTJKmi89HwF
	ZWOvyQfxMCaxuAJeuGyMDwUsBKW1hopE0bh0AX2/g8B7pYW1Glgy82qswnIx8ZQliT1a7dg/E0R
	XWUH6q95j4ycaZjCwS0diFDC4V1b/xrpTAX/JhIrljjkKxbzQvYDHpneskTvS0dRkxhZtVc5gg
X-Received: by 2002:a05:620a:28ce:b0:94d:3f5a:f95 with SMTP id af79cd13be357-951e1e42093mr1711985a.53.1797635253138;
        Fri, 18 Dec 2026 15:07:33 -0800 (PST)
X-Received: by 2002:a05:620a:28ce:b0:94d:3f5a:f95 with SMTP id af79cd13be357-951e1e42093mr1699885a.53.1797635252210;
        Fri, 18 Dec 2026 15:07:32 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:31 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:18 +0200
Subject: [PATCH v16 34/70] pmdomain: qcom: cpr3-gfx: Add MSM8996 GFX CPR3
 driver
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-34-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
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
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=29087;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=K67GI7IdbhtwGNVuBochdoVfzMy6T5YeJHxNFeFRlSQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwwlhqun3roPROTD/vmC4z7/3LzVu1jQwYkZ
 42j7QeqCXaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8MAAKCRCLPIo+Aiko
 1deWB/sHZfU7SbALtzVNwb0WHwSTydM9obj17Vj/DVlI7VxKwCgZY7QdXTUqLaiO+83xwo3KAEW
 ScqvVGAheCzIuVcrvfa+xAaBlT4JqLfqoViHDuboL4ei4IAgUVgFx+aoQ7eyMyD61VC4Kw9hMdA
 aT5/e9WozEOlgtBY/970qOIMLBwBaRD9+kzP1uKEdMFjmXNtKWITJO2HEDJJ61avjYBwfnNSR/y
 qa5OjszqKjnMHlPfiHNVK748bUY5nNchAWscIQYlGkoWuLWjvuuhjxyBosidRdJKPM9W/u+ZXML
 T3nxvI4+TBEAZwGVFjfQUqOLgOu80DgL2iea1zwGvkKYNjbn
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=J7Q/fwnS c=1 sm=1 tr=0 ts=6b25bcb6 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=tVI0ZWmoAAAA:8 a=LHxMbT_boiSXn0cB01EA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=-BPWgnxRz2uhmvdm1NTO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX7oruWJmG31L2
 kWXDEpMpobl3HLn4u55RkfqCgrfhFtY5/5CTRv63306yW3BIdsAONu/VmSlCYKW8EH8GTP+Nz5R
 fKGpWiJnldtjKsPBWeMb6hN0yOi6Kp8=
X-Proofpoint-ORIG-GUID: 6rVRITfTdUYEwE4o-97bD4-whOfpkcbJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX+YptzyllWdGr
 5aMioooSqkRJ3vfHAEnDylYqMim5cHJ051SNrUyakHq5zi8GXOj+bLbHb9bTfo1JfVfWrXNkcmk
 uECNJSo+gfaboD+8HqE+QqkHvnqkZxoLvgiYUWnD7nqSKXLSfCFH5Gf4sxaKB+qJ1ozc4mg2F/f
 EqmXH4ogK8G7oR32Ln9mGjTgJzutY3mdGNn+mrh0YqudEwz3/gS/sVSQFScjLdpDescGqPAwSCk
 0zy9LSwNGoghf1ErKMrMIEYW9Gx1YYoTjO070vPgSphBVSdBI3J6P9GH5xAuBD+cKTh9PRsxYsa
 KVWecASMrPvGC8dITsBTPkZHCoqcOGji427xvdWIfrQRf+aJrNGewOlRx4+1s4PKpt9ukE7Y6nE
 m5Z98zwmnruVTXzDQoMfF0P+BZ3mJcknaYJ0udvptWKJC9YTciZriS+iUX+Au2vgSuBgg8wO43Y
 GJsxwYHv5kTZXe3R0hQ==
X-Proofpoint-GUID: 6rVRITfTdUYEwE4o-97bD4-whOfpkcbJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The GPU rail on MSM8996 is factory characterised. Its fuses hold an
open-loop voltage for each fuse corner, which the vendor kernel applies
through its CPR3 driver. Upstream instead runs the rail at a single
board-fixed voltage for every GPU frequency.

Add a driver for the GFX CPR3. It is a genpd provider with one
performance state per corner. Each corner runs at the open-loop voltage
of its fuse corner: the fused value plus the fusing-revision adjustment,
kept non-decreasing and within the fuse corner limits. The mapping from
performance level to fuse corner is fixed per SoC, so it lives in the
driver. The corners are built on the first attach, because their
frequencies come from the GPU OPP table.

The GFX memory accelerator selector sits in the TCSR. It is switched
before the voltage when the voltage goes down and after it otherwise,
so it always matches the lower of the two voltages. It is also written
on the first vote, whatever the bootloader left there. A vdd supply is
mandatory: with a dummy regulator the selector would follow corners the
rail never reaches.

Like the vendor driver, refuse parts whose limitation fuse marks them
as unsupported. The GPU keeps voting while it is powered, so the driver
cannot be unbound or unloaded.

The tables are for MSM8996 v3.1. v3.0 has different data downstream,
so older parts are refused, using the SoC version from SMEM. This also
refuses an MSM8996Pro booted with the MSM8996 compatible, since it
reports version 1.x.

MSM8996Pro (APQ8096SG) shares the MSM8996 fuse layout and mem-acc
wiring, but it runs one more corner (652.8 MHz), fuses a 1065 mV top
reference voltage and uses one open-loop adjustment for all fusing
revisions, so it gets its own compatible and descriptor.

The driver builds on cpr-common and is derived from the CPR3 work by
AngeloGioacchino Del Regno and Konrad Dybcio, and from the prototype
shipped on the Linaro qcomlt-5.15 release branch.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/Kconfig    |  16 +
 drivers/pmdomain/qcom/Makefile   |   1 +
 drivers/pmdomain/qcom/cpr3-gfx.c | 917 +++++++++++++++++++++++++++++++++++++++
 3 files changed, 934 insertions(+)

diff --git a/drivers/pmdomain/qcom/Kconfig b/drivers/pmdomain/qcom/Kconfig
index 04ea5b918afd..df91739064fe 100644
--- a/drivers/pmdomain/qcom/Kconfig
+++ b/drivers/pmdomain/qcom/Kconfig
@@ -21,6 +21,22 @@ config QCOM_CPR
 	  To compile this driver as a module, choose M here: the module will
 	  be called qcom-cpr
 
+config QCOM_CPR3_GFX
+	tristate "Qualcomm Core Power Reduction v3 (GFX) driver"
+	depends on (ARCH_QCOM || COMPILE_TEST) && HAS_IOMEM
+	depends on QCOM_SMEM
+	default MSM_MMCC_8996
+	select MFD_SYSCON
+	select PM_GENERIC_DOMAINS
+	select PM_GENERIC_DOMAINS_OF
+	select PM_OPP
+	select QCOM_CPR_COMMON
+	help
+	  Say Y here to enable support for the CPR3 controller of the GPU
+	  rail on MSM8996 and MSM8996Pro. It sets the GFX supply voltage of
+	  each GPU performance level from the open-loop voltages fused into
+	  the part, keeping the memory accelerator setting in step with it.
+
 config QCOM_CPRH
 	tristate "Qualcomm Core Power Reduction Hardened (CPRh) support"
 	depends on (ARCH_QCOM || COMPILE_TEST) && HAS_IOMEM
diff --git a/drivers/pmdomain/qcom/Makefile b/drivers/pmdomain/qcom/Makefile
index 2bb1bddec0dc..91a5576b1fde 100644
--- a/drivers/pmdomain/qcom/Makefile
+++ b/drivers/pmdomain/qcom/Makefile
@@ -1,6 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0
 obj-$(CONFIG_QCOM_CPR_COMMON)	+= cpr-common.o
 obj-$(CONFIG_QCOM_CPR)		+= cpr.o
+obj-$(CONFIG_QCOM_CPR3_GFX)	+= cpr3-gfx.o
 obj-$(CONFIG_QCOM_CPRH)		+= cprh.o
 obj-$(CONFIG_QCOM_RPMPD)	+= rpmpd.o
 obj-$(CONFIG_QCOM_RPMHPD)	+= rpmhpd.o
diff --git a/drivers/pmdomain/qcom/cpr3-gfx.c b/drivers/pmdomain/qcom/cpr3-gfx.c
new file mode 100644
index 000000000000..e40fe35be936
--- /dev/null
+++ b/drivers/pmdomain/qcom/cpr3-gfx.c
@@ -0,0 +1,917 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (c) 2013-2020, The Linux Foundation. All rights reserved.
+ * Copyright (c) 2019 Linaro Limited
+ * Copyright (c) 2021, AngeloGioacchino Del Regno
+ *                     <angelogioacchino.delregno@somainline.org>
+ * Copyright (c) 2022, Linaro Limited
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/module.h>
+#include <linux/err.h>
+#include <linux/string.h>
+#include <linux/kernel.h>
+#include <linux/init.h>
+#include <linux/bitops.h>
+#include <linux/slab.h>
+#include <linux/of.h>
+#include <linux/of_device.h>
+#include <linux/platform_device.h>
+#include <linux/pm_domain.h>
+#include <linux/pm_opp.h>
+#include <linux/regmap.h>
+#include <linux/mfd/syscon.h>
+#include <linux/regulator/consumer.h>
+#include <linux/clk.h>
+#include <linux/nvmem-consumer.h>
+#include <linux/soc/qcom/smem.h>
+#include <linux/soc/qcom/socinfo.h>
+#include "cpr-common.h"
+
+struct gfx_fuse_corner_data {
+	struct fuse_corner_data fcd;
+};
+
+struct cpr_corner {
+	struct corner corner;
+	int last_uV;
+};
+
+/**
+ * struct cpr_thread_desc - per-thread CPR parameters
+ * @init_voltage_step:  voltage in uV per step of the fused initial voltage
+ * @init_voltage_width: bit-width of the fused initial voltage values
+ * @num_fuse_corners:   number of entries in @fuse_corner_data
+ * @fuse_corner_data:   per fuse corner reference data
+ * @level_fuse_corner:  fuse corner of each performance level, starting from 1
+ * @num_levels:         number of entries in @level_fuse_corner
+ */
+struct cpr_thread_desc {
+	int		init_voltage_step;
+	int		init_voltage_width;
+	unsigned int	num_fuse_corners;
+	struct gfx_fuse_corner_data *fuse_corner_data;
+	const u8	*level_fuse_corner;
+	unsigned int	num_levels;
+};
+
+#define CPR_GFX_NUM_FUSE_CORNERS	4
+#define CPR_GFX_NUM_FUSE_REVS		8
+
+#define CPR_GFX_LIMITATION_UNSUPPORTED		2
+
+/**
+ * struct cpr_desc - CPR controller description
+ * @min_soc_version:      lowest SoC version the parameters apply to, 0 for any
+ * @num_threads:          number of threads (power domains) on the controller
+ * @cpr_base_voltage:     lowest voltage in uV this rail may use
+ * @cpr_max_voltage:      highest voltage in uV this rail may use
+ * @vreg_step_fixed:      regulator step in uV when it cannot be queried
+ * @threads:              per-thread parameters
+ * @oloop_adjust:         per fusing-revision-group open-loop adjustments
+ * @rev_group:            fusing revision to @oloop_adjust row
+ */
+struct cpr_desc {
+	u32			min_soc_version;
+	unsigned int		num_threads;
+	const int		(*oloop_adjust)[CPR_GFX_NUM_FUSE_CORNERS];
+	u8			rev_group[CPR_GFX_NUM_FUSE_REVS];
+	u32			cpr_base_voltage;
+	u32			cpr_max_voltage;
+	u16			vreg_step_fixed;
+	const struct cpr_thread_desc **threads;
+};
+
+struct cpr_drv;
+struct cpr_thread {
+	int			num_corners;
+	int			id;
+	struct cpr_corner		*corner;
+	struct cpr_corner		*corners;
+	struct fuse_corner	*fuse_corners;
+	struct cpr_drv		*drv;
+	struct gfx_fuse_corner_data *fdata;
+	struct generic_pm_domain pd;
+	struct device		*attached_gpu_dev;
+
+	const struct cpr_fuse	*cpr_fuses;
+	const struct cpr_thread_desc *desc;
+};
+
+struct cpr_drv {
+	struct device		*dev;
+	struct mutex		lock; /* protects voltage/corner state */
+	struct regulator	*vreg;
+	struct regmap		*tcsr;
+	u32			fusing_rev;
+	u32			limitation;
+	u32			last_uV;
+	int			fuse_level_set;
+	unsigned int		vreg_step;
+
+	struct cpr_thread	*threads;
+
+	const struct cpr_desc	*desc;
+	const struct acc_desc	*acc_desc;
+};
+
+/**
+ * cpr_set_acc() - Set fuse level to the mem-acc
+ * @drv: Main driver structure
+ * @f:   Fuse level
+ */
+static void cpr_set_acc(struct cpr_drv *drv, int f)
+{
+	const struct acc_desc *desc = drv->acc_desc;
+	const struct reg_sequence *s = desc->settings;
+	int n = desc->num_regs_per_fuse;
+
+	if (!s || f == drv->fuse_level_set)
+		return;
+
+	regmap_multi_reg_write(drv->tcsr, s + (n * f), n);
+	drv->fuse_level_set = f;
+}
+
+static int cpr_pre_voltage(struct cpr_thread *thread,
+			   enum voltage_change_dir dir,
+			   int fuse_level)
+{
+	struct cpr_drv *drv = thread->drv;
+
+	if (drv->tcsr && dir == DOWN)
+		cpr_set_acc(drv, fuse_level);
+
+	return 0;
+}
+
+static int cpr_post_voltage(struct cpr_thread *thread,
+			    enum voltage_change_dir dir,
+			    int fuse_level)
+{
+	struct cpr_drv *drv = thread->drv;
+
+	if (drv->tcsr && dir == UP)
+		cpr_set_acc(drv, fuse_level);
+
+	return 0;
+}
+
+/**
+ * cpr_commit_state() - apply the currently selected corner
+ * @thread: CPR thread
+ *
+ * Program the mem-acc setting and the voltage for the corner the thread
+ * points at: when the voltage goes down the ACC is switched before it,
+ * otherwise after it.
+ *
+ * Return: Zero for success or negative number on errors.
+ */
+static int cpr_commit_state(struct cpr_thread *thread)
+{
+	struct cpr_drv *drv = thread->drv;
+	struct cpr_corner *corner = thread->corner;
+	enum voltage_change_dir dir;
+	int fuse_level, new_uV, ret;
+
+	fuse_level = corner->corner.fuse_corner - &thread->fuse_corners[0];
+	new_uV = corner->last_uV;
+
+	dev_vdbg(drv->dev, "new uV: %d, last uV: %d\n", new_uV, drv->last_uV);
+
+	/*
+	 * Safety measure: if the voltage is out of the globally allowed
+	 * range, then go out and warn the user. This should never happen.
+	 */
+	if (new_uV > drv->desc->cpr_max_voltage ||
+	    new_uV < drv->desc->cpr_base_voltage) {
+		dev_warn(drv->dev, "voltage (%d uV) out of range\n", new_uV);
+		return -EINVAL;
+	}
+
+	if (new_uV == drv->last_uV && fuse_level == drv->fuse_level_set)
+		return 0;
+
+	dir = new_uV < drv->last_uV ? DOWN : UP;
+
+	ret = cpr_pre_voltage(thread, dir, fuse_level);
+	if (ret)
+		return ret;
+
+	ret = regulator_set_voltage(drv->vreg, new_uV, new_uV);
+	if (ret) {
+		int now_uV = regulator_get_voltage(drv->vreg);
+
+		dev_err_ratelimited(drv->dev, "failed to set voltage %d: %d\n",
+				    new_uV, ret);
+		if (now_uV > 0)
+			drv->last_uV = now_uV;
+		return ret;
+	}
+
+	ret = cpr_post_voltage(thread, dir, fuse_level);
+	if (ret)
+		return ret;
+
+	drv->last_uV = new_uV;
+
+	return 0;
+}
+
+static unsigned int cpr_get_cur_perf_state(struct cpr_thread *thread)
+{
+	return thread->corner ? thread->corner - thread->corners + 1 : 0;
+}
+
+static int cpr_set_performance_state(struct generic_pm_domain *domain,
+				     unsigned int state)
+{
+	struct cpr_thread *thread = container_of(domain, struct cpr_thread, pd);
+	struct cpr_drv *drv = thread->drv;
+	struct cpr_corner *corner, *end, *old;
+	int ret = 0;
+
+	mutex_lock(&drv->lock);
+	old = thread->corner;
+
+	dev_dbg(drv->dev, "setting perf state: %u (prev state: %u)\n",
+		state, cpr_get_cur_perf_state(thread));
+
+	if (!state) {
+		thread->corner = NULL;
+		goto unlock;
+	}
+
+	/* The lowest performance state is 1 */
+	corner = thread->corners + state - 1;
+	end = &thread->corners[thread->num_corners - 1];
+	if (corner > end || corner < thread->corners) {
+		ret = -EINVAL;
+		goto unlock;
+	}
+
+	thread->corner = corner;
+
+	ret = cpr_commit_state(thread);
+	if (ret) {
+		thread->corner = old;
+		if (old && cpr_commit_state(thread))
+			dev_err(drv->dev, "cannot restore the previous corner\n");
+	}
+
+unlock:
+	mutex_unlock(&drv->lock);
+
+	return ret;
+}
+
+/**
+ * cpr_fuse_corner_init() - Calculate fuse corner table
+ * @thread: Structure holding CPR thread-specific parameters
+ *
+ * Populate the fuse corner table from the fused initial voltages and
+ * check them against the vdd regulator constraints.
+ *
+ * Return: Zero for success, negative number on error
+ */
+static int cpr_fuse_corner_init(struct cpr_thread *thread)
+{
+	struct cpr_drv *drv = thread->drv;
+	const struct cpr_thread_desc *desc = thread->desc;
+	const struct cpr_fuse *cpr_fuse = thread->cpr_fuses;
+	struct gfx_fuse_corner_data *gfx_fdata;
+	struct fuse_corner_data *fdata;
+	struct fuse_corner *fuse, *prev_fuse, *end;
+	int i, ret;
+
+	/* Populate fuse_corner members */
+	fuse = thread->fuse_corners;
+	prev_fuse = &fuse[0];
+	end = &fuse[desc->num_fuse_corners - 1];
+	gfx_fdata = thread->fdata;
+
+	for (i = 0; fuse <= end; fuse++, cpr_fuse++, i++, gfx_fdata++) {
+		fdata = &gfx_fdata->fcd;
+
+		ret = cpr_populate_fuse_common(drv->dev, fdata, cpr_fuse,
+					       fuse, drv->vreg_step,
+					       desc->init_voltage_width,
+					       desc->init_voltage_step);
+		if (ret)
+			return ret;
+
+		/* Re-check if corner voltage range is supported by regulator */
+		ret = cpr_check_vreg_constraints(drv->dev, drv->vreg, fuse);
+		if (ret)
+			return ret;
+
+		/* Open-loop voltages must not decrease with the corner */
+		if (fuse->uV < prev_fuse->uV)
+			fuse->uV = prev_fuse->uV;
+
+		prev_fuse = fuse;
+
+		dev_dbg(drv->dev, "fuse corner %d: [%d %d %d]\n",
+			i, fuse->min_uV, fuse->uV, fuse->max_uV);
+	}
+
+	return 0;
+}
+
+static int cpr3_corner_init(struct cpr_thread *thread)
+{
+	struct cpr_drv *drv = thread->drv;
+	struct fuse_corner *fuse;
+	struct cpr_corner *corner, *prev_corner, *end;
+	struct corner_data *cdata;
+	const struct cpr_thread_desc *tdesc = thread->desc;
+	struct dev_pm_opp *opp;
+	unsigned long freq;
+	unsigned int fnum;
+	int i, level;
+
+	corner = thread->corners;
+	prev_corner = &thread->corners[0];
+	end = &corner[thread->num_corners - 1];
+
+	cdata = devm_kcalloc(drv->dev, thread->num_corners,
+			     sizeof(struct corner_data), GFP_KERNEL);
+	if (!cdata)
+		return -ENOMEM;
+
+	for (level = 1; level <= thread->num_corners; level++) {
+		opp = dev_pm_opp_find_level_exact(&thread->pd.dev, level);
+		if (IS_ERR(opp))
+			return -EINVAL;
+
+		if (level > tdesc->num_levels) {
+			dev_err(drv->dev, "no fuse corner for level %d\n", level);
+			dev_pm_opp_put(opp);
+			return -EINVAL;
+		}
+		fnum = tdesc->level_fuse_corner[level - 1];
+
+		freq = cpr_get_opp_hz_for_req(opp, thread->attached_gpu_dev);
+		if (!freq) {
+			thread->num_corners = max(level - 1, 0);
+			end = &thread->corners[thread->num_corners - 1];
+			dev_pm_opp_put(opp);
+			break;
+		}
+
+		cdata[level - 1].fuse_corner = fnum;
+		cdata[level - 1].freq = freq;
+
+		fuse = &thread->fuse_corners[fnum];
+		if (freq > fuse->max_freq)
+			fuse->max_freq = freq;
+
+		dev_dbg(drv->dev, "freq: %lu level: %u fuse level: %u\n",
+			freq, dev_pm_opp_get_level(opp) - 1, fnum);
+		dev_pm_opp_put(opp);
+
+		/* The algorithm below needs an ascending frequency table */
+		if (level > 1 && cdata[level - 2].freq > freq) {
+			dev_err(drv->dev, "frequency table not in ascending order\n");
+			return -EINVAL;
+		}
+	}
+
+	if (thread->num_corners < 2) {
+		dev_err(drv->dev, "need at least 2 OPPs to use CPR\n");
+		return -EINVAL;
+	}
+
+	for (i = 0; corner <= end; corner++, i++) {
+		fnum = cdata[i].fuse_corner;
+		fuse = &thread->fuse_corners[fnum];
+
+		corner->corner.fuse_corner = fuse;
+		corner->corner.freq = cdata[i].freq;
+		corner->corner.uV = fuse->uV;
+
+		corner->corner.max_uV = fuse->max_uV;
+		corner->corner.min_uV = fuse->min_uV;
+		corner->corner.uV = clamp(corner->corner.uV,
+					  corner->corner.min_uV,
+					  corner->corner.max_uV);
+
+		/* Open-loop voltages must not decrease with the corner */
+		if (corner->corner.uV < prev_corner->corner.uV)
+			corner->corner.uV = prev_corner->corner.uV;
+
+		corner->last_uV = corner->corner.uV;
+
+		dev_dbg(drv->dev, "corner %d: [%d %d %d] freq %llu fuse %u\n",
+			i, corner->corner.min_uV, corner->corner.uV,
+			corner->corner.max_uV, cdata[i].freq, fnum);
+
+		prev_corner = corner;
+	}
+
+	return 0;
+}
+
+/*
+ * Per fuse-corner open-loop voltage adjustments, keyed by the fusing
+ * revision (downstream qcom,cpr-open-loop-voltage-fuse-adjustment):
+ * rows: fusing rev 0, revs 1-2, revs 3+.
+ */
+static const int msm8996_gfx_oloop_adjust[][CPR_GFX_NUM_FUSE_CORNERS] = {
+	{      0,      0,  30000, -10000 },
+	{ -30000, -30000,      0, -10000 },
+	{ -70000,      0,      0,      0 },
+};
+
+static const int msm8996pro_gfx_oloop_adjust[][CPR_GFX_NUM_FUSE_CORNERS] = {
+	{ -85000, -15000, -15000, -40000 },
+};
+
+static const u8 msm8996_gfx_level_fuse_corner[] = { 0, 1, 1, 2, 2, 3, 3 };
+
+static const struct cpr_thread_desc msm8996_gfx_thread_gfx = {
+	.level_fuse_corner = msm8996_gfx_level_fuse_corner,
+	.num_levels = ARRAY_SIZE(msm8996_gfx_level_fuse_corner),
+	.init_voltage_step = 10000,
+	.init_voltage_width = 5,
+	.num_fuse_corners = 4,
+	.fuse_corner_data = (struct gfx_fuse_corner_data[]){
+		/* fuse corner 0 */
+		{
+		.fcd = {
+			.ref_uV = 670000,
+			.max_uV = 670000,
+			.min_uV = 520000,
+			.range_uV = 70000,
+			.quot_offset = 0,
+			.quot_scale = 1,
+			.quot_adjust = 0,
+		},
+		},
+		/* fuse corner 1 */
+		{
+		.fcd = {
+			.ref_uV = 745000,
+			.max_uV = 745000,
+			.min_uV = 520000,
+			.range_uV = 75000,
+			.quot_offset = 0,
+			.quot_scale = 1,
+			.quot_adjust = 0,
+		},
+		},
+		/* fuse corner 2 */
+		{
+		.fcd = {
+			.ref_uV = 905000,
+			.max_uV = 905000,
+			.min_uV = 520000,
+			.range_uV = 90000,
+			.quot_offset = 0,
+			.quot_scale = 1,
+			.quot_adjust = 0,
+		},
+		},
+		/* fuse corner 3 */
+		{
+		.fcd = {
+			.ref_uV = 1015000,
+			.max_uV = 1015000,
+			.min_uV = 520000,
+			.range_uV = 100000,
+			.quot_offset = 0,
+			.quot_scale = 1,
+			.quot_adjust = 0,
+		},
+		},
+	},
+
+};
+
+static const struct cpr_desc msm8996_gfx_cpr_desc = {
+	.min_soc_version = SOCINFO_VERSION(3, 1),
+	.num_threads = 1,
+	.cpr_base_voltage = 400000,
+	.cpr_max_voltage = 1015000,
+	.vreg_step_fixed = 5000,
+	.oloop_adjust = msm8996_gfx_oloop_adjust,
+	.rev_group = { 0, 1, 1, 2, 2, 2, 2, 2 },
+	.threads = (const struct cpr_thread_desc *[]) {
+		&msm8996_gfx_thread_gfx,
+	},
+};
+
+/* One TCSR selector bit, set below the 745/825 mV threshold */
+static const struct reg_sequence msm8996_gfx_acc_settings[] = {
+	{ 0xf004, 0x1 },	/* fuse corner 0 */
+	{ 0xf004, 0x1 },	/* fuse corner 1 */
+	{ 0xf004, 0x0 },	/* fuse corner 2 */
+	{ 0xf004, 0x0 },	/* fuse corner 3 */
+};
+
+static const struct acc_desc msm8996_gfx_acc_desc = {
+	.settings = msm8996_gfx_acc_settings,
+	.num_regs_per_fuse = 1,
+};
+
+static const struct cpr_acc_desc msm8996_gfx_cpr_acc_desc = {
+	.cpr_desc = &msm8996_gfx_cpr_desc,
+	.acc_desc = &msm8996_gfx_acc_desc,
+};
+
+static const u8 msm8996pro_gfx_level_fuse_corner[] = { 0, 1, 1, 2, 2, 3, 3, 3 };
+
+static const struct cpr_thread_desc msm8996pro_gfx_thread_gfx = {
+	.level_fuse_corner = msm8996pro_gfx_level_fuse_corner,
+	.num_levels = ARRAY_SIZE(msm8996pro_gfx_level_fuse_corner),
+	.init_voltage_step = 10000,
+	.init_voltage_width = 5,
+	.num_fuse_corners = 4,
+	.fuse_corner_data = (struct gfx_fuse_corner_data[]){
+		/* fuse corner 0 */
+		{
+		.fcd = {
+			.ref_uV = 670000,
+			.max_uV = 670000,
+			.min_uV = 520000,
+			.range_uV = 70000,
+			.quot_offset = 0,
+			.quot_scale = 1,
+			.quot_adjust = 0,
+		},
+		},
+		/* fuse corner 1 */
+		{
+		.fcd = {
+			.ref_uV = 745000,
+			.max_uV = 745000,
+			.min_uV = 520000,
+			.range_uV = 75000,
+			.quot_offset = 0,
+			.quot_scale = 1,
+			.quot_adjust = 0,
+		},
+		},
+		/* fuse corner 2 */
+		{
+		.fcd = {
+			.ref_uV = 905000,
+			.max_uV = 905000,
+			.min_uV = 520000,
+			.range_uV = 90000,
+			.quot_offset = 0,
+			.quot_scale = 1,
+			.quot_adjust = 0,
+		},
+		},
+		/* fuse corner 3 */
+		{
+		.fcd = {
+			.ref_uV = 1065000,
+			.max_uV = 1065000,
+			.min_uV = 520000,
+			.range_uV = 100000,
+			.quot_offset = 0,
+			.quot_scale = 1,
+			.quot_adjust = 0,
+		},
+		},
+	},
+};
+
+static const struct cpr_desc msm8996pro_gfx_cpr_desc = {
+	.num_threads = 1,
+	.cpr_base_voltage = 400000,
+	.cpr_max_voltage = 1065000,
+	.vreg_step_fixed = 5000,
+	.oloop_adjust = msm8996pro_gfx_oloop_adjust,
+	.threads = (const struct cpr_thread_desc *[]) {
+		&msm8996pro_gfx_thread_gfx,
+	},
+};
+
+static const struct cpr_acc_desc msm8996pro_gfx_cpr_acc_desc = {
+	.cpr_desc = &msm8996pro_gfx_cpr_desc,
+	.acc_desc = &msm8996_gfx_acc_desc,
+};
+
+static void cpr_pd_detach_dev(struct generic_pm_domain *domain,
+			      struct device *dev)
+{
+	struct cpr_thread *thread = container_of(domain, struct cpr_thread, pd);
+	struct cpr_drv *drv = thread->drv;
+
+	mutex_lock(&drv->lock);
+
+	dev_dbg(drv->dev, "detach callback for: %s\n", dev_name(dev));
+	thread->attached_gpu_dev = NULL;
+
+	mutex_unlock(&drv->lock);
+}
+
+static int cpr_pd_attach_dev(struct generic_pm_domain *domain,
+			     struct device *dev,
+			     const struct of_phandle_args *genpdspec)
+{
+	struct cpr_thread *thread = container_of(domain, struct cpr_thread, pd);
+	struct cpr_drv *drv = thread->drv;
+	const struct acc_desc *acc_desc = drv->acc_desc;
+	int ret = 0;
+
+	mutex_lock(&drv->lock);
+
+	dev_dbg(drv->dev, "attach callback for: %s\n", dev_name(dev));
+
+	/* Corners are initialized once, on the first attach */
+	if (thread->attached_gpu_dev)
+		goto unlock;
+
+	thread->attached_gpu_dev = dev;
+
+	/*
+	 * Everything related to (virtual) corners has to be initialized
+	 * here, when attaching to the power domain, since the highest
+	 * frequency associated with each fuse corner is only known once
+	 * the consumer OPP table is available.
+	 */
+	ret = dev_pm_opp_get_opp_count(&thread->pd.dev);
+	if (ret < 0) {
+		dev_err(drv->dev, "could not get OPP count\n");
+		thread->attached_gpu_dev = NULL;
+		goto unlock;
+	}
+	thread->num_corners = ret;
+
+	if (!thread->corners)
+		thread->corners = devm_kcalloc(drv->dev, thread->num_corners,
+					       sizeof(*thread->corners),
+					       GFP_KERNEL);
+	if (!thread->corners) {
+		ret = -ENOMEM;
+		thread->attached_gpu_dev = NULL;
+		goto unlock;
+	}
+
+	ret = cpr3_corner_init(thread);
+	if (ret) {
+		thread->attached_gpu_dev = NULL;
+		goto unlock;
+	}
+
+	if (acc_desc->config)
+		regmap_multi_reg_write(drv->tcsr, acc_desc->config,
+				       acc_desc->num_regs_per_fuse);
+
+	/* Enable ACC if required */
+	if (acc_desc->enable_mask)
+		regmap_update_bits(drv->tcsr, acc_desc->enable_reg,
+				   acc_desc->enable_mask,
+				   acc_desc->enable_mask);
+
+	dev_dbg(drv->dev, "initialized with %u OPPs\n", thread->num_corners);
+
+unlock:
+	mutex_unlock(&drv->lock);
+
+	return ret;
+}
+
+/*
+ * The GFX rail fuses only the per-corner initial voltages: there are no
+ * ring oscillator or quotient fuses to name.
+ */
+static const struct cpr_fuse *cpr_get_gfx_fuses(struct device *dev,
+						unsigned int num_fuse_corners)
+{
+	struct cpr_fuse *fuses;
+	unsigned int i;
+
+	fuses = devm_kcalloc(dev, num_fuse_corners, sizeof(*fuses),
+			     GFP_KERNEL);
+	if (!fuses)
+		return ERR_PTR(-ENOMEM);
+
+	for (i = 0; i < num_fuse_corners; i++) {
+		fuses[i].init_voltage = devm_kasprintf(dev, GFP_KERNEL,
+						       "cpr_init_voltage%d",
+						       i + 1);
+		if (!fuses[i].init_voltage)
+			return ERR_PTR(-ENOMEM);
+	}
+
+	return fuses;
+}
+
+/**
+ * cpr_thread_init() - Initialize CPR thread related parameters
+ * @drv: Main driver structure
+ * @tid: Thread ID
+ *
+ * Return: Zero for success, negative number on error
+ */
+static int cpr_thread_init(struct cpr_drv *drv, int tid)
+{
+	const struct cpr_desc *desc = drv->desc;
+	const struct cpr_thread_desc *tdesc = desc->threads[tid];
+	struct cpr_thread *thread = &drv->threads[tid];
+	int ret;
+
+	struct gfx_fuse_corner_data *fdata;
+	int rev_group, i;
+
+	thread->id = tid;
+	thread->drv = drv;
+	thread->desc = tdesc;
+
+	/*
+	 * The open-loop voltage adjustments depend on the fusing revision;
+	 * apply them to a copy of the reference data.
+	 */
+	fdata = devm_kmemdup(drv->dev, tdesc->fuse_corner_data,
+			     tdesc->num_fuse_corners * sizeof(*fdata),
+			     GFP_KERNEL);
+	if (!fdata)
+		return -ENOMEM;
+
+	rev_group = desc->rev_group[min_t(u32, drv->fusing_rev,
+					  CPR_GFX_NUM_FUSE_REVS - 1)];
+	for (i = 0; i < tdesc->num_fuse_corners; i++)
+		fdata[i].fcd.volt_oloop_adjust =
+			desc->oloop_adjust[rev_group][i];
+
+	thread->fdata = fdata;
+	thread->fuse_corners = devm_kcalloc(drv->dev,
+					    tdesc->num_fuse_corners,
+					    sizeof(*thread->fuse_corners),
+					    GFP_KERNEL);
+	if (!thread->fuse_corners)
+		return -ENOMEM;
+
+	thread->cpr_fuses = cpr_get_gfx_fuses(drv->dev,
+					      tdesc->num_fuse_corners);
+	if (IS_ERR(thread->cpr_fuses))
+		return PTR_ERR(thread->cpr_fuses);
+
+	ret = cpr_fuse_corner_init(thread);
+	if (ret)
+		return ret;
+
+	thread->pd.name = devm_kasprintf(drv->dev, GFP_KERNEL,
+					 "%s_thread%d",
+					 drv->dev->of_node->full_name,
+					 thread->id);
+	if (!thread->pd.name)
+		return -EINVAL;
+
+	thread->pd.attach_dev = cpr_pd_attach_dev;
+	thread->pd.detach_dev = cpr_pd_detach_dev;
+
+	thread->pd.set_performance_state = cpr_set_performance_state;
+	thread->pd.flags = GENPD_FLAG_ALWAYS_ON;
+
+	ret = pm_genpd_init(&thread->pd, NULL, false);
+	if (ret)
+		return ret;
+
+	return 0;
+}
+
+static int cpr_check_soc_version(struct device *dev, u32 min_version)
+{
+	u32 version;
+	int ret;
+
+	if (!min_version)
+		return 0;
+
+	ret = qcom_smem_get_soc_version(&version);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to read the SoC version\n");
+
+	if (version < min_version)
+		return dev_err_probe(dev, -ENODEV, "unsupported SoC version %u.%u\n",
+				     SOCINFO_MAJOR(version), SOCINFO_MINOR(version));
+
+	return 0;
+}
+
+static int cpr_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct cpr_drv *drv;
+	const struct cpr_desc *desc;
+	const struct cpr_acc_desc *data;
+	struct device_node *np;
+	unsigned int i;
+	int ret;
+
+	data = of_device_get_match_data(dev);
+	if (!data || !data->cpr_desc)
+		return -EINVAL;
+
+	desc = data->cpr_desc;
+
+	if (!data->acc_desc)
+		return -EINVAL;
+
+	ret = cpr_check_soc_version(dev, desc->min_soc_version);
+	if (ret)
+		return ret;
+
+	drv = devm_kzalloc(dev, sizeof(*drv), GFP_KERNEL);
+	if (!drv)
+		return -ENOMEM;
+
+	drv->dev = dev;
+	drv->desc = desc;
+	drv->threads = devm_kcalloc(dev, desc->num_threads,
+				    sizeof(*drv->threads), GFP_KERNEL);
+	if (!drv->threads)
+		return -ENOMEM;
+
+	drv->acc_desc = data->acc_desc;
+	drv->fuse_level_set = -1;
+
+	mutex_init(&drv->lock);
+
+	np = of_parse_phandle(dev->of_node, "acc-syscon", 0);
+	if (!np)
+		return -ENODEV;
+
+	drv->tcsr = syscon_node_to_regmap(np);
+	of_node_put(np);
+	if (IS_ERR(drv->tcsr))
+		return PTR_ERR(drv->tcsr);
+
+	drv->vreg = devm_regulator_get_optional(dev, "vdd");
+	if (IS_ERR(drv->vreg))
+		return dev_err_probe(dev, PTR_ERR(drv->vreg),
+				     "failed to get the vdd supply\n");
+
+	/* Regulators of some CPR revisions cannot report their step */
+	if (desc->vreg_step_fixed)
+		drv->vreg_step = desc->vreg_step_fixed;
+	else
+		drv->vreg_step = regulator_get_linear_step(drv->vreg);
+
+	if (!drv->vreg_step)
+		return -EINVAL;
+
+	ret = nvmem_cell_read_variable_le_u32(dev, "cpr_fuse_revision", &drv->fusing_rev);
+	if (ret)
+		return ret;
+
+	dev_dbg(dev, "Fusing revision %d\n", drv->fusing_rev);
+
+	ret = nvmem_cell_read_variable_le_u32(dev, "cpr_limitation", &drv->limitation);
+	if (ret && ret != -ENOENT)
+		return ret;
+
+	if (drv->limitation == CPR_GFX_LIMITATION_UNSUPPORTED)
+		return dev_err_probe(dev, -EPERM, "unsupported part\n");
+
+	/* Initialize all threads */
+	for (i = 0; i < desc->num_threads; i++) {
+		ret = cpr_thread_init(drv, i);
+		if (ret)
+			goto err_remove_genpd;
+	}
+
+	ret = of_genpd_add_provider_simple(dev->of_node, &drv->threads[0].pd);
+	if (ret)
+		goto err_remove_genpd;
+
+	return 0;
+
+err_remove_genpd:
+	while (i--)
+		pm_genpd_remove(&drv->threads[i].pd);
+
+	return ret;
+}
+
+static const struct of_device_id cpr3_match_table[] = {
+	{ .compatible = "qcom,msm8996-cpr3-gfx", .data = &msm8996_gfx_cpr_acc_desc },
+	{ .compatible = "qcom,msm8996pro-cpr3-gfx", .data = &msm8996pro_gfx_cpr_acc_desc },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, cpr3_match_table);
+
+static struct platform_driver cpr3_driver = {
+	.probe		= cpr_probe,
+	.driver		= {
+		.name	= "qcom-cpr3-gfx",
+		.of_match_table = cpr3_match_table,
+		.suppress_bind_attrs = true,
+	},
+};
+
+static int __init cpr3_init(void)
+{
+	return platform_driver_register(&cpr3_driver);
+}
+arch_initcall(cpr3_init);
+
+MODULE_DESCRIPTION("MSM8996 GFX Core Power Reduction (CPR3) driver");
+MODULE_LICENSE("GPL");

-- 
2.47.3

