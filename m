Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479823;
	b=XALiEk4THP6SPmTGQfR8phQCZCgcO6iA8W8kjxazkUILoB4yiNwprojtT+tLF2x32R1Z
	 IS6vIZnzgRvQ1gXn7L514JxJhkJLqi/voNNRuuNnkcQ5IbhxqA+IwAnDfBHzLFQLPkiz7
	 QywfeLX+xfPVX5tWDdwDeEuFEWoUFbY4eLlLHrXW1Cztsmeo4p/2se9a+aCQyNEqlI1d5
	 +z8Ew1zaqFCUI+6u8ajG27LydRWqVPrXhuiPccj6udaZIdsFskCQoTIY0Z3fv1UDiRJg2
	 iXtpP6zqBgtnoZz/bDbx7klE63dQPmJmfebBZHTkzBBnLY35cHWyoPby9gugc96KnAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479823;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NBTjVxnGBWzsUzTcAu3fwR7Z5FEhBxoKJY7MI0M/uBU=;
	b=tjXlvHUTzGR5wDJd1POd9B1Ser88wS4Ycoj43ULom6U+AmU907esTImfwjqeJLeMXY6x
	 XT5tVuJqyTwsLzqamecSFQBRo+T2ROoDlZDvsu3Jle53X2EN6SNVvtQEKw7CHrdvF7pp5
	 jwjzqjKM5rs91ESm4w8KZBkllmPpJEOGvFlGc/NWeX7z4R15FnQb4si+360m6T8riorcD
	 IO/BuwztAkoiTirs9yzbGtXH5lJ6aMRnIDqjzusQJB6ku/9tSaIR2du26bgVaLyH0yih4
	 pp2vmahg3LmXL1m4FPQgLjxrZKWpvs1YEvWKNsy70CtuwgFyH5qRNQL9ZApyKWF+/ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HBm5T78x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cHEylAUw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A5C606A31D
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A5C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HBm5T78x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cHEylAUw
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b25m264324
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:57:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NBTjVxnGBWzsUzTcAu3fwR7Z5FEhBxoKJY7MI0M/uBU=; b=HBm5T78xvlH4bzVr
	ghgEe9oeZI36SxlIOuPfV2ymSMz2uf2jPEgSLABHvl3sDzDQA0AsWvv3YyiT5iOK
	dyIJFcYVF23TZ10RM06OfHLY0ysg4GZmH+g1MkMrgJwyY0j5bnxVPrRBRtf2Vl2g
	J2id4aXWjAKJGBVUD8655akdcd/5LrRcmD6zXfVN6lRhPPuZX5lQTRkHDoFxT2Lk
	DTz4AJW204dw/Dgmt0ambocBijqt5Uw6cygj7rPEA66tVlHY48E0QD7OgKc/pYMy
	2qsNpPFhYnbj52cO72BuHjUXYCpoCi5bMMccAoU+Wp4ZHnQ65QAUsybAFT0L82N1
	dWRRnQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cu37e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:57:02 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0f756c8d0so267378b3a.0
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 19:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479822; x=1798084622; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NBTjVxnGBWzsUzTcAu3fwR7Z5FEhBxoKJY7MI0M/uBU=;
        b=cHEylAUwhuQfVzF5ig/b9+RM8Tf1sjKcdC1G4rwslRVKZBqtu8EOpeVdbQwVwkBSOZ
         gyUpTFfoiCGhbpdtk7koaDxkDLXkatkAVbQevuo09r1vnY0SVWMbb+GAMAYjIsH6Kxj3
         vVD2a1fxNV32BlLhyXCI/IGuYifzz/3Zu43fAb37WgaUVsMb0ZqUCSHo53vidvbi5jZe
         1+Dtyjo3dx2M1hLHgsnJstcwBzQ2dGpSIk82q4SdFnql2zx439Fy6UbTDdwwVWx0AnoG
         iCZh0K57lEQ2nKrpdpi6qE6HjlWF7jEf8v+GhhueElyg38W3IwZ22BZlTXSKoRcHRa2L
         /ABg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479822; x=1798084622;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NBTjVxnGBWzsUzTcAu3fwR7Z5FEhBxoKJY7MI0M/uBU=;
        b=b4YQo9Su4YO9jPy8MfoiawLNXjr5OHw0nICvTFA1TfsClBfPMsinVdBTdRa/2TH/mA
         dUKfHIFCwNULZ+WadFJmi6F61II5txQOQV5PC7as65/ogy0GO1aGEJC4qEr91L8ZdsAD
         5JrkEDm6E9jIAunGNEoybF6MDtdHty0m5wzKUfzaa6LOpyvsfwtpfJEUui0SzBOUqidN
         EhYeyzfL5ytw7Y2jUvhDOwvKopZNj8SiYvnaxnEeZyvDV1NyDDMyPx+FibyBRLGUiax4
         n14zuAreoOzm2qVjq777KH15zv2NSoeMm2Rgu1hr3hnAKcqpd2P+9nwCj8vu3emEi573
         gYJw==
X-Forwarded-Encrypted: i=1; AL+hErH6ABlz+8Bq6XYnSEY6s0DHvAo0YMbehcny/VNd8wk7nY5dHi4HCrdAws9gzchJLEmO2ACjV2kyaSU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGb6vt2/1b2FVM637P8hEi60yyIGST5+12zzKnYnZJdwZsjvUBc
	ko+77pnyFDIqak92wT6oQkPggCPUHTz4MHBbxWKJpv+1+13C6FLHZMyaax/LTovFuyQFbNd8qTK
	STKE1IA1fgCR0HMRPUUiKZ/8mcOS7Hpr6YBeABCwV9O9usTRE1fQOsVZCn5X9tUE=
X-Gm-Gg: AZFdTZepo8czL7hnOobghkOKwIOwm1Zj8SuqV78nMCfOLXaM7O4tig5YbaP7ymm7A90
	SglXIfrVVZ9paogCgMFOTV8xRBbwRjP095J4whdznuU+HTD7MR35jOPSZ+u6I81IaIOTNaCpOcD
	rG0kJH2D6KkJjD5gVfI5hubFycnbq4DUe5g3tsHPDlw2A+vD/GEzC1wfdX7X3/+tqQnWATA0stC
	5uwssm8Y7A3ugsplM5zUEIVoh9B+i4gKw+cqtpko/X+f3PaFa5r34GL2vjNc8sG9vgDwY5Tzyy3
	bQw65FqAU5JepCl9oPKWJe7/UKWKoSRr6VaT8Qusji7v4kNkkzZkWb+zSBR13BixFspPqXEB340
	0ywfAofHzl5Y5f0G3K4XMYLG7+g9/dROhQb4se7PFAp5P3MHj0Q1AxDwcvZ1F6j7nTWWUVjoHvZ
	W/bWYgoXLj
X-Received: by 2002:a05:6a00:1996:b0:8dc:85d4:566 with SMTP id d2e1a72fcca58-8f21141f768mr248581b3a.15.1797479822119;
        Wed, 16 Dec 2026 19:57:02 -0800 (PST)
X-Received: by 2002:a05:6a00:1996:b0:8dc:85d4:566 with SMTP id d2e1a72fcca58-8f21141f768mr248569b3a.15.1797479821666;
        Wed, 16 Dec 2026 19:57:01 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.56.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:57:01 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:09 +0530
Subject: [PATCH 07/12] dt-bindings: clock: qcom: Add Seca graphics GX power
 domain controller
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-seca_clocks-v1-7-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
In-Reply-To: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b235d8e cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=hT7VRaO1qRQS3xTvMFYA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfXxTFiMdNXQlrJ
 WUS4qYRk9d499YiUDnBL24P0UEMOoQdEDipbiAnIBRAORdJmobaJuy5hvjHPhmZTYXIHEEAYM40
 MAFhuAaMx3fWpcARnleXh6DO1KeMc+k=
X-Proofpoint-ORIG-GUID: dMQ4JVTGprWA-E8thDlfl6GWyHkKmicN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX0NP4IOujlbro
 XVwQ8G5n4RE9+AYtfsj+9EBsMDfCdjSePIxRgjRPlkQRaBzQ2LLNVxOP23lAkPXiDzUvjLl96EN
 Vm7+7pBTXH8TPgPO3vRsEmwjER+OJF90+3nw+Ub80LXCVc2S38lJbh/1Mc459Y3jxasm+1JRcGf
 +M2290njf0gl3bKqvZL/SLcRFwcfOUlPDIVG7Q5rujKvHsAKDq7LbKSaa9qcMcFm1n02UWRtJdP
 OK6u0EIu+tticnw5Sxq/lji2AKLbxbuG3ypZlTge2tAQhxlLBjnoFe6GO7k4KfH+SnU1JFJBwIv
 aWMyxdblTWmUhYUy5QrwxtA/o7pQLynFP7LbHfDru/S7+kl+iFMcamKTEG8/wUcknrwZTwBy+ie
 8mqez4xfKcsyoFddNQys5A7o+/L+nc11+AllqZ2e2c5tbSx4NU4ALfHTz0sNACxw7x291sbZXNd
 KdtvnuvDu76q3anEUgQ==
X-Proofpoint-GUID: dMQ4JVTGprWA-E8thDlfl6GWyHkKmicN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170015

Add the compatible for the graphics GX power domain controller
(GXCLKCTL) found on the Qualcomm Seca SoC. Seca is register
compatible with the Kaanapali GX power domain controller, so document
it under the shared binding.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml b/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
index 94f84d5294c6df8d8c7ac28c26a89a27ad1b8ebb..29e018a9ec04a38d6944396f3c03dfeebf44ced1 100644
--- a/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
@@ -24,6 +24,7 @@ properties:
       - enum:
           - qcom,glymur-gxclkctl
           - qcom,kaanapali-gxclkctl
+          - qcom,seca-gxclkctl
           - qcom,sm8750-gxclkctl
       - items:
           - enum:

-- 
2.34.1

