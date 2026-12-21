Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835514;
	b=K/jc1mXcZNs8E2MjB0XZqEllOeq9gdT76cyT1TocjLobLDp+kv6dk2LnMAwk0SK07aR8
	 /D82IEXcwCxUa/f57qgFGTonq7rIBUINPZi1fA/ZDkfyXHC3B4Sd5aPEZ4FfmvvTFQRvt
	 yXeJQ1fss4YWsV0tAe4X83LXWIcDoC/jMPYoaRjUyUDvFm/uSqi30vbJwXmdvirfSqHJl
	 3mv1D+XAv9BQVORvp1u6R1Ilhj5E3MLHgf0QXcVho5l6UehKuQ1JXE4kPI6D1Yur9KuDC
	 IcV6k+7/isEn9PEShcxFpwtXXOV/EB/bgSj/ysZJ4QXY7UvGgYQrwrqZ6U5k/xZoxrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835514;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yQvHEzUIq3F/7a3QE8eRq8ZFK51VI2psjtC6imdLld4=;
	b=FJ7CGdiL2+MpMWENXa5m+nmEy4E8hkCZvBk4MCZ+H1hLegMoK78bqSgdypoxl8/rpRvM
	 HEaFBSF/ZcetZboHTwVTap5ns5e0EiWKXrVTdPRoNTva1RDSNAucC5V9d3oVWhbEnsm5+
	 uPDD9NYaEZER6E+EbGZIQ0FV29PmWgbi0ZyeQarXErCF0dZ6rWb7fpnhW3vtbND5apFo/
	 hKr5PYKsAGY584r19hv5dcCMxPy3q22PIFQCFCaru8NFRKsGnTQcF7Z7yIlbCMIvI6CtP
	 etKrfxE9/V0Lr2/AGxEFWr0w5eIowF/D+8CfNON8aAnMVpgQo7h8eTP1q2oqj1HHqEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HS2XdzG8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LeSLqkyq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194D6606A336
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 194D6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HS2XdzG8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LeSLqkyq
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL6ho8p379386
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:45:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=yQvHEzUIq3F/7a3QE8eRq8ZF
	K51VI2psjtC6imdLld4=; b=HS2XdzG8M2MBt/DK+94x/BpsuSDSy0A6nuYyK67s
	FmpQXhJQ/9XI+xb6CqNTjdaIMBdOK4MrztthmP39ADTyTwNu4m2NOUCblMQNCN4T
	fL49r4hhZBmvRpIxocid6OHcW39tn/pbsZ16rxniEueoF858ZNUaXwYRsMR8raS1
	Wn1AG/VM4hWEuNqmGmTuJMAbHjryS2vBCVHtFeahJPohvDYWLUa9UnWnG/buEo1p
	7EKo1pknyGR9p4wDGSbIQAXi8Szs6FoEXF9hzK4HIw7w0FVgNUepgWxgVKJ1nuoS
	PYro/UaMqu9ptKQKUN4v0axP8fuZff1O11ii6eo0W1eA+Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rg04u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:45:13 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aae88a7b5so4394587eec.1
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 22:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797835513; x=1798440313; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yQvHEzUIq3F/7a3QE8eRq8ZFK51VI2psjtC6imdLld4=;
        b=LeSLqkyqHCF7o6CQ698xYIEUYlfObvoHMeAMMLYIThjdM+mpYrNj8HcGirF+OHV+vL
         MxOEBr6mx+6o6AnaYTb+7B+BrZsApdZ6oj9sUFaFlSH5efaRIegROFL2WyLL55jiwCuu
         O0in+tii/U4NOQ6gWQgfJ0cVT4gw1bQieIq0M5nQh+6Zf+9fdI9HQTKk+6XpsV+2MqCl
         MUv8FfyFQ/iPQEj5CXgavF8G1z6ff7PesQu6N7xmY29tfhI9kMHVjUuVSS/XItg2GAJr
         YhQ6cy6o9KFxwPvpabfGPzi4hfhaUFIrtf9tRXrPVhsP4SbzVGez2BzY0I17iK9X1YZC
         CbvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835513; x=1798440313;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yQvHEzUIq3F/7a3QE8eRq8ZFK51VI2psjtC6imdLld4=;
        b=iwaq9IGCDMKi846V7znV2FmXq3T04wvrppR4kazrUpT7kUEOmxYtyxXBhs/vA9EjeS
         rzYDKV3b+XZFXEalrDTAef80qgAl7OMq0IdEDb+J/rePOMOSqdNyVJzKnvdQqDzakGMW
         6/H2OeA5Zy/uGEFk9b5xzwADZlgbtQ0OmXNO0Io6muHlrXewIq/CwIwfepWtOInXoamB
         d0PTdvJnlSZXFtRYUmbsrwomnaFRT6B954RL5rgA5PL5O0tJrBuHKK+BPmZJQAJmA45h
         a2FgP9KuFDxRcVlHwWdQyxZvzCa1PoSBDqbPfjEXwDj2rm9k3vItBDzFAHDDt/jit+CG
         4bRg==
X-Forwarded-Encrypted: i=1; AL+hErEfnMPozGGcP4zriymC1LsPqLXAzOyuccTuR2onLuga0A628GONhswy43B8EaOuRZkZknphxfFJfgg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/zNEP/Q03twCLXKvDJQcW/7A6i44k35pu5relz3TCmVph9iiI
	r3blLrswmZUFlhSBz1IOovcL42VtWxsr3Wb+eZT9GZ4CzbURLArflv1TGqfmdEdpkT6H15uurKn
	f0cw8j2eBxkF8ozbEA4Iw2QOzT1FRxhgcbhzXmDw99bNIqR65FtYl1YdeCVEVJYQ=
X-Gm-Gg: AZFdTZdk/ycHkYxqupDxb5F5A1UA3bW2j7ef18xuENMlkhN27fm4VQzA+874oI8/1hW
	xvrCTqixzotQdW+7VKrpm6LE2BmJTAedveAmEvpeoeBgNlW5ouuJWo51FhA6qqzGt0V2UkC3han
	+9Z/N3GvmCPByG24TJ/jnfqeWw9GmYU4nDOuiPtwRqn+EImKzGydrjq6hmqLvtkhjWpujxfB2f0
	K5HRahcezvG3YbUUfADc4q8HnTCBFNePQh4NV62HAnygQdnw609EAHdQTwWWgLtOIXrwZkLZ4+J
	5qWKY1gZGcNgUVVeWsONkr6ms89Z/DB/96fVW4Rpdvjp+CvfQSWdj2/7BAVcKsNv9SqiG9LcMNF
	miZtHs2tlOXgxczL2yf7QCwN292b3Ex7k7myVzCXtSCxCHGJjyuo0Ub8bLRCBlgNKrDuhBSrKHu
	YSbx+Oh0pl39GQBnFfuFfdU/pZOBrGtk05Bl3jMQ1irbTrosfpUAWwWA+rhumzOD6T5zcRaNae3
	9KYa1ql+iIWRcZOcw==
X-Received: by 2002:a05:7300:a14b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38a9a371586mr8671190eec.12.1797835512617;
        Sun, 20 Dec 2026 22:45:12 -0800 (PST)
X-Received: by 2002:a05:7300:a14b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38a9a371586mr8671137eec.12.1797835512049;
        Sun, 20 Dec 2026 22:45:12 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c3413sm22056449eec.29.2026.12.20.22.45.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:45:11 -0800 (PST)
Date: Mon, 21 Dec 2026 12:15:03 +0530
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: interconnect: Add Qualcomm ipq5210
 support
Message-ID: <ayjK76ZtMwgucFu0@hu-varada-blr.qualcomm.com>
References: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
 <20261219-icc-v3-1-4ec48fa6559b@oss.qualcomm.com>
 <20261220-curvy-meek-oriole-bcc63a@quoll>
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
In-Reply-To: <20261220-curvy-meek-oriole-bcc63a@quoll>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX4P57+1xgIyDf
 T1XzHzsPw74768lFqA5kfdJSYh5RhCXhZReHK4mqWr9+E0FeTMHGX2prR4E/tewI3tcIRLVQXuY
 3F1TiiPw8VClisu3Zuo9bSXHLUk7AMZuIBtyb6nGIXbOf67y19YbFK7AXx0PKlfAEY2KnIySFwm
 VmLvbyuQluwn1GgjXRYfD7xPnYLpgkI3fPC07+bn8t9UfD/LofkoIKmE9ClxF/JJk4E4G5NihvX
 eFaBJFpLMhyM+3TVL/CjbLkZRTgqXW2wUlWIihRc/zezw6bWtWWv4O0QYuEdfdbUTpmdaiVSXet
 5xolREhOD8DI/RSOIUhRNIvQkzbG4J4suZElVnVX1SCRzTiEf7uktlTGqZnXuV9Zw6hZ53scS/9
 9dltfFphOj8qf1JRcjGzf+LrIulIqGwYQwv/UW2OyDyRh2ZHTtXrx5S4M8REgPJ89pfxuR9WaTp
 FyP8aq0SnG4d0Bn1rGw==
X-Proofpoint-GUID: VyTLvOu-a4czDK8k4dYBFQW6CCQRlIbV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX7Bj8BAlwXuSz
 7eXNCEZIsN8H7q8+ST2MYD0IzEAMl2BaIksfop/mBKbGQRRRnr2byIwCzgExvGijMMDb6He3h54
 mhTaiEh4NKhs7JGgKSHxqBC3m5CClnA=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b28caf9 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=G-MnNO0j6CHifb_yWe8A:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: VyTLvOu-a4czDK8k4dYBFQW6CCQRlIbV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210018

On Sun, Dec 20, 2026 at 07:56:43PM +0100, Krzysztof Kozlowski wrote:
> On Sat, Dec 19, 2026 at 09:46:33AM +0530, Varadarajan Narayanan wrote:
> > Add master/slave ids for Qualcomm ipq5210 Network-On-Chip
> > interfaces. This will be used by the gcc-ipq5210 driver
> > for providing interconnect services using the icc-clk framework.
> >
> > Acked-by: Georgi Djakov <djakov@kernel.org>
> > Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> > ---
> >  include/dt-bindings/interconnect/qcom,ipq5210.h | 11 +++++++++++
> >  1 file changed, 11 insertions(+)
> >
>
> <form letter>
> This is a friendly reminder during the review process.
>
> It looks like you received a tag and forgot to add it.

Apologies. Will post a new revision with the tags.

Thanks
Varada
