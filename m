Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145354;
	b=U1fklygCA4B1pTwFSZyzeHiwPJXpkHBHrvouVcLj1nAWCXMWCScfc9ut4+xaYNbn8ppS
	 XnpHlaRb0TZDjsuhPewyVBq837kkdlNe4F60pU6/jkhxxLAhRZgxm0cW3s020t6D0IHN4
	 HLg+sBahyLHNF9Kr59HUtNxIga3Gbw4tRD8V4mhqFz6LOQApnh1cTfULReEHfZLzo0Z2t
	 i+bXEs/e0R49NrFOql2l0O20OwngOO82ecsMJeRerkRiaCY3gLRX3UoTC/OiayoyemNBo
	 LPO41imvZ7r8TMT+nYsvO3R23pvDT1DiaoKFZfNLYyzUDwGy/h+Yxl22kNmZlXyA+SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145354;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eiahGxIvbE+cnEPHRIp0HcG/Md4a0xhfuKXFLsQJYuo=;
	b=pqw4/+ZKXRovzUY4n0WMfQACgjmdGj5RSDN0y0YphPxgToT1PcovJLf/AatYnHV6SeHF
	 QF8c0b6jaSnjPEIGdC4l3oCs27dfTGHti6ugNlHNB+Q6U3AollRObv3E3y/wfak0xsd8Z
	 ysXW+6xq/cFSfXGFWiDpuHIT7b82GbBS7l4IYtYtXxIYrmNXeXy7oGgyUlqvQRhr7i7xn
	 WGZUM7nGORRSDMGD3dUJ3hSoHuH5UyWdgB9Uzp1rATt2Wrmj0kPcDlk1Yjn7rJ+pS6VK5
	 YE6fuP8uRq+rbbx9QJPIg4PmbZ761xh2dNZrmvmuMv9ivPcdskp4DyH3uFq6zsjUyTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j4HQJTc7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dmBa3YXh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18254606A339
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 17:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18254606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j4HQJTc7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dmBa3YXh
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6m0a1575205
	for <linux-clk@vger.kernel.org>; Tue, 1 Dec 2026 17:15:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eiahGxIvbE+cnEPHRIp0HcG/Md4a0xhfuKXFLsQJYuo=; b=j4HQJTc7YCNrpGId
	1dflENbntGm6tPJKZ//XiVQSUj3aeCswwWUCR52L7vGPLTumUvTC6V11FLoZrXdc
	KlJ4tsebHbmbRSa+/sywawdxX95PFtoKi+0UVJUzoVXL629N4Wv8cEE+MeiODcbK
	4kqt1wPHvD0Utf6spoAGR1sjLJTuvT5T3NL0hV/m/U1BuJbJt5SY9YXVSQWZjNKs
	2KWGdXbV0FWR8cz55F+1uWGIlvNNmOQhuvvV9UdvwgcphO/14z8uibq1R5PJaAGn
	xbIABJNzpAcZ2AUbA0MZ2hRMsDWulWYOI+AzlL5p9XizQEale0z3yyMPDP7kgeoo
	ngsI1Q==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa22ndu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 17:15:52 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b587ffea77so3566655c88.1
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 09:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145352; x=1796750152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eiahGxIvbE+cnEPHRIp0HcG/Md4a0xhfuKXFLsQJYuo=;
        b=dmBa3YXhKQLtwDtqLkJXGDG4GwE96wjVvvnuqlUUIH2YdotFejemNsZMPdzt+W9SJE
         RDA4yq2zyyNL4MwvuPqH0YxrAHsnpcvrwoTvfFD49rGVy76iWw4NihmSdOM1004qDR9u
         yy1a+pPEsr6SwQ5tnZgBpE6hrmr8uuWniJEfIT7UV7bFCDFRf3xl1vgMZE1bcTkM1XrV
         WOMyxJ6e3MSmnm3Ah33bTRr0qTHj5sencKICGH1pg/vMSksRQlmn+j1MP9D+0RBmf0tD
         o95WnmjoE8hy26rDJIoOPU9u4SQKT2d/jOpRi3UfRxN9il7xIHgt9C0SBIZfGGfFjnIE
         dZeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145352; x=1796750152;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eiahGxIvbE+cnEPHRIp0HcG/Md4a0xhfuKXFLsQJYuo=;
        b=a6hDw4DNGh2QoyNLphW6EECwlYbO0qK+Cx2J+1Vt0SIxexUPFl0JgOR7qsEyltm7Jz
         dXGDLfYlRK5qovfm9tyaU4KnzSFQ6x0tcCQ+mGXVuPy1DH3RhYzEVJxoRERgQcn/m63u
         b1Aiw3R3ZrUmsck8bbQXnZ76GiZ+7I+LDpV8fzBUkx/YV/Pnd4W18CLTHLLTss2C0yrr
         KSyyETYqOJMZuqMDhZE5w5O4HUrtaBddv+KrBLT2XmltIbRWQ4YxAmCmrySYPPRsAfN0
         DEUidXnZrExYQwUlcxM5UnCqYcPlrYLSVVOKdsvlyhb5xCwrbusvAYkle3hv1cng8yjN
         SzNA==
X-Forwarded-Encrypted: i=1; AL+hErExrbs7Zl7r6vokIsH8JkFfW+uA1MKyOMXEfaMlJFAW+85ehyK4t4qd0Ja1340FCpf0EC2XonHFCFE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DXmGU4UblOHTTDgH/ZZc2o8SahRWF27fTDst+9ZzCUYcTJIBc
	Y8q0hewkEMM40WTDWUjqcJ26iNAj0yepALHILRQvgK88Jrham4qxStNbKT17pw7Zy4mce429hWQ
	5bewG5b0gmOrAOrFSDO49nCV7BJmGY+JAd3o110YeHLBTLRupljfjTzVao87B34E=
X-Gm-Gg: AZFdTZe+ZSPbKxQq0rg2MEIsEGx4kb4uyVLSEYBlayfKTxQfIYq8jpTTVQaanTfZcfl
	oavoudUy6456zBAeF3a1eZMxZPXlaAobCu53Bjilbsv4sFu4HI3S4TZc6+lne7tUNDqpWTSaMeh
	tejh4L3MIOoaZVYXwyzhRkGKN//HFztxdyuR6UJK+pfdXqRt6nALixO7gEP0G1QCYWGrGOgjCWs
	1syr2kaHB61KgouOJ8Una2gfkzzjGoEg/a1OjVd+trgsVeDvt+HhogZMyWtCSL/TYBsT/+CLHXR
	yjWdBFXzL/6r7ED5ba5pEK2kM57Uwqm32RfV9YkcV6M/29dylkEINUde43KNTK36DfnxiJqFS6J
	zfsO82QCLotwjk/QhR/nyk92zDYF9jL69YG1AHWHC30kHLlbKjMCeydmwwvgartZCNqiCUuQdAI
	qML/P5REzQ
X-Received: by 2002:a05:7022:3c04:b0:188:e51:e86a with SMTP id a92af1059eb24-1b5567dd1c8mr28637410c88.2.1796145351974;
        Tue, 01 Dec 2026 09:15:51 -0800 (PST)
X-Received: by 2002:a05:7022:3c04:b0:188:e51:e86a with SMTP id a92af1059eb24-1b5567dd1c8mr28637378c88.2.1796145351244;
        Tue, 01 Dec 2026 09:15:51 -0800 (PST)
Received: from [192.168.0.112] ([124.123.195.248])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm46001219eec.4.2026.12.01.09.15.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:15:50 -0800 (PST)
Message-ID: <c271eda8-41ad-4113-a7d1-8e7b5eb7ab8e@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 22:45:42 +0530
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
Subject: Re: [PATCH v15 1/2] dt-bindings: clock: qcom: Add LPASS VA CSR
 HeartBeat pulse clock
To: sarath.ganapathiraju@oss.qualcomm.com, andersson@kernel.org,
        abelvesa@kernel.org, sboyd@kernel.org, bmasney+clk@redhat.com,
        jbrunet+clk@baylibre.com, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, srinivas.kandagatla@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130-master-v15-0-274a1526c9d8@oss.qualcomm.com>
 <20261130-master-v15-1-274a1526c9d8@oss.qualcomm.com>
Content-Language: en-US
From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
In-Reply-To: <20261130-master-v15-1-274a1526c9d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0f00c8 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=qcU+i4YklDz4WcptnmC1vg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=Y4doX2lIe-IihnvZzhwA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: RWZ_xhHjQ6hkZq_LNxRbTfgRLrI1OcB7
X-Proofpoint-ORIG-GUID: RWZ_xhHjQ6hkZq_LNxRbTfgRLrI1OcB7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OCBTYWx0ZWRfX8Vs+lhd4jW3y
 z/aKttegAeXFSlOfxJD6aLCci8W6C3jGH/CAtNH6amJlavZ4nEmiKIAPwcyHIe/yPlGwZdKZCrI
 3any05eZG+f05lkmX3oej3anE2egNQ8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OCBTYWx0ZWRfXx/DaLq4KzSLd
 H75aUssMPcl8jiwY5E16vk+S9Wq1zsCNFJ/LyLLiNQlrbm5plU8QYGj4q1w+UBvPYu822TwKQWY
 /EjJyZqivXATZbSGF3iT6wt03FnsVvhD2DILlFicJYyo9RPmVk5txp8UW6BSdfYdCl33QHzuE9u
 r0vmA/qa4BHfZ2FwYc6EycWYPQOYFo9BiK50xzBHOYR7LAuEk2i9nptIh80a9BrGIvLCAl+k0Lh
 Je7BAm2r++vPoWP1BtVeOqZHUlZyjr/lBvDa+sKkcK8ArMyGXWkwkWraGjrWF7LuUmvFAoX7DgB
 +R1cT7vCHNF3j5LD+Qn/MfP+rH2gmn7CwzARF1/3FNoq5eXDqlGRUXF4T8Km58lKd0/sZZtUvoy
 svAPvcGLxAkLcJafV6brobPpSFYELTNM9h9GMCt7M2g9d3DZkDFBXiOUYZBT7CJf2h0Yax409Zl
 s+/r1UiNNOZvsJKjU8g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010068


On 11/30/2026 9:04 PM, Sarath Ganapathiraju via B4 Relay wrote:
> From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
>
> Add a binding for the Qualcomm LPASS VA CSR rate generator node that
> exposes the lpass_heartbeat_pulse clock on Hawi.
>
> The HeartBeat Pulse, also known as RateGen Pulse, synchronizes the
> start of DMAs and Codec Interfaces for the audio usecase and can serve
> as a periodic wakeup source for the DSP.
>
> Require the LPASS LPR and audio vote clocks to access VA CSR register
> space safely.
>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> Signed-off-by: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
> ---

LGTM,

Reviewed-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

Thanks,
Prasad

