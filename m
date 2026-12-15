Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359986;
	b=GSLeXl806SWBtvUMzoWfEJQsI+flUZRE8LQUrobvYsRQEDPx0vyZ2oaU770IAP6xWla5
	 dNbDUoq9vVh3OEdKOSZ6ONA6C1bnQUo1eIXbrBbBZipgA3zoC/W8kf+6cLf1syIO+y0S6
	 /VW6SXepnA0j+LfkvdfuaNidXiDnqNG3xPCA4m4vvEPZFr0SasYd4Jw21sG6ThKJN4rj0
	 ykswKe7rV0GMhBMsLPyUHbtNWIeSwze6IQVMZ4hr7f6HHGCK3k+dKk8qtizleLzelLg/k
	 RjHwIUwecutPnkY60+9WQgqmdiuTR+TPzXnuTN9Xg4x8Dq+gH36jIl8xdoI40/s4jVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359986;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=alEFSDCSj9BLLY5PltIoeHP+84Dx7kFaokCy7MHqCW8=;
	b=f5Ag6EB1CFj5Zpn5ITGa1+jmkreRYGcqzLkkFLeOlJrOQeE09zoC0PTVyp5a4EDs2ZI9
	 0eWujz+uQmeLefqAmgdmZneGpO14q5B3FzX/y3pyGyj/PIcp0UFj/sjQRITOBgVuWwuTJ
	 D/b6oDzA32BWl8NoZdw8f9BcchKCoezaOoXNl1JjGinSd19SdAA8JzTAnjJx71pGm52lw
	 UfiCT1HLnVUeUBOYo9zgfiie/HhV1+k+6/J/rifjH0Id1SGFXoAUGuSdKi/XTdAv8CtUk
	 HxDJ9lwor7CYjT3uVAX79wuisF9fhuZySVwLJlov9jSJQMeN45SjWGlsZu9vk40/8Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fKoxjO7t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A97S8oQF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB0D606A684
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FB0D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fKoxjO7t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A97S8oQF
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwhQV2589912
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:39:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=alEFSDCSj9BLLY5PltIoeHP+
	84Dx7kFaokCy7MHqCW8=; b=fKoxjO7tzcywgZ6MQ3xTkOBa/64KZIhnBxOx96Jx
	8JVKdIbEZxFtJbDtyRJyoV+a0YzF0x5dyePKIjMG6hZS6o17ZLOap4rLcPMPehvm
	o18+7TulYjut7CsBmvcfRPmliO3P6Z2MVboP5Ox9NGeIjhbcPA3DakOzOLQUOAME
	IpgohDne9s0G02bae/gwz/TxCXxEPPXggMQwCmvzQk2lO34sjlqMDFraDACWJ1w5
	LeDILgTQSU2xHInhuVv2OgjYO79VgZboSG5Q+iiKs38MMOeUPkfcTuo11QRo0VgM
	tOtT47cP/HUnxHMcgs0E1Annbg10beRUNgu3JbVNjRHF9w==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yy956m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:39:44 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dbf67a45dso13453341cf.2
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 10:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797359984; x=1797964784; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=alEFSDCSj9BLLY5PltIoeHP+84Dx7kFaokCy7MHqCW8=;
        b=A97S8oQFCZWum0+GJnEhrdKXmlp1jP2AKIVQcIpiCvWWXPSFRNJIpqt7ykGDmU1LCf
         McI4ap58L9glvje7I0Zq0w8amNdflqx9s1U1nU834VrCorX1PqNF4hvKJAxjBEQzadKC
         SwAuePY8aOk+kAN1+wcFSplQgx0PubHvQkMzkXFYWkP4qrKh77a37uPhxWMD6xrIILf2
         L3w5QhOOMe0F9ToKRUyM9TZXYaPF7bXJeODauDIH83ctg1cFiJ+Bf3648m38vWibNSCK
         og8L9oTKaU9be+lDWyIyMQiEXJb96xY7hTNQLzEfUZeHU4CurBY/VF41QyNW9U7rDBxh
         mcdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359984; x=1797964784;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=alEFSDCSj9BLLY5PltIoeHP+84Dx7kFaokCy7MHqCW8=;
        b=VNaNDZfoGiOIqw1MX8yCpAeXQS01wzfGN0lAHAg+tsBWQHM+Bi8HBfRjRozDQJ9r51
         8FOiiIwVqfxXGwaqL+fy/ZFMEVIpi/4l6VqCvkNGqx5xlOjKyghBACn2US/ogpMoh6tI
         aTASIB3KAPuVNFk7Za+fD2mBKUppBDufiA0DyI+dVl5rje+1Cp0Cn+Pjq5QBYgRlzy4i
         9ZbkN94+qLvcuc5uDWl9qoEF4Q31PODGfDVNMlvAxGyPwWMfywTbK23lNkcE4UpJYeX8
         97YlmKumIQ8MLZ8z5ifOCv4KsrgqQLPCz69FnTbAGtDzMC87w1x69SkFU1jDAQlSPRGV
         6yKg==
X-Forwarded-Encrypted: i=1; AL+hErETIu2PuWhL7a8qFXsBS41LvzzlD2pjAInzP0KZ3I5CKCC+EpSL8zVfYdUadcgntliU/iKEkFSlmcY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWwymE/6WbDreKOSoXfyDFM8KWyyYX3aDsPfuS04sO9UmAoccd
	yzS2YyTtS7/cR+QIQe3k3rR+llTF9VjQ07ILG0EWBeu8y7oZvpetkJ2fESs/Gk+48qF5O36lcjV
	I6cwQNap0+mWYXQuHjRxb/q7Dr2GTPVK0symatfJ28qy7NaUGJF1DvPoW9NfMGm4=
X-Gm-Gg: AZFdTZf6B04DdmAJzpH64xemmo1c0S5qR19nN/aDwtsDv/Ss+IsYKpmXluTU2qYdoB+
	fkoBnT3Lnzl0R5j+21ITLe1AFNvCN67z4bz1ZFrkZNgEEnNr/MsIYvVpH4blf53WXu8NXC5vODu
	Qh3QWLJ7+CdfQ+6KvMLbMa7Dxxq8BdLxPTF2ongGE2Ls9eIjOJ/R8n1zkSJANuyjfTc6fcioGvR
	bw9qBCLcQMYInhim+XbdmWxWuPgXlaiN1gnhEzhzggsRcyI2i8yl/t+iS8Yj1IXel+ztrDP/N0n
	GvdEycRw5/DY7Ff1t53G9dOT2eBymwaOBh6UhHn/fwEbRmUJvu4MhtDjdYjNtgcI8dcRbfRCOu6
	nrKJYu/rgIiGl6LCA+aWbzFGUOBJgpfOnxHE9CVvuer/XcpsV3jXpmKmSpnZUztkgmIryjWMe
X-Received: by 2002:a05:622a:a07:b0:55d:13c7:c232 with SMTP id d75a77b69052e-5603dcf6defmr4516261cf.51.1797359984099;
        Tue, 15 Dec 2026 10:39:44 -0800 (PST)
X-Received: by 2002:a05:622a:a07:b0:55d:13c7:c232 with SMTP id d75a77b69052e-5603dcf6defmr4515671cf.51.1797359983423;
        Tue, 15 Dec 2026 10:39:43 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ebdesm82486035e9.2.2026.12.15.10.39.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:39:42 -0800 (PST)
Date: Tue, 15 Dec 2026 20:39:40 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Imran Shaik <imran.shaik@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH] clk: qcom: gcc-shikra: Mark DISP HF AXI clk as
 CLK_IGNORE_UNUSED
Message-ID: <j4j3dpyysldnfac7dcs4rknto5ducykufuhqvysd62e2k2hfqn@y555m2wpo7b2>
References: <20261215-shikra-splash-clk-support-v1-1-fa343661a749@oss.qualcomm.com>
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
In-Reply-To: <20261215-shikra-splash-clk-support-v1-1-fa343661a749@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b218970 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=-qlNVHGqWvpmxHQhNxUA:9 a=CjuIK1q_8ugA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: DK2nsnztiu8R8Otne9mBVc90rOrMq091
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXyh5UbU3Dix7I
 GqXl0rJ8srh9rwYWg4SlRTmJhEUyk4Nu8N4T2UcSXTpyEWb6dEBZnW8FAZec8KWwH6u+uM8sY6w
 PAT7EtM39iTmdkrEFjfWbFNZv9RfH54RzE+/L/hq2ncvEhqZ5K7l1D/RUZrZyGY/jwuGimQtqbK
 KaYLupUbjh9vwLJ0e8SWKr8QGhfGjpcu/uouvcnu7fJQrOS8DY36egnIGdEIzqndFfrYDtBQEKu
 aoH27KJJH1EKxB85Vyv2RNG5ZB4+2dczC80DXX1m7uXGHMztuSbXYiepTlZC9EpZJi6vwANN7aG
 HwMCbcrc62D8ZZjOCRzayYYjykLZc13DLEV8i7OIVV0qCYjMbF9FNlRzJc2EDILqlFTEk0t1/ts
 u5RCKf6t6pLVluvOe0P5ToNxwF/aNUrVWXv51/03M2+vRjwAt5YQrh3cfqG0PecHo8bhbAthnQP
 MpqD/dmz1EvnFueIfLA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX1piMEhsUk+Cg
 X81USw4RxX4un7Ei3L9U2/4ICqwknUBHCP5mIg8rSzNzkt3tE9zNK/cKwZtr6qMq+G5LDRKTARX
 X+6oqdFCTIoHriubMFVp0JhFlHaxT7A=
X-Proofpoint-GUID: DK2nsnztiu8R8Otne9mBVc90rOrMq091
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

On 26-12-15 18:55:41, Imran Shaik wrote:
> The bootloader enables the DISP HF AXI clock to drive the splash screen,
> and it must remain enabled until the display driver takes over display
> management. Mark it CLK_IGNORE_UNUSED so it survives unused clock
> disablement.

Nope, this should be solved via sync_state.
