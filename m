Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797677548;
	b=UWgAsUlDG+8nGJUz/r5fyOjtJ4gbZa9S7hUGkj3jR4O7fsTeT52GsfIOEVhhDD/8rwNk
	 ZyIVtn3WnDsrcfzf70MTjpLbipkGyLOiqSbWCZKD/bcrxJZaW3Po3HG214pKoeeQk2pwI
	 /fyzFFgzZS4o5ROyVs+Adf6ATg9KCx7wnRHSq9WIhrFcZUur7SvdFwbfy5zsRU9GoulYg
	 j5VOdfHDhZp3aRatrzCeP88MALs0RnG/CYjQmPn99/bZS5Pl3qh4Ff6GUGjuAhLrc0ukK
	 rNFW7ysHJyD39QK9moP1/ZQxD9aSPJtNoKPWrRYWd4mTDoXZZ2tGDHo2IfdZldy4cEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677548;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7aKLrzeNxcieu67DflWoJ1ScaxKsbz53ezbeOqMBlVU=;
	b=IRFTbOlJ6Oi+gf1UV4zRKIdWWkHzAgpFP/hFU2FrTmSM4nhXTO5kXMwKpE17krNefddr
	 1LbUmsm9386ON/3fhxGAXXz8yil2z7flzoBl4Rp8rf2JB9fhp3HIAYQQdG/L2qD5iEoaz
	 3J9fSdZ01dTjhWE2Y1KeKqKB5vqwLz38g61mQp8hbtAAK+zbZ5SPE8LkObYONNNz4wf5R
	 Zk1iJG5HktpJmXtq3dHUize2CJlbWYS6QGmV4/gVhhn8eT0nzAWYNjmJK5GIrC8Mhbq5t
	 miLu7nCUxu1h+BEA6ev+4BeWiFDohBHHg/TcQ2nIl6WgTWwZs6woJ+E5QbxB/1/YGtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TvtHtfob;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irb2hpBF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D20606A32F
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 10:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D20606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TvtHtfob;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irb2hpBF
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u13j4062032
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 10:52:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7aKLrzeNxcieu67DflWoJ1ScaxKsbz53ezbeOqMBlVU=; b=TvtHtfobMutwfuY3
	yJZqf5XV4v7XxyXHl58ULoHgRTgl04OJrXb8rjiIjfClpm+oyRjeOovdSFfzxwFy
	C+P198dKC1RWDbgjwoLNZz2M1oTVpGiDZSDnEUVEebtG7OAIgd0h3LJPZijXNHW9
	0sNDoOb4M6xqRRPVPf0bmk4L6s6PKeKqr2RrVOuNErJM/wRl+tI2qpVkWT8b8PM1
	ssjNmw7aV4Mba4ki/WzCHVn25LbqO31srY8OxgCxps185XA5tejgm7EnvSWinzH5
	xt3cCe5h1zdm95AxyxaO7oBWBDXvr25EQ1Q9ZNxfQntxBmupUyUXj/R5LxOT9M6D
	5vZHPw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj540q9x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 10:52:27 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94fd8fa45aeso48620685a.3
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 02:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797677546; x=1798282346; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7aKLrzeNxcieu67DflWoJ1ScaxKsbz53ezbeOqMBlVU=;
        b=irb2hpBF+mfsu1afInCDYdqigX58FXL+T8sAE29CO5DCjPcpMZrLTLh8X45CTOJEfz
         8TfjscAUt5PuVi1tWtePcA84onVCrgJF9SnkfK1liazaLGIlbW8fyMpw+HV++joeokFu
         niz2xAqPyYc8+W5ojjgV85DwTIL/udA9OTVXxIa+E3wCbsVq/xSl2IniAS1gBF5fBV/F
         wgkWTcvGngUTvRMSB8A2b2h4MnQ/Gx+CD4Em2E1iyX5yf86oDty3BGvTJZI/CZsgdzxm
         V8QNcm49uxU9vNlmiCJcPXi8EmCtybPQtkpzehX+tBwPJl9MSMstAZHsqRgICJifIFFp
         gtAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797677546; x=1798282346;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7aKLrzeNxcieu67DflWoJ1ScaxKsbz53ezbeOqMBlVU=;
        b=jCan8YoDIQE4/rJyQyPCwpkBYqzQLaU3lVKcJJ/tJt1WzES0FVigu5/3oi3gTYvPno
         M0Qsyu+nRgLSB74yMS3hckRxIsjSy6oGfhS+SB9yFO+wjPCuAn0ZvuEa4q1MXGuxgkup
         0j60BFBSunQBfgHmLsvOq883p4spxHEAdugEVH0xZKZr5ppU53Xc28N2EKgZZzw74M/G
         impTD82iMkW9XP0QuVeHO+6qUx1U7p5Z5NqBMTXUJDnoKV9qzjfTiQxhN1s7dHntFuXQ
         Q/NtGYmqREzGm0gHKR4eXYUHZQeYuvHNLziOWOmxW5Uu4dkqn3Dh9TQURpZsffmgELNM
         kbhQ==
X-Forwarded-Encrypted: i=1; AL+hErEqrqeKD3W14SjcngNHI8rfCrNHtkDggM9517PAYk54QfUCsaDkMzIqvCG10/rSPiRjh37kUJ0HgDw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGND7eo95SwIubpYPXy6M9C8HCZ+XgGTNhUGbV1pRN5OR0xXRWT
	7aq+T8rz3IRg6GZ4F8BykLD8J5YtsT4pSP1ldreINcfSZSYW/mULJsFoHtC07JaPo6QTndIzzD6
	ydwVKoCN3ENLpqMkcOz+KW3LQM5mzw7LLY00LLL6UzQSymwMaSJIKsLN/TSR1xqE=
X-Gm-Gg: AZFdTZeCl85Z77B5ghh3/qh38EqpSifXOlmyqmx66RFBg3S/FXVncohUtyaUmgT2h1i
	ZMthtG1KRbT7aT7ae5J4gRAoElgujifSbmNAPzNP0SzX8Pxq3j5/4dHh0qMh/Wp29ecdW6np2ha
	w4VEIemEdIa3sWK9Rll60c/7g3P6w7kMaKmRUK9XNXyDD8opZHGHrESU8i12CoQ/QTe6c6I7ovu
	SUeYbBGuS8c+jnax1g+4KwvpcGb2FkLRIMe7cpelDlSJE3LicaRbscLUJixwm7BuqPq4ZGTRcFu
	5BXidCf21n84SiT9NPE9abFv7nSWLRtFjAfjb4kQR1lSfMlJuB50ggmm39aD3+Y39K+T0cvxTGz
	3R6oz4ugSsY7DyjJ93OJ4eB9c4cf5oX5tZAIKt8LCXCCs4ItJwzzVi1SWKocuMoeNgQ8OiTPnRY
	vEKBvKhQ==
X-Received: by 2002:ac8:7653:0:b0:560:25fb:d98a with SMTP id d75a77b69052e-5606a639e75mr25098511cf.2.1797677546131;
        Sat, 19 Dec 2026 02:52:26 -0800 (PST)
X-Received: by 2002:ac8:7653:0:b0:560:25fb:d98a with SMTP id d75a77b69052e-5606a639e75mr25098051cf.2.1797677545713;
        Sat, 19 Dec 2026 02:52:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65cfdcsm31976166b.69.2026.12.19.02.52.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 02:52:24 -0800 (PST)
Message-ID: <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 11:52:18 +0100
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
Subject: Re: [PATCH v16 11/70] soc: qcom: smem: add a helper to read the SoC
 version
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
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
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0MyBTYWx0ZWRfXyB6BIccR+1Xr
 W4maQH0TYoFvB2PwSDSXa5uCqYGWrTOSm6dF2X4+9KJbgVZwisAgbmM9DAEZntyrM0GXi9InCvn
 xUBdNzkCoqqVnlfOvVGJWLulDhMLpgigg215KWd2/zhntR5Hu0WEa+RJ4VNZFT0upkqzro9mrWm
 OFS1vlsWwcrvrnz9n4Zd0gwQj1fnf4tRjfLJ+bmU0wpt2j7QDWHn2DS4lLNVX0Kr4XWjCxpAaf0
 1ZKM5fmg33fY39U9PYOo7JOUqBAoLsxfaocfVx6VacOWlyiFDi4HCjz8gnaGb8jHjEwncNqYsyC
 YbTZyRsrqLgB5PelTkURCCAodf55Xpl+VHYTOGYAPYEqJLQSYvATO0i3GRbs5RDJKqYpAdPsExH
 YkF4DCn1nOSlda5KaN9bjcIRFYnL+Jtac3scmV/Qsv3OeGlpz8yMdfUGheGnTkjXThe0sm60oDc
 +Huhf7qBRKYT385sQ7A==
X-Proofpoint-ORIG-GUID: gLEB66K5aKbnxQDSsxNe4xsEHm_zw8mC
X-Proofpoint-GUID: gLEB66K5aKbnxQDSsxNe4xsEHm_zw8mC
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b2661eb cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=QUhLDBbEkYlL_dhBqScA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0MyBTYWx0ZWRfX+GQijk6m2BKy
 1EvhacTMtVGbAEAI9K2/OVfhwnC10glY+kr+Lxmg0PCCXeQlDiOY3/LSTYDbKCY5oQryw0WNnv7
 k8b67+KOm5j9Bn699GNNCIlQybV5caY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190043

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> Drivers can read the SoC ID from SMEM, but not its version, even though
> some SoC revisions need different tuning data, as MSM8996 v3.0 and v3.1

I believe 3.0 is pre-relase and we can drop this

Konrad
