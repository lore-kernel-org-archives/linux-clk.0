Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678849;
	b=CQBoqm0VuOnZ6Tl9JTJ0Dq8I1NkY3/Iwn6mLqXydkzfVseej1hGPABiNWXNZWxQZ3WU3
	 9CPiWj5Dl9WBhWWe9d48HPVk/CFVa04e9is8druXDDog6ibMYUw3FT+9Gzb5SeO3UWGXf
	 JKUkAiVqM3uxvZ61BF8tsM1Ogn8ZDmu5Xpe1myupH+0ONQxM3EQHqxtpQrFbKVCtrfGCb
	 jBRTFvWXw84NYNL+5rqCFbZhl2XoGQryepmcO5kYm5lYgEbumGjX5q80XKdYHbOkPnztK
	 AczttbI7Mq6AM9fUkFRc809E+FS+F0EpeJ8rC0to1rQghXOnwijvTp16H+Hm0k+InfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=;
	b=0khDlN0YvHxR4VyoGeIPtjyyuAEhaABlb4FLx+aYwhCPRPnsuiGilKK11BIiDbwfz5Cc
	 uaMlRWctNbs4VbbZQXbMypAmt/xnys+PmbyqJDgDhreLD68fWT7SLHNqZoz4iOmWHf3nq
	 E2nGT3A/8z7FtGRTTrX6RJltatM8gR4cL+4XNSuOWH9ti/YNtkQagjg1CR0dcEmy5SkQv
	 0F8OJXawB5PHKEn1ui/75NTKTCZmwAqC2CoJM3Pmtl3z7mMVAPuDT48hT+3hA8n2lgmEk
	 QfAaze7Swo4mIZSdAelt2HdrsoTg6rZV2zlXJlA7baTPfwpnjVzPwoxWDxoGu+6UWfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CcVW6zfa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fBbr6TLE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0444C606A681
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0444C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CcVW6zfa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fBbr6TLE
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uXi1805972
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:14:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=; b=CcVW6zfaW+eergjW
	8WmZ7lUc9HKJ4eiMBfdJAkU6elxjmurED93eETUWQusssfA/XzMh6cl9X7bhXOw0
	FmspKG/u218tTrBALZeBSXu3Oa5RxE6Hf9fvEJ5ThDaONZ/6c0e8Cbmt+m7J45KU
	xXG4bRR/BQzYnqPn8DANCG7zi3UEWAePzCpRehnwVQ/yC/jRcX3h9IPAH30sJUKR
	bw+xAqxYAD4gTxDaUuryAZ1VGI69Eb5zJHZ4Qu+YDmo77nr0WArfT21VLb18mQYw
	2ncnmFWYJc35FonoiiDRkxwQWLikTfrWVZLvqZYaYwIVTcj14wNAjYWT8QmOcj1/
	6c/6QA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6gxjk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:14:07 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-947a607ec40so284488985a.3
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 03:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678847; x=1798283647; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=;
        b=fBbr6TLEbK/NOQHWK6m1wht/PjvWGvJNZiRZlPfAQu+7FEJd4M+04P9jnsu77pyzjO
         EFY0QFsVtSPpVR+vVQmzH1Nh4CKcBoeb0H7Y/k5NukRhdlqhnAX4xDiHtrMreFBFZMf2
         dQZrFroUo3fneLxQk1DB6/cWr1fRaCgSRCiWdcVUR/T/PweLz/9MKjbWB0l1TkljnNOm
         y6oer9q1REZK2SkjkmaeOB5YLItCogiBTgHQJy+M/GqeNwzjliWP6144XZbk/353iLhj
         ORo/WzflJHSaIErzV/5tptR8oMOfx+trovn51Q9Jp+CcpfECa3v2TIytmg58w2UaYSuR
         I0Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678847; x=1798283647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=;
        b=JO/JXaSGmqrom7HTBV4zHLJbcDQ5zfGB8+aCNQiUTB9TcqOA0ujG9EFb0+hzgX/eSn
         qH5WtnUIOE8+Z0tl0YPLbz46lyWHAFdr8nSpyfqLUFCRX6UnwPFi2vWnABmxAi/WVcU4
         GsM6n7JqLvK8rr+nhhGrnsn4aCkOBF7W4h4ezxOLd0EJb3muCA++Ag3QMvr0xt9+37qo
         UBvX74rFs0sCAgM6iVZ1NDcvOUhOWIgV4p3q2w15ZBnoQKHWfNQc4KMljlhx3bb8rY+k
         pZ/vKI1AxwpBUZ96RfzNPi0EgrBC+6Gb+I7jRfJEWpTZPOB5ujFieVAAzZK7lioHm4cJ
         8+qw==
X-Forwarded-Encrypted: i=1; AL+hErHNbb+Hg9V/uXFSKVQpFNpR8xdqkBY2pPhZetnkqe00dHDAfEThGQ65Vst+HBZH2C4K/UGg8Kgqim0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFH4u1im0pLv9Jq990mNXtVWUsEBrIEJt9B2B22/e2ZXPJGopR7
	FKg3BE0N8gg3nzVJo21yxWIjPiB0YtFFRpFN1CpamkeHp7wUwkej4IBoOEL7K0tnbyo7cXQ8BU1
	98eC1/TDEPII29LCIhPOR49nx42JPLsbtyCzUh1biZiy3T4vY+UFSc1QzeQI05Tc=
X-Gm-Gg: AZFdTZeom9PccZwdrQXA57LMN2lTLl1hI3UCM+uStEaJ5OyCdKnSFhfzceXnomyeFZW
	MkJb+myn53XP/p+5cVimXwW2sukbbBktKxOpebGR/M1l3gTv9Ea+Eg4ZKZRT1aqDUYbi0wJ3xir
	rrbbTfHucjGHmIoQKsnq+ryETmiu2c0diD47iDlznOLInHYOTEs2IrgX4EGT5MS7mE2wfd+4XLE
	RxE1bDpTJaPBvgrFRmbYwHFtXg6P2MBBUyhhidJss0DQ26irlkgK4gfPULBWmtm1FQfxGZF8QnV
	C0h8sRQnri0WyE8uAGk1TfxGoBc0pL3pa4lw+cl36GjlBjnd4Lq+8nRwE5IaRjrXmRItObrTN+M
	YiTsKv8RJpRbgsTnbPixxcJqo6EluFYrZs3i1zTDgztjtZOB8yV6SqN7CCTMjWBPCjhtcghePkm
	AY8/pyGs+Q1SJwKRfcnQSQeM3TeTtKqoy4Gs1msgunKubykbmOudNkfNYHeaAQzyarWaMIF7Lj
X-Received: by 2002:a05:620a:5409:10b0:949:3066:5551 with SMTP id af79cd13be357-951de27d35emr158257085a.79.1797678847277;
        Sat, 19 Dec 2026 03:14:07 -0800 (PST)
X-Received: by 2002:a05:620a:5409:10b0:949:3066:5551 with SMTP id af79cd13be357-951de27d35emr158253585a.79.1797678846739;
        Sat, 19 Dec 2026 03:14:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258d4sm4102631fa.4.2026.12.19.03.14.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:14:04 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:13:56 +0200
Subject: [PATCH v2 1/9] media: dt-bindings: qcom,msm8996-venus: allow an
 OPP table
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
Message-Id: <20261219-fix-8996-venus-v2-1-ad8a4f82ac14@oss.qualcomm.com>
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=945;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8UR+paELsTmXaxuaMVD2Bd+SerFn8h5+QixTWFchmAk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmb11xdY0seND+EHbXU0aUlHm3jaeMRI1+j45
 UKxeXcEPY2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZm9QAKCRCLPIo+Aiko
 1WjXB/92Sl11aDplqaCIE+bEw8NQ2vPMMQ3agoq8jq6pB9xcuP1KJdhmAeo40C9toCDcQqnbatq
 g31OFczBNS2Rf0xIE0m7aDvSKwANtc2oYTYSeZB5VP3wJ5kt6esW1dAlB2FYVCNrIAJk9vsW2cw
 8bAjND2dys6ovGfltlL8G6SrWUG+94dScW5mkCEe9zvmgqoyKcEMWKdlc6pidzZfE9BDtOfsbQL
 pRZwL3z+IPV6MvTdBOmttZJreKzNC4cQz4u7vMFkG0bfx8CgbZiCDV6mprZ7Xb/x7fsaByp6eyB
 iyeZalBdU/fxu7ysSSZXicQ6WA1S4A+UJSJ8Z7TN57cfjOQa
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX+hcKO/2cnp3N
 J8j3/0PzZGyuJtBRS1yShSVMiTMJYPaBeS6S+SU/hF21Zy2ysbaXR4bCkZzIPkO9U9EXZXgED//
 vasDNuQmBcsEQ0DsSF5MCiVk+kLmJanDv+08KvpuU8wv/qojII/5fsf6huyEbj5ugGgSDWEVhY8
 4kEgtLYk1zmRnBp13lWhC3UE/OYxL7WayIzhzhiH3fD61gpugR2BJJs6Pzy2WYy/Hd4N/0FJrud
 rnLcuTQ7iqFKyT8RAximY7ECtK4TmNe+3mBBABf8KwwDgDdHbC0wicRoC6Cl8ATSrn9P+Asv++/
 YpJgro38RG8nBvMg3oqTqjy+H5dbRqW/zSVFteKzCayFJ9I1Ap5AQb6a0ijpUPGf265DxL6urLe
 i3ER4EdJdYHepe8Bg98VhdioEMZWCYXABFe900t3YhqZHZdFOLpw7Fr82T0NcRCzwcTt7SxXsIv
 mCKL23sLAUdzx4CnQHg==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b2666ff cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=YF1FUBKCHCoxf4kldB4A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: 448eWZLQveoXG7KJx6jCXxG61EI9Tapv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX4xmbEkiPO+t7
 YPgSy7mIvMRcJYhimGU+Lyl2YztRPbedOqNkH69+Vpx/gomtnVPrdJEqd4mW9qDKtCvthdJMqUs
 Irzd7rDOm66OoLGuldOj2w7CiNpqw94=
X-Proofpoint-ORIG-GUID: 448eWZLQveoXG7KJx6jCXxG61EI9Tapv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

The venus core clock rate on MSM8996 needs a matching voltage corner on
the CX rail. Allow an operating-points-v2 table, as the bindings of the
later venus generations already do, so that the core clock rates can be
mapped to CX corners.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml b/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml
index 389b545c9631..84a8cde0008e 100644
--- a/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml
@@ -46,6 +46,10 @@ properties:
   iommus:
     maxItems: 20
 
+  operating-points-v2: true
+  opp-table:
+    type: object
+
   video-decoder:
     type: object
 

-- 
2.47.3

