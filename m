Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725434;
	b=HjbG0rCOpAdOrKDfdcoxYtmkBKnpF+f448klWxcG3ulmm+cGnqDYS/JI0XXKzsdhqMR3
	 A/MNGQ2ufhBeP/FOD0yPgGawyyEbApNMgl5BE0Xz8Bm9qRUKLTA1EIkYRD9P2X+2vqSdm
	 7KgCaBP28HtdrARoKq9WVKy2bOJaUmV6YPhHU43jqEovjdWyI8uEfu0E7nfbHfrTDGomZ
	 fvwr6ETG5oqxQ3xa9iibJlYWSzUSK2BDaER6BVM9eJdOnhBOsgvwR9T9BVuz1mRReJhEQ
	 PTBRaQbG7xNHlhZGAY7Df2bGLou9ozh+D5VjPqYa9IX+1Pf/+gRvj+cWhF9XDfXlh5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725434;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ivZd2e2TbWfCqOM9hkLB9bXl2SBTFef0X7NHcULFYZU=;
	b=KXHxG4RPn+Ysln/2d0kPUoKirHUKOOL+YdZIFVSVK501GT98bYgzP2hoGQLuT/VD6NT8
	 zV92fxek0jXPe9XKtdF+wSsl1oBb5uNzR0yUzidGWP4RMG4DFSSxoCtnt0NnMjYL+3pQT
	 r9XiBtVrw67vn5He3NSNiUxUyEjhGQLtn6/+gu8nLil0woyB7bLrg3NgOF2NoxCRbrpv8
	 ph/CCilHGAP145aVMJolVpHGytctH1+1BZvi1c/cMMyb/eDwHKtDD0PkLcXpE9W6kVIBY
	 Gcngdl24eLpOlAnpcM8/cxsFEGzkSO9QNEwKWaT5MKTckqrADW6g5DIavV7Vrd8LUoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mrk2FCeP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DeO0vo1G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D5A606A32D
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 10:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43D5A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mrk2FCeP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DeO0vo1G
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B86BIeU4098356
	for <linux-clk@vger.kernel.org>; Tue, 8 Dec 2026 10:23:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ivZd2e2TbWfCqOM9hkLB9bXl
	2SBTFef0X7NHcULFYZU=; b=Mrk2FCePW5cHKIksE6FG54jY7UixIUWAnqM/MWP/
	F2lYYEb48Ye7BwrFcUQFdK3V96FSnqsNOQMBZToqehCqAYHQPAdWSbvw7RIooP36
	fiTIw9Zb/+RiporaLtpFWoF6cug2jCMi5F6EDLshXQFqLK6NwC0oVPuA9jfFMMiP
	68ZGftWo7ilqjdliLqIPVapMURfP76QiJgZx3n5+IoApDkV9okA799hlhLng78DK
	TnW3izRwrTvpqZKGfX4UT0OvxiDoNAenBXC2hv2IJepAzRQbeqTG8u2ZYAGPgk/O
	NbjceqTuHW/5202B/8EaXBzmrAOvP1PK8B9geAvRIilwzA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fjfup-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 10:23:53 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99063f4065eso811510241.3
        for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 02:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725432; x=1797330232; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ivZd2e2TbWfCqOM9hkLB9bXl2SBTFef0X7NHcULFYZU=;
        b=DeO0vo1GfBjw8u8h7xeTMkuNGdz0BlUwUDntSzgh9PNKmxhOaoYr+7u7E7sW2SxSvE
         8GeBV0IqyFuXn5Hu/bJ5q0gx3GGuuzJx15IJ7l35cZnBTXKvzrIg6pB7Cj8Il47qYamh
         m7KHqvUCoMiiI4OZ10yanHTLffbbm9ioyHLx8eOjxPpQtlB/+2ZXkeDFhrLFF6kptvoX
         g1moEhRwiqImCee/OFk3pKqUESI1NHVC/EKhW7FatyE8CzCL4U/66ZFSHeE1pah2poLz
         6wTB/4BT3T1G5a2Ws0KYSUQotBG8+7LmnJZbE2TF6vIkOV5MGMwuYg4JrCIYRy0Wos/H
         7kwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725432; x=1797330232;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ivZd2e2TbWfCqOM9hkLB9bXl2SBTFef0X7NHcULFYZU=;
        b=aY506xnST9R5PZN3PbC/7K3LLL4xFiWnFtQ7XNcnlF71IZ0b2X2Vl13wg6Z4Bh1Mev
         3hr5Z+tNQv2PBJpECSYEGH0tdxcBxgMw7qvyu+S0R5xi8DmchdTxCDhO/YNiazD+Bp0H
         H9UP7xckdXtnNsb5hO86eWIHwBe+cxJgd2Ze1Q/HPqSKEPQ2hztzIkZwjxU+UKAvTECT
         o572HecIbtkKSAEhuMv16y8kdRP2JYaJ4wEXqvKZvGvmamHnV6ZT0hcGGevxYFYcmNkL
         x10iweznbQn4hILuIIotwG5nZ9twhH7fcILfomp3596jycBphS0hIwDy95bKcLL3gUhI
         TWQQ==
X-Forwarded-Encrypted: i=1; AL+hErHjW+uHaJl4ERClEkyq3kPws0CbJpjEHX8T9fZrIJtgm9RZgKIKdJdKjfZVtyessrtwIs9wfjlF65w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEq1JPaTqJhwKuqlpJObmeFiUFeZo+o8XVljKlQC29HrcL8j0vo
	/VCrnCNC4wGJrJrjA57M0CirUdAWENQSHgy5rCU1DxTrzdDFDGIimH0a8HliQvD8K5sJcvebEe2
	INkOsfTFsiEuPK43UCvb7ULqqIpQU2AcpRxiF45BfuGdBDNy/SRMfklpoq1kkZcE=
X-Gm-Gg: AZFdTZdZXVPKMfpD1OTBEoGoGGA1fNKEtlz9GTgoPlzVWFs5ZA4gxXQgrNeaXLy1vUK
	bqnPyhzvJRAjYCLm0xz0pk4Yg37M3nbR3qoB9f5twmkmRG8QSkyfI0AaYe49JQn36iEQv+8ylq/
	1Tz1VUhMFDY6RrDykeskptYP/vxrscxPliNLEImK5nxgsGVsmxbhLnGp25DyGPx6Zyx0RMwVWAK
	Lr0cjpBorM7QUu8X4z5gkXEBPiTkcGqR+0nsw8N1je2JUjsd53qmW1R/37OnnIYubNIML5Xre5z
	0z4Uj7a0CUAj+OQQ/cyIUj//iOw2weFop+eJeQ+fgbfm1/srarXHa21Xyi2rbzLUF/J89TVo5vF
	JOhoqaa6hxQvmKo2czgoWZL+CudQPi4Kic/mG0xxTaS7Rw24+mLVfiYOzd0HW
X-Received: by 2002:a05:6102:2921:b0:7cc:118e:7bfe with SMTP id ada2fe7eead31-7daec7a7c66mr10110946137.19.1796725431940;
        Tue, 08 Dec 2026 02:23:51 -0800 (PST)
X-Received: by 2002:a05:6102:2921:b0:7cc:118e:7bfe with SMTP id ada2fe7eead31-7daec7a7c66mr10110922137.19.1796725431254;
        Tue, 08 Dec 2026 02:23:51 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435d9e6sm28980929f8f.48.2026.12.08.02.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:23:50 -0800 (PST)
Date: Tue, 8 Dec 2026 12:23:49 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 3/4] arm64: dts: qcom: sm8750: Add interconnects to
 camcc
Message-ID: <4kx6jfyrzyqr2fn4igmdw5yvwgq2phj5qcp7bvc44ignovhyv3@flozrx7y7six>
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
 <20261203-camcc-fix-v2-3-9c7616480ce9@oss.qualcomm.com>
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
In-Reply-To: <20261203-camcc-fix-v2-3-9c7616480ce9@oss.qualcomm.com>
X-Proofpoint-GUID: 3BSSMv7ydlZm66GoHbOXgpj1nVQYhZW7
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17dab9 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=e_6ESMNieJVN7PYDpIEA:9 a=CjuIK1q_8ugA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX4ISeWOVZlYAV
 YAPKeUYpUI4R42UNOEBhhfMNWqOZSif9VsVHjGUHXsYaPy+/4cksMGoOTv4V+yDo6/CtwdIgwb6
 WnSzRBoNATf0EiAAcPO6Qs62Ad3Tlsg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX3c9NEQG1ryhS
 RWbavelXO0cP6JBD3qVYrzsqtaXkPvaYVH1/8MhF0QpdavM2qOmjNur6GJb38cHjvB/utTtyxGY
 LbyptAk8GHTGuj4xeO3p6DP8/m+Dje7PyLmFKsPNgUjO5F6G88YS8LqJl0eEwLpRh6d41gh3YCP
 bNOFYadYluMlKyqRnItAwjnIQVj+cdeX0gBiXrD+895ZTh3BRkT+FWP4XGN7w7kpvbrpLMDNKid
 KVBcSCrZCEIR/43diV79fOvI6mb7v0Mt17PVwDhPcTMHs7lHaL8MhAv5YEHQY8C/Sn29q9Te76D
 +Cexn3ivTd2+hfoim8Df7aouJvjig0oR9YZiOfbAfzkskZNw/lZ7z5pF9lbPwml9/Kp/ZuWGPm2
 LC1YvyAV3NhbQ1Dl5wT867zrldY5DdB1aUJBpMr7xzraykYhyKq55Psm9dTjjeG5nDhb1o+mGFN
 7bIygO+dAnpcMEMHT5g==
X-Proofpoint-ORIG-GUID: 3BSSMv7ydlZm66GoHbOXgpj1nVQYhZW7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

On 26-12-03 17:03:37, Wenmeng Liu wrote:
> Add the interconnect path for the camera clock controller, which is
> needed to keep MMNOC voted for while the TITAN_TOP GDSC is on.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
