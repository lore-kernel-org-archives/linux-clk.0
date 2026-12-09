Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809275;
	b=sBlhUG9ij8n0ja48yBPu0wWNGkiDd9guLABWNDxKXLbhke+GO48V7AHATsfRql5I7tfk
	 FbGRgC+FwXd9KovJdsDF4gC1xbNRCedFLY/oFxIu8Q++gu1bRIzhAXB6lLLMfznn4xTXO
	 53C69K8E7KNdbKXS+3LFiGLnZ9NL0ckko1VynTGlLrQ4ekCP6ZAHzCeKtOcNslqz3vmk1
	 vbbiIvMa2heXEpFHKkPW9LbzPmLO91uEcD9jJBOU3FY8yhHuD4L84W3JgVP5DftWWXW3p
	 95U7o5KjVcMb6UuFbvj/zgux4xVWcSYQspTkVKPl883BtbXUyHWHYJJxdI9yt3QWHAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XuRGrN6ur0BgqR513R01K7MgpHQmlCIlyWbWYIrzGR8=;
	b=boctS5ISkV6Ly3hYc/KUYC9ERtyVqr9yPzCgSxukrK/wcpXLj4DPFBDF9tE9/47Ix0ye
	 dEPLDeMHY+tDQ5w5Jjf+8vPZsyGhHwwlXZaPEImPPzHvc5buTLOV4MdgIMD1soSG0Dm5B
	 wGeeo/ev5Rn7VsuktpWbD+wYf7saTqrC6DhnYVHxPppjbFU6qLb+VBkxBCSamo9FGvcJG
	 sQAwW0B9CIXlwJnNGvt1YBrayaV6F+mXXFzKfA/SilgdrbPVmDn527ebMaLLQGt0aLElu
	 StooVZMq2Nttms/i1BUFUnD1h5SDlEV4T3JjefEMTY6BzRBzUTAoeI/8ca7b9Kzn9tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MYUn61z8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O5wwurtV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E70606A32F
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 09:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4E70606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MYUn61z8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O5wwurtV
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aaWd709113
	for <linux-clk@vger.kernel.org>; Wed, 9 Dec 2026 09:41:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XuRGrN6ur0BgqR513R01K7MgpHQmlCIlyWbWYIrzGR8=; b=MYUn61z8L/7N70BG
	1HiucmdAqL4xQ6u4Q059y2M1yDx60sRtARhCd7ZcMDcoJPthqVjmoXyFvA9LH5Az
	vqlwjJwZyTMM7Cka9R7F+m6eW7X9YcG8s/P2HTRUAP7bLCalyq89nwyEN2szwmo/
	8K8FXYBV3wL92txQUGlvT336Uvb3YjhnGpn8AmemY5wCn4e3SdxoG3eRZuAGKtqG
	K0Kdvoh40n/3DPfVpZeFeQDBh7cDBaW5Fp04eAtMi4psFxoZaVhmMDCELSokmtRL
	R2IRf3CFJqBI6HYZR2mkSGD7QkMSMrq8DxI1MXLAb8J+wToxeGI0tOdw9RefnHr1
	WjuaoA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh92pkq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 09:41:13 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53635fe2335so1483961cf.3
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 01:41:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796809273; x=1797414073; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XuRGrN6ur0BgqR513R01K7MgpHQmlCIlyWbWYIrzGR8=;
        b=O5wwurtV4yKXBX2a1P2Y3NGOpSHDa3XES03tuJB9EFg+9UJr1eR7afOl2BxOs20GOW
         qi4HMJb95sG7f1GrK2Wmtewhnm6ByvJ0BPVbNFQc55ErlFjTGDCewzEgnTt+1N8UmYJ5
         +TqA4r1HuOBVdW2sEbFwKysGFsV+8lVfcCLDtCD5SpFTEZmAmQJj5GbjLaseln84qH9v
         RvNEY/4anfRrTrD94S2xb4ixeyRvaXUBLMrSo+5/74i1vt7errJi7udgqXjoAwDOgaij
         TbkDn8qC0jT9S9OUWxduCFFTMocRtv0swLw3FJlEKpvUxU4Xfnh/8L8jYZ0vBloFe1Bc
         ohqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809273; x=1797414073;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XuRGrN6ur0BgqR513R01K7MgpHQmlCIlyWbWYIrzGR8=;
        b=HfUoacZ/6GIc7IA6tmMwDnF2dBOatFjFV6cMTse7+wQvI/KdCOxroeq1x4rmL1hjIo
         /H+n+3YOnduKc6WQ2TMjuVZMdlXZfn+EHRJR4EQu1Cf+vHOlcBJiw/XIv6BPi/x7n0aG
         CIp0YlZDSLvvuOxOuVeKD7pcFLDZWGbXLQgTk+aJSKqqmxCvvNwuEo8cPALQwOPq5HsM
         DGrO2YI++jce6/p42+6/e4lpA54MzLgUARIFSXP+4DURdrS2msvbvojGADWe38laeJHq
         H13OpCIpSakX6C5OGUyR4rAxxEc1fCSa5tnyrAx6Szt/dyJVCuF/uY7r1U/CEo64r7pj
         OBvA==
X-Forwarded-Encrypted: i=1; AL+hErEE6+zgooDE3YCfZZYwIGAjMvup7/DlnO2KXctYUlZH0w5wcEQLAey+rkL9s3QsDYzxHf0JXQB8wNc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8JgwYxSZsGTfTVZt/Yvqh9ja97m/AXWx+miLbRvfCM4wm6SN+J
	R0mcvC46u27zLGR2oyLv3dnfup1BsCHGNkbeosbF0Z+PHiBJQCnKwzKxqwdu0aY7twbgQqpWVOF
	eJKe5XERvZJasjU50ZHvvuG5+sE5kL5hCpG87mkqXH0KNLeDikL5AcGe8d5k+ItY=
X-Gm-Gg: AZFdTZfEuVCIMFN8z16phPc4fnRmBx9aQ/y/2BbuliWg8oVc7z9WS59dUepn8KPnDju
	dnB/fCIdM5aOCY6t7xaFUwFuEhSdODfgxGF+zwpkIuzKUL15aPbCidPi6vVAgIgrXstc1V3IDOP
	Duu2StnyASg7jT+WzgIzOyzfxNesdYFhH0cyrGi+wb5QpOY9F+LCh7HcM/CkeBj+aQH3aZy7CcO
	J4o6Ej/m5Vzr0tlf4iW/Iybq7LLUfwUXtqzaofSBQt2Ny4xaP/4qZZ0TtlgLIOfSU9K5QefckNs
	TszANSMg0Lwt26bxMWehFumAe33iFd0AeAnZDBcLaUqEZtncJPVRIr3aFMORuibT5zo+skdn1Ji
	/7QG7yO45RK+5O2I5q/e7Hz76q+t1kipvwPHRux4SwIzBiFnIUaBooXmZAS4q4QqXPuZGtA==
X-Received: by 2002:a05:622a:e4dc:20b0:54b:5752:cd94 with SMTP id d75a77b69052e-55e850776c3mr7614631cf.4.1796809273125;
        Wed, 09 Dec 2026 01:41:13 -0800 (PST)
X-Received: by 2002:a05:622a:e4dc:20b0:54b:5752:cd94 with SMTP id d75a77b69052e-55e850776c3mr7614221cf.4.1796809272543;
        Wed, 09 Dec 2026 01:41:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9995csm63549666b.84.2026.12.09.01.41.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:41:11 -0800 (PST)
Message-ID: <f38baf8e-60ba-4e95-980c-7b2c9d199205@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:41:08 +0100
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
Subject: Re: [PATCH] clk: qcom: gcc-sm8550: Do not turn off USB GDSCs during
 gdsc_disable()
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
References: <20261208-upstream-sm8550-usb-gdsc-v1-1-2c458c26e366@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-upstream-sm8550-usb-gdsc-v1-1-2c458c26e366@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b192239 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=gRXxPLpjTuWgyAaeHogA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX8suU2fBHRC9D
 akRj4q7WRIFXLtr7FU7HIvUSrOULTL2fci10Qoeu3J/SzmuuXdSt+c/b+2mXH5Xyr+n4eguiVBU
 65BWENOL/LSYK8HXooL2oqnoch+gnRqCNAb+84gtqRQDWfhoV8f/ZOquf66lwE4BDPb2THEMckT
 mH8eWlvCEzjTqHVwi+9ntflfu9PVMteUVH7CjaQ6Bj4G2zk5ZDQVn8OTGEXWR6JHg/lXT5hlk11
 o6ewGDc3OmlnSGvzpqF49/m3YW+EBo6vt9+8ZTvEYmqdLPMfBqyFv9kUM76/dkjDko6/9f4wX/N
 hMna0dwMnTnx1jVD3B+66BLHux54L4lew+gPXej+p8Y9rioPXuvXCrRgKkIfT8CbtnT5/CRmNJe
 weqj7cDVxRAhzgLxP0+VnROWfCcFByMcnElzvQwY4EaBxhDcdmn2YwWagoknAd9uoj8oUJ3Me8O
 Jf+Sa4fgvnRqKKttsmg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX11LsjTXai17K
 aNDQoDk2Bb6Ltg5LDxHF70S8MYBrfL0I+esATaPfGtnaOOqoLsQyyaMnk/5CaMcfRSaZE6g7HFM
 /uFg0dGIBVzjzPYAXWrTXFVWX/PPVZQ=
X-Proofpoint-ORIG-GUID: nAwCR7RyDNDxlSUxPc3JlF2QX59YYdYw
X-Proofpoint-GUID: nAwCR7RyDNDxlSUxPc3JlF2QX59YYdYw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090035

On 12/8/26 6:41 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> With PWRSTS_OFF_ON, the USB controller and USB3 PHY power domains are
> switched off during system suspend when USB wakeup is not enabled. The
> controller comes back with its flops retained (RETAIN_FF_ENABLE) but its
> memories cleared: on resume in host mode it issues a DMA write to an
> unmapped address (arm-smmu context fault on the USB controller's stream
> ID), xHCI reports a Host System Error, and every device behind the root
> port is lost until the cable is plugged in again.
> 
> Keep both domains in retention, as commit 8b75c2973997 ("clk: qcom:
> gcc-sm8650: Do not turn off USB GDSCs during gdsc_disable()") did for
> SM8650 and as SC8280XP and X1E80100 already do.
> 
> Tested on the Xiaomi 13 Ultra (SM8550; v7.4-rc5 with out-of-tree board
> support, gcc-sm8550.c is unchanged in linux-next) with a USB hub behind
> a USB-C DisplayPort monitor: without this change the hub and its devices
> are gone after a 15 s s2idle suspend; with it they stay enumerated.
> 
> Fixes: 955f2ea3b9e9 ("clk: qcom: Add GCC driver for SM8550")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
