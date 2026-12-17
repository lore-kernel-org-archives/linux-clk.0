Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514558;
	b=I2Yyoc58BFySZ/pMyATzhFGArzEqBSfNp9uwoWB/k9T/UnGArijR+LboQ3GUo+UHuLMM
	 eR8bzLye5HgmnzP5lESC+fNZA8T3D58ewIxOAVahr7coAiAvO/qoF6apBwTc1z+DH3hej
	 ZYHRScFAevSjC6OgUYc3fhXlOMeJJoZ55WnKDNi7CPSJxst7B8FmRZluERcd/jvTJEw2Z
	 Ktn540FEosRXEfMQ+0LM6J11Pw8JrDolH0LNgP8CUG348BvFBmuDkh2m8eGtmpwXEU4TL
	 SFHLfv9OrV/5yqHASwX1hJNe2OU57aPsrP06wUtsGQ0tsdhOX2pAnoBuzZ+CY4gxUGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514558;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RVC//F/HI2YU9Jk2eXEtZaZEhqql+cY+oWd6rKBX9hw=;
	b=TYH56S8PQZ7F9MaH8bM0EHsDqnMX0GFS3yf1h2PGozRUnlYvye4CRQdFuEBjQAoAYCDF
	 ISTdsNhRCO/7QCpor666lD9qhVFAK55IPiyNa3LVjXe2rUeeZytkcT+SrmEBh8jWqxnn+
	 8q+EXckKC6HyvlIQVrMArdGkZxq8WH8abjH1gi/a4aHfgQs9XR5BfDGjEi2Y+HkhZi7Ew
	 97flOujllcx2cj0fsOcXoh+FgRzfjWuUzC1u41LUyw4S88eQahF6QztJrWk3TrSLqjcc3
	 6gMz2j1X0xtZBMttFDjAZ5z+VeNO8M0xF2ZYFy1Uz21xI3wqEpDp3fw0Fi74RAmMzRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mw+vRTMI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K84kxwqB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4351606A339
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4351606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mw+vRTMI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K84kxwqB
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQbLj3295477
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:35:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RVC//F/HI2YU9Jk2eXEtZaZEhqql+cY+oWd6rKBX9hw=; b=Mw+vRTMITa/ta1ng
	eUxOyt4hqrXF6beJFXA3FVRXupu5kQAcJDNJyMYFhlT+TsCyIOHXHMY7YpPGP+Ht
	BlQMooyxqCKzzKN/PrnyHqhfIAtTCl6xKnb7Lmqp71s5GB0NNLRv7ws+ftGok8et
	lu4sFz1Sco48IlMF/BO88XoCYchhuS27QpgnYufYkcJX1uVEtK98gLwPijAzarID
	upTkDTQ5CcoLoadCyIcmZYrjhxyGQVxLklGnj/Ye64TfMxzk22heu4NMnqtLxDhf
	mX1unT0vM/xm1yCclCLp7Pjk7bQFS8b1d0P99NpmHpc4aFrGA1MBCPpz2AGp1ErE
	LfaWbA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e44bk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:35:56 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d322fbso121290185a.3
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 05:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514556; x=1798119356; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RVC//F/HI2YU9Jk2eXEtZaZEhqql+cY+oWd6rKBX9hw=;
        b=K84kxwqBoWYcR8B29sN2aSlkcgOLk+iZGKmk8pbqj8tCXKYpxFCJm6OCAAYuxa+QvS
         2HcI7nfP4JsgpCo5nBjVUV1r5lPN2iy/erarxUQJUswu7u1b8DRXZofAWem27gye5bOB
         Vf0nI06OyTMN+sarnoSd/pwNpHrceWOVR4O8CZZTdAHjIggIhcW0SVo5vCKh88FBRSeL
         9GZYKeaAZ9FeaMcEIcWUaZH1OrSwgSjfBZe3ksxdsQqCvRolQp3K5Ci+2din4XfRCMCC
         SXag6jEfQrGCjm8BPM4TiNHe/rGN5VU9138bQ7vC11VJxAuIC+Gi4WifgquMISVmS/sR
         bjjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514556; x=1798119356;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RVC//F/HI2YU9Jk2eXEtZaZEhqql+cY+oWd6rKBX9hw=;
        b=xmeewI5t474bhfccRDddOpfZv3HHbtpGW1Iwbe3XV2dwO7N0YvAJEhcUU3MMRQbSOx
         PoV974PJYBwU5ectqSG0xq7iSjFzigfw9lRpVkw7uWnMLSpXGHz1xbBDei0MRHe+3fEM
         G0+sYA4NXQqFXCJDc/DePjfxtQjmfxNjsAQsIqKMhTty06AmH91zeOKe4vn1pPYOjhjF
         Z7EkUV4KJOjp5mtqlSWVu++7VWeIdx6G/ZDoe9uhIc5cPdiFHO5YvXCPAm9qWEO/OfH8
         Hm8A+8c12JaD4aFx2RkgIkyTTUxu08v2AsEaN900AONAce1nnKszJX5Pj77Pwl1V9vpe
         URsw==
X-Forwarded-Encrypted: i=1; AL+hErGpnpocvdN4di140+H4mgZ+s6ucb6fYhM4LH3QxWxeBY7NOix8gRncoUcqsP72iP2cj0tnxykXU1Vs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9pXoSrBGhMYrZ1evbu9ZVuKcKDS9P5afknM1MOPGPzajikC0x
	l+7VcfE/7VShFbfrEsQMCZ+Trsl6NDyogLVMTX4NAChVwGvJCwZ6H8USgBt8rUEWU8JgQiK47Kw
	nvX4knnDexbQ92eu68DZA89YZLJk4X9JnLnLhic8sh/ZMNj7T1f/QvNGqQZfMuNIRnXRgiKY=
X-Gm-Gg: AZFdTZd0JvXdAH1xbFDJE99zhUdcqSfgmHMzY1nyjdKEA3rQTGq+jqGz2sjxeBJD5Xj
	eXM+6vEAVkldyN9s5C3xV2U0Cfu7Ylg670k9Qk0FCOyOSBF6enmKWc3ryYGJnEgNiqs0zYZuhXb
	UO9z8YTpi7C6Lqc8pUyz79dlYurCVNglyxE7tTR/juke7uUet0Bf8pzfYK1u0l8RwdL2tcdEjc6
	FsfcSFFLt7VAV8l0/NmvgBBVqwtwtoVmjdjqCFA6wuKMXc55cI3ea8A1+JTL14fxrff9h/pLFGt
	H4ijrqdz1xKqa6gARWnW1La0j2wfoSF1/I3RI+aEP3u/HLuPHMT3dE4H9nbjTCv4UoPhivLyV07
	RpHfoJ3KswQ0szflztH3+4Y9PaGD4oGubfBAYQD4vcW5feKLyEsdDuE4NSMQsX6TVfXln0QzzMd
	uEyFLsVbLymz3h78Qy+PC1uytg/qELrPBRPNq0a580TZUEyuUV8ERY2RD/NKLjsCsee4gvYjvK
X-Received: by 2002:a05:620a:1b9b:b0:93f:735:6c83 with SMTP id af79cd13be357-94f120f3f50mr277448485a.56.1797514556067;
        Thu, 17 Dec 2026 05:35:56 -0800 (PST)
X-Received: by 2002:a05:620a:1b9b:b0:93f:735:6c83 with SMTP id af79cd13be357-94f120f3f50mr277442885a.56.1797514555549;
        Thu, 17 Dec 2026 05:35:55 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1788357e87.27.2026.12.17.05.35.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:54 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:35:25 +0200
Subject: [PATCH 4/7] dt-bindings: clock: qcom,mmcc: allow the CX power
 domain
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
Message-Id: <20261217-fix-8996-venus-v1-4-f84dc98cad59@oss.qualcomm.com>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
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
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1072;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=UmnBjm65RYAyRksCaBj8R59WZnBtM1tFQaQrAE7GlBY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI+Uvy/xnb8vjTyaYcbBbJ3ENsDg3kbArPhcLZ
 0bI66QVXK6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPlLwAKCRCLPIo+Aiko
 1XquB/4jg4U2QaUmOieFGqoTKa8mh8owJHbReTLwQHWb6SWvkLQ5GkkBs6eeT1pZgXHcqqU02pY
 q9wI+JvlBCUkaf4z1hoeoaLA4s9KPkWfYurh/8pdYWRNBAYfLlTaEYUnpZg2pwMo//7cPZVDYRh
 ms6+RBG71GrzFiw+SajLmv8FVzzgLcgImxXpr7BT2N8IhlcyDftnnATH0l7mgkeOyjYZ6XgdxfQ
 2UBHnHE6zNZs7kl0/VXIUeEToOgdPKsm9V0WEnaYwXXrpjfqiUbPyDd639nVOPzI29wqfCGFcj8
 7aMK8K2ZtocHM5Dxoee5LevjudkilPfnKeTwBf9mjd+53jhP
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23e53c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=N-hMMUalJ19u-V0iceUA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: eHgUucMbQS1WARWOyava3jYxySwZU61R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX/7FnuI4rdcpA
 IcMmgDc/cADqd3gLqg6GY7nOcelmJ4xdFA2XD75hsBRLcU0Tx+z6s2lOjuWDYPAC6waegrzFhaE
 6LUVuwFIjlNs9MS5l4mdNDIFflVMz3g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfXyrKC7KsHShXQ
 uEz4JG0O27agEzOVvkYnYr2bpZ81nBNP+T4+dkN+s20t5eX3etHOXWc12RLdj5ndw74zFEmfxrX
 iV3y9idB0oDf3uqhcC3EKsCAB1Q2pogETDVjqVlKE4BnqP3dJ83adgiuS6kY8ieVEbqIvIz8DrO
 hEJ0tRssIstd5PeSwfuoT0HkU8DEsO64Pw+cUTdgOLTaQYJBKf/r83vMo0wAAorZORZ9gaf2hOZ
 WdvmIipWjV2FOeSDr7j+RVxK8wbbxLqdvxcXl17z4Tyj2cjPO8b2gHgVbs4rKiYUq++rmJMkVPs
 rofAksJkX3eALnDf/t7mF6lcBWkMF5SeGTaLSOKGg2B4HEQRlx84dLezs2wfWqUaTrXvaSjTAnK
 ZO7MAuoILyLUEAOI18ktPfpFrYXpDASq5+mTUQMvCs3PxpEXXnmZWfiAldIgDf+MzCY5ak6Vjpl
 rxr/raO2M+LArkBEYDA==
X-Proofpoint-ORIG-GUID: eHgUucMbQS1WARWOyava3jYxySwZU61R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

The multimedia clock controllers drive clocks whose rates need a matching
voltage corner on the CX rail. Allow them to reference that rail as their
power domain, so that the GDSCs they provide become subdomains of CX and
the performance states requested by the multimedia devices reach it.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,mmcc.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml b/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml
index 53ceec9673a8..664e5af64353 100644
--- a/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml
@@ -42,6 +42,14 @@ properties:
     description:
       Regulator supply for the GPU_GX GDSC
 
+  power-domains:
+    items:
+      - description: CX power domain
+
+  power-domain-names:
+    items:
+      - const: cx
+
 required:
   - compatible
   - '#power-domain-cells'

-- 
2.47.3

