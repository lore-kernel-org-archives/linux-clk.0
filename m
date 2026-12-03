Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299100;
	b=CwGhl/pcZlKf//BIP2q53gr0C81+vGt+fUGCX2EnxR95PLdBkm/iFAA0F1leIk8AMNRu
	 764q83jUMKDmofSHqKmDJ87cbiwNcJwvZlGJ3Tk3KbVQkGo9559CKTenFhPwqW4QzQ4fO
	 Jedde2hRAWWwi2MhG+7kOv/kNfBdQW+gebkWn0M5ppZ5STMVA8Ae04cDKCjZhDTLeEw4D
	 hGU9Sj6lK/dqOlU7FOzqKcwqvy/TuR43V3QVyDDSarGl2wl+48gpBd/O2OeovYO+4AtGZ
	 sgKIcm16TemvEr8Ez3g39vO5PYldPlz4ROt4/HaiQbaa1kj7eq8bcx0ifAtbWUkmUNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299100;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5O0KKWITiO93uILY8MavFv/OoAq3f3jS/aPaTIecTMU=;
	b=HGDBjURWv3VBn8m81cBltVmGK0J9ulU50ItwqouRlWIcrSCth1egyRNiVltVpakdISgX
	 jbwCjhr9AIBruZbUitOvckTghN3JOKHfZcVWD61D9vMl/oVRpRaWvH8pcAFmiuolfRiDW
	 etV9oOVneH/fv684vVBgLGItsrginwLzSplBuA3joWaqNMb+SA1pAyvf9rluhXBGC7ZxP
	 xyKe3WFUiDpGwn6L/BUiE2NIAMFlrMfl2mS55WN+d2PZcCAoaBzeLfiyOHCBfGNn+iLBU
	 uQzVGkxJkYoUnjdMHPqaOAEl6ScfOiP520pwvTIt0LoOm01dTL6QNaFTwWVsE/m8AKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XMr3q06D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VNSSBj5R;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F3CC606A32D
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 11:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F3CC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XMr3q06D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VNSSBj5R
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGVWt192081
	for <linux-clk@vger.kernel.org>; Thu, 3 Dec 2026 11:58:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5O0KKWITiO93uILY8MavFv/OoAq3f3jS/aPaTIecTMU=; b=XMr3q06D0QlgRLtR
	BIBhtSu8ldShbWy+RX0JCSZ/35MFkYICvWkY4lv5diKw5B7fwbQOLkmhd0xGTiYG
	mrfvkbW/+QMEqmsgtJ9hE5p54ojSEe8gXTDvv1DwdD/rbKJUeuuw3Dk9I7Ge16Cg
	KQj6JJoRwSfoYhi0ptFcqy0z1xHKE39FKifLFaf2omRxkiQh8FbYq7HH8IINFHLW
	FnKezkLvsU/8Usa9MgcoP/ISfU1fHBfMjb4564aSuksFAX/qLL6xZaC0QJMYdrVN
	KaObMwAgghPt7okeQqiFnVfugUcUQ1vIXJ5uSG7Qu9m7rUPEi5c6PNTMLWyfsYes
	sAT5Og==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnrfbe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 11:58:17 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dc6fc65ebso18807691cf.3
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 03:58:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796299097; x=1796903897; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5O0KKWITiO93uILY8MavFv/OoAq3f3jS/aPaTIecTMU=;
        b=VNSSBj5RbpfKeQZ29NyquPcvi7I/TBM64FJ7QIoJasU/BM3OsvZxwcdVy1o0JCYQuX
         4cjJQ/jh4oRP49fYufGN7s1u14ptuz5oBEbUFHGASKl7zb+BsH/dkSZFIKwsAIoc6o4X
         tsDBSnX2amS7pwhmWERpzcrqgaNWVMJkdVNxyW7KasR8a7XryVxwj3ch9vJFkZeD7Vn8
         auJRyxmoz9xjXo5C4dGQP5+CrolFqzKq4F6gZPGCNgo9F2B4hxIkiJhzxd2+XHBzT9xo
         0J1Qf/jF/K7fJF9IjUK7PNSfexvLQgW5yXsoosEdp6iGsqh+tUi6bTyGvEggHjPGRqFo
         gSjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299097; x=1796903897;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5O0KKWITiO93uILY8MavFv/OoAq3f3jS/aPaTIecTMU=;
        b=MF9r/Oz4Ky5o3w67B+x8C6u0Pno3DpNjlmzucsdTN++XkT8LrI9fSybHajAnqht8m4
         DrYcxsdtonVUtwm2kiyIzDQUE7uYvhawNCu+QTqFd9SR4qSzygmDbOG4QUmIChQm5+XE
         8dQOtrnlKPFPjZcsYu2lTMAr0PsFWqUzC4/cjiXXjnAIIDQRv1ZodPPrkz5BVcEcPw/u
         MZF2k8YjFlp3+FNG+yvC78RnLq3Zg0gqZ7fP43u6XthhnjUDzU6hjVWHsxNXNP8IGewJ
         qFKvHDSEnXre60M2b1cl9X9opsOIfcsKzDcVo/AqvI8tM+uVxfiVjhbwUCAW0/d0Oiay
         yuzQ==
X-Forwarded-Encrypted: i=1; AL+hErHFMhgkLm8W1D4xgWLpovrSs+0GFpbgwUFGdCM4mb7236t8Kb+tg9F3nZhyY27dSrE9zPAShKntnzU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+sMfT1WC03wq8zPkraSwvlcwV3Z7fjN9VdaCIplQ8CrfsEtw+a
	mWLdWLZVmwWh9Iawgf0+rB10LYO6jDwRIsrv98fO2JlVEjoic2vaVHOauScPAbf6HLyMV4urpgh
	XTtfqo1w0of0ctr/PQDyj83tQ3Ryea3QbL7mjxDcSG0J/sdS7ASZlDXvsP2QfbsU=
X-Gm-Gg: AZFdTZdwuj4gHyWhkvTrxAQMrbcxBsqB+joQevkaEAVYkq7s6kP6Ewei25wy/qWBErO
	2LSylae5ePbQ8vtyJ0ATvxx1N6cQr8AtR5oEyhWgxBawM166RPRJpZ4bUZjgHCT2TMs2yw68RAZ
	IE6in+9NttE0C2/b9w9NCRamBy4Vvn73EOZ0yHXnKflMwx2ldRvNFQ5oipwKM6hJNlKo6zZa6Zl
	HHhUufEqc1LkXZT84wdeoxBK7A+xUFKsEUUP2fDek9nViAuTEK0MROVNBgz96gxApUDAJ5hz9+M
	dTly+1rN8BGJPkF72dX0uiLCl/9jvuffMej5qywLbvd7kFsuvqRTp2GW+ynF0Tv3JHEXCmomP6W
	kTsxE2NmvRujfTThzRsZX5BUu1YPwrNTBq3x36dxNqmF20a569LdPUdrZEx95nIgn4MFTaA==
X-Received: by 2002:a05:6214:ccd:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-921d69ce59bmr31773366d6.2.1796299097420;
        Thu, 03 Dec 2026 03:58:17 -0800 (PST)
X-Received: by 2002:a05:6214:ccd:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-921d69ce59bmr31772826d6.2.1796299096869;
        Thu, 03 Dec 2026 03:58:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcab2497b2sm291341a12.6.2026.12.03.03.58.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 03:58:16 -0800 (PST)
Message-ID: <651f651a-a5f2-446e-beec-0cda3aa6c5ee@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:58:13 +0100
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
Subject: Re: [PATCH RESEND v3 2/2] clk: qcom: Add SM7250 graphics clock
 controller driver
To: patches@brar.si, Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Imran Shaik <quic_imrashai@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261116-gpucc-sm7250-v3-0-df68449f0e36@brar.si>
 <20261116-gpucc-sm7250-v3-2-df68449f0e36@brar.si>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-gpucc-sm7250-v3-2-df68449f0e36@brar.si>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: PE6EQpmLTF11v9JvoEXKrL8cxMfr48TV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfXyjkTfGzRzqOG
 39W8951gt/FgbDXVvyVHv2gtFwO9IqObH0D56ijGXqBGcimMZ8qFletVMKjqdRfrz4GDTFnYzi1
 KM6hacs/KOSvQmjUACbI0bS81Y56mrY=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b11595a cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=xljH8BPAhW2nnAZQtf8A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfX181HW5V4PeRo
 hqtjxXOm0Pq6jV/korSBLc5MMpcsTqatMfxjd77AvMPC7VTc7FQAZ7hp6ZaS3grGk2KwBOcoKMx
 kpgjQ2FrGXd4ppagjPoEAEe9vnWDpqP7jUm1QYr86yTOhYNbpvPpUnBFS3sMeAtG15gupgQteZ8
 g13V+mzHJiUD7LKfbk9gl3cMurmqnRbrLNdVkbztAqfOmppzeyJZdnEvmhIMWqw2P1wJJHL7QsR
 T+wR92fzvm8BupK2a8FRRKXjfkgRJSHBX7wh11R05CNzdfi3ITDO92Q//ZwFWv4X0TMgHJ4JMgq
 RNV1yhupOvG1qr6zCXCGx8QafgoK4ZFv4dsl0/2TRbBSG/TVtO1gOpFjp08uMsYlswLqxg9mkBw
 K31SpQnJH+hfh3VNqMDMPTYjtpQo5EAaoJojL5hZtnSTNzWoSSkm3hSvudOs/6oO0T6oRAcxUey
 Hgo6BVVYOqFsw5154qg==
X-Proofpoint-GUID: PE6EQpmLTF11v9JvoEXKrL8cxMfr48TV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030047

On 11/16/26 7:21 AM, Ishu Brar via B4 Relay wrote:
> From: Ishu Brar <patches@brar.si>
> 
> Add a driver for the graphics clock controller of the Qualcomm SM7250
> SoC (Snapdragon 765/765G/768G). It provides the GMU clock and its PLL,
> the GPU CX and GX power domains, and the GPU SMMU vote clock. The layout
> follows the SM8250 driver, since both use a Lucid PLL and the same GMU
> clock setup; the PLL settings, frequency table, register offsets and
> GDSC data come from the downstream driver of the platform.
> 
> Tested on a OnePlus Nord: the controller probes and provides the clocks and
> power domains for the Adreno 620 GPU.
> 
> Signed-off-by: Ishu Brar <patches@brar.si>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
