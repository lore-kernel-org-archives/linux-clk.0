Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730435;
	b=qSCaYq71T4mMIU23VuiR/6zljh3yE2dCthXAAyYgcUrn53q1BGJ9A2URDLJpBmqM+nDs
	 BaM+zARVBBAVlqaje5fcBSRwZTRIjsPWi7HwlCvaSkIr88VQWBJzP9+Q/qPiHqaX8JfsP
	 DFHjnsdPtT8E2WozHfBLFEK67iHul9FvdkvWxQvrq1cPE9soJlZwMKlikEjNt8dePSTj1
	 uPUvwQMarbveFTDBgG6acFNXLVzPz/oW+qT4Q1QDTE0F+A0DxyFn3N9hHCjJT3kFdWrLN
	 hmus9JX8p4PiecfxtZ3NIQW6dIXl7TxqZkcioc/3Da55CzC8sANZ6quYuuxjwwVQYmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730435;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yekhcpGn2RI8/pPXi1hlFXTux1rUdS4Z1ZEubB07jpU=;
	b=pPBtZ2onUbX1PrMXfGsazyBrr9J2nZsCLefTlsFlEzxe3CcZWoPgqH0MHxKoFT6lp01Z
	 AH2ibfGogBhvDfcg9tYTZ2qy/U0f+5BpRQXzrbvKESsxro+ibJognbIUCwMLVVOCmuU+4
	 pCMUZZz/rDnP2Djd+DArTg+IaAnn7B1898/nB3fypTh3f9L4DOGhk6OQ1F3GNzgWy5SBU
	 MqakyFk4VOPXUgt0NEmMqScTQ3C5Ix/p97dmQg8fllnPsP1UR7SpyuS3Up1cFIDjCGtJU
	 pFAJUs+1X1YKFW8ibqHH48G0pebPacbT7yhDQ6RrKZUkjuNZLdfi5duTLq7qDHdIPCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TwltBfP5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=elPsI9uD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 271F1606A683
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 15:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 271F1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TwltBfP5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=elPsI9uD
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCg6RA3145133
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 15:20:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=yekhcpGn2RI8/pPXi1hlFX
	Tux1rUdS4Z1ZEubB07jpU=; b=TwltBfP5xCBZiUic2H2IhJzGRB3KRuj/JuVZAg
	eqXWH4YYURLT/A/Iao42fejus5NCKm81qG7b/9yfXW/WzZtQR1t9zkOe8AVbYMaC
	SVeXpY3oDAY1fF/AFI9xFr6fb4B5uJp2VaMYsyEKPrHakHt2xx97/b/N52SilqcZ
	YW1yx2+sn7iZ9UfE68CW4zZmwv4FF5do+MME3GmmFYVY3Y0ZsOfDMGBUFsqtI9r0
	E+qnoEqdKfIcxphuyV1a2L2zpd2kL68MBa8DNW1cUXJEmpzCDjyOj+eET928Ep89
	uHb2teXQhbWtzkOoC5+rUl4Y4zR1a2o0T0F4Xm0UnoVm0fQA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m6u6tp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 15:20:34 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d3232fso1129034285a.1
        for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 07:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730433; x=1799335233; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yekhcpGn2RI8/pPXi1hlFXTux1rUdS4Z1ZEubB07jpU=;
        b=elPsI9uDyjbuwLfFF/C6+efOaRfr5Mwy2Qo75tAXByjQRxAHxJLdksRvzZmJWyG7fJ
         umFKXmhUhzI34OGmWW3RH+80juQWG/CBCxnITo2Ag+ZC5uA8e3PrWwMyR3eFb8srdNCf
         o+bg7EgXTeRwd1UWReaxeqey/P7WufBKub9M7DFCgoyPRqa1fKv1naZpbL9uPap7AobP
         Lr0tmQq+QQMahNeHhuTQrM0jfTSYASK7JLwTPEjjnrXdVMuSe962bTwKnBowRZ8Cabhu
         +E71DpnUJxe2PwUfEVmxHOP3m/qm+NAUg2YYpe5puxi9R0gO1b76GXia9ftiHEdjFbNX
         xMzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730433; x=1799335233;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yekhcpGn2RI8/pPXi1hlFXTux1rUdS4Z1ZEubB07jpU=;
        b=cMlPmwbLrG/MS0K1O8/YFIIwBSOkfbvblIW6VLAx5NKQVHWQUzPbZfFfociIXOPZJL
         G1ZikvbaqOtAZPHULg13peNWzwEMoLqwJWa3i2PmESM1BA+QZXthcjD7Xk0EiRLZSKII
         9HYDSkza1oK4CLxW0dx3mP6guiCxk4HhT+hKIYXRLd1Dp5lVjcxzaMKOPQLDsHHJBOBc
         i1klP8puHswnToUHTGAYkOR4jTkoNHpsZF6+lD9FfXrppwqacOikYLS8pHLnVGeg3U1S
         eOfQC71Fs1gNHn278Hvsv2I7RSS19857B6OhYPCMxlN9ayxPyWIz7mcYukR7U7I/63+l
         WVPA==
X-Forwarded-Encrypted: i=1; AL+hErEKfuPWxotHXYCe9SkoKpiwyutJgyoQGTUDY9S+XZpq/srbaJsAewFv0p+9X4unILwgY4f4PBLMsGU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhuJo517gwFutjftKFQH2pUozPMcy9IOL2iXuhslzMT9mKKd9l
	qKLCdvC0+bvc7HNUSDV12lSzStIe63XAyRETh2kgOiwlsGHaF9wxTDv+XHf7BayJMmHXZSHwGBV
	G3s+v/qCbjeD4o+S2/+wBdL8443y8JlYk9GtZk5vhxwBKBUFm0T4EdyPTlh39XM4=
X-Gm-Gg: AZFdTZceo6u6Ig6BFR2/011GddDbdbY4OpIL6KMiN22tE/TGW7k83K9mc4vS2NtGGKY
	Js0EOwJqYgw9xSYS8CTZw1sa+J3vC3sDagVgewcU+K+/G/Xnf/RlxDmTuSqqIhORBJPeBR0djc0
	DT3AHefhjTL4zgLE+a08sB1ok3qVSfCzsaQGuTo7OWx5tdMxPvtgkZVfxBGEcwmT1XQBDUlr+wg
	S2qO/NmzjteCBvIEZ0Y459lrRKN593qvESg8F1lNH8BLqxGcpG+aWM1nDeKnrztOIu0GckmPMgs
	DsCU3a8EOK0l1R4kynrY7SlR1mTzTVjIunw1eibKUkbB4/H5FXQ0c64KSZ3DNsWx5riqr7bVVUC
	TTJcO2oJo6iD3eW21oxgSYlDtuTnRYCZQCXAOhc3H9V0I87w2XzvV+pyUFYZ8GZUbG6EAq+AJgD
	jmyKMqcAOr9PbDNXG8DMO46nPUOO2xkuY+PK0nzcyHgyZV13lsOkuANQUbSlUL3wn+zJQKBVjl
X-Received: by 2002:a05:620a:4628:b0:94c:b7c7:dba7 with SMTP id af79cd13be357-9562b365ddbmr5011345985a.55.1798730433166;
        Thu, 31 Dec 2026 07:20:33 -0800 (PST)
X-Received: by 2002:a05:620a:4628:b0:94c:b7c7:dba7 with SMTP id af79cd13be357-9562b365ddbmr5011339785a.55.1798730432636;
        Thu, 31 Dec 2026 07:20:32 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:31 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 0/7] ARM: qcom: msm8974: enable HSIC controller
Date: Thu, 31 Dec 2026 17:20:13 +0200
Message-Id: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAK5yNmsC/3WQy2rDMBREf8VoXQXJenvV/yhd6HFVq8SxY9mmI
 fjfKzslaSHdCAbunBnNFWUYE2TUVFc0wpJy6k9FsJcK+daePgCnUDSqSS2JpgR3udNGcTxnh9u
 cPBaSOm9CDEooVGzDCDF97ci395vOs/sEP22cn4sRznPJmm5nj6imehbEsBaGMiO0oc40C0e/6
 908tKbi7tmL+TYNKYDFxlImiDUEGG8W9tRcmy2IS8Kx70fAeR6G4wV70JoErqLaculmdTZDuem
 6NDWVik4RClJLb+tS0DtqpOWKSaq4MUKoQEBIj7Yl2pSnfrzsWxfW9vH/Z10oJhhENAyskjHa1
 z7nw3m2xy37UJ6dudR3zp8FHpy6cCIBH7kMnDn3hLOu6zfE0WG0CQIAAA==
X-Change-ID: 20260810-msm8974-usb-hsic-561bc9dfd757
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4120;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=X85CiGQopoo4hW+iFNUSddMkVqWo0k5QybdWB0MwLI4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnKyO6wQ81du0512rBadhZpfC82kMWm4nai0q
 GBcjfIKj2mJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZysgAKCRCLPIo+Aiko
 1dalCACgPGauBg2Z5cFfeoXq/Dxr4X3qYaWYmEoI2M3KnSoHxRH7uPLojEpQb8aFoSkXB03WHsa
 nV6fITcyRm/JphzHD9eo/4Sr2BXh0koGrRpUXpMIWrkBmWkudxD6wgt+gPhR1Opl5BRLM5AXfmv
 vX6oJyPB51qpTg21SpQNLtSHjYe7niPdLG9Yl1M8aquzLHaIY2FvmQqD0LPOVS1E4+EySeBCRIy
 6d+FfLTmrKGg87vziZz4/XpmHcKb2GEpSRgidbqrx2+jLR0uLlPSfOfYqgPeJWreR/TdEQtIRWN
 aO7jm7+ETF6jFWbN33FzqEjYbnZPafucxcyIV357gxG7zXpH
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: 2LHO2Qd8GPGNyyZnkaRDl9LmhVADrdOS
X-Authority-Analysis: v=2.4 cv=G/uJgNk5 c=1 sm=1 tr=0 ts=6b3672c2 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=h25W6sl6mdAHjEOAi_oA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX2JaW/U06oC6y
 BpdIpRH6arHsw1Hh0YQACnfgpkteQlWUBYjURk23gMjmDcmSvHukJY3xsPNwrsx/GmfhDDguwAp
 2THCQvrwNmBo37hSJ0QYKujoW/KCuvQ=
X-Proofpoint-GUID: 2LHO2Qd8GPGNyyZnkaRDl9LmhVADrdOS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfXwa4n9LHy3hbz
 xF+cVgJ2OIBa4gYVkGNLruANgsiyCGOg++XtQsIjpP5TQth6K7ZmC7FSutVeslGcNY2DXNrr0bY
 HcW/VXeAwW4IstEpNUa/pffBCaY4lUx0KyQmgvD8qLUMsD0Dbp+8uOa/LTaDApY7QCTKxd/0Hym
 sZyjN7LeqH8bfAYB6SH9gadMmMC1Hc9FJU8ZIGUWDTy57DJ4XUOgDeJ3bUCviMEESd3MGwrXO8i
 Vytsxe3/yB2dP0YWYzNd2bpQkcCWysjsFULlKZtk9uJh/UY8l90D/NckNMZPFWnfejwjbd/6AUZ
 DPfL22+8oaLySY2LzVtPZ5ZsrE9pRll4vA1o/T+sFu2RMOHoZoNjEox0+P0K+4K+LmZYM9orDe/
 t5DGhBjPsi2PKwr3d+pTaQAsa2ZC2NMe7L7AXQKM3z4CM78RwThY/7IwHbaxWVYn4J9gNGuS8lH
 NkUraxRq6CabPWH0fRg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 adultscore=0 impostorscore=0 malwarescore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310061

Qualcomm MSM8974 incorporates a special version of the ChipIdea
controller, HSIC. Enabling it requires some quirks, which were not
present in the kernel tree up to now. Wire up the controller on MSM8974
and enable it on APQ8074 Dragonboard.

The ChipIdea changes were split to a separate series, going through the
USB tree.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Rebased on next-20261229 and on USB3 v4
- Described the hub supplies: VPH_PWR as vdd, S3 as vddcorereg (Sashiko)
- Added Fixes tags to the TLMM binding and HSIC PHY fixes (Sashiko)
- Dropped the gcc-msm8974 use_rpm patch (Sashiko)
- Link to v2: https://patch.msgid.link/20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com

Changes in v2:
- Rebased on next and on USB3 v2
- Moved the ChipIdea patches to a separate series (Krzysztof):
  https://lore.kernel.org/r/20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com
- Dropped the asynchronous wakeup interrupt from the driver changes (Peter, Konrad)
- Dropped the TX FIFO patch, not needed for HSIC (Konrad, Peter)
- Attached the GCC to the CX power domain, added required-opps (Konrad)
- Link to v1: https://patch.msgid.link/20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com

---
Dmitry Baryshkov (7):
      dt-bindings: pinctrl: qcom,tlmm-common: allow functions on the HSIC pins
      dt-bindings: clock: qcom,gcc-msm8974: allow a power domain
      phy: qcom-usb-hsic: do not run the sleep calibration clock
      phy: qcom-usb-hsic: engage HSIC mode from phy_calibrate()
      ARM: dts: qcom: msm8974: attach the CX power domain to the GCC
      ARM: dts: qcom: msm8974: add the HSIC USB controller
      ARM: dts: qcom: apq8074-dragonboard: enable the HSIC host

 .../bindings/clock/qcom,gcc-msm8974.yaml           |  5 ++
 .../bindings/pinctrl/qcom,msm8974-pinctrl.yaml     |  1 +
 .../bindings/pinctrl/qcom,tlmm-common.yaml         |  2 +-
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 28 +++++++++
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi           | 73 ++++++++++++++++++++++
 drivers/phy/qualcomm/phy-qcom-usb-hsic.c           | 50 ++++++++-------
 6 files changed, 136 insertions(+), 23 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20260810-msm8974-usb-hsic-561bc9dfd757
prerequisite-change-id: 20260810-msm8974-usb3-8591395891b9:v4
prerequisite-patch-id: bce8e32357b2fc380994052b36c5ad614d3c7317
prerequisite-patch-id: f48295d680915cfb21d29653a462f024c69860e0
prerequisite-patch-id: 109ff819c0c46ed02dac52641e7b9f4b254d09ed
prerequisite-patch-id: d039e6a5f6db49a6304f29b05879238863f2ec24
prerequisite-patch-id: 752f8e13ec3bd5b0904162e36ccbc1ba8e00a792
prerequisite-patch-id: 41e8b0c9018dd206e07463d9860ab4c4da50d9ba
prerequisite-patch-id: 4f6eea88d7471d47d51c705c6618c00419f3ac1f
prerequisite-patch-id: 965d200e08c9d4d6d704fa11ae9f25a833520bdf
prerequisite-patch-id: 616f8448478b447b484001f4ef7397eb76f5069a
prerequisite-patch-id: 512a0579ebc256c5ded8eaa42b936b5ef049619d
prerequisite-patch-id: c63b826f99d42e045dcff8152dd5251084f53078
prerequisite-patch-id: 8074b3d5948fa1c57035560f79e6d2cb0300acb1
prerequisite-patch-id: c5abea437c891ff606e9e2a0052ec6c99823f77f
prerequisite-patch-id: a822a9fc6c015bb8c6bdf0947b451888657cb6a5
prerequisite-patch-id: 568bced0b23fb534b68c283280a1ba6acf315992
prerequisite-patch-id: 4b58fad816a67b0e3022cf5de148bae08864c16c
prerequisite-patch-id: ddb9945da05ab88004da6fe0ee4db0fe970f78f2
prerequisite-change-id: 20261215-msm8974-hsic-chipidea-9a1350a90e34:v3
prerequisite-patch-id: 59a206568e3fd534a3ab6fe170e282a44b3907cd
prerequisite-patch-id: d6f6758d99c625d279c6eaffc4902120795af192
prerequisite-patch-id: 8b1ec789700e345f9e52d9e8c03ec8a3eaf7a11a
prerequisite-patch-id: da83296a6fc5dbbb1f1fde8f45763f257dc404ae
prerequisite-change-id: 20261229-usb4604-core-supply-ce880d47f7b9:v1
prerequisite-patch-id: 1c39ec3cf7ca1f0475cd271d5f87fad8ac0eeda0
prerequisite-patch-id: db90c6764690b3d73654793d79ef3ca9e98b6979

Best regards,
--  
With best wishes
Dmitry

