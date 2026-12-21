Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853124;
	b=2NS63Wuqqfyk1cTDeHcbeMrp6i82XiJywtOwTURKIvfauoWth6duBzvpwjSYfxqclx9d
	 ezdaB9DTyDR0I9LxqmUtRa64cCtYDCcPPcTK+rRxTbuK5Pp+jVFCgVgEI5lz9b7hO02P2
	 VOmcAJLwcz0+4H2tLHOyYeUx/MuVucy8XlyEjkDkx5tClvNWmPAwkiG0jL6WRwsBLbyIL
	 ZcexeGOqb0FmiY4U44jGRYiYbjGsSLb7z6ihWqhWTQngG9gmPYBQGthXciES9VZGElBTu
	 sUhpndpD9EqREZhwcz7a6qQRf0Ko3TOjXvXrRPl63x4InqMzlKby08BHP9UznlfQVrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853124;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WPNJAVrgH225saFcSoOHmYpFoM9rWbMGQ8F8g/89Nek=;
	b=eGH2v5U6cIb0ptI1+g/PW/nnbWvVGAMBtlrPTRbn1kv07rRqJsMslhDQqzhqJz4oLp9D
	 dXEImBRwZQFRNRDcIJd7DMByJKZIB6tw7BTle6RB1+2pOMCpCU9G9Xz5tw4NAdMYNRCIV
	 0C30hBw0W1WnoQhCjAxF79ZnRSF42ap5VVbLI0G9hnbAKl3R1JYiMWw/u0izS3yBznxQK
	 CxHFZKW9EzqapAsn5vr8z9bhQV8RpSQCzA40ypOhXNerYM9jgW5AVPnqkXXe1V/Osytx3
	 8NlKV1JgCFfEWWAsOy5y5phNfT3R4/Ia7cs0/lMTg1jtdoe4aEiTo4JjdpfxY09Qreg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PcKKjfNJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VqRrPnt6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D632A606A334
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 11:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D632A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PcKKjfNJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VqRrPnt6
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVDeX4068224
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 11:38:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WPNJAVrgH225saFcSoOHmYpFoM9rWbMGQ8F8g/89Nek=; b=PcKKjfNJBATUE4bb
	npJ2HLktIO9R/CE5TdUjFll/M8z6pM0Ion4bYOOeMqs48nOGorMrE+0TSvQdqqQD
	DQ4rAvXjQTsa48PrNs6AAyGCVaRZSnLQKy4yZu60noAG3j1hk9M/LicEem4Bv2HS
	jVs3PRJU+TXFnotoyYJSdjN6vJVcDUZV0pT/a1wkabihd4/480i3ovSNZDuLSrpt
	lWJw/yrU/V9yhOgF3TU6bkPq/1ntZdWhfthP9Xe1rKc18wQm0yboib44B/KBub93
	gbDHCgLsPPpNlYHXimY5gDsRu+HgUW0xZPYXFI90lIFv+818JF2GURw+D893VqsD
	W0K5hw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6s56a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 11:38:42 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-560753501cdso2553871cf.0
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 03:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797853122; x=1798457922; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WPNJAVrgH225saFcSoOHmYpFoM9rWbMGQ8F8g/89Nek=;
        b=VqRrPnt6Ltxy27fETabb9lANXVdliMwGCHT2E8eJOD7XzgfMpVWTjzliXp+wWk+gBh
         d6eafDC4n43mGY+2cPFnHI2M5BwPRKH/60d8xoGKZn6EFAFUYECAU0c/LC2eVn7jMddv
         iRQcY9WJ+Lo/tOVcoJR2zUWtd3S16APwweN0xkydiE/R5YPKX8Z6yZY0a1d4FULPAagm
         tMfdHnqUkO6gwr0XrcqDodNGnnbDV1aXP1RYWICRclmfxGZIAYKZHMxaLjzinnkfcLaO
         VYLNluiUeupMSe8Is+0wAGDmT/B5y34vcljNhRzn1DL9hcznuPJOA/pot8kP9DqtMJZ1
         yegw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797853122; x=1798457922;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WPNJAVrgH225saFcSoOHmYpFoM9rWbMGQ8F8g/89Nek=;
        b=ujbdJbvAoPvS2A5zs9/O/0mCTBHTgvsQKD8CGF6ZOY2spIflZR2D2MjrFTO8fqcdza
         mwhVG3uApD4lWG75gDAnz5cygJ1fY2casiLQjr9ReZs0IS2P1cNdmRYw1TTGRO6BAI0F
         MNRzD/tS+tuqX+hyjAEPqB4F/VvkYqHgMo4MdbsT20ublsft4Y7r9xr1G6Hi6/XbaI9+
         /c73Pvypaho5KVpj5NNpujmBv+xDwrxsbnsEaimlDIsz4X9Vjx+f3yE0NMeT/sQOUUkM
         RQBZnnWPYa6j+hMBi322d9ItYJOJ7HFHudMqTsQXALXvAVZGuoe+E04z+ffb21awoyzJ
         1SRw==
X-Forwarded-Encrypted: i=1; AL+hErHsjmoWvLgvUSrIVRJf71QPK7j2Ka2hb1F4IK146D2j+vummCvOmdOqMcShjsskweY7JWkNipqFYdI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbXMreEzMovv80hceaRZbWotX1r62LxeHbQughLxgH0I6Ge4S8
	pC4A00ymLcanZwdpew7E9lEjLfI6Ie2YBzt7gBj5Ei4+uGajqcdIw1WPHVR86vgSPvVIo0Gj3gq
	iToeufxH2tOTTf843LXobWvNLLH4H+voZCRsXlzutS6MzCX73Mhqc7UGGvgNJyDA=
X-Gm-Gg: AZFdTZdaU0MGFQtkIpmqLdWliKSgOF3L5T6dag+sENxWsQ2Cn4UXf0trDPdHrXmYj8A
	ouanaTli7yzvKPsJky3PEVU0hG+5hpvI+VGWo3u/FnEA9whoVDG/kUvPl4c3IKwjxIftqqyBkGp
	0FCuVZMwqqImr8e0RRq0B0JEEBf0j4QpVeEdMlEP/M67T6SOZ6BQPxN70yCtEfkZSoTOwMnXJ4I
	NBOWkZgq2Zcl1ef146cNyEM0+zDWK/R9swctc8HErAik88fr78XcQCh1K8zyhnQCM3halOI/Zgz
	cNcGOpRkXUx5ToYj/5fP+VFleJDfupkIHpn16pqv2yc02RDvKwcY65y/dQuRkEAH+TNxjSCn0uA
	7RLdW5JWJVYnSEI6y49PJ6RwJ+Qhygvkev0yiWFiY0hJzm+gJTth9L7MvGNE5iOdANixGIszIjk
	/4oAm8lg==
X-Received: by 2002:a05:622a:4259:b0:560:7c8b:23a5 with SMTP id d75a77b69052e-5607c8b252fmr56884731cf.5.1797853121849;
        Mon, 21 Dec 2026 03:38:41 -0800 (PST)
X-Received: by 2002:a05:622a:4259:b0:560:7c8b:23a5 with SMTP id d75a77b69052e-5607c8b252fmr56884281cf.5.1797853121293;
        Mon, 21 Dec 2026 03:38:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3168sm166228866b.35.2026.12.21.03.38.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:38:40 -0800 (PST)
Message-ID: <7d0776b0-a40d-480a-8df7-d233b7b9e399@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:38:37 +0100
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
Subject: Re: [PATCH v2 2/5] clk: qcom: Add Global Clock controller (GCC)
 driver for Camano
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
 <20261218-camano-clk-v2-2-7c392a88448d@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-camano-clk-v2-2-7c392a88448d@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX662zdajtSAsz
 vIzjReV+258V1HtlJJrwoVEXzSBL6uHiIYuKXsYlym5AYOULeQ+d10qRHhvt05QlgryfgycHeKL
 X30YbyluahaL09q9rSiRQaQ4eWK6sSk=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b290fc2 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=xnrgZaW6P_KsM2KU5EUA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: jD3WuVSKuvww0_3XE9sT5IH_BMjvupq-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX3kQlPFIQ2iEx
 7Fq1f9YY1DkIbl1zp2rPgFsg4C1XjqefwvY38fREtUcSCJNudVFV5hcctLDoc7Bq1TFlEoqHKRg
 /jLrEcIQmekoE5GoGRdpV0Nz0RQYmq7KG7N8iJ/v81yILU/QdZP3zU0W9SuGG6cdD/KM2+XEbBu
 YObH2gRvdm19FUADvPAQ4R9OpShg+GjcUAAyBxTku++z0n9oHo9CNOc6nnxI9mIEiX6TQkyfjEg
 XQ0myrObe+yMtD/9HiqAJqnIi9PzAkvIncJBalIKlg8xJB8eJn5+zmCpFWYgWHjtMD/AUmSxt4t
 9n/9H8EhKylIMgCUDTW/UI4z7Nn/9KfT2tlGcuPh6kPqGmySLQUNGX8Tgbx4ctQfK33F7ABLufh
 amyMBCGbyo4G67PTAoeQfkgKpl0+vMZN6DXeRITfn//fVMP9eeha8w1a6dgjDp0eisobpznkmKj
 HabfQA67bAlPBGh4hVA==
X-Proofpoint-GUID: jD3WuVSKuvww0_3XE9sT5IH_BMjvupq-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210029

On 12/18/26 9:43 AM, Aditya Choudhury wrote:
> Add support for the global clock controller found on Camano (e.g. SM7550)
> based devices.
> 
> The PCIe GDSCs are not verified, as the only Camano device available for
> testing has no PCIe.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
