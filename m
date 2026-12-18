Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600310;
	b=S6xsNS8AtiQ3i4xiWZgajl0E9p1pnU+wgvwERSWN0y1Q9ckQjpKzXxK7WZrwQjPftTP/
	 /vGpHMcSIf+HfIdawsbB4I0j7lqBnmqAgJiEZr2qJB/Abvv638IimdbusG+XaMyAtgLrA
	 nJMoEYcGGAFLX6oIRSpIoLGIPsdsbZSvvj9PxvDJblTDzuoKdO73BZnBNRfIomUNVKBqH
	 CmfT2aHZ728igAJWH/B6vi+ItBMYxoGRj40KKbdhqVKzXIGAod7DjmqhwPWng1+J4eF+3
	 ZMwIDW/RWntkVIbnN+LM/34Hc2XGM2l16AXKvMMXbltA4BT69ceExF3EBMsldCQ1Gjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600310;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zLKruGfSCkrILoZNxTzei2NMO9RrcTiEL19v7DGkWO4=;
	b=xgKx+YT7n5V539dN5bZtnqFDKn+kRo+EamGOLM3wu4OQysELic9n9ja2ZycntKOU4y9d
	 EF53Xar/aMtc9jNiSIMSEm9ZCf27nVfiLqcnKt5aN4J2nBk6H9fCwKrLjpjtVkC5jMFRU
	 0VReGDBTV88JGkl6Qz1GGF1xIXtk99aLFmrgQLCtDlfITnNvoPQvx40MIvw5L4tqkgKdU
	 xsVpTsp2z4WAqPSEyyJqpPlHLG7WPkpmDHsDg9YIahQFBxtSCCW8BGE9J9etTZFP2Ko1z
	 JOqA+qcLJBJ+FqABjIyR1IdFDPlMMtpITc4dlgCPqf52EWXe59KfSlzipCdWK/AcI6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AVUvFPUu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPPjKe6R;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F2D606A331
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 13:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5F2D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AVUvFPUu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPPjKe6R
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfnxP3727570
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 13:25:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zLKruGfSCkrILoZNxTzei2NMO9RrcTiEL19v7DGkWO4=; b=AVUvFPUuGUA4ZFU7
	M49xngMcD4A0XbqKnpPDfq+Fj2i6zuYOKHfBbUrdNQd308LJz7oL/zuWahYQG54V
	nMjMs/K7bN0TF1wChCdvZDjMh/2CRPR3fGsgS7ygBGxkm5hTNT41on3QBuB5V1PA
	6Okb6hIpX+sxi/STrnI2/WtntuH9aKc/svJtKWH9NtF87w/GS3YSVaKmJXsq5Whz
	T5KBJsdJ8OthYKXSUef0smysblkZFNryi1Ji7H/rh4pPzqhAtDfO06Jp3KPsqkP1
	z886luKz4poIr3XGMNg4Qiai03WO8ypZ+DrCZgzLJwzqaej0Y+qvClB2lov/beci
	D9ZSpw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9n53-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 13:25:08 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dd741db23cso34111137.2
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 05:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797600308; x=1798205108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zLKruGfSCkrILoZNxTzei2NMO9RrcTiEL19v7DGkWO4=;
        b=TPPjKe6Rg4tuX8G+B+lXtaOsdYcoTU1eVzT1yWR+AhOndNSPZOuv/VrVZq1g6dYsRj
         u67p78vdSyxPVXt+gtEEg/m3Wt3D9OCmiZWbjWNl2XM6km38hjPRMq1xSpi2XURHZsAe
         3PqDBiHNMw1Eko+kbjQo7LkAp+f3qXIMSSchsd7mYefNo4MEruen/nbh3nxaw/flthb5
         ciGJQJ6BnBe+sl7VE2I784+eLOav1nV5ldBABizk5OoBgbZonSdLITxQl8FdwHP5LJNM
         sFTApQi+bJRzm9AZS6AFktndSHv9KZgWZIia/gUiDp5uLg5aRpy/EX3AUPeqgto84bN7
         loFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600308; x=1798205108;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zLKruGfSCkrILoZNxTzei2NMO9RrcTiEL19v7DGkWO4=;
        b=mXZQ5bgF4+F8PE+BH0zStFc2kxqIoNzf/0/O5GrCW1FKpc24/LFojFgqLojKfMbCiY
         a+y6bUcxWnoGILMOj83KNMdJYlSD/YltyK6jC+88L+MUaWaW2yEbPS0zmTeuBV194RA1
         UjA/H+dS6k8iCkJiW77XtbiEgm9udkw1Zb8O06c7XrYm/cxTyjnA5j6E1HYj8csomhh7
         dAHMMq504WIpgz8jr2iMtpgREFr9WtqeBdz1Y1KdwLTqWlhqO4aYtGku7BmDPfBPGE+K
         KguaDRQYbxAGv1Vn2xuPD9e3z5S0LJJkzEv1v52RgrBzo2dD9vqMpIpsbl9xu3NrXY2K
         9vlQ==
X-Forwarded-Encrypted: i=1; AL+hErHcdh4ZOMuywaeGzhAByR7e7VyghPt6Uu/He0Miff6ocvHZvsh/lWKJi3rBjqodm0fZxf3FO26RZVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhOanHyRztHRyWy/U7dJnuVcg9pBSB9DEADPVdvjj+3yIwz7lB
	z2sYdXnfMeiNAcPeUnFQyn3QFj0LMCBZFikPwJnTc/PeVQTVhbfZnDSnYmM0OwartHV50mZwO+w
	K2Po4SI/3i0+v8A0wmjQAxbevbeB8M2zRvB1JBphPRUMz0vIsVi3gpaTEYqU1ymA=
X-Gm-Gg: AZFdTZey4kKaksjgptCTuOH6PnzDovsuTch8Du/cAjITQPmnOP7S6INgdjUjfqTVxVX
	41JQOeq+A7z/luCzUAixjUceq7YtYJhmT/F05JfoKFiJaOvzcq1kkehth/4GNtTka0mmp0DMbBz
	/ciDac6MdyURnVDpMym3HKKaec88cfh4j+LvLrC0Xb2TucADJwHs2tvVvRef5sfjPRo+VVenytF
	F2hPoUppaF0OBr0NNaTbHSoWyjPzqJxJcWqziy6VWTLYNP6cHFmZmO0Uw/I13y7Ceu30/aTiQDc
	LRUwfYp/+Kt+oV14A0FOcTrck+XABgpBoZ4nr58Lo7NrDlBhSm3Lu01+RY93SIkyWQHKCr8FAvW
	DD+LaLc8e0WXDHl3466/jCQaukxbHzroE6wtEWnixcJJAv3V9e98n2jTv8Q6cyp2jidXOqwK4kG
	lQLKQubg==
X-Received: by 2002:a67:eb5a:0:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd6bd400e7mr2809725137.0.1797600307799;
        Fri, 18 Dec 2026 05:25:07 -0800 (PST)
X-Received: by 2002:a67:eb5a:0:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd6bd400e7mr2809683137.0.1797600307334;
        Fri, 18 Dec 2026 05:25:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb55f0f2adsm1620486a12.32.2026.12.18.05.25.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:25:05 -0800 (PST)
Message-ID: <cc9e601e-8574-49b5-bd00-385dc5a77402@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:25:01 +0100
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
Subject: Re: [PATCH v3 4/4] arm64: dts: qcom: ipq5210: Add NSS clock
 controller node
To: Luo Jie <jie.luo@oss.qualcomm.com>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org, netdev@vger.kernel.org,
        quic_kkumarcs@quicinc.com, quic_linchen@quicinc.com,
        quic_leiwei@quicinc.com
References: <20261116-qcom_ipq5210_nsscc-v3-0-1eaf92698379@oss.qualcomm.com>
 <20261116-qcom_ipq5210_nsscc-v3-4-1eaf92698379@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-qcom_ipq5210_nsscc-v3-4-1eaf92698379@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX3PV0JggUAWQ4
 47Oz9QHf5I309uGK0Gk7yuVMS7jugmWTBZf3WC818p0voN+GwoGHTEzfbH5Vp+bgDjWnGMl17Aw
 0CIY6/stsg3GUvpBZaRqVBG2sbAiypJaMTESc1B834r6dXoP549pxFqfc1hAlisFOo9f7F5SzYy
 gCgZipyniQakUauJTVBQDOWYbhs6GW03f3k2gICUxw/la/+vKz0KNzGFZ7xQISEpBCIhdjwyqDV
 XVzRJCO9U1Ve07lduSY+cMHRIOrUOPR6+U2QJLZrQuYg9fz3uEWsDnhTaIjzYL4MkMe+NeCE4ub
 bDeVTwn0wp/D8nggRMtRIIkBqot4Q9ze9o1GGCzpwX5cSmG5fBKgm3gWglj7DwQcYCOvgdwt2T9
 DwZpua4I31U23mN4C/STJSBOJpFV2++xUvBGPtXCyB5kSGcvgvwId90KH89W7/+lEBSnoubuRxe
 u32Mdjv+nzvtoWwSkKA==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b253434 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=ZWAtO4WHPcvey9G0lJUA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: w__jyHaB3-SkO4lBwHb6DVqQZ7Jt479c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfXw2/iXHD/Dnul
 ipaaiI69nbaZjRb+qIUK3sHwY5ioRZVatuDgsH8I+WA7cqh+vys5Jixnnw0fWgWm2LFEIzLoEec
 bTPkHKycFbebe7meKkuPW+oN00xj75Y=
X-Proofpoint-GUID: w__jyHaB3-SkO4lBwHb6DVqQZ7Jt479c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180053

On 11/16/26 11:19 AM, Luo Jie wrote:
> NSS clock controller provides the clocks and resets to the networking
> hardware blocks on the IPQ5210, such as PPE (Packet Process Engine) and
> the integrated EPHY.
> 
> Note that the CMN PLL output clock names are reversed with respect to the
> hardware block they actually feed: IPQ5210_PPE_CLK is wired to the NSS
> hardware block, and IPQ5210_NSS_CLK is wired to the PPE hardware block.
> Documentation is added in the DTS file to call this out and avoid
> confusion.

But is that a SoC-level confusion, i.e. are the internal connections
mislabeled, or is that just a mistake in the Linux driver?

Konrad
