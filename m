Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052888;
	b=ovnyjyygXYzZeHx1SKZ1uAC3RUPKeldyHwQSB0atl5o6Q2NVXTtTlmT2NreOKoSbF9fO
	 3TRfVwff7d6RvUKYClnwtmz2zYo4CnkusTAcAjqoPG2E7fJqNM6q6TkKU9yPqRodRAJYW
	 FQSDcJ1HA1UMOaVVqqong1x5yWjUS9bNpbs/nGgRTwnUe+akjkK5ueXCDtnAU/T/DoSx6
	 CZVWts3Qlzzl3VPOXj3PSjGdBkxy/Aowr+jFz+Mqw7CgCKR/JexadYzYLEMEqoGi/98Bn
	 368LlyHdT0EITYtj4SVyTeF67PNnjTX0QU8tq60dM76WtZxLOsvU0ZJm33Dbdj5fk9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052888;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nBcnNezVKWEmKn82npz5O37tTxFJJSRBYtzt0ppbV10=;
	b=Jp2NdTE39Gf0xk0dQZ+WmSFnLNmbU/BURI1i7hyvylWCfAcb+sq3eGikPHOYCH1ha3qA
	 2Vr2mM6vklkw5yI7tItybfQ6z0LDXCTnyQCBbfU+etR1/0n9BJ4vreobWusvKRChW0dPi
	 FXnLA5S8DkQoFoLE1bmMXQqhC/MgFCm9FJXkVvk8YCAn3+6gdQtNdBgEH6ds6vx+4wFgu
	 CtEq/x4pFY/OZd87qEz1vx/uaeWtE9Ii5vlyOzPW95igAzE00aQkGrgHFub/bCBB4Ifth
	 QwFrTdxXMTHjf+g8LG6e/Pw4YrGb7tDhaB8lOlNS3scjJ2AFndHOePTSxqvLqpcgvuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a9i6JgyV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T7sOj6f5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B9B606A325
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 15:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88B9B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a9i6JgyV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T7sOj6f5
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8SEv2486323
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 15:34:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nBcnNezVKWEmKn82npz5O37tTxFJJSRBYtzt0ppbV10=; b=a9i6JgyVjX+/DCo2
	D0I4VtyB5TnEMrRLi2GuM7+PQw0gcDzeaOdRRYpvaoKAo+96kREVEaZALQBZIDRj
	EZaf/NkQnMKKitMEs00I20ySOKMtuMUQ7CiI/poqPViS4Zeel623S31xIgWFL0Iw
	MciI7QnMO3or1Mf66qM9O76awDf06qqHn8qPxAQZg4oSgkBNasIN7yj/dF8bSEFJ
	92d8q/d3dmTm4JEsHNNiCADdhJkITD0ItgpEwo0q4v7VbishPFOCHtTWJJKM7d4H
	VU2Xd1nXOo+gaUGvGNyclkBb3yqrsiVTESR8xwWpXz5xN3JtUHXAlsZrixmUkBTK
	Vf1ElQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477j37g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 15:34:46 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38531c1a566so9799643eec.1
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 07:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796052885; x=1796657685; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nBcnNezVKWEmKn82npz5O37tTxFJJSRBYtzt0ppbV10=;
        b=T7sOj6f5FsgaijUbAtnXBcn06m2JXACf8rLFECDrnXdPU+VJiozs8fAvq/ClH69QjY
         tWAC03HYcRKO9fpDb6KZwVv7ysAZ7HyWa3up7KOMSRiSfRBlnnNQA1CToTMxxD3+qXu/
         5kt0ftE7wNOXYWUcSQfw8b1GyLJRknrWoOUqCXTEyOZz5sokbP70RAgyJ8ZC9wOYiH70
         q5IDo68l7xpGafyKdQZ2lHGFWvJGB4ONE8slsl8hoa6i2slx6u5LzRlXPrG2urJcU/a6
         jUtkng4Twk5kAoB7f8X5vhz2jEKgubbZNe5pJI2wZkNCogy0XsGpsdXZi/4sDJ11TOMT
         E53A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052885; x=1796657685;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nBcnNezVKWEmKn82npz5O37tTxFJJSRBYtzt0ppbV10=;
        b=PVodXVrf7NtAlJ2ofEZTkokfNqkpsfQoyRQeKyxW4aveToUF9aiQkIn6ffBgtS76O6
         lmVV/vBSump8a22Odw1YQEIo29GDcqkrN4sC2dnaSP9VsLazbZASPjckNqoh5GOa9Pke
         H2PdV52DOTraXQKCc/GqyAVqy9ej+xyV2owqr06YdQPV992R7H5ZGMwndnHWuIbeWFu5
         KFvkIiclonT1WWacV9BQwMLB+VJjOqPx8LCUwx2EV/HCR2IeTiXiBvvNF6AYM4Z127CV
         +Hy/ThNkVKmG3HCtKHPxy/lW+CRWt1YbyOaFV281h89V9eXwfmhJ3ly1QbEFTINwExk0
         Cgrg==
X-Forwarded-Encrypted: i=1; AL+hErFyFxvlZtCYZuHUo4+jVX31n5IDARrAZ5NoFwqVTfX/PDL9vahI5lNVFUhhnsfhYX36WdH3RpcHl20=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zL8eilELtYUXo6M/v7Sutoao9HvX5gYeJFIP+GZ/QoU4JBIaG
	bYUDBdJ4gNBKVl0Fj/X1GwgajArwGOSQu9DIeuECl54mL8kYvnBepFzIYWzWEEwvzA5L3eBsLqh
	ZIvn//jCdui89N1jcHGSQi9+YcFU5P3q+UNyunazsRO+X1zBqsSuHqq+1PCFXaEk=
X-Gm-Gg: AZFdTZcmCmJ/FxPQ34gM1Mr+yBOSciXcdW4BVtBxyAQWr1jaGmSZC1BEnObripHlQEO
	LxqsGysTICMQqoyMu65dKRK7HwWLj8fT52qzQW0DzlyNeofYXsivxaO2SP0BGNvUHwJiL8l+yda
	EYIVgZrYW6M9Q5KhLeHq2dz44oNH6kSzFHMQkhUp8CVFFmjcBdvyKl1JV3yvRsq6OOj70JmPBjX
	kdMPAJMDND5fwl1llXzFpjPqNpuxbZQOZjM97BG5wY3i0oT/LXnJAmm7OTQH+0Kstdr8HAHRl3k
	YoMaZAVtHidpEFLRrCKuN4Nm1pHya8e5gmQrzWKWW17V/xBrpOQPHpFjhDwcZbvGTa83B9xClWO
	7qdLrxeBK/IIeq92liQc4FjVA4oIssSJDIKc7Ud9OBFKmaG+60XFNhQYr2WtymiVNEqg=
X-Received: by 2002:a05:693c:880f:20b0:386:a520:1029 with SMTP id 5a478bee46e88-386a5201077mr26815580eec.9.1796052885181;
        Mon, 30 Nov 2026 07:34:45 -0800 (PST)
X-Received: by 2002:a05:693c:880f:20b0:386:a520:1029 with SMTP id 5a478bee46e88-386a5201077mr26815542eec.9.1796052884415;
        Mon, 30 Nov 2026 07:34:44 -0800 (PST)
Received: from localhost ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm25240285eec.12.2026.11.30.07.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:34:44 -0800 (PST)
From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: andersson@kernel.org, abelvesa@kernel.org, sboyd@kernel.org,
        bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org,
        srinivas.kandagatla@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, prasad.kumpatla@oss.qualcomm.com
Subject: Re: [PATCH v14 1/2] dt-bindings: clock: qcom: Add LPASS VA CSR HeartBeat pulse clock
Date: Mon, 30 Nov 2026 21:04:40 +0530
Message-Id: <20261130153441.3162255-1-sarath.ganapathiraju@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <b4c4f8a4-99f2-42c1-b844-3fa7ae19e16b@kernel.org>
References: <20261120-master-v14-0-112cfd63438d@oss.qualcomm.com> <20261120-master-v14-1-112cfd63438d@oss.qualcomm.com> <b4c4f8a4-99f2-42c1-b844-3fa7ae19e16b@kernel.org>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: zc3YG6LfnKHrH4HqawrOxofzg-V7I-XK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfX5/9PRbhpkl4e
 JlnwLjO2dAXCZbeA6rRiPM5tl2TRrznBrYJTwGqrf9aM/QrtN+BwfSNapXGohwXBVJ91OhKYOm+
 z/4USPpVDFJUwjf9EebGA6AOWZUkXTQ=
X-Proofpoint-GUID: zc3YG6LfnKHrH4HqawrOxofzg-V7I-XK
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d9796 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=Ap6vfRVnvtqi_6b7jWsA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfX76+CDhOuwtr8
 Cy4Oh8L0YDWmvOqSSLRVl3Mq/AyN5BTCe6Zotod+qMb2aMpUmA33oeEuA2J/q1W+zWni8ebezeo
 otE3xu8BYm3Xgtszc2jPJAaopLmLI8WmMo/Lv6pCsHOnVw80EhZM/fIDROmucqblibR37yoCcYe
 04R3AHgAPQyh556gKoeZTXMB16Zl45Yz4bLv+1KHzxyPPuxhsGj1Rb734V0u2nfEhJytgL3jdXh
 jRd8Fyh9NqT62HcSKDurk3ia91ku9AUSsuRTgPJXOJPOqeSs8+9Y6U3o+O1voAvVtpIpYtE7+uL
 +9vvWaeFjIY22s1mUPTetBfZEJ3bLqJAkBGJdke8g/aQ8BKGzJYRyWKj3K8BK5FgnT48KtS20uU
 2c2wfAa4kbHqyEMhC0UrC6ClQMSgDEs/nCSEYAqQNAhZ3+AgRPycOV0Evr6Z5w4sIGaE8muoTBG
 ldq/tbAQLAEfC5VP70Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1011 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300061

On Fri, Nov 20, 2026 at 09:57:41AM +0100, Krzysztof Kozlowski wrote:
> Drop, did not happen. What is the problem in responding with testing to
> appropriate email, instead of to cover letter?

Agreed, I should not have applied cover-letter tags to the individual
patches. I will drop Prasad's Reviewed-by and Tested-by tags from the
next revision unless they are provided on the corresponding patch mail.

Thanks,
Sarath
