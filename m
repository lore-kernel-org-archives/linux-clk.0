Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196702;
	b=cTkBEP8RYjFJQcgjFYMKgtr6/C8wr7d4AYgXRbDbXKnJdFSF0pkeXolzsvtPyaWtWiva
	 08uuLCIOmB0JUh1MQYzMfJenak8xSfNq+9GvSltMczxihzZhV0u+c9Vsy0O8EzyRQ99sm
	 nfWE8iJz3rv10HswoHyws1kM5w+W3pjQACqFrY0OGcCc+CA4JCaJ3QdbT6b6ejqwhXmGT
	 KwfEbWrp4+BXn8GHf+5LHD4AEdCYbPqOtswOfQ1YGn0L6AArCh/JxTKyRcGv9hc3boke9
	 bmRzU0f5R5QMUBaSY4M+P2PPm9L+/z7RvJBwjwEcYPX5dNFcMagnL8y4hmrCjhzi7uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196702;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=48ehkpVtrBMI1jvzBL8a7QP6Knj9V/SLOwPaDKxdj4k=;
	b=sZOUxrUQ8HonvPz+VJBH4wkmzqppFV6siX10SIQv/OT4WjIdoK2nAhLSqkG2Yyjq1+uo
	 +uHapmrgZteBudzh6bot9Am9JpQsBsRZ6gaVOkfZBPgoyLogiGLunjeAe3BPHeeEwdtA5
	 vtO4wRPXegwkRoMZa56q64su/5J+bfRZqKuOT354Noc+ZJ6vffkgNwTI1jlpVZwV2WFO1
	 cGQk6IGHjfyQYE8lYuh2uPjInAqyjWxWr9UFANs8vVX1evpNyTKNnWKtQGnF/Abt5dDHH
	 A3f2jgVQLruuQrZvJKC/srDl3IJ0y5mEtaZIwXdKx14688tHBeuKjPlj5WkTETo43eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MfWbIhUf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=geSrx5PA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE0CE606A325
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 07:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE0CE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MfWbIhUf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=geSrx5PA
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pH3i3830013
	for <linux-clk@vger.kernel.org>; Wed, 2 Dec 2026 07:31:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	48ehkpVtrBMI1jvzBL8a7QP6Knj9V/SLOwPaDKxdj4k=; b=MfWbIhUfFm31MO4d
	/wiKjRJOHaxElCckqiweg64gLgpVmWiRRz2dX5geUvRrZHGg9NAXe1editLl6wen
	ts73iVRQMgw3nWAabz7opuAOqmKUO5fYRNaD+rUVkg7+CPydSEIBaW13T9uUtv4x
	aIlOMmg69jv0P86Fv1l6OXn1BK90EF4AU0re0n9sqwZyCFXVaLWfHZonIWRo01uK
	VnnAm2QXYcI5IfVxPwF+65TI7DoQRTWw3i6Am3d3+4GTj6tDcQyjEmSCZnbHWhyO
	KQgF00dvq+uMT5XXl9ztwEBmLOT0rDVeL+XhUFFjJ6Ykuq9MzkqfsKsYFDF6OePn
	tBujKA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9j9xf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 07:31:40 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso10896347a91.2
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 23:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796196700; x=1796801500; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=48ehkpVtrBMI1jvzBL8a7QP6Knj9V/SLOwPaDKxdj4k=;
        b=geSrx5PAwoHu73qj1nlCgOa+tzLyrpedv/sjJTRctRkrAiuWdsF/3ilOYURuHZOEVX
         6BJVkm4QLkTfCjJ5TdPffoL2E1hQkbzYxkz8Zc0exUmfLNE2bBLX4qLcDgvvTRIpuX3b
         7Ai2ivxudWcDzysuPS5IEpdssvOTq90K8f3BHMY6UXtRm8lTZ0lmDiCH9gRZyEs/TVmy
         XdBlbuG/9kQpeK0Nt/daHy4qgKTUlnjl2jKqyS8vUp8th7Zv56cuphw6yjeq3iZbnsO1
         YoO17vaJN2mc6FODmjw/A4E7bSjEvlJDkFN2jZDohP+zBwnzPzK7d9l8x/hlAq9rXyVS
         8jDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196700; x=1796801500;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=48ehkpVtrBMI1jvzBL8a7QP6Knj9V/SLOwPaDKxdj4k=;
        b=rE8YdI6H4ZbNcPr+chTdLGw6k0TCXH8R/NP3W8+dzgtugaiC32z5Yz03dBMDX+EBvh
         /yVRfDZhXuUd9UcM02HnFUBWbLH2Seg559VzpHC3ijTcoUCwDgRpqXbGgNGqV8HrRvTk
         r9VlApkHoZzkBZbs9DQZSWmTbivbVSpo5SfzaDvtRbSaLFnYGGZKR9gyZLer1/Lx8xRn
         UHlXY+mqW5VAHFHaj4dgFWU+qwj3PGNSWfM8hEWJ77NFLctDlTJrzaNy+sjBJGY6VzRU
         ZXcDax3LrpqUHwCOEmUXJAW/wdaPa6HCkd5I1KCFE/fhMdbLbmQberJn19FJ7fPr/Ilt
         34Fg==
X-Forwarded-Encrypted: i=1; AL+hErHwbygkVnp1qG3rT/JnPM3yrWFSSlYSU6IHc9uPaeZEkDdcFzHMO+C+TVI5GwARY/aFbt/7uLqPabw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/v9J6Od5gnqK3oLD7JFo49djvwqRlsU82gRQYzYl5Dkqbj4vrk
	g1bkUCmlK6uBSwrrv9WvMxNMqOyS/xdRZPogS/f8ldYhjn6s8Zx071LHZEN/4bz2Bs5meAXU0hT
	zfksYQMiUolwojjJgTPXPoDjKnjtUr0jGIHNwVS6ha5AVwJMjSvNB6LysuxiLkrA=
X-Gm-Gg: AZFdTZdLC/gx4D3EFZ8eiDcJozoSeg6rXm6JfvTGvBJPaGt5q6jLUhZfbFETmw0UpzT
	6vC6luVQnmJbAmhn2SUYSA+zT14f8mmTNreZjGq/kXT02zU74gVWUxGD4hxroC/VLGATRN6D2fF
	Yv3sEhl9Ac3JN2MoflGrAIwigVYDVbrPrZHzG176+VLCud+YECAAfsg60UKZ9fThUpNHzkhloJc
	6fPE7FmlxPCQbBLAzjP60TP6xam9ZpByW164FMp9JwRqfkv2HKMcpN0LQQmuASe15yY+7/5a+di
	nlpJK5ZWOG71m89cDHrAE6+L6b2CKbnd9t28Nv8OPCnFwyQ9uECOgvqSiGA1n8Y/qp1VZ+Q/sE4
	1dysxjkfMchzt7IUdq/ym/ZHQW/UFgskZgcwk/N7ISecT+Tp4he+D1sX6zvdnMgZ1ot0iy5HFmZ
	Q=
X-Received: by 2002:a17:90b:3d92:b0:3b3:b621:4026 with SMTP id 98e67ed59e1d1-3b41c55a4aemr39948066a91.0.1796196699560;
        Tue, 01 Dec 2026 23:31:39 -0800 (PST)
X-Received: by 2002:a17:90b:3d92:b0:3b3:b621:4026 with SMTP id 98e67ed59e1d1-3b41c55a4aemr39948037a91.0.1796196699085;
        Tue, 01 Dec 2026 23:31:39 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d639fdsm64401898a91.10.2026.12.01.23.31.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:31:38 -0800 (PST)
Message-ID: <2b4e34ea-96f3-432e-8296-21410d5cbee2@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:01:29 +0530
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
Subject: Re: [PATCH 3/8] clk: qcom: gcc-qcs615: Register set_hwmode_dev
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
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org
References: <20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com>
 <20261127-usb-pcie-gdsc-suspend-v1-3-485a08ffdc6f@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261127-usb-pcie-gdsc-suspend-v1-3-485a08ffdc6f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: C9a8zIrL6k26bTuReTg5ihmYrT6z1g9D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX/oYlJDGjSp3A
 BJZ3wLUXiVspXiLnb4QgZLJAXjH+PIal5zz79XJMS96OrFmhSnbK4dJaLKjMB8yPyF+gZBxbXft
 2PN5kbhEuiARZ3iLXNm64CQij9h/6hk=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fc95c cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: C9a8zIrL6k26bTuReTg5ihmYrT6z1g9D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfXwRdpbUJkfEaQ
 E7/paHVNyyXvpxLKBWiGbmkrlIz3gfujRcQGpgsc3cyBpHd3YJFhcOH7RN7XndjLNWTd7VbcGLo
 k5VKwUeoCKLAfj8t3OYJttkAP6zeVjMAvDc2VYgNa/QtTjAsrSr6i+Ff3f45A73qDL5lEgHLZwP
 yNAWkLkSk8kz9qwUBFUUkYsfnSxqDFlKYDUa5Xu5RUr+bfn5ZOnd1gPZQJ0mKKQBn+N/q/2EZfL
 U2EZ7rY5JCixPhjO/dXMskxZhN9cR5mqcrWJvtIn5ENDa6jLz8nwXp6sjJxGMSD+6oI/8uNVjQQ
 pRHeJfHOwsbTF1HYS2IKvuMood4w1rnNwIGF+0iLnUupUTjLwt63pv3Nbm09UR5hHJmK7Il/3RL
 G5S8Ndl8VfyyMfRM4/MjlXL+Nii3wBVhULs89mBwCrjq51mmQtWYlnnhB8OctivYRZdX88XoHOY
 BQrXVRUebi4fWhmVBDA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020029



On 11/27/2026 12:27 AM, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases.
> 
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gcc-qcs615.c | 3 +++
>  1 file changed, 3 insertions(+)

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>

-- 
Thanks,
Taniya Das

