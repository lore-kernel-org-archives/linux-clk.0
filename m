Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328003;
	b=ulfttZIWoJrNGZxpGmWVMO6C045vvvMC0VhShuJ5GxckutI9h+eH2qJ6fubxSym3yFTx
	 qNnWAoLdIFouj4NwK5KL3LXc66hyXlsHgp3AA1K3ovAgK4KQ6PlF2Hnx1fJlblKrrnNzH
	 4hWXZhSEEqihrbvwO/NNA4bJJlFDKjKTB45XqX2+tNZxb3PaaCuCGvUSaLKxmQ2ImiyCP
	 WoAR4FOmFPqIOVqA3gA9djuzX9NDtbzhqJPFOTSiXphmmcIyiwa9qfFi5tCITjenhD6th
	 Y8a5xcQJy3XNxs1o1AjJGGTgpvkTaxouZB7BJjX1UaIUyEOA8ZVsmPJ/cIcYrNgYgdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=;
	b=dk3YbV8wSAoD6romj6qDYJEyznclbmBWOPM2urQh4Kze5Ir4YjgosI2rCuP0NltvHoiT
	 V3y8NKmeHAuCcH8n/lrvDGsTo3sCmjtKclJQQceCAmo8RHEWj/bgKdPYKsfq4EQ1CHme8
	 eRY8P4Mxx2l5kxCuSek1a1nPgAbVq3aF2WlZuGtdmt6PW/vDT0m22n1qE/72mwFcIvaye
	 qtckNAFYdQ4IbVwJzKaEPKtbkuhYvoBo9lOQWpnFZbyAKvWPQcWnXPebrqs4biyb8bkB1
	 K2CzbyT4x5s4vC0YJkycMRez9FhAQU5MbehTgXORWUl3ibLebDuM26oaTkW0WlWLAPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rq7toguD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b6p1U6da;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFBF606A698
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 09:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FFBF606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rq7toguD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b6p1U6da
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53KcF144823
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 09:46:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=; b=Rq7toguDPtAOJZP1
	ZCaWu9uwOxQbRMJ2QPG9X1ORGxy4BDqz2K6M9jUrzBkozJ9yJai2/otiWzd+eCc6
	xd/Kw2MawyX1mGIT2pl+fsRa0mpCD7Y2N/GcqHVGDCWxey5xmaxKW8nnI8SFq4Pl
	pSrcvhNR3baRU7KN2VjuxE5q9e6Pb3leZ+dUjSGtypb2B5zCLkDEtMVbY2IxaGaW
	KetbOfB3HFyXYtv/xOT7wQkXD5+nCWedVE5t2cWj1XhOW9WUXwMZyTeN+NV6HCWH
	DFgSp2HS3bCVnKusoK/T1pODwfP+0/d1qv3VyblMsn5UlkFYkKWi4Ji3U0kPhcZI
	eEnOPg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mh5m7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 09:46:42 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1373571cf.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 01:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797328002; x=1797932802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=;
        b=b6p1U6dagFr6n2XkGDnyTBv341yfDFWsrBDZjFVm3FpHOX8/KLhW8u59TV5u/FuzgB
         fL5DLYW8R+Z/B9tjCzRW1IBTLTTTau3VxZRytCpftv3IX43OUyazav35GUZ8lvYopsqw
         i7Yr2PN8ZCSGAwa6unORLkdigu5SGu9S+rXnu0/nIP1O0mMEOx/QE1ZnHM2f89Vm93Va
         vlGc5ccu4f8b7K/t9DlvRI4+6twJGUwNMq1sVHW3J+i2SSlqL0VXVa/8Dw9H/GCnH2ve
         rIBXlWwRoys/+5s3HgawsuXKwy5S3pB4/3/GjIWuULg3j3mnlda7rhebar/c66jHHBLe
         T8FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328002; x=1797932802;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=;
        b=XIOE5bwuJjMZH3OEgdauaLY+1wiaRWcezeFF9zmj8M1P3kxxn2FhFKTrwFQjenxQlP
         zyw/eQPqVn4N8wiH9aWoCcjTLCp8b9baFqR4ZX1tIpnmNzbdfljcOVB05Xog4NfwD/0/
         S/c4mtAOkhdiix2RXXO2xAh99mWO71PLzKOBFv50f1HSIrgMXKMvwl/2C5svOEud307+
         WLZY5vOQ5wkMpa5dS2gDvJzC9X1rMg4BSw5jipsVnYG0+zGDvbiYmhfo8xU0YomzYkU2
         dPVJ33Py5OAa235q2h/76/NKL9YAFR2KK76tKwb+Fe/SZ8KHNSm6eKxl7waFLmlhiVD+
         5J1Q==
X-Forwarded-Encrypted: i=1; AL+hErEfuhBRieyzt43z5/pf3p/AcsbAYYVwrqmAIfNwFKGKpY7uoO0PshWJYK2gqCQIbDGok3cNNzXpZ/c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9m1jls1ETKVbWuyRk6WXJ1r2SRAd2SS6v2whpGWGKEBj30Jkl1
	yS+rNuF8bl6nw5BibW94tWBz8FgbvPv4BdOTk2t62T3oHSzWEEH/qq+BYb44oZjPAvVy99UUXlg
	xxlHVlJN6+dR3sr46+3n7jk/r8wK794MRSArBVtG1b10pK5buKfwDa4s3oKvTOIA=
X-Gm-Gg: AZFdTZeinXLPqcFnGOWJZOeuOEtFzHE4IznfVV9fPCr09nXCSlIneJJpOlL9OpwB5Lu
	jQrMpYoYuiMbpd2hDJX0Y6dJqvQepLt/B2KmaSsx2qV543mskyX6wgqIUiRBE25/Y/ZZkFwFYC5
	2izPuGVriDG0uO8obbyf3wW20GCdUBu/nsNjqudXkl2CczflVCD3mMWlurl62rrOmn9w4U1lP6v
	sriY1shTBtntk7S45inFKuR0bBV608xPKsAS/nxY8Th4ZKmSAPCc3VNLdMu1OV6XKth1blxIQ9W
	8Ia3Kx8AbGrDwZAuOniMf6PQLP+zpHgT3W6AH5kxBmmmqPllOpmHOj5x+rvDvRT+LPXkA+QKAF8
	D6m0H0xoF8UYATG7sTVpvDChhT6EHqE8+mwy2e/7Xi+khViMCur9IbAYVXuZeG1VssxN75ck=
X-Received: by 2002:ac8:45d7:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5602fa29c80mr33052981cf.0.1797328001494;
        Tue, 15 Dec 2026 01:46:41 -0800 (PST)
X-Received: by 2002:ac8:45d7:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5602fa29c80mr33052501cf.0.1797328000894;
        Tue, 15 Dec 2026 01:46:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363e80sm39857966b.7.2026.12.15.01.46.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:46:40 -0800 (PST)
Message-ID: <3b40bb93-e3b6-407c-afcb-b6b12fa3773c@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:46:35 +0100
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
X-Proofpoint-GUID: IBJjUwrW6HAtIz_JVV-gHdJKzOX1ZuzF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX/CrQ+JspHwMP
 OTo5djDmktfbHlyTLSvlKIBneTaY2wvFuOazH3TYSBTO8XjsDa3riN/CwlVwrkr23oEruS01QJ9
 oV7kKkr45d2RMhlDH/lNwdqBxZuLdvV0KPxEunTeeqxvaYOx76SMPqNN9cabATfE2fGaGN9SscG
 jFX/pOD0Ahk9m2ZWRDzQ17K2ZjbneDsjHjK4vXH2CmSmeA3Gfl1+mV1mX/ca3AuxuuYkR1u02tn
 iAStcGi6TgFccPSuWBRkxqyOdXqzlD81leiaV9GTui1wHboDEkAg1Z/uJAMHoURCXPGjjrJureE
 XRXjYhVOUEPfwREqKLeMIfEYZnNV20L0sAvIkPcbOZJALuHFROXtMBAhSDBA90QQ5gp1if8jIW4
 7wYDUCqm0J5jR4o70SYB8HRPX9taktGJmZIM0bZ4vueh3xq+SqHVHfSr5KeVSfU8EdjR78msQ8x
 eByYCbIlovWsT+X7fxA==
X-Proofpoint-ORIG-GUID: IBJjUwrW6HAtIz_JVV-gHdJKzOX1ZuzF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX4p3d9SwV21UG
 S1JXs6599z8qt9UZTJ8kIpNHhri4o8HRq0OltDgi2DOlASdb6RUw1LmNE8B9Ck9TjL+zkQo6Uch
 SLoUjShwjIF2iptdQsHO+MigDRXLwOI=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b210c82 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=OuZLqq7tAAAA:8 a=S0lA9zPEKkImxuqWPN4A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150038

On 12/1/26 8:43 PM, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add initial support for MSM8952 SoC.
[...]

> +		usb_hs_phy: phy@6c000 {
> +			compatible = "qcom,usb-hs-28nm-femtophy";
> +			reg = <0x0006c000 0x200>;
> +			#phy-cells = <0>;
> +			clocks = <&xo_board>,

This should be the RPM XO

Konrad
