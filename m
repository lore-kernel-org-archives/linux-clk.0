Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649454;
	b=PA/klOK1UDPq+0jzozf8dRTKWZdZpdWBR9Ti0ZlAWJo/u9gWWONLsmnVV6a6Vcz43XGT
	 b7O8iPAm0QVbUeCvVUGRaeQ/SRO+FKcTr5z8OuTaX+0gHVRaDG99Vwtix+CrFk9658DJ3
	 ziGeCxnMxzWQh46LxlMlaoJsYBnwdOq8t2/wxQHFOM11CjgfxG/LbfiNVaMxZA5M9AF8U
	 /RdU8y5ypJ0PBK3drIj7hTxTm0uk8ncSiE3du2qdm5yp2ofWt0oSnv66Q5Sr13lKxDp9D
	 4CzzKKf8e4fDrs97Q/u1oQTunpSvmJyRniNCG7zp0xN1clsPNwoEbODHAUT/f48Bqlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649454;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pf0QolfmuQDVIS55i3jKLIteeydKjgmp5cBfWZyqP+E=;
	b=DTAMNFtyWyDv1ETHPiSzhf8OUqIkySHL3GwOiClFDP4GI0gkLI5vCbyBuWwewIveOMDJ
	 bRSHWh+pwNkLG0rSRbBV8Mf2Cq4K1KZOsT8vni64PgppQagG3qz6YmaEG3L0kqxgtDvPA
	 TxywDFvnEi/HsKwT/k+5Fnwp6butzLF3XadBe0eDYqrMF49dESJPsonDZkInFo3F2YhGC
	 ql+wpZWgtQFPS/+pGkG1ZKAop6QEmktCsraoxfTQBamt1pfL24rnuiicSzMC2fzPG6qv4
	 AQyUn+S7y+UMp7xQoSasaq1K0WjwJQ30ZwA5uEtXqk9ENeTEWiIEywSZ8KC/52IiEOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xfdf+GjA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="j/MnLfvR";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F381606A321
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 13:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F381606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xfdf+GjA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j/MnLfvR
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APrFc069573
	for <linux-clk@vger.kernel.org>; Mon, 7 Dec 2026 13:17:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pf0QolfmuQDVIS55i3jKLIteeydKjgmp5cBfWZyqP+E=; b=Xfdf+GjAa4KlKhSg
	G8JAV6awuQssaWiTrOnIFuA/RAxHNsX6YPA4d87rBIScd6d4K8q0AhUfESC/dgYM
	RyELAzTEVyLCNmVDbSHxTmU3iqhyrFWy5v41lIncDRfSKpT0hVNVAtODgbGMfE7o
	tuMowSHvVb+e885SGF3sibGHNuxL35bYzertFhGGiBs4YOBtU0xqiEVcwJpVO0Pp
	9W6dUkMIDifKcyv83m+Tv9KQmeGtIzY/jniKQdpGaX9fUxtS4o7C0vxrnHbyPiKs
	nEvhLRmvaWYaaBKqA+aLS2QT8UNKCFt/bPQ9OyBCNNw5Hsbpa0gyD58GqWWSzAB8
	+OQyKA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8gxyy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 13:17:33 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99edaa71f8fso55343241.3
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 05:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796649452; x=1797254252; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pf0QolfmuQDVIS55i3jKLIteeydKjgmp5cBfWZyqP+E=;
        b=j/MnLfvRa0rbfaDnupp75qRaoD9ZuMyOPbTjn/pZHp3/00RJoVs+NGTU13MrQ3jGLU
         Nd/Y0NuctEGMy/apm2wpqgTcfFxfqKGPwP9nJviyVt7AOp34TAX4atPht3styaSnjEJA
         X+COVUFEiWlEKNIYruNs2a0dGM+L0XhDvTa5P0s1fgo+QyC/rP+bI9S19I34sCFm+o3h
         w7tJVYQldiVuW/vQwuZlfy5hePU/Glsq5Thm4ebOdRU5xYQlwGf/bZu7kJZhm8f7yHbK
         1OKseITaUYI95zjrAWli3uev7PN1BjVQ1dQzvTuKGjFfqgUHtk0zv/ykhfCAV82Sfeag
         X31w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649452; x=1797254252;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pf0QolfmuQDVIS55i3jKLIteeydKjgmp5cBfWZyqP+E=;
        b=vQB1W/nTJ26h1sM4gSe/IITWI6mwJE2m42QAgLqi2YUaGC2jmvumwv2Gqv7qZCynGz
         k3AmbFDnI/u9V3eNq43UuLEino1zHJP0sZCPQjvZ/qPqp/Qr81jJyBPWfWEmN9jOO7KR
         ZuJenvZiHjBSeJIUV5aYtFEVxHHuHM30k3PNAMqquOGcAKgAfq/W8+GvXUjs50u+KS3v
         AVrWbNCgmKlN5NgOutpQYR/KZA5cKVFEman8ReST04neI0rkTU9elZ90093uJyFgusWT
         t9zI0GCqOXN60s0dwx+ih+52iP9cSvSbaSq9eGcLX/lY9c+Deav3dKcFRq4Cz319K0Bn
         kUpQ==
X-Gm-Message-State: AB4q+uFRmHw82geSiUTpJR7Cz7yWs3Xw6wnHKA3VG827n2cE0eHZ7CH9
	dAEPXKVt7kI19z4Bxk5x32+TL6psCiXZwWyqAuh+q/+VpJigysRsHL2EeBM47zNwe4GZsZcgFv6
	8zmy3mgSeOnHwkD8a15CPUVarTNqs0bAR3b1eSIjdcCnkwn2nkpJiwfvGuAf4wLRDI7JJjRU=
X-Gm-Gg: AZFdTZden7a9UL3fPdUaxkjxGbDCc+1iX+WSNMvyT7ykvrHW6KtVFZdt1daMj5QMDZ0
	/nbgwTQK7Fm3tlwfT1OCo/A+Ejtgk0CEZAcWadtMh/BNsbOytPDUC9Ol2hRgI/cK0zP2AIH8dRb
	W23+HsAAisHzRm5TfKz3vI63fOltFuVQk1DR78Cn3r9a36s5PQ8ciJP2w4wx6qqP671yluww6GN
	4yN6KHCG7ztK+t3oHtM1G4oyu2vf94lSLKauL7qXmSdVMxD/nNcYHb+0CfTIbpl6QRNIHdS/9nE
	81emeUvNt4HqBk2WrK0ktiuZbnuyR/vzwAqiEENyiT3jmuLiC/fm18CA3nf/JRz3RwSQsZIBUSm
	d0o/DUO/V35F51TcO9wyKLj93yVozZADubUvdDu3+XpGO6KHfQ3bO8eubXOcz/gMpsF25fw==
X-Received: by 2002:a05:6102:a18f:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7db13e5be90mr1714171137.3.1796649452293;
        Mon, 07 Dec 2026 05:17:32 -0800 (PST)
X-Received: by 2002:a05:6102:a18f:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7db13e5be90mr1714157137.3.1796649451874;
        Mon, 07 Dec 2026 05:17:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb3f85sm3179873a12.4.2026.12.07.05.17.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 05:17:31 -0800 (PST)
Message-ID: <71707848-50f7-44f7-8a9c-7a16a8d294db@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:17:29 +0100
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
Subject: Re: [PATCH] clk: qcom: mmcc-msm8960: Fix vfe_src MD and NS register
 offsets
To: 0x200kb@gmail.com, Jerome Brunet <jbrunet+clk@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: linux-clk@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-lumia-01-mmcc-vfe-v1-1-ba3bb6118e03@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-lumia-01-mmcc-vfe-v1-1-ba3bb6118e03@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfX0wtOJqgOk5kX
 2f5nZv417Yd8uD0qe8vJBOFa1ImugiWPOXoXKBE5qDdM9FX3fuavpIUazDvr+RzK4boUgvLGngU
 /Ym76e6VVnL38CpNMlAaH8JJI4xeu2Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfXynHLtilfKzIo
 7CZYQ7qypTRfWKvR50uhzgEC19/WnrC++ty8tozz8xC06khqYbIA/ae83plZfg/QN2arEiGN56a
 oQk3zoNopllx+aJa5rnWSAudV2hVEJSnpFeUVNWFWYwLORjjztFR53XzeQkjZggxb0FKhKcolNP
 yFH1uXIOR++QOu2hTO60DW5J7JwDvYL+6OZQrcwxiyo9NgHDOhRkOSLAFbZNMepdgzjGQ3gL9TB
 sq2St2fEvr5jvufoDzQuxn4ILDUhqkkeDVh5B+gbFa6GiE/V8DB7rdZRyfl9hyUe3NCTmFwrt2T
 Wx+PnWHwz+XdepNlcFL6qXfWQdLoJ3b++ADkXbp5DAENDu9UaKrkCvEDfUqksTdflthc+aIl9Ml
 v5LWya98ysmMMnQkSujpaE+CE9Mz7KM1BoM1A337ejqdJx3zE79K+rFr3LE/bFpbv4m76vq1cdI
 UfON+UljbdyHrleTMIA==
X-Proofpoint-GUID: s1UB7b_EFcwF6UJYC6U4jbh0YOqPjKko
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16b1ed cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=--LMsirMEU9vzoA_lfwA:9
 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: s1UB7b_EFcwF6UJYC6U4jbh0YOqPjKko
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070042

On 12/7/26 2:07 PM, Bin Kong via B4 Relay wrote:
> From: Bin Kong <0x200kb@gmail.com>
> 
> vfe_src declares an M/N counter (.mn) but omits .md_reg and sets .ns_reg
> to 0x0108. On MSM8960 MMCC, VFE_MD is located at offset 0x0108 and VFE_NS
> at offset 0x010c, so rate updates overwrite VFE_MD with NS fields and
> leave VFE_NS unprogrammed.
> 
> Set .ns_reg to 0x010c and .md_reg to 0x0108.
> 
> Tested on Nokia Lumia 1020 (MSM8960) while bringing up VFE33 camera
> capture; before this change vfe_src rate updates failed to program VFE_NS.
> 
> Fixes: 6d00b56fe8c6 ("clk: qcom: Add support for MSM8960's multimedia clock controller (MMCC)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Kong <0x200kb@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
