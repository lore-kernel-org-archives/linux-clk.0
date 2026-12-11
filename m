Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993940;
	b=J2fh6s9aliiaRHYY1M9vAZ2a4k6N2j8ABiYUwqOg6znlshrCZvO+/cDMUVzQpKXnWzlU
	 Y+IDBFwl22gcjcX4N7RTofZa6PyIRlhqfLI53zQZnZLLyGh6dp7R2EAKEHG9BVHAVL3r5
	 4F0FSJdsWI0a7A3xwqS/3z/YF7xo5YOB+3RGoOmEM5hF5KZ3xSI4YFm809jDcO7HnOEL/
	 VkD9D5c+O/fyI3JFRioHHbpQ5YpG2HUpPclI7/2H9htx04ouDK4/M/S85fjoxYv7awxU7
	 Ox80nyFBZrnkiRjUGq+K7SejgCj6BhDA4LOsd9W5+PdWMTAmFMNKoLs02xKV4rm0HcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993940;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RW1d+8Y2G3lohySXRh4CB4lYYCXf51M/4G4/oCCzuAs=;
	b=xFiKuk1Xpsi8RQXgk0DNRPhxWE5U4j7AW45XfkaUpelWMyFHWBLHy1ekmtqfbNIog2iw
	 vja6IVVtJwf4djoozAMSuualKaWKm5EXtTS8bWVoIXXYrafdGrj+HzHkGylKiJBGxAXu2
	 pn0dHPWcGlx9+sFveAlXOspahZE+lYbIQ+C+Mao50XafFu1CCuQm0tPv6rzpmu0oiQwFq
	 ve8cnnCcxJmnXwh54HasYCDPGXO1QViAaubFOcCZtf8qvz2hRqbPqdPlf+HwuOA77nm6W
	 BMfppyVYUKXNbFa8hJDPQeyoWWpPraFpjPtFDeh+Kw1QknkdXj9KT1mcJH1zldJstcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tm7wFTvp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bd3ECXOy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C041606A327
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 12:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C041606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tm7wFTvp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bd3ECXOy
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pZh22956647
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 12:58:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RW1d+8Y2G3lohySXRh4CB4lYYCXf51M/4G4/oCCzuAs=; b=Tm7wFTvpGpBben8q
	bNfzRDQ+4+9K2WCsLWHBUxUj5gT8C4bmTOffBKsAA6EKU5+HAWaPD9WSseS3uCF8
	pOdWVLmVHF5LiZgs8xERUKlCAdQ5WB4t6BMLQt6b699eJ6M7DKr+r4O1INxlRkbp
	Gng03dyUNQiMKDyMd/qg95/hXsvYOQN8RPDqtciNC9f71KUvCZD1x2s5albxfaIt
	ds17HHQd7S8yT3kdIE7eaMGGxDyvAlz08ZiWjalaXqdWh2tH99jjXLQShUNsd8wY
	Jl85rd+mhsuwuXtc4lFJ29HakO2OCv+VTA1KYffJNvEu0ygC2gNCEoyfePATXnOg
	nY9+Gw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw31e1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 12:58:58 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5476f5bd009so3367891cf.3
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 04:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796993937; x=1797598737; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RW1d+8Y2G3lohySXRh4CB4lYYCXf51M/4G4/oCCzuAs=;
        b=bd3ECXOyXFPl/KFdCaAXRYdp+IghrC/s/4yxnnVCC6/TYC/2FK8sFxklsZQKgslUdh
         baOwlFVUvbTBmPariM1AMotLhm0R5752P09olttPsO3CgqAp8uwSd0zM3sZ3H9MegvcM
         MI+8aAslyz6acIOJNagcVNZ3VJ++9ltPdDjPUEjX3x/FiAOAClExLLr79Org0TUOqPf+
         jHKiPhm6+sZOIR5V3jx7bJwX939+SKUgy9pFY8gpKV17BwhszsgtdOM9kM+cCJcZIAff
         3P0/Xvf3yQxAeMP1pRmOlfnzKek4jsKIyux5D/I4vFuwHCst2bDfwgz1hSYlFeEPLwyX
         nOEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993937; x=1797598737;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RW1d+8Y2G3lohySXRh4CB4lYYCXf51M/4G4/oCCzuAs=;
        b=1QXwjMx7v8ds8iRiPvT1wVjhzwgtaWDyFPCWK47evzOr7zpe3K8je3t1Nmvh+XZuuz
         gksSsuZy272uSkeMuy31j91VxkwbZJVLxhZ1Gpw6v61/3ZLBCgf1mEx7P41ub9pjqbYM
         xhHtnW70MhiG6N0LfwDhBjIC7HIdAs0st654n/eMwPKdOrgoZJQ/Rtn6GMheAmIHqUwG
         zpGmtGAEU2HYrz3Boete45MwoNBLMwdxSik91/8lmH5rOt82qRcT4lZhiFY4ClTVOGKJ
         8iGSnEOxZQ7CrlZWpS4/EDZRjjRyOosm62tRE4z2UA0xE8rVIPsiiITrWfEYHDR3IW0G
         /Wcg==
X-Forwarded-Encrypted: i=1; AL+hErHISQdbp0ygNCmPhmXMCdjUFwKT9TUGP1JH4ZZWRDsx5sLxXiTDeIrwOt3FjwxUdo2jzxqEs5MAtlE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8x2sQwLPqbXlxflqgv7j66RjmaMweZplW2NiIW77+r7JPjnkch
	zC/I5MaMa8vohiMgQkVjsdidqUsRDIMDG/xqMxaCrgAgS56f3OvsCiVeWOx1dh0N/wmV2zUACrk
	Am3wd4rbqmLxzogyqrnkRRvkFt+5qyQfzIqafgktWK4IVSlXZ+o+13geSpqKZlA0=
X-Gm-Gg: AZFdTZdOoIemiP3IaKoosrSP0QDB9ogQGpCVBEg7RVpSMtEjYRHhTe6E6o/H+jI1jHS
	6ZoaCrvDvO3N+QTJahMoMvboSW9fSO0DAVUl/G9E/Y2ObLN2CBEeU2JUWg/HCAz1RHo398bj5Kr
	tJ515yxGJmWgdZlJCDIJ6+CxTTgi30k+ofMy6/E8LmgFsxyoi2sfl/ouN0riIQTdnMBJTW9lllq
	AGc9x5rrJsdAe0tkqx6K9UsUbMKMooi0+ipKJuTJVube9asFTpiNQsobThqDmoKLZbHjz/9Nt/T
	0csoCXtIrYrn/SzHjCJx1go4JYLflNu77QndhEpEOZwsUN6J8rFV6lfn50+1au5MnUR1xilfxGL
	jnMl4BMs0wQsQ3XQei1a2TaMFnAjTo1QSIAMqpkDcW6568U066Sgb8j04TGSEQqDmfuEAa9Q=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr14878401cf.1.1796993937116;
        Fri, 11 Dec 2026 04:58:57 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr14877791cf.1.1796993936442;
        Fri, 11 Dec 2026 04:58:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bbff8csm77800266b.67.2026.12.11.04.58.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:58:55 -0800 (PST)
Message-ID: <29a3f090-14e5-4018-bb3e-2256d3e8fb5c@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 13:58:51 +0100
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
Subject: Re: [PATCH v2 2/9] clk: qcom: gcc-glymur: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfXz9cILJKSNnio
 u6ifl61CBmVO4qOVXSY/qleqOvZwAskTa2+v0Pd7dfz0wp/azTo7VEV0L6NTAMlyK1rXOftIMVM
 AOUJ1qEDdRYM0MHyV1YtD0eLUZhdIAIzprtZIjOJz5aIJ/9SBdZ+eVgOONLcxoPliramE+nR6EG
 o5ZfjtTipgBlUjcOJi/9V0Wcf+k/z42xTWxZN3ZhmYmyxjiuSCS7keIaKJB7h9EuUhzXytWVG3e
 44w77X+RQ6QvTHJN6/lEb/AQKUWcBMwh1BUYymOO+v80X/AeTBNJamu69xRIWjk1dPMGoeNWM6I
 Vd+Kum2HTUdo7ydUJ0OJ1YCLud5t23txTxQPcJxWGHKVqT7k4sEWuTQAEQ4ifMaidmRH3e6vTF7
 2K4qaDo2XiaR6tL8zNSNxBynLh4ku4GVPpm/yrOtV2BHAlNIprYL6TeJt/2/ApAXHcb76VGdwLc
 yxKCqYUBYOX7O3W2klQ==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bf392 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=0_xSzOOGBmS0dUOJiU8A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: kXqW111iBFNFYGknPFTBjF5Gb50sh87_
X-Proofpoint-GUID: kXqW111iBFNFYGknPFTBjF5Gb50sh87_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX2U6OkzMEoecV
 myo0HwZurPTiiDDPtxBcyRbb4Gzz8TyA6NDnONDgBihAYbrA6lmgsGPvWMSAokYcVhn9q3e5Ayq
 /Yjyf7Vq8gegthZN8bECMUSZ7JUyTvg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 12/8/26 4:45 AM, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases. Also drop
> the PWRSTS_RET_ON flag for USB GDSC's.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---

Please fix this for all affected SoCs, perhaps at once

I believe this concerns the GDSCs that are in front of any
autonomous-mode-capable QMP PHYs (which is not necessarily
separate from the associated controller GDSC on all,
particularly older platforms) - so perhaps MSM8994 and
anything newer (or 20nm and lower), it seems

It also seems like the UFS PHY has a similar low-power mode
("hibernate", perhaps the same hibern8 that the UFS driver
refers to?), although 14nm docs claim that anything that's
not msm8996 should be able to retain state just fine as they
hang off of MX..

I think the story rhymes for all PCIe PHYs that can do L1ss

I'm not sure about the tunneled ports and I think USB4 GDSCs
aren't covered by this usecase

Konrad
