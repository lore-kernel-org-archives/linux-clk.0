Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583220;
	b=pYfhuumZe12zsjRisyTNjgM8bqPS/14edYByupNZdVi/ogAIgFPxuaCkJIycfUaSn/IN
	 kFoQqAuUCjx2Abi7zAusy97j1GAH8Sm4Lp4VZGqnNslX1L0rQauvEAlkiRNG/hfYiQJfO
	 +mlDl10tXJWdYsRGCWOOwgb5g6Ovk4Or5ZVG9acwvH4cjgMSzIrkSAkvOu7Lhgnc11Gvm
	 3bicEwRq069u5xwkLiEVC2yqvVDZe1TkHlCmaZc6pjGH+n33V6WBbHxREBD3DlkN8cXL/
	 on9+hWR2bwl2sLdRTYfKQHQgXS8ePsGQWqFF8YkHwiJwJbpOF7vOwaBafKoHQjOtWzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583220;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cA067+foT3nkR3qXghLwVZnRywMN4yOtMp9bpHqg04w=;
	b=mhICwsCwlSd24cMaHSu2WOIvCalGInS2F+ZgkCAfg4NAremZGF5EGifRJB/VTzJaTRXx
	 ubZ8qr4/QfrJJW3Pc3e2lhhtk27WI2szdlzf0cuFTFYaX7XNC4kJDWxKsWWHh6ANDuILM
	 rpZZ41nRXfm2wuNGioAgXq5f1zE2yJy1kt9ymf89G9EXcrLKceXIWaaRQ+bl90Kv84EGD
	 N+zE7Qdpn0mVwpcp4B0YnI9jJZhXlJYQ0BiwudpgPoH1YDnYPtEw3L6L173waQI697kkr
	 Ei3TEE3Q746GjcOogMRKEB0x3lcwdmUKmajuatLEzVS15EgNHY5BA6i4FCzMb77ReWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H0aAJa9m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZMLRHcHl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C2C606A339
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 08:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C2C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H0aAJa9m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZMLRHcHl
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QMoP482421
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 08:40:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=cA067+foT3nkR3qXghLwVZnR
	ywMN4yOtMp9bpHqg04w=; b=H0aAJa9mh7t+a5s9IShAv3+3f8AZuIboMnVSFsN4
	wJTVQMrRP5du8gXYAF81RfQD8VnL4ag0ghoHAaTTWnszfiHn3e975p5XzNw1j8JK
	VXcp3NYKkOu2Em/JlYkWzNNPzS9modDZhWv2iKOhKp/BSsZ9h38LhNGOEfGt+o/L
	LWMtc3YSEuWe9Z9mmVkuBZLwezxFpp3g7S48T7KdLCGtMH86Xu+qzQQGdZMuqsm+
	y1IfbmQXYx7LnCvn9zWQZJgDvd5i16oBDzHe4qlYaYi1W7ou4lt/Kfv2YheA+/wa
	dijZ0hUlsb4I8mzRHwBu2py3lHc0FyzV/JNp+3+dEjHJYw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hasa6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 08:40:16 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f32050e72so496364385a.1
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 00:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797583215; x=1798188015; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cA067+foT3nkR3qXghLwVZnRywMN4yOtMp9bpHqg04w=;
        b=ZMLRHcHlAomeyieyB1/RDkwisYeqNQs5QwFDOpjNP6dO6UNUomJ8TX0MsOw9qBgGKJ
         RskG4OHR9drqZ2HAgccCiY+hq1heuDbfccMf/r7elRh6hcDii3cXih0vlWiC+HfYtaKH
         VM6v6Hy1pksu+Jm+8oIw+cHb4cz0toF9ImCR7qQ9h+scoa4CGH/l5s9b851SWHrDMU+V
         NYEd22w1Ltu3Nqpf9relsdE8NyfamdVmDlEEB5dfw+LaIULCXAFI7Rp63vOLbYuvOFaQ
         roK4OJX3KMp/p/Wrvo9Lz2JsrQtJ3fb9ZCuRkU23bRRRZ+8+F27GWczvgMfwtppMWXOw
         78lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583215; x=1798188015;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cA067+foT3nkR3qXghLwVZnRywMN4yOtMp9bpHqg04w=;
        b=RtJiwRcQkhfoC7cYEU6vWHuMj1+LUCQC4hNG/DVt0idYld4OFLlrB2e5ROC50MIk1v
         Q65UDtrCPEeOEg7PykmfIcqQAdYzsF9F53EtleLSsWUccX0AELd4CzRf/iHdraP8nCWd
         iQJk7jbz1fBSLQtL5iXQYEuNx7mSDPPWkCKfr12gPE5qi/y4kzSqSp95+WK5aPi9aDtY
         Xj3f5a16mEhz/4Xs/e2tAmssGSLvKbcNJjTtQjbsAYriR4JJ2KTP4tFnGzg6LxJNTks6
         6t0X3+xCCFz9GcJR2k8n1tJ+tpG2IoBGfD/GDt+oq5SMJk58oNFf+c/k+GGMm+RP6xNN
         pJfQ==
X-Forwarded-Encrypted: i=1; AL+hErGSWYWTe2FjWUzRo3aWv7zwtycFcZ7B8Yk98I1BPZpWHuKFSs70WAoCZ2HEfAju4iJbcc1iQrEKkVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2pUhM/kyXzG/jtO4aup3cuhPoKfWNeOXRvsJgXKRWkVknvymH
	k5aZf8/RE0FeTJC9tWrZZaav/X6TBnvznCWoMxW7R/eZdQFGF7puSggIIYNnrY1pU2I0JTMPVkn
	47JCnWQip88X7sXhSuTc7Mf/mMfGOYqUtnLHL+nqEGMuJxfGgXEdj5G3yEtqGBs4=
X-Gm-Gg: AZFdTZdXIlX5B0R8n3J3dxnCPMqTeqI64l++Q6DwlDg/8k7uZlMoAhNGy1Y6erku1O7
	PI46365zb2Kl408S5Drm+fDbo1yQykdLEjiRieSgU7TsdycMZ0DEtbNThjNBCY3Mi2ag/3RQCG+
	zLVDxyAYdSWjdiq72xowoOTg4lX7EhbPtoKOLXHX8qI5S0vCiCVoe7gU4u4IBoHssR7JXvQIZsp
	gyYsemfJT7lRZ89CAL/msP/pPsvnFfKuXiV3VicERQCpyEDU8BHmeFAulWEWdbbE1ED+P1mQLWv
	fOw14uxJXDQqx28PiOcVeexMUaIS47Ae3EHVqNc6Wfxx9WncvYQkdKDuP4H2m/ryunWN2qCm7Y+
	NIBq73CFogSVSJsfycy2DzwqFOaa8llCaAybE+tOqQY9YysTPrNSDhQvg7hSMGG7lKpB0ipYfYj
	s=
X-Received: by 2002:a05:620a:a493:b0:949:744e:12f2 with SMTP id af79cd13be357-94f11ff6e04mr701593585a.22.1797583215316;
        Fri, 18 Dec 2026 00:40:15 -0800 (PST)
X-Received: by 2002:a05:620a:a493:b0:949:744e:12f2 with SMTP id af79cd13be357-94f11ff6e04mr701589985a.22.1797583214598;
        Fri, 18 Dec 2026 00:40:14 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm225047205e9.9.2026.12.18.00.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:40:13 -0800 (PST)
Date: Fri, 18 Dec 2026 10:40:12 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org
Subject: Re: [PATCH v2 5/5] clk: qcom: add the South-East Global Clock
 Controller driver for Seca
Message-ID: <nn7xkl5q7eaxj7tk4q522cihnvnmiwjj3ow2ibtdjzvpc5xlmz@joqrodbmx5kp>
References: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
 <20261217-seca-gcc-segcc-v2-5-09f0e80870ed@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca-gcc-segcc-v2-5-09f0e80870ed@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX9FLOe76jbLgs
 sfcOhuiueBOccwBRHfQLcRCeAyX4C4H3KIMbnZ2E/sw4OqMNDH3Ve2AzlfQal+8MUlGsiQQq1HZ
 09r1jr+lne6gW443lTAu9jNRaUg5sa191x1uvykUjcPP0Oq/7e3FOx1V//2s8dUzbSCs+r+P3Oi
 uAo/NLfQGtsP+iR6/0+sqaKBI8zC7ur7ulUIojlXTOn6bsu3J9b2o50Uu7aOEEv0w17Eo5q90aQ
 1Bm1++l9ch3bGtcQdgh/yxOzvZj6fRuE1ts+q+OBhNQZdOQnpXqZr8rFSIgTunoPiZrS0twuQl8
 gypmYxYMytbAtFS7Wwz8uULKlKRyXqIRAnT4XibbeH93Rwytszbvc4cawWajtM7jTPoEWYmoYtF
 sdHjiQomK8pBKUv4MrWi6uVe85ydjdDiAQ9LfF9mbx7vieox+2JSwzUtuL10nGI5f8ff7PecsOR
 XKnH5LFbtN6VBitotVQ==
X-Proofpoint-ORIG-GUID: Y-wMqUrW2TPi3HPjVT0B-8fER3PYhhzO
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24f170 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=kOp5AsfOnlXlPjYRC6MA:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX5GpwOzU81dcy
 ougPjJ1B7igotntJPLEvNfXbGQckVA2K05FdjXvVIxxhqMhg354NRq9Lorf1DA0s9p+2qbLb7lt
 rJxktZkGoIZUFO2m6RreqOT83Z7IYNM=
X-Proofpoint-GUID: Y-wMqUrW2TPi3HPjVT0B-8fER3PYhhzO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180034

On 26-12-17 16:52:45, Bartosz Golaszewski wrote:
> Add the driver for the South-East module of the Global Clock Controller
> on the Qualcomm Seca SoC. It is similar to the Nord one, but it has no
> QUPv3 wrappers and no I2C slave clocks and its PLL vote register is at a
> different offset.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
