Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343024;
	b=qxZDKBIk4T3oKJIrgLah1YyTovrBvPR9Wwtv+DqomXt1MW8Nn3EA7D5Mc+zA2NVaaVvB
	 TCDo0aNqmZsmkmKhVRNp1RmaXVYDMza2L46wrEMdkf8U/EWEEV6cCD21hhJ/Y7r5wkpi9
	 cCM8M9cuNIrUZa0DEkVEoNz5EbsKn0tRlEF43HGNs7oTARehG4/woGrFFiT4pGIy/pLAA
	 jSOM6P4QeZfLBA5Vg8VOFXQzTAIaw9TVqTg62H80N6tdhbiH9zdt2laQchSALPWu1Jk0i
	 jwM0WfpwHZ5+w9Ha3gBmONoCy3nStnN0uDHBKZGAhqHZ7ewy+9pBUazLovS6g9Sq7+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343024;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hRnSpjkpO590/vblYXb9/z4ditRyAsnQvkCRtwVEELs=;
	b=WrPY8aIQz/dpYCZe0pWl5otRoOua/KXtkkFYsDPZg43lrGt98WK7sz9fiFOH5+nxNhVf
	 RmsaFU7rjjCio9Wq06S6tAkblb+2lBQgmlZgcqB+L0rbda2f24QKFU1I9jbitugLV3vp7
	 qVgvN6sVcZFYPsuaQPfCZskwomReLb/7c20hzNIUlVgvGew1VWwyFs4TxDsxX+vr1hgR5
	 6zrDZn/GkjPmzJta9peIBhSMevQ1DAU0prWFl7QAoJnT7Zb9Ki7rFAzxfNZ+vNFytKHvc
	 nU2UhBb+q1pKv8oCZwfQUIOWChUIrpZjZCYyzW9Y0TIn+PGb8BU3oNFo9maQieic9PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JGiYAxeU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GUYhqqxB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5503606A31D
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5503606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JGiYAxeU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GUYhqqxB
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD14F13191533
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:57:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hRnSpjkpO590/vblYXb9/z4ditRyAsnQvkCRtwVEELs=; b=JGiYAxeUSTcUD2Lz
	ep1kWjyn+0OWe9F09ZZCnynHdC3VwHSuWfcWgcI6+LdR1lXefFgBMdNRw32+/ks5
	ghqUCm5iirc8cI2AKFh6pBSDXH3kwJY4MJUCPg7M7uyTx72NWi8VSRwjT3Njrbo1
	IIvNt6HsOBToK+HpsPTEzwGNFC7VYlDo03z1YjPHjmhPPXnjs0L7u9G7OjOpu8Ip
	nhP34LW/Rm0pYHx1YoMEKLgHG6RFrNAKVvnKapnE1dyBcyM6AEkagHUsEUmswZZ3
	cduvQW9CDN2No/u07cJP1A+XGN+bzgeY/yRcOCv7U0DXCHKAzqJXdwcQBhQ7mPCk
	tOW7TA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1phe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:57:03 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5360b8cf8f5so1524611cf.3
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 05:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343022; x=1797947822; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hRnSpjkpO590/vblYXb9/z4ditRyAsnQvkCRtwVEELs=;
        b=GUYhqqxB+TyUvBTqG9/RO4FfFhSjR2T9v3sjUye7fgfirqHGZTNGMaBIoeYYq0m8uh
         9n0q5RN+V2gkmAp36q8O6WmpRASrNKIbpYxtAyqhBU4gZFXRu+Kzw+sPy6D8DEei8xcB
         9BxgIbH2TApkwyKGe/BArojO+Hnq8+sGIWHiKvouJCfX61Mh5Cr4ELRhyBIxqJfmBg3/
         1rwJT73wYC9w47nnj1rDMamdLFH7rCr+8PZBR+3lowkZ56xaezGQgTnEbZrm8gOnLC2K
         T850xfavs4JuB+ogBRYpFzMZZYthAujl4lf3/4XsT5x6wIkglOZNRAx34L9vLOs9fU3v
         54Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343022; x=1797947822;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hRnSpjkpO590/vblYXb9/z4ditRyAsnQvkCRtwVEELs=;
        b=cB5ih7Khail3V9dx87VEpcgyIlvZAWHSUTRuMS6CvISEJ4nthdqXdZwuOK2iyXKih+
         zSxuZ6qNw40J7nollrPipXEsfqyWcjTI19YuMm5XD7S4AXhVCY2bf6ou4+guMQOotoJ/
         6P1KhzchR7incqpF/lrxQAiV68zlAoxxBjMPdoiFQQq0cDHoQp/V5H2KKNouCCOo1mQ1
         Nvl6E0T2lxoVHzwaefKEcYqKP9rdWOgZ1QqX59vXpeyiUIgRhDK4gwHO9JyITZ95cNXA
         qng6rL75JAb+sSkGWOkAf7sTjMEovKBxJQe1UMWtPRPvVq7FJJcnvu0Q0DZ8h9yeVrPh
         EXDA==
X-Forwarded-Encrypted: i=1; AL+hErEXGtrc9tlowmjQbmPierOwBKKrwub/bc1kMzykeaYaEEctFLVmfLKjsswxI4WRHhKd4SUSp4t/iRc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuuUpBsVwchlRrLOB7uu14XxYgcfUB4atS54RzMiqZo6SbLEXx
	Y7sLuy+HZTumu9QUUzOOp4Hlwe4Cylh7AyLe6h+cmuzsoG/EdLwp6I7SvWf58heL1FYP0pIf+zA
	9UfY6LHM0zRX8PTl2dfHlE/qXjTuUkOBPuL+6aaMa2BdMi0XxKrS4kY0OxCC4KBs=
X-Gm-Gg: AZFdTZfJBSIshN6TRd1YaW9ptmJol+SRln331HbeuL1iW9iQkW09lU6i222whTMXz2R
	ZDB5QCU/pXcFhYHsj3WR7AcBKyWq3T7Za+SxJm+p8Gu3JXz1RghWC6sAxLkuev33nam5zVRjCHD
	/A26lbiz7zDc3Ube6gxQLpNT2F2W8YsXjc6GaaA+tcC2ZixLUlukIYzdI4b75FWMlNBG72Y5tl8
	EdmwuRWH5MxzHHMYrDoKUelZfBy/YAgYkBeiR/BeMxB8m6zPsfkK8gGqkGAtS8cIihXscrkyW6e
	s3J6FVESqheJR/PacN4/kL+3KI0HF/UXrTx37cEc9LmjvfLMGRucoU3foqemDGD6/c8L4im6+jy
	eJqqw4AanpwATqgoI/3x5wpPVri5W2Tri8Kgb0FKoLfDV8hGouC/w0INSGANB4M2ROs6gzAE=
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr36556771cf.2.1797343022177;
        Tue, 15 Dec 2026 05:57:02 -0800 (PST)
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr36556111cf.2.1797343021710;
        Tue, 15 Dec 2026 05:57:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ed80sm64907766b.40.2026.12.15.05.56.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:57:00 -0800 (PST)
Message-ID: <f8fe91ae-45a9-423c-9c4e-ab00357d5a6b@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:56:56 +0100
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
Subject: Re: [PATCH v2 03/17] drm/msm/a8xx: Fix crash with devcoredump on Hawi
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-3-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-3-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX1gi51s0o0BxE
 0huhwr+ehzul4RVEtPSdNYIuNZnpgLP7gv95aShNgenRNMy3d2SklvblBPnNE2K8SQqDUZDft3a
 COMq4h8Q/FNs0Srd9z4hyCuQsbIH0TY=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21472f cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=j7bSIOAXblkTJh34fMgA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: n3IvdpJmyQIUv8nvZ9Z0xI-hE-Bb9Vtn
X-Proofpoint-GUID: n3IvdpJmyQIUv8nvZ9Z0xI-hE-Bb9Vtn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX6hUrtaBO7dh/
 pgKVRANseT0ZdqpmlFAP/qcDdqE7WTok+F+Oxl+aF+92lmUZ+wT+x0kES9XIymxNnrGOV9gIgao
 Mfxe8acljsAOPosXdjBxL/E9tE0WEZytRl3OseCGGt1WdfdqZjzASa2hnNxM5blCGsr62emNu2s
 MsRCoJ8wuS/rC7FTRVyCgsIr2Z7wCI8D8PVtu+AKkN8kSWnr3PWMk9lhKEKkemLdwT5WXsoTgkA
 o3wbLGItrxd4UOJjgdwtFolUn6ghCv11lapcRFp9VGsv9ciWHgX41AWCeG9soEx5vlSmUyHvR6D
 qmzRAMfcWF8eBM8Xy9yKVab0wqsh+zXyncZBzkiTMekD96Lp72VYzMTrzoHiV7gLEeoEKNoCm/9
 eLiaHwxaluApOykAFAkCkivTYssYKEUcIlu9keUFTJHRUnF0Ei21Q6wiyt4GFrhFut0nSK2uAdn
 OW7R9uXV7Jikn+9OYVQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> On Hawi, devcoredump capture reads GMU CX registers 0x20415 and
> 0x20416 (byte addresses 0x3d81054 and 0x3d81058). These registers
> are inaccessible to the kernel, so the reads cause a synchronous
> external abort.
> 
> Remove this range from hawi_gmucx_registers and update its register
> count to avoid the faulting reads during capture.
> 
> Fixes: f3816c62a065 ("drm/msm/a8xx: Import generated headers")
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

I hope whatever generates this file was taught that fact?

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
