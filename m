Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725452;
	b=KcxR07nZtgsr+ny78JOrqvTLVN/TtEHPFOftyhhBfGhbbbUyVvvutTbf7jnEy8NHO/Po
	 b9z7cz8XYXNNI7DGeQwlgRTeFtgw3Wd/tekP6AAeG4cjTYC2gucLwQbRxjE13nfhAKC/k
	 YzQ9SuA2EClfvwMqu02t+3yZsPdpz1hNcAd5J/lILcXHRfPKDXBQjvjsvPm71V/cdhExE
	 KwAJQd1tvslQNmOEh1kTDmyEB7ZnDZIGTe4b/fxdW9QkbcnX4FNBgVbDmL06VT8rndsVv
	 RqxD+YCjx6VsaoSIXt60Mho9+7ejHxka41U1413HChPgAVfx1zIf3hgUSDmcrvzX2YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725452;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AolSKR9mCLVyJ7mT6pd0MHWT05rPqhFXIU7ZBHmhtq4=;
	b=pYfbkg62kOR7GSdxexsIY5ATuKBEHfD2KhWImmOmDaxkpwIgN3gxUVj6u2pTu+z5JhMr
	 rl2m+d5CKIvxUB0PVztwjFxXVmMlCjfYJszEyDIIwX4SS43vz03GNYKKU5aeN3csE0r9+
	 eXzBzjN6axr/fu0Hc/WfHp7b6BE7pLf/QYSgqXqmydoiCfda2/KWhtSv5ZNsG4xpSdpE9
	 fzOkom9aiwGPi1+bG4KLjGBMkk4NGO6UNWc/n4lij5iXrDL6kM7vEbbCG++eoCpm5dwhI
	 tz1SvZ/LkPFU9WwRlmb+JOIYv1ALuhrDGVXHOPCol8rxdbE8uKsxD4uvPzzjLgTU3nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="jfZKx5H/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSmK2lSm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B15A9606A334
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 10:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B15A9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jfZKx5H/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSmK2lSm
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88R0rg2100394
	for <linux-clk@vger.kernel.org>; Tue, 8 Dec 2026 10:24:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=AolSKR9mCLVyJ7mT6pd0MHWT
	05rPqhFXIU7ZBHmhtq4=; b=jfZKx5H/3RkGI8fzf0bUA+EaIfXKL8bcGK9LDcvK
	SrId5DSS3vFHnIDjdwPOet28aBsj9y19Rk+hzaM2W/eU8VqhXXol4gMSBfXeiGWh
	1a4M0hCZZbdW+g7ODvz2l7oS9Mq6IyBmi1lSV+pQ1UzpWbe63+KJ8Or9LANsYaRa
	vrY3kmgSlKYYLuCTOgl0jD9Kp1Lu3bZ4rpr9rTOhL0VuHx3mSb4JJAhBhx62TNPr
	gG9dB+89Bu6bF3pAO0OgwY9zFg0GcxdYm/UztDpNmO7vb9EyMuw6oc993UWufRTL
	kaE87fd2DqiWnkfn34fnB1CEeL8UOhrvzAmfDl/x1CjG+A==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4gdw2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 10:24:11 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-98a829c43f3so881398241.1
        for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 02:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725450; x=1797330250; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AolSKR9mCLVyJ7mT6pd0MHWT05rPqhFXIU7ZBHmhtq4=;
        b=MSmK2lSmFHnzF94CTwx5V0pRALXW75LTVSi4K/37E9jH4PRfdjOxyV2QsIXfsKJTYK
         ZOBC12UuqydRUVAL+ZKvN7bI1+XS62dxqVEOJjr4D1zGUGoP38Lm0VQrzxZTKsXRG1fY
         GlvjIC3eUizp/+mkjyU2ZJQMyA4xhHh6SSFLMnU90pCEY9qnPQLBFxhNBvAR0qkGhKKO
         Q2Zt4t/hTXwQhQi+Nrr71PgrtQVUZIrhDbvAnxYMtuzJ0efOYvbUBqbUvlR/sp9/U/Cc
         FtpI6wJQfo2gY6huAo2eN25eotRBB3Mwl4V9ZAp9Zngk2qBEbHH0j3kzszbHPW1LqVIt
         igzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725450; x=1797330250;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AolSKR9mCLVyJ7mT6pd0MHWT05rPqhFXIU7ZBHmhtq4=;
        b=W6B6cAZgE/cwyqiW8dHeIQp2sEgDhdJTab6TKaJxQaPfesLeRIKJbISqOolPrtP2LI
         p431CPmVtMs+/PJHlKURblKUuq8hgDi1FEKoP/sdEsWD4Vm4hjlT4nOUU/NEOpqmlrA/
         LcqjNSEGpO8KqNEmkFko/PASF+yXJgXwC1WPlM3n2QP7JHegRtUa5+0nec9vqKrPyiD4
         NCXz+fS02pDZDzYvNEIcya9+BhPbre8mG0WDxND0GAgMWTO6czR1enD57yf6qsCDjIdc
         +1+lLP48CyuKt48h7X/eeE1941XyR9f9hT0XJr767jOffHAXtGjeadPn+1QuUNpUwt42
         RDKw==
X-Forwarded-Encrypted: i=1; AL+hErGUzCDKpNyP6Q0vc0bTX3gjZPz5iKcjuLYb6r6yMO11Ku5QgBAeXon73YVhwSXvXHfG941I4N4kO7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdrLGzRUTIixeTKQ/zzVEogPo5P52hDp9cthwlm/mi3S0NTADv
	WR8Ja+JAl70b7iLg6ZjfmuQMjobCzxOP/Rl3Lc65W2+KCRRdTvauwMBMWAk9riltWN1YPCldxIC
	fP9GXbl1aGd9B4t3BW949R+YhBkae/4YJHf4qozdyj3i67m7lG4wMWvpx4pdp7G0=
X-Gm-Gg: AZFdTZerUfUuqYZpumv0Epv2O4oMNhiuxDRKCwfUTIPkUDWSkhBITnrwJhEpugaHCIR
	dw+LmgcVPKXfCvs+eIv2VY+36hRZG8GUGbkbO7Mr6R1eXZTNOHaW09xIQt7i3CZ8vGdBy4KdTJh
	svA4gHKYAhe/D8H4e0rK+dUu+vpragB0HK5xVmcQoJbWH9WGLuBM+26yBkROQeTkzT09mzVoaHT
	B4hEkuLTLtO/JB10z+3jj4pY8nGBcMnLxORmqXiEoOA4JVeWjnFiS2bhiUKaR1kiDxypJyW97n4
	9azRcjXOVsvieoRkuY2atGNdHMMeMrzV7C8IanvN+Y2XMUAU923uT097z9Uzf5b27KGUMzWfU6G
	KTBBQLYfyTUyzxii0IUH+t8QRztF+cqH3V2L2OC/XC4fyOTKR2ZWeV6JSBmQbfQ==
X-Received: by 2002:a67:f597:0:b0:7db:f18:732f with SMTP id ada2fe7eead31-7db0f187659mr4811061137.35.1796725449852;
        Tue, 08 Dec 2026 02:24:09 -0800 (PST)
X-Received: by 2002:a67:f597:0:b0:7db:f18:732f with SMTP id ada2fe7eead31-7db0f187659mr4811039137.35.1796725449214;
        Tue, 08 Dec 2026 02:24:09 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm31406369f8f.59.2026.12.08.02.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:08 -0800 (PST)
Date: Tue, 8 Dec 2026 12:24:07 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: eliza: Add interconnects to
 camcc
Message-ID: <tz6imw3vtkb2bghqfjk4kd5jtemc4gxzkzz4amemhdkbddxzcp@osx2l32o2npp>
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
 <20261203-camcc-fix-v2-4-9c7616480ce9@oss.qualcomm.com>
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
In-Reply-To: <20261203-camcc-fix-v2-4-9c7616480ce9@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX6oZz9q/bSFtF
 auDaM5gx2tW1rYdshtSfA5k7nPcS6VH/EAc3o6T42B5O2UIxxjfh72luK480poXqiLcOA80Gtbb
 joV1vG1CebBMwWVtJ95u1CczrmS0hJw=
X-Proofpoint-ORIG-GUID: rO7RnCqvfuLTNqDlccH0AgbShLYfdohR
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b17dacb cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=e_6ESMNieJVN7PYDpIEA:9 a=CjuIK1q_8ugA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: rO7RnCqvfuLTNqDlccH0AgbShLYfdohR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX1itplNghDT0a
 94HpxigRHeA6g1AJq+3jKdxI+oXS44KO9nCq7nC4Isq5ap2aV+kXpY2NknT+Kl0k7WSN0xXZ9gY
 vq90WsQSk23euwgwFhYdA2bZ8CM0iocWNuFPV2K2rdguvdOjZUMyrH04l2ZmGn/75YVgFSJyzaP
 /14sWLlCx6OOjr/z2lCZYYfS4LF+45z3XpdsEEeHIfsvQ8g/SYSdpR0uErFAX1ayY6+dRvY6q0d
 t+07PlWHZuo9oLlK7dLwc5sOu9Hge9zjuWVnRlP9FumH9KcLQ82NwBK0QXRz5ibNxCwyc9hYWSx
 8LUduGRxKvhoB/ymjU4YIqx1IEfUV1Fug2Qnq0RqD4U4/DwoA1uV2Cuhr7HURJyqqSA52nQtbO3
 o6Kh/rpB99AeC3p4olwlroX1SjpROz7p8FC74iFIs8EO8Fk6TxlV9qM/BQhVKxLpixA5EC55P2W
 RfkoXmpVe69peHdOKGw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

On 26-12-03 17:03:38, Wenmeng Liu wrote:
> Add the interconnect path for the camera clock controller, which is
> needed to keep MMNOC voted for while the TITAN_TOP GDSC is on.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
