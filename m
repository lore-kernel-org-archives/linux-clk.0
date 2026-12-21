Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844163;
	b=u/tu4uOs8XR9jetnZg1g5lgdviI7V7cVhx1IciM3A5t7wkMBlhUvrA7Ah29bXt0qTkjN
	 hTurIj78ctn7qnUgjnibkOwMfZia9pb+Ot6AH/q5zMQ6YYbHNbwnKqAeYvJP4GgUP8ZWy
	 2sca8vO6jUX4ImQJs3rPK2SePepUHnmexmesi3YDRHlQhHflUUD6QVI6Oyun3iR4QPpk4
	 ZSjry/5BAmbUri3YzPnDTVB+1tGaQrJmeHbM/3GcUdsp+hEc+RXRBrqHY+fcMK863C32p
	 TiahjDOOFCCy0cagmlyMH786fRrhfNEaQKbNoIoDg82mSA9X+YXHjrrIAM5xtSI3YsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844163;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=;
	b=LFdAQPYOKKFelUGTZg2kep6nue7vdNoW3re1RbToDXf9+RIoGzTg7LtjRLCxhiu4j7V0
	 RWmOfQD+5F0b24IW9G41HUDIp5LLBoJlfZ0nAlywId7tIoIsXVTHFQseE0T69msimJ5LD
	 pI1jLrZ2NG2o/NKbCPOAcIHh8MPip394smi7x+Tz9byISUV1xZULKxoHfbtl7t5axccvI
	 jOayUeqhaZGXX9rXrum8/4SeryESWJegExmX5EmFv8JlHHxp2TkmnjIQbqihZMAkuthu0
	 ZwBVs5lo++iJvAOkJ8Tv7qA5nPlISm5VivHB2LsKA1MjvakXV4M2AmxEOi3Jk3k9NfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ADvooeaI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kqtgWMEd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65538606A336
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 09:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65538606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ADvooeaI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kqtgWMEd
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL8jlAn911351
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 09:09:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=; b=ADvooeaIWAIgOsOm
	C5yJppd5HWqlwrxvkVr2ylIHOjW7pa7MjMTUjE++3juP67fR3YbugDJ9Xrgmcrgi
	gOgIJ2vZdOazQ4LcHbb2jX2dUQTNgW3PgAZHX5tyfnkj8/2ke6THJFklB2gYVDMo
	D6mXWRZpnAuUqNtghRjV8MEPagzjhGARyVmsYIy9wxPDfng7X7q2P/rVyZsdvgHL
	TamBnxFqmYmpwvSzN4Q2vnAVX1/sH9+85xZHTDTovrNEs1qbxsLIBIKsYFhLzcnO
	u60dxCChtty8+QhlzA71EZrvaWXaUMO8rzvlT/XnHLHGVIDYZRSVUV36Ih9g1NPb
	NGWoBw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx831w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 09:09:22 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5606ff1e0dcso3737231cf.2
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 01:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844162; x=1798448962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=;
        b=kqtgWMEds4IsStQT3SMoZUjffmiZGJYFcSsWg42vx/DD4L1Uwh0EPTlA3Ie6x13dl6
         owR306bejx06D5dfWQDw/3+OvanfFrM4/5C5smVCp+QlLa4R5jan14QZiLA82I93y9J+
         S6kC+iJGgFCkCoixvXrlQ7LbfIwy7s7+pUWQRHnsFlgXDc1D+x550ONHGmj31b+J5UZZ
         byu//bGw6mJhTWhu/oYdex/xzY/tiWd0V6jEu9YN9HjyPEkgSI34V/6apfSL7g9HHFPY
         b6k2zhF1YZmDa1bYmWX7ml0M5n4VuDfHoZ4A5ggIKgMAiUfyVJ+YAbj1XVK3ma69rXfk
         4Uag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844162; x=1798448962;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=;
        b=kWeFPag1GuATmnkHefngS6RL2CCIO/y7IN0/YM8EErYURcybfSmZ/4sA3c8Kmpediq
         pn6Ocs+X3vPyxXraFxtY9N4E6zJVYkJ+sEnLU5xKg0u4EKm6c9EVRZZdYnTCiF4SI5ie
         qlgd9Grx21UeoBiIV2cSdO03P+jPkgd/fNA6XgjTugr4uNUrIf9JjtLQ8xQ+mPg7kYv6
         X7JQ+20VqW2jrTK2hL8oC1UADcXFk9sAhZwiYJtoN4qfKVCk1EFPoFEVBFmk5UMPsi1Q
         Dy717JTLdmqXTJJ1D4DsNrR+VftCY7gvxoRkUWNGnfJvRE5UjWpDjIQDLZ2jCakiFr2g
         L9sg==
X-Forwarded-Encrypted: i=1; AL+hErE4+huiEzsDHDfUsYSUykbH6zCpdmYay1JZdpjnRV6PyfeB0MkQXoRHtUTSE/loqsNEX1Z7G74GNx4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE86r/eD3+A/Bm4u4GcKkP3JOvOEckNZL/aUyVWLX60L0npkPct
	DNG36PWVS8JE14/5D3kl5ix+6AkcpJxfxZ68XxKGMPpPXNCPgwGB44tq795NYyc/AufPZiyHPJF
	g+uq46cxdMcIiTfLqE2o1cuaaeFgqnt+QYV+cToGxpoxCpHRcYm1bhHxLqhAtO/A=
X-Gm-Gg: AZFdTZcEMEMR2DFWE2UqoEmaX80ca9Ok4ug67TNGwv/WQ4EJ8sotxt8ApRQAGygqqMZ
	djc4eXuPyAsmYACCI7rMM8s/ftEWFrAE2FERgm6A0ILi9CDxFCo453O0oSHjAXaIoNTSTy6E+NW
	6XPiAZPhgjTOWwZUkgBLkGK7KBkzrGYEKGuO5PZPIaMi+/6aLBkkaTxz2dnoWzTqm23rRMB+fk6
	9d9tDHqc3lE4AcIms/rRjKLLLTzoJjeRfZPF0xLXic3IE2bnLGqHqo+xtjgDt4QhJx/nSQTG34T
	KYKCMdlAmsZm2oGWyBmcXwQEVg/q2P3r0PBWKRoEUIPo6tvwOsqYSWrTMpIOGsqIU8+TG8jvXT7
	vDHihEDm5cdmvvA2e5a59L/5kap34lGHaThT2UsraXbpFPR2KvZOzhswsjFPrM4plhfZQgZ9KGl
	yZQFv+EA==
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr123433361cf.0.1797844161726;
        Mon, 21 Dec 2026 01:09:21 -0800 (PST)
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr123432831cf.0.1797844161120;
        Mon, 21 Dec 2026 01:09:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm159221366b.1.2026.12.21.01.09.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:09:20 -0800 (PST)
Message-ID: <6ee4d8fe-b45e-44c1-83d3-98859ba63ead@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:09:14 +0100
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
Subject: Re: [PATCH v16 55/70] arm64: dts: qcom: msm8996pro: read the GPU
 speed bin from its own fuse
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
 <20261219-cpr3-gfx-v16-55-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-55-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX6m0VkAlW4Ukc
 MCSrAfFkDN9Y1WSrINi2GtdQEXYC34onn7zn9yDjn5PdmiF1YcnJf4YiOmLI3/pofgj8PBLFL+W
 Qva3yVkXQC39NESYi1gZrD118IOnHPk=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b28ecc2 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=ZBW92e6TXgLlkU1uR4kA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: 8qxl-M1JLsCRW5wUA1cw1iWZBBQnulr-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX0ATYK323JG0S
 G+ga5mQYA0Lybhucb/Sj1m/oavtlUM8FjY3S2R4KA0wUZ+oInUVsd+ojE42hdlQzGixAWnL8ZMY
 q+0thdD67bK3ef7qJjlDY+baiBFNS+E1eeqGJbnDqlt2j0XETR0MlbUZTEgjTuqQPBM8xJwctIM
 X77gk7RgfL9g2HbWI91WKlg3dpAzr4/yGwOMfWcKSlJDgZgwHQBfkbCviyFpCVNu14Y9dd2Pni/
 3GgC5bHzjhIW7T+t+cz3R+3EaZjcXjfz6V+CnvKFBCVGc25zzyJJp4vOdw90KSg+UDITmq/aW8o
 oCVDTQSNuLhID0SYIqLGr0PGTgMLSO1JxlLahR1g/TxGfXapa1nZhdyF3TtY0lnAtJGnQBslfud
 Bwxnr2weijk1YtBNHprNRodxVg5APvKHTFAfpGfkpieUym778/R3poD9LIP3m1p203UOu0yyC8t
 TRaaJmh/PfKJ2RFuaRg==
X-Proofpoint-ORIG-GUID: 8qxl-M1JLsCRW5wUA1cw1iWZBBQnulr-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The MSM8996 Pro GPU OPP table is filtered by the speed bin read from
> the MSM8996 GPU fuse at 0x133, but MSM8996 Pro fuses the GPU speed bin
> separately, in bits 4 and 5 of 0x13f, which is where the vendor kernel
> reads it from. The value at 0x133 is the CPU speed bin, so a part whose
> CPU and GPU bins differ gets the wrong set of GPU frequencies.
> 
> Describe the MSM8996 Pro GPU speed bin fuse and use it for the GPU.
> 
> Fixes: 1ae55caf9e93 ("arm64: dts: qcom: msm8996pro: expand Adreno OPP table")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
