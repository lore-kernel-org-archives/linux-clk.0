Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591127;
	b=dmnU2u0zEv9YsaCj77NIVmdyYuBiFYPzjIIgzFbkEW5rFQpJdXOrbgS14NOmB2KbdeY2
	 3IneegcCVv3psgeUMq0oCgvyBOLmJdt0rhWRF/qfN0rnGpD6LEaGdnKgKlrnsbU/KI1CS
	 k2M/MYVJRcryfs0LllSjIr9WqdTIWINJ8F927/lbsEpfvEghP9G2Dit6F/GVnZn6mKW1b
	 nCPfNwHsrHcbSdjbRXnCCNi9g0iKUU4GGE4amVgSYHAIrw0oux/w2u2N4xbGfKPxTfvwY
	 HDbjIlmsJAbImlNb+oGgsBU9M75h66oW8IjF1qSkBLs0rb70nB/T8ZPap+BbyDOz+sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591127;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2OWF6FxEgbqlZ42vrab2rb8iXq+Ig8s9/2jJ8Fk+ooA=;
	b=Zz1tekVtfrWxcbNEjfVxn6/evjtA7kZflRkK33qcWKAJMOQMm/zkGWSivw/YCLk3bRzw
	 JguJwkOuG+QuMGL1nvMuZHF8O/1+8GEQtK5YqX99voJGAnqgePBN+hAvTm3c+7ERI+BGl
	 kPLHy9FFjfdsbgV5EN1bXsX+8jrBdQdWWLSJHV7BJBH0N/Xu1rrIQLhAWecTuERn51oRd
	 ku1O/Mj8CLtUVHO+OOwgTnm06YYYRLSzmOOgoJdmwpUeSciOPZJZXsZ1M0vPQu+aCbdPP
	 aLiLi0XIi0tgGrNHSs+YdesZC/wvctUOqGIktHjxCyyrOSokgx1JOXB2omjNL91dCKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NN7rt87G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AF2VwTBG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE86606A68B
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE86606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NN7rt87G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AF2VwTBG
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5mC1844718
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:52:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2OWF6FxEgbqlZ42vrab2rb8iXq+Ig8s9/2jJ8Fk+ooA=; b=NN7rt87GLy1l0P8v
	6jpb5uC9HzQZVLVQh2RUppNoY9UBcXNlMpgv2ZLVGi33oGo5qLc0+ls7GDsbWD/c
	ZHfNolugi4O7HRMzwW4p1xg2fRwBbE+Gn7BjIRDsYEnq9txyIT5aef+qSLcsLFzo
	CbYwWV2ZWpe2P6IXzW/7UjtHJ+KDU1wrR3N+UXhrx8mnI4nGUlhcfbW8OAQYr2mD
	T3n7LES9qoR+Wo03xTGmMqnkncVW8TDpUtw59bAfQQYqgUlHDwpLz6jFtEyscvT6
	UrKgrr40/4TFjuBBp+Me0RFI+r/hASXGjnZXZ04wrXNNDNGW/edwKQTHCLvhxd7r
	0N0Iig==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp13cs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:52:06 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2baaf7599so2162131b3a.2
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591125; x=1798195925; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2OWF6FxEgbqlZ42vrab2rb8iXq+Ig8s9/2jJ8Fk+ooA=;
        b=AF2VwTBGQz6E20uSWVtW3tLsg/6gCPGdDvUkbNBd76MZH3qHi8FVB/bb2jz2iQsTPa
         gLweBv7zRFZ3Mzhn3edTl5cFsmbO0AHLTxLFcg2W/AhdrYkHirT5UNczNu9F7kkybHa/
         LSFtz4w5SQ7h3+f4Oz9+nO6G9wupaATlRcetLO9E3OlIxx86J6iZf3rT2GC9lNtk8GoX
         4NM4qm9bIH7klhhIrGng4S2Y7tJzhsi7NcbdsS7ygPvuloc8umTB8fcEN3tTQ5HG6qRh
         QuPLfnGsu+JVyiXFIk/iI5iPYUQJsJw8FSJr0/K3ZeIo18VKTsQC2pZ9U5ZDdCS2h+XN
         xOOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591125; x=1798195925;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2OWF6FxEgbqlZ42vrab2rb8iXq+Ig8s9/2jJ8Fk+ooA=;
        b=h1cWNMyBR2oOYe2tX3mZGk9mjNbesdavSoru1XEp9ZdTxXYAfEUTHbeAfB2wntuzeE
         k4UMltx13RxFrJ4ibg2nV5BgL/l7H7rLQ3OYL5D1cl13sLmAiRE6IFsQYmDPiNQVJiGO
         deeLF8NjbhQ9AcJUe+pUbmn1VVFT77m2h0+nA7hHC7iMcKEAPYGzyXFkbRbFdH7cCBjn
         gktG+whi1y2uCZwxoGe7kso1LrY0MjL3M7zfX9FspISTllFcPuXGy5yixc1Z2NIhpCai
         KhSIoHt7mirPQZEOCURGpMSZYg6nya5ZQyV/bpgKZYTk710z6zrWRD2vEOxdSauNyptG
         DqMQ==
X-Forwarded-Encrypted: i=1; AL+hErHaCcOS3xq7f+ArmbBtZrm+AngRfu8hhZ71IQ5e3xFDT1W4FXdUZivgWcX2eFf+RWmuBKm066DxRN4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH82Tvdp5NQyx9A5Sf3To5Tm+BBHDssTWxhmdNO2ClAQKhui6Yq
	zWBywuiDYUiIzZ+5bddWv8kElj8BCVgwkTTWFMjJ6rBXX19zO/ugTKdkU+mupobxMA3QbRuO8+4
	tNZTZ6mbCTwpxZKkY4XIosY3os+X54bwdv2AKaGZHbFeRql7qiyMwhRLPIIsLQNU=
X-Gm-Gg: AZFdTZfhpKVRLj60qu4TqGbVFNnoFASDNoxOOxyvq6AGSbzZgRx6o7+DmeKpuDwBJQR
	5V8e+DwpTNpN+5sgBTJ+UNMvlenHCMyUQS7wzXD/U80B1x2l9DDQDm+Rgd6VN2FE1ue2YwK47z2
	7MjbQqWDl+dH29zNuhRFqxo8kEkeNHAbJs/ShOa57yCQSPNz+1YoII70wuB0YfDrOOf7CWAShCC
	LVJgXfvkxsWow9pABc55vhOW1Ty4SflCKJMxsaZ4G0TRc4JCmuFaRw7uQfk8RZMOWToz/j4Gecf
	18vav/dQzuCFHRzLNvA0CKu89ojkpHwPzOIPtvuvDh8gtKCd1SY7lNjkGia+2SV8Xyd2YKf8LJU
	B6XTkBqnXQNR8wUxiSNsSl0nVP70C9tbOrxEVACd5SIN96hvLKl9BEbIzEq+ZKK9Tb6kaTtoy/9
	5+nehaiXz4+YIbYoA=
X-Received: by 2002:a05:6a00:804:b0:88c:e59e:e168 with SMTP id d2e1a72fcca58-8f22c5e0a42mr1566090b3a.52.1797591125382;
        Fri, 18 Dec 2026 02:52:05 -0800 (PST)
X-Received: by 2002:a05:6a00:804:b0:88c:e59e:e168 with SMTP id d2e1a72fcca58-8f22c5e0a42mr1566070b3a.52.1797591124849;
        Fri, 18 Dec 2026 02:52:04 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.52.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:04 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:21:18 +0530
Subject: [PATCH 6/8] arm64: dts: qcom: sm8550: Add MMNoC interconnects to
 camcc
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
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-6-b4865dc93199@oss.qualcomm.com>
References: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
In-Reply-To: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: 0IiZ1SpwRnL3pXvBgx1J4XwZeC0BRnYj
X-Proofpoint-ORIG-GUID: 0IiZ1SpwRnL3pXvBgx1J4XwZeC0BRnYj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX4LJyMuIWtCjR
 gIQJQ4WNHAG/MWlOB3mTEvB8Ku/shcBpZcmV85OsHzvYR8hBL5G1IcbbMqRh9tSNS3oREkEdtdb
 Z/NF9fd01+rJSUgnsW2gjdjqmcLdQDt8pG7i1mleK6nBCbPeAKdtnPx0fwHhmj4y7fJZUI6BK1/
 oTYo7YKSocQ0iAqH4jrWQrdZaGdMJ/N7tWBtdyQ7+4HB1xEFdhKDERtKryjPJy5/gbPaPUpW8G9
 Gtm8Oh+M05iwoJKFXv+5lMUwsPx20SXj+glMhsqHqB5e+fNcHlexvMNToAXSYWHjFp6VSbTq6Lb
 g9FlwcCRTPnTWOx/XLSpPi9sUAJ5s1SflX/eYW0V4y0pmmXatipE4JhP3z/5hCnSOCt9lofx7xF
 o+TQjcVS1tRoYbytCBf9oIhj47IZRvfHiNdh06fw620vgCfhZSsPjzjIHEZXVhat0atuTAlIWTf
 fmTA9QNKApU+2Wm8dUw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX44XsP7FRFpJB
 Gp/WAJTkZAPSF8ZTzGhLJ9P0k0nlGJP1GrTH/tdW2tv5oI2xfkwEglskP9OO6y5NhH5LmnE8IQ7
 gir8GsmBgWOjQkT9uPLGQWhWcyUerbw=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b251056 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=9O5dLvDr5SPVWTjaGSMA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180043

Add MMNoC interconnects to the camcc node to vote for MMNoC bandwidth
while the camera titan top GDSC is enabled.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8550.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550.dtsi b/arch/arm64/boot/dts/qcom/sm8550.dtsi
index 9f842ed5ea2cedea207bf8a70dfc62b78be80611..9a064843df3d3b8650905205ed3012bdaff656c9 100644
--- a/arch/arm64/boot/dts/qcom/sm8550.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8550.dtsi
@@ -4092,6 +4092,8 @@ camcc: clock-controller@ade0000 {
 					<&rpmhpd RPMHPD_MXC>;
 			required-opps = <&rpmhpd_opp_low_svs>,
 					<&rpmhpd_opp_low_svs>;
+			interconnects = <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mmss_noc SLAVE_MNOC_HF_MEM_NOC QCOM_ICC_TAG_ALWAYS>;
 			#clock-cells = <1>;
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;

-- 
2.56.1

