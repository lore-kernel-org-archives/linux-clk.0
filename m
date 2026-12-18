Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591098;
	b=Sp14f9uxFyCiTT7rVzZ6QkTJlYRIWsqPYQ2cofkZjyhylqyUokU5YVB+Zy5/n0VoxEHW
	 jvmMxUuD8hN1CwJ/ogK0MukFIiXLzy8OlvijjQ4tDTw6yc9IDsK4B7esQHiKbahYo0LFi
	 NrXxo0MlX1WgO1Rlt7Rjvj/9twd1ajilXccqD2XoUTXzN2c+E8blU5pvkQ+5cvUq8M8Yx
	 HvycWB/arNIsrJ62MseRg8jb/KiFNu666L44JD6z0RVN3U3VHi5faZZNZMDtFkUXi8YmS
	 c0tmjXks3jnnUsPmSpO+GUFYWV/QT8jwqYslFrUJkG/nJ4WnBvKBnlSDsgJPseOH22g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591098;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sh+j0yyBwGiHRvvuB+NnaWgThz3JWmTIAJCoSFkB+Yk=;
	b=31q185t6O4grS0//ybH+zj69sjlXKruMaDT8Uvf9n0Zzj+QlBhBp8Yzt0vThCX5vAYHc
	 anS1tE5bBJdHM4TwLmHixOLVFYZcFzw6aJnW+g5crhrCtyUMi75gjO7OgOfWpGgnqd95i
	 dGO1KDS6u5tP93IM8d6c9Hb5/QrrjEpbd1YT4YEzv7JMPE7b2ngk3+n3zubt3WDZfqfKn
	 dliV1q30AwxdegXWF5uztiauZv3zmsJSi4fIFs2BZ3P9PV0mjWIvtw7GRi+Pa7qfZ6QkB
	 LPKN1kdAM1f/Z5/C6jzYhTBy9hSupkmRhR68X0/aFW72y4STM1x2Atap6NEE1KffKEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K9HQJWRj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="YDE/xYPV";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5320606A332
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5320606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K9HQJWRj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YDE/xYPV
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pv3A2852096
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:51:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=sh+j0yyBwGiHRvvuB+NnaW
	gThz3JWmTIAJCoSFkB+Yk=; b=K9HQJWRjIvT3wtaOOsH73AqwCbig6mPrh7sLVw
	7iGyiF8AUm+yHkVyQR8HkW80NdpdvNQSibvd2mZTpMh+limxk4Qo9cH5wvIzbvqU
	p71ZzPS/iIAnXVx2eypDEq23kRHRaO2FbfvIp7+AOSc8yXb12qhOBS11zNIESMxa
	e7piBLCExBjBOMl0RW+3NYjeZYsG51rf8TjfHpJ3lhn5ervCliOKtBAg340fKz99
	QZBsyjL1M+TqIWzqRRddbKrd1IiDVMPpYs9IhoHGcN429jy72f4HFLecrIHnX8Wz
	CdfEkArtDkHL9cukqfkBXHleWPsi+ot6w8te725iuPIB7DXA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb9251-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:51:36 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso1391694b3a.3
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591096; x=1798195896; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sh+j0yyBwGiHRvvuB+NnaWgThz3JWmTIAJCoSFkB+Yk=;
        b=YDE/xYPV0PCHEWYbY3mHK/j1o5gJsyonw+dmr83vaIFyFBJPfBQd0YV6QEimaXLmiY
         c7PxxwvO2/7t2pMMBSAaBxo9zFPJ94rR7rvzhQ2pVcPz/AJTBTnDxtNgEL5WKxIfmKv2
         IVkwIm2oBhAg894twVxcnK8nbWwFppx6to3eotcoLjXyUlY2WajNhRC3OnvJbay3zVqs
         RzmIIq8kYZAxPYFv49jm0g+zSG3dp1wCG5R/7oUfgai+mN6K91phjb9hkQqJ9uREoLOB
         Dao/q2+cFVb8w4LztY4iXfJZ1lR1bocmFIzQf8/1qz6h+sfrOgNLKIGMhgjLZzGF5bmd
         QylQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591096; x=1798195896;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sh+j0yyBwGiHRvvuB+NnaWgThz3JWmTIAJCoSFkB+Yk=;
        b=cEZOwhG0ztDPFgXFTQ2aSqbyhb6QkQZMML2rvrSaNV8UyOr6uLwz7Aze4uXZcCMQRW
         QFtTMJ+0DbZTQ3hYFNJNpip+U8M4zJOuyqQ4Z3/YY+QbnSKKa650m2vPJiLFRz+jGIRB
         pubKwc12VPYSNdr3e3RAbjssfP4Niwp2appnrSvduv7cY1LLjmufD1PCwWc4bXb+FRbk
         zTb7Ubw4B6O7SbnXiKnJNz8rYqeNWk8uNaq4aP1+B+Otn4ZtMNOMB9lAdbpDscOqosNq
         ogggvJaEQW281oqWHfuIhYGhwEP381QCB3b2l/pLDAtB+rhJNWwCZTTyUpEhtX5V9WkI
         0tZA==
X-Forwarded-Encrypted: i=1; AL+hErG4Esw1q8sSfOv4apYFsAnIifpDs3m2TjQ9XNwD9gVm02rn3DbAFAkMkxW1jZGoTyy3mYGtR693Hjg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGojqeeV1yKxkBh8CAvdu6rjNKoHV6kP7piiI9NBILVJsM9qm+X
	UK57qV6M3LPWADoa26ypDWUDyWXVeQY5ZPOIYzNuGbiVBcd3tR3/xuTly5M1rkD9JUUn3JvMYDQ
	1iWN1nsqne2NmraerUOA5hDF1sRoUHVUBe/di2fnA0GWtGP/yNoeW1vcGkZPErnM=
X-Gm-Gg: AZFdTZeIaajPik/c7CrNgFmWYUTZsg6pHNEsi1BlSI6N3PYRXLXdm+pCloQXx04yF9c
	9t9umJZQNyZ9yUsn42hx11tMdrnKZEnYz8FcAHfJ/suwRwxZKQIjAU2c1PUUefDiOyZVmxu5g4a
	zioKG8cfvApvl1eCuTUlxUUur5RP0aOVFJMTEHcyuyrTCdyH5B/zrTS1BZXFIAMBBDwtO3g0eau
	r0aRM8ZAGBsJftDNwJO3RlGnR3CwB2HgX9AxQq8NjuiisTKZryZuxW3W5gayOHLczfJn5PS+QHg
	wZlIwl86S6fXd0C5+xijecko6G8vNh9V2HkQXs46E9hESH5tEpBipqedQPa+UzcvBZR3vNgUzDJ
	kmC4eFw2xRcDF6E/xs/PzbhYh8PtN7ZJqrcXHDCDBsIlKv5DMC3xAci4HUhRosaBudvGvmkwzTl
	orQ/auhqxyV9oBcaU=
X-Received: by 2002:aa7:88c2:0:b0:8e1:9dec:a1cb with SMTP id d2e1a72fcca58-8f210636f08mr4048799b3a.39.1797591095650;
        Fri, 18 Dec 2026 02:51:35 -0800 (PST)
X-Received: by 2002:aa7:88c2:0:b0:8e1:9dec:a1cb with SMTP id d2e1a72fcca58-8f210636f08mr4048757b3a.39.1797591094684;
        Fri, 18 Dec 2026 02:51:34 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.51.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:51:34 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Subject: [PATCH 0/8] clk: qcom: camcc: Add MMNoC voting for camera titan
 top GDSC
Date: Fri, 18 Dec 2026 16:21:12 +0530
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACAQJWsC/x2NMQrDMAwAvxI0V1CrEEy/UjqoiuJqsBxsEwohf
 4/peMPdHdC0mjZ4TgdU3a1Z8QHhNoF82ZOiLYOB7jQHChGFswh26+zYy4ZpaYI5exHcSzdP+GH
 iyEOI9IDR2aqu9vs/Xu/zvACuWUOVcwAAAA==
X-Change-ID: 20261218-camcc-titan-top-gdsc-mmnoc-voting-ba2a8a202823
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
X-Proofpoint-GUID: Jwd58-A5obXJamxTonDaxf9ZPT6lqaCn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX8lp7d7UdRGij
 8mP+81coG1duam68GpNXCMqh+hcavPZMh8V6m8OY4oAmgMk50d24jmOQW7uexUYEWMGlWBJo1FS
 UtgsWZ2x8hFhcKxWvgk8GrOKwBASkBE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX4KqCkYo1q+8k
 ifEvYy0jpqaK6+RJ3n6uxboJ5o1PO3fDMHkfUhFRCsbhx7kzhZSRgO+8Beq8NV71EohbOjQRirT
 jSCVYILNLhTrCSyOGzSLm6njIpaG3TNDbWsraaXq1WHHWSWagCHMWuamKioi7ywMKhm8q8rCANL
 kB3abAy7B71ifBSBke9wOlvIU/EB5ZV080MFXUsRdKAzCwGLvzo1VlQiSikBh0CvsPuoxSasCoO
 97c3LA1kxTVD1D0qcH9SpoXcurR0FXETdnFtLbZjG2gbYyUdVLOaUFkLX2bITwQuO65vb6oaB4y
 zj4uNdFBuc72f9BepApCaGEz+eEko5Wr1D6zZEhrBA4A1lc3q4Xmlgi8bp2vw7NoxEqrnESdbxD
 Yo+bNovaohY1hVeODEb0CMLqPwALtNDS5kiwxuMBkECI86viiixYUpTv/1qHgtl/U4GkaqII3ha
 o+9IN/PnCT7MkaTxqhQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b251038 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=FaHtnf7xKVdr_pBR8CwA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: Jwd58-A5obXJamxTonDaxf9ZPT6lqaCn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180043

If MMNoC collapses while the camera titan top GDSC is still enabled,
MMNoC can get stuck, causing subsequent bandwidth requests also to
fail. Fix this by explicitly voting for MMNoC bandwidth while the
camera titan top GDSC is enabled on Qualcomm Kaanapali, SM8550, SM8650 
and nord platforms.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
Jagadeesh Kona (8):
      clk: qcom: camcc-kaanapali: Add MMNoC voting for camera titan top GDSC
      clk: qcom: camcc-sm8550: Add MMNoC voting for camera titan top GDSC
      clk: qcom: camcc-sm8650: Add MMNoC voting for camera titan top GDSC
      clk: qcom: camcc-nord: Add MMNoC voting for camera titan top GDSC
      arm64: dts: qcom: kaanapali: Add MMNoC interconnects to camcc
      arm64: dts: qcom: sm8550: Add MMNoC interconnects to camcc
      arm64: dts: qcom: sm8650: Add MMNoC interconnects to camcc
      arm64: dts: qcom: nord: Add MMNoC interconnects to camcc

 arch/arm64/boot/dts/qcom/kaanapali.dtsi     | 3 +++
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi | 2 ++
 arch/arm64/boot/dts/qcom/sm8550.dtsi        | 2 ++
 arch/arm64/boot/dts/qcom/sm8650.dtsi        | 2 ++
 drivers/clk/qcom/camcc-kaanapali.c          | 6 ++++++
 drivers/clk/qcom/camcc-nord.c               | 6 ++++++
 drivers/clk/qcom/camcc-sm8550.c             | 6 ++++++
 drivers/clk/qcom/camcc-sm8650.c             | 6 ++++++
 8 files changed, 33 insertions(+)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-camcc-titan-top-gdsc-mmnoc-voting-ba2a8a202823

Best regards,
-- 
Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

