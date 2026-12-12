Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117500;
	b=IJZGgJKYzbwlbOLR2FL6IgmeyrSwMkJoUyg4CV5q5tv3yNol3u72hu/W3dyhID9vGkjy
	 8IMUE4AEOu3pA4axfuSS9Is9fFLmVfNrTGEeWye6wjGBLYhAijjgCgjc4bDRY2GFKhbsf
	 ac2u9Tq3Jq6cKEk1BP5n5fucectex2ctVTY+GANpIJ1r/Ble9dRvKB8Uy/c2+BB2f6KOr
	 0cVybLAceS3txM2yMEur1zB9n+2ffA+f0m+77XqIVo+r6Hxn7jhWfGVpNIDFl3nto6A57
	 odGMCUXKghzWTG+onqZQ5qewSrb5kHhjxcL4tKuLddg5Eujx1vvdDD+9KcHyowFwFRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117500;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=;
	b=r1j4ZH3aIsR2p7sMBi6d9Fv4jPmrpWByWEZdzPKWX2sU8hRUbqznGF628/3ffklz2R8m
	 0YkN1v/yVBxvTY6y7QZqLgR87m3Fc+tJAWIxjO0EIgW4/zZFBnHFoabKFDn05ipsy0nP2
	 m6i9cic8j6HLE7m4v4bXVjbaHRrodZYYFRN+qsVkY6TUYZZaV07bFLkwYkgIaEO4jt5kh
	 KOn3q5qhqeQ4AGqrsBaDeVq/rygxEWJoVMzJHszpKCI1ukiGfWIYoa3/1GjMglVksJjC5
	 SwRjYpRecqW/pE4oS9PQJUryDHGu0u8jSbfGfzwEHWfl1FNKpXCskmBpj0tV9BnSIRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlXxUlni;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eeKfvOIS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FC4606A334
	for <linux-clk@vger.kernel.org>; Sat, 12 Dec 2026 23:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3FC4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlXxUlni;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eeKfvOIS
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIasxQ2225321
	for <linux-clk@vger.kernel.org>; Sat, 12 Dec 2026 23:18:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=; b=ZlXxUlnipGE+6lK/
	PMG+aj1O0Gffh6SIsQMvjMpcsx1jRro4D+qCTd75otKYLF5/gaC/fJtge+f2Mkvl
	zGQPTPWdqEpPKI/GGOtbKn0sVtORdq+Erp3W93nA5bRvmnCZ8XIqO+ddomdFBytp
	gsgwuGKJ/oSAlXoAcpSNVvGeTPeYE8qgO5fE8r5ldRpHE5+8KSczO0JZDxo3i1/2
	ACSmrzWm8AuCOA0T64/1Fhn6wYSJBdSkNSVdO2yfhYUv8APEXR2ORpxzHSTBO1N+
	mDhFywVg9Rp/X7uYwBBTOhBdNlmy73qcFYPzWiEnQ66ZxmPEBS0XxXq0+1uiSw0M
	L79rFQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrhn0a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 12 Dec 2026 23:18:18 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9213659143bso39890006d6.0
        for <linux-clk@vger.kernel.org>; Sat, 12 Dec 2026 15:18:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117498; x=1797722298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=;
        b=eeKfvOIS4o91K3bPoGrXq7lvsHh8lwHTVaXH8GRte4HTRZvY1/RH8kJkfE0zUUSqLY
         4dIvKwsegK/LdJEMRNUKNLqFrBh4HGBSqXoN7yplb2il7YCtigJN1sfQvpFiE3Z0D7jC
         Cqr6zQqkBRTE2p6uQRA9lTnnuIT5CysibgVayGXcyo446gbUaKMSLLtUJ/R6KuY429y8
         S1bK/JVkF09kzIw4WtPSOsJwn2ddzvcDHmaPz52bqHAEezG1SKVW8P6gWWeCHEipH9hC
         mAi3txSBlALSXXmDsrY6770SfVBWwA2HDXXbJJ9KiTTaxgl27gZiG2lXEGnrU6wQtLvO
         tjbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117498; x=1797722298;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=;
        b=cSP6rMzbz6a2zXUl+SdiZ8woraOeInefquiyBirA+lxZkHyA8fQbU9edkvLq8+CYva
         m7UDQ8MgFRjmFgQpKtR8jR5j4fhNoCgejLH2tjLmVEbv7pjRbmECy6H14onoFzDCc8/u
         AQ4MARoQk78UrS2WhWEezFiptpkg0xjCy6KtkYVljHZ3VKh5M7dUAEyoBwnu+GW0lcJf
         NoO+rsaSocjsQ9GSuSFLClzE+XdSuGDDuZbUdfj6LuV6HblqMwABzA8r8VC8zv2BE/qa
         ABh884MN+DgHvdDWdtUr2cUzHOz60KiId6YCv+cu54daMytvzDcmNVfDPAK3nDCjdr9m
         usjA==
X-Forwarded-Encrypted: i=1; AL+hErHKdRdDmOZzLZzFg8a6va6/E+58tYPmEkFnLoUaY1VSo1do5cEGz2k1PpMSaXGNwv54Lym/0PFckD4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KcnGs6fCI4zUjt2IosOqvlZA4UhlgD1rYvLyPmq/5bMGw59GA
	y5wheFxdmcwqK9SDryjunPDlSdmz+t4g2ZYzVBfs0R/JGnY1iHLoP2Wrvo8ZGggk6YCa3qoKyNz
	s1Aii5eSOM7XynrHk9FDcA7FCdNVvN8M0L5q/QvZPbi96eTMQkYF6I5ZPkpWRGjs=
X-Gm-Gg: AZFdTZct2HtiS+yJOc79wv4VOn/oEZnruI1dlgQiv8rAG5bwt7OcjDscxifQBRKAoWm
	4p/4MYHC+0futqVT6oDQOy2/NQX29L0JcOeBxHYXuyGs7SiKzdgvn5hjOZahiB91vRIyH6SwZKS
	nsZdlacOHosCZzjEqdJjN3nCoYNW1jwnBR7dBBJ0QgqJvCcecyBeqyA+a/wg8uAYKZWFpITUmCg
	3wiCafpr/JzXYL2Gjsy39clYxmc3XIELSR09Zyw+wi9R/9oI+iHM6lpLkuXQxBGqOEKI/CB8ed+
	IiKCqi7AuFugqnfg16LVQzxJtsSrhotdRoRnQxkSnF0vAZu0RwlVFUemKt1Mpp4eFoCJMvOwPHr
	rYmMhhIsEqpeiaCFGd2YoWCxdCU5mY1rwJdUAyn7du3RXFjOhZ38mcvdj9uo/h1eOhAZpf82Jo5
	EBG4hClsryrtDlatQWEdbypsA3hVjoAFTWBavywp5OzuIl0ECVLwm//2p5asb/2Q==
X-Received: by 2002:a05:622a:1b8d:b0:534:8eb0:3158 with SMTP id d75a77b69052e-55eab4d1ecemr39004651cf.5.1797117498355;
        Sat, 12 Dec 2026 15:18:18 -0800 (PST)
X-Received: by 2002:a05:622a:1b8d:b0:534:8eb0:3158 with SMTP id d75a77b69052e-55eab4d1ecemr39004001cf.5.1797117497879;
        Sat, 12 Dec 2026 15:18:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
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
        Muzaffer Kadir <muzafferkadir@mainlining.org>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v9 0/8] Add Initial Support For MSM8952, Add General Mobile Shamrock
Date: Sun, 13 Dec 2026 01:17:40 +0200
Message-ID: <179711279315.3092400.272934749394255256.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX9aHIOibsC0Az
 XQLPVgVa34zQO5Revd4l9ydaA6Z4jdyxp3wDjVe48aCJQiYyOlnyjbAJpGcIzT4QVZobdz/AfH8
 dJRHrgInKFGlIKPWwfS0gB9vA0Il6PEUbJvx2gp5corpniuOLRSwPr0NbG3hRe6YxnGW2cvny61
 kQFwal+2fomXQubQU/GvTtPzVjnCPZrxqndNze6uP4VTbksQWUH99C8ooaOq7YEBqhnwIxUHsdT
 P2Tlmm0lln4iHPle6AUpdNCjuK9fZM8RYcL4KEH57u4e88gzKShcO+04r7T6vseWqk1xdIHfFNj
 NyAONnAn70CcV1gIA7OQtF6kBP+3iS7T9u5d+XL7WCCARuMOD+9OlNMZZP5AVGosViKEhT/bImi
 K6l8yVLTGezFiXMmaXm7UyWoSEDnqNxV87rAesbME4LueFdCj4xGRApqBjGXzCUFDbwM5rUbSpZ
 jS0AQueyi6MAYCo6PLg==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1dd63a cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=e5mUnYsNAAAA:8
 a=wl9-AYqYUya4xyHZhrgA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-GUID: ltkrEHtH07SXoJ3fz8j00srXyoR98pk_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX4CCsv5J8Xkbo
 Hm3bEyiyUc81XXPYWwkfxDX5pD3jiXtzTl+J0wBOVIJb8qB4rtUpzRuTJx9cIxM9R1LaceUny/3
 xgoLiloHfeqp2aEKbheAX9RrvikpbTU=
X-Proofpoint-ORIG-GUID: ltkrEHtH07SXoJ3fz8j00srXyoR98pk_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Tue, 01 Dec 2026 22:43:42 +0300, Muzaffer Kadir wrote:
> MSM8952 is a SoC with 8 core cpu and Adreno 405 gpu.
> 
> Ported without uart connection. ramoops and usb
> mainly used to debug.
> USB is not enabled in this series because it
> depends on the not yet upstreamed (and not developed by me)
> pmi8950_smbcharger.
> 
> [...]

Applied to msm-next, thanks!

[5/8] dt-bindings: display: msm: dsi-controller-main: Add MSM8952 compatible
      https://gitlab.freedesktop.org/lumag/msm/-/commit/203c14dbcfc1

Best regards,
-- 
With best wishes
Dmitry


