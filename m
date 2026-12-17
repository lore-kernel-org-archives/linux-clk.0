Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514934;
	b=U+ceIO2nujrUcmwHour+hK5hclO7tw3INA2/llTK3jXmDiPGQJsB28hNog892sFqQs5Z
	 16vxWsG1U2senr/ckHQ82y4xjXxn9XWlW0lci9Vh5FNjDO5HZY6ge/bXOITdw90SuPp1P
	 fSkvDadFcztiVZ7gnGsslqiI/DI00hjcFNYrMitMTowUHnIt+UIbKAuw+K8bTFds6hk4R
	 /y3LLrWM9EHNXZdl6ePRaUF/I0nGAVHF9vdMr8S03S79h+IDQ3f+h84LS0ZlzfFfp6YJ8
	 T4AIBvmeLoWMBctJUlDg5sGRVzqqjNfdtT2QlL8aWbKvmT9emcoL1GKvVr1maOjrSxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514934;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NhQNc+3Z28CYIPPx7BB+k6LPfAVFKp6099a9kL6kWp0=;
	b=LrvSv48PXFcoKwD/YTo+6t+cGFiQW7i40TbKfyP5r9i2oPuH/Quz7wYtEf7kqvafWtzK
	 K7elkUAeCt5iPqu0R7YW8ZP5N5Tf7rI2AxDaWygMNTt3eP6rCbXObIJCjYlOVNSdQHhG5
	 q0rbIjNqEv9wUCVcDftQOdCU1azPAb8eKTWiU6NnmwMVsNHDkDqZwoQmomRWblqrYh9YN
	 aGMFiA2suNoCijjyHTR8e9Xyo6Zi/Al98xGJvo2Of60zMmUQjbNWPwY+ZYUuUE98BOAnc
	 vLW9iECWFfnx886s5jHI+6BabAzal7TbhUvGZ7pBmwu6fXZ4pyEbC7obESMQOx3R1RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G4VHVNzG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bJnPxXXn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E69606A698
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5E69606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G4VHVNzG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bJnPxXXn
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQpRN110676
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:42:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=NhQNc+3Z28CYIPPx7BB+k6LP
	fAVFKp6099a9kL6kWp0=; b=G4VHVNzGBnqs1dV1pqG9pCALHi5Cyvj8tuw7qJTW
	hSZkkXyoGYqpYTGayJuOwV8R7nqoM8KNjEb829B5pyLg13NXw9M2alR6VIGH2PTH
	1ZbI9D568q6Vu4HoyD0H3pRsrZQnbpTlT1zcH+yugjhPoyCyklC0gb3/1hDFXJWc
	clEwpE5zlRx3ANrhTaC1p08SeLut78tMfEodq06IIOAkvBdaeepdpCgPLCpOI+m0
	Qq15V4P8SpOqECI6BxqtCiQ0I/WLi6ycghPMBW6MI17/OvqOOwP0l1t5nbFEZWTk
	h+ffcjeQFhSmuLRV7sVVJuKT1jYrYWhqYsfrrGpkZw70dQ==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s0ky1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:42:07 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a1861bbd49so124126241.0
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 05:42:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514927; x=1798119727; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NhQNc+3Z28CYIPPx7BB+k6LPfAVFKp6099a9kL6kWp0=;
        b=bJnPxXXnlzfwFcQWdtKu5dTlaOaWzS/SDqQ7gWn2kRTTXZ6glWjH4dIjQnRYirRRe8
         /AfkChKwmkXmQPJgbosdX7vJvHJjUu55Vc+Ox8arARK79bCBDKDWgbeNQihST/hxE0td
         gXxGdz5PFlAVVZPFa2p0sWgMsdaC54GlZqydbbE8XwEAK9wKtDziK0TvyP35Fc/iF9Xu
         313M4eV1C0VRVNr0aGUIi24ehR+HklL3CWhM7eMJRQ6kEdKWdgCwTbBgZwTUvGUqEfnY
         xIE34dIsSPzxkV8C1jaEM2CpTpGFVchTj6h95J2RP+i0ZU61Q6Nl/8nEI0tb795IhFhT
         /Rag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514927; x=1798119727;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NhQNc+3Z28CYIPPx7BB+k6LPfAVFKp6099a9kL6kWp0=;
        b=E+WQap488kScWtmSSEqhwP3tW/YzF4BbxIvBcFc4gHjocmYWag9i3D1NcUJj9OsXwN
         qC/ix5T0uUysjV8J/8jO0d/WFtr02kK1KIG2aWe3SJH6Sf/O19xB2NKqIcxlbBQ9XF8T
         uGoJLK7SxKuOdZ1bjDya1hoG6ZJ8g+haXeXLsAQzHkgrUSy0gH9sMkVjHkwGWW0gWABK
         t0278HE8MeOBD3IiiPNvJWR2/kOhVRFPPiotG4yTMN8ZT4wQ8rcCq3AT/clffmPCeWy9
         4fTfB9SJrKYCOzMIplm1ImxFuZwdlN2zkd1r04Q2NJWQIMYOOQMFqIdzd8hCRj5w5s/y
         mxCQ==
X-Forwarded-Encrypted: i=1; AL+hErFrGQc55CkikyfRDWQHGrl16PHDCHPS0qmvhxXaqx40Z4+7IooMJnseFBz7S8Iu+6VKobtb5YDNeDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6cpyCFhlfxRQwosAzwy5aAC26iUi94XaCX1L0Ngc0hxuhqjij
	h7DHgyY1oXz7UuF3YSy7/ksRzENp6XTmI/ZvlmejmTDtUPWtVstS4+WOfJtuS+avWLsoeuGIjAH
	c3rWJ3L6IiNOB3Lz0Xgrjfjl54y1WMVlSQR/61bdWDlA0uo1Kok11Ly7vgmgOSpo=
X-Gm-Gg: AZFdTZf04UOhZvmfqAQ0dJxMmKp/pOg5b7XadwHtNF76pBOD0d+LI3C+Vkjy+v8GiB+
	TJMthmhxqcKs2iDeUqcFL+UK9iOvn+Y/KLSw4skdGDRu16gPiwcB/uJ6cLiX18URJpb1ftUmm6w
	1OFlQT+7YVNVD11L3SNGFQGm1ReT6vj6X9NgPsZs/3aKJFDkVNaDyFQdH23PZHeBz2DnYhYMH1r
	B39vmnOxA6fJI9lf2kvSGjNU3nZU5LW5Z43ZDb1dNf80bSlqrOgAGebzwu+SrLgaFArZ7jHYDkr
	6spCdtCM5RRgaJrDWcEvTfPMsihFpZCA0M2BsOnS/ARwUg5JNQpWPlQ44WPasnupXT3OJmrl16Q
	Cij1GHT5Lu9I/dmLRmL+Hh6tcMPTLLD2z6HH2Y5HeY8Czr6rw1zle+I3D7DfaekhqefjT5Mgweu
	8W
X-Received: by 2002:a05:6102:6a90:b0:7b4:bdf5:9307 with SMTP id ada2fe7eead31-7dd6c36663emr477224137.30.1797514926687;
        Thu, 17 Dec 2026 05:42:06 -0800 (PST)
X-Received: by 2002:a05:6102:6a90:b0:7b4:bdf5:9307 with SMTP id ada2fe7eead31-7dd6c36663emr477202137.30.1797514926062;
        Thu, 17 Dec 2026 05:42:06 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm12179025f8f.43.2026.12.17.05.42.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:42:05 -0800 (PST)
Date: Thu, 17 Dec 2026 15:42:03 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 02/12] clk: qcom: dprxcc: Add support for Seca DPRX
Message-ID: <yij44bw2rmgwgx6zwl4kynlxpuutjvjaomcwtx3ufyb4ihtuyb@jp5jnrvx7gop>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-2-9ecfc2684fc9@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca_clocks-v1-2-9ecfc2684fc9@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: wsixfhpdGIz0vpu9NwFLigCxYUikeija
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b23e6af cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=WQaxdvr6B3WHgvLNe8kA:9 a=CjuIK1q_8ugA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: wsixfhpdGIz0vpu9NwFLigCxYUikeija
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX6lb/y+Qh19Om
 x/CqIxm1Bi0YazaG7HdktBjhr+fTHlB7ijYXPl9YyXgblQMPR7Ik4n4eY/qPlmHV66neAOIXY0F
 GeVLP3gdtkVjJwml1oHX0Bc/E3t1lgU8vv8Ovalyp/w4vfEtbg1RBox4sWV/UtA7V5T4V/HA73N
 JHdeAYDiT2yseI4jsANRIbsV3LmkY4R6/N0LAyMCTHLV8xf+JL8+OJSI30V3dtjoWy0Bo5nLYUb
 w+LwnHAjEsF84ZbsUTQiaAXFrBmJX10X/EoVJdYLGZVW3MsMBnnMGZgzShOM6C4YIHwi0++0eHL
 MMH+VP2ONB5d2sRXK9jTmsFu0qPCE50GVV4WMHFJxibRjqzK2dUjKzWNQLqtxZFEmtulvhR93J2
 4m1PelPoWXPetT0Uyi6negBdbq597ciLcx1Kbd7TBLDWblFcPTqMJ8j6z83NenetYjmx32bqIIP
 N31UZZZfrv/b7lErIHw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfXxhNbGWmW1VKX
 3Osif10yJMmS2ORwZa45h9/VYl3pbtV0n1mvxy+Z+ptvJoymr6hZpug+VH9HV1hpgU7+4w1/53E
 u5J/bXb3TzQvi0OKJO73J7sMrLYuznM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

On 26-12-17 09:26:04, Taniya Das wrote:
> The Display Port Receiver (DPRX) clock controller on the Qualcomm Seca
> SoC is the same IP block as the Qualcomm Nord DPRX, sharing the same
> register layout, clocks, resets and power domain.
> 
> Rather than add a standalone driver that duplicates all of the identical
> clock structures, extend the Nord DPRX driver to also drive the
> "qcom,seca-dprxcc0" compatible by adding it to the match table.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
