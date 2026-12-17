Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514563;
	b=S04H5+pd90cCXwAPokAxWYR0EywzkXoIPDzdXawO6AFXgo4+SJCN0NU1Cq3J7d7QzjGz
	 o6pE021f4KxVGUGh9HiAMuFpmy4c/EnTBBDBQw+/XchYgXtZi/6wADiYZSAEnSLcF8hV4
	 +f3K6me0yCsDQNjiuRALK9LPBWo9pIbiH0tTqAODxX78Xq6ua0ogvoOeumNM6t7KLC5kO
	 1W7CadaUqi3RwAs6KDZHng07I+jUHhzeXzsET1HRJgUZdpfzmGJUEyNzYYzZf7XmFAKud
	 21NbSI1Ifz1y69vDnUxkYhZodoFt8rE3/7mWmTQIcongzPq33E7UOoCgXibqDcLveHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514563;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Q7KeMgTnsnE7i+Scfiie8pgwt4CuyspueFZ0qnMKlZY=;
	b=NV3ffuuOceuYW7w+ujbG0KorGudO1+5NE/Q+zCm+wSsRW8rBdTLkiMKIi4GfNalF6upE
	 wItdoyJGJImJf7lZV+Kx43sMpBlh0nQryzV3zWWC4OneXeJ8ikYVtn0kr/KzPHkjSSAq/
	 AtmGx7oO1wpeDSKW9stkDfFOJRmTzip19FtgZMSqg3Ri3/5kMWa2JGUTX1JXe2BqP0YgT
	 QLQ0k8roOmAnGlIeNfMFsAeXGJYG6X79Zvt/BQoMAFgF/95a7B8wE+qldjo3DK4ItAsWw
	 tFcrCjnfYifG7t9l1PxWqCY6KqPww/x20WmFbumv3vE0oOHG1ry3kaAn+B1O61jWnJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S5P+SI+t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HUuFloUD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F868606A32F
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F868606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S5P+SI+t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HUuFloUD
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQVfg392390
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:36:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q7KeMgTnsnE7i+Scfiie8pgwt4CuyspueFZ0qnMKlZY=; b=S5P+SI+tkxjwh3e6
	CN1IpEZnV3hjNUP3RIz5Bdt4QMS7aI0s8tmU6qhpdlqCrpzRJVbntq/1GfS1TwhZ
	I7uBc3hp9HtYzpep7vrMX84YzKdqq2pKz+l3gC4540UD1Ua/mhDLr9Uko8li7cXI
	NTsS0+6nROaf1TTeXLixL0gHpDdJ/5iGF+ijMix86ABm0ztJNt/O5fqPEcZ4nz/d
	10qcRmxFr0SPwMqTOYioaqtVRywPpKUb39ZMCGGskz91fBs8MJfmly3ZhnyZQ7C/
	5CsA9dt83dWmiNJY01vt4SUzY4IZ8wpC6eVDW2iwr6U/QC3s3uPZw3W3hUcSrKyh
	DZR4ow==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunrp4w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:36:01 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9493e89d4f9so121132585a.2
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 05:36:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514561; x=1798119361; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q7KeMgTnsnE7i+Scfiie8pgwt4CuyspueFZ0qnMKlZY=;
        b=HUuFloUDW28+Jby5mcAPbo7shky9892vfb8HEQ/Kl6qbyXw5ipq2hXXdOA87F4OyS/
         kmNVSRAV9ymkZijZAr1dNYwisfdrYi3zL1MLa5oHt14+CWSMUTlAnQhxjcvjnwxLBeAC
         s/9jcgL03ULMU0l2qJnu/5QWJbPkdF/xiX8DdGQaiirfNOVCpvxGG4qqwa7uOFdtUlJi
         lXTZZxBesuDTyQtvMN02M7oPRLXbAe8KXrqHs6ZJtoskb663Bngtwvhl7Zsnm89s/J/d
         4kvNvxYwU+bkvLUxUP13l0j+KHfaqKdhcAKvoubShWV6lp2zer2HVzPSxvp2QKChAqsq
         dZmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514561; x=1798119361;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q7KeMgTnsnE7i+Scfiie8pgwt4CuyspueFZ0qnMKlZY=;
        b=eH8kDpKFLc/h0kNznyGqTQ4InBuPv74BsEA05z9/vwn3pRXcU5BSTiamBVxbBL7HfD
         YlnXu/CctP8qudBiyj4lAZuIFI8v46+5U9LyMp3bbAeVaTZiR39KGqP7QQWlC9XlMtSn
         Mm4RiSz070P/FAyIm3GW6Lzk4nDR+tK8WtiMjeAG7hqnp5OYw7Od9PL35xmEePnYxV1i
         9U3bLPF7A1ivur2udoFyWg15O96iqcyReNqQOCp0BdpxbautrICaUVdq4fSBX1BpYMMY
         /efHT55QrgfZiblf9PtN/jC3iXXHb9G9v8Azkras2PN6hx9GNvHGVHjH8oRTimbl8oPX
         AGtg==
X-Forwarded-Encrypted: i=1; AL+hErHDZHx1AOZMtO8gJwiiVWmq6AFke9vDrDg7537MMKt9iTNBe9nd7//15nMLxU97Sce62uNgTgtt1GI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsseNXo5XCoADXIi0oJDntG4FtPKKph/r/fLLTwXiSaS0kekQr
	WcjIPHUd3ZGzid0Vkx2oQobKxuqodGYQ5bDKPm3IJogYl3rugTKkwXZ4+gRHCx7L04Z1j4mNlwc
	CpsDdA+7aRkE4tsAmxRD/2LD+15f+NBHUgFy3utjm4UuoU/5zrWkLs6116OjKutg=
X-Gm-Gg: AZFdTZce9twDAjEXfqK/dIuhe1E9WkS4Lslvge6P3wqVwC9Vc07tQFI+2Wgo0GoerCC
	WssBom8JVTScpRNIH6utnRURHHAczETnHZkwl6wIgSMvbe8vEwZ9BQHG6mwy+G1NLM8doE+3WMQ
	D8MZtZ7LHuunCaCK9lH5Z/qI9XI55U2lwJ7wawFfG+IpwebSYjH9qULZSLa9pYwNxlxRZnK3cwU
	h7s6ktD7XtEL9xVsJbyuBXQOYg0JJ62qgJP+sm+zpXNO038eLpuTChxmEtexEqsX2DS8jBnzFQX
	aMe3YktX3GwWIS1bOrDW8bTyLCJchwgHM8CN2eAs+bavC4BK7omPKhsVqyYBoOwmQLZmVUNcrQU
	IF0fVEoPTN5bueuXGXdlcYM+GcgObK/ArsW9uXYj111MBll4dD6pUVdDr1WqZ13rboZL1xqm86J
	3e4GlcIVjKMoEfSqfxSooX/V2RSb2OPsCc/fngw+D9eO+65nKIHXr9QBpzfylmJaOawM5ShE08
X-Received: by 2002:a05:620a:2801:b0:94b:8ce:97f1 with SMTP id af79cd13be357-94f13b31602mr286322985a.75.1797514560720;
        Thu, 17 Dec 2026 05:36:00 -0800 (PST)
X-Received: by 2002:a05:620a:2801:b0:94b:8ce:97f1 with SMTP id af79cd13be357-94f13b31602mr286318085a.75.1797514560239;
        Thu, 17 Dec 2026 05:36:00 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1788357e87.27.2026.12.17.05.35.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:59 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:35:27 +0200
Subject: [PATCH 6/7] arm64: dts: qcom: msm8996: add CX voting for the video
 codec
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
Message-Id: <20261217-fix-8996-venus-v1-6-f84dc98cad59@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2120;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=RtqBSnecFHmhQNFR0tvseCYwVyj+p/RC9Iyja3eV8FU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI+Uw4M/b9FS2FIHWOXFi0Ub+qaHGBqggMlZ8h
 sQsHSL6ufOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPlMAAKCRCLPIo+Aiko
 1cJBB/9p6EVWwmJcfts7fffHYpbruc4/cgS4ACf/IRX3Lh1yxb+ZVdq0ugPChNDyAsR7l+CAPV7
 CZvoNxx8Cu/L3BW8t4MgyRAQ1XuUvQLyFBv/p8DGZ+0Y9ZNWST7B0836ChfAfOmEbz/HvtHQRSm
 QEJGVfYzWLZ6s9J7KnY6NQtQDCPK0xdKRkAFrOJiI29LbPUooNlPa1A3VOa64p7KIdNNVJWux1m
 1/4ipiCmyPWGKMxD59mJqEdk+CJ+7uzBrGUp5QjIBlUaZtNL5TSfAIzCnWA5qSTXdgjtUXq/Bow
 DfZY+VhY4s4pl2qiq5XzUlC0ihiskSFTUoKQaGXPnHRgOb13
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX3TbNeRgznDGm
 esWxUgL7HDA03V4+r07U55YmhoNstpuwWODce+9HYYva1C7CZ31qzD55IkiDGsixXpIQ8In/lbC
 Sbo1aq7qFM3CcZAWpGylgksKlWalx9M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfXxtYFdtgPB03b
 szJShAbFTNc95knTwnviyHv/JdQzmfxit3lcElCTlX5m2CnSCaZpDSAfWGC9CqyBP2sCBaVxkKa
 6jKugwLILSckmvcp9CF2a7a//R/6qViqfzN9owEI8wSdGQiADkbrpUG18lcTaQuWs2+KxK+CFoe
 jfT4TC0Li7AatAQlu/Ts6anKLhH2q1qSHQNGI7pbreYX+CmBggOMt13O+xSm7qXr91EZ5gd40HX
 SoEIV/GyxU2tmrvZx66krUC3XyPw6QRjlHCRXfrtlNMLTesVNq7QBMUny6/mYWc33kprAjZjUxZ
 3wXhRtntkxv4C5qhCA09nplZq64adAvBeLpwRdxW/NEBdho/5SGnuywl4YqGTg4vpim1I5BgSCy
 4DDZFPFHvlNkcdiGgA7mK3oqwsuEuCCzrGB7+0C4TQ7C0cCYkChMrZb/Y2a7FjZ/gdA6ZBqB1WU
 UIQMbvdFhp1Ebf6WKSw==
X-Proofpoint-GUID: AjsxtF53lv_CiJ2tny1T-QNj0gosIT6A
X-Proofpoint-ORIG-GUID: AjsxtF53lv_CiJ2tny1T-QNj0gosIT6A
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23e541 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=0d5zz_g62M3In1ZW4PEA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

The MMSS clock controller drives clocks whose rate requires a matching
voltage corner on CX, but nothing on MSM8996 votes that corner: the venus
core clock reaches 520 MHz for 4K decoding while CX is left wherever it
happens to be.

Make the MMSS clock controller a consumer of the CX rail, which also
makes its top-level GDSCs subdomains of CX so that performance states
requested by the multimedia devices reach the rail, and give the video
codec an operating-points-v2 table mapping its core clock rates to RPM
corners.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/msm8996.dtsi | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8996.dtsi b/arch/arm64/boot/dts/qcom/msm8996.dtsi
index a75347a2d4f8..f1050d528957 100644
--- a/arch/arm64/boot/dts/qcom/msm8996.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8996.dtsi
@@ -935,6 +935,10 @@ mmcc: clock-controller@8c0000 {
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;
 			reg = <0x008c0000 0x40000>;
+
+			power-domains = <&rpmpd MSM8996_VDDCX>;
+			power-domain-names = "cx";
+
 			clocks = <&xo_board>,
 				 <&gcc GPLL0>,
 				 <&gcc GCC_MMSS_NOC_CFG_AHB_CLK>,
@@ -2425,8 +2429,33 @@ venus: video-codec@c00000 {
 				 <&venus_smmu 0x2d>,
 				 <&venus_smmu 0x31>;
 			memory-region = <&venus_mem>;
+			operating-points-v2 = <&venus_opp_table>;
 			status = "disabled";
 
+			venus_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-75000000 {
+					opp-hz = /bits/ 64 <75000000>;
+					required-opps = <&rpmpd_opp3>;
+				};
+
+				opp-150000000 {
+					opp-hz = /bits/ 64 <150000000>;
+					required-opps = <&rpmpd_opp3>;
+				};
+
+				opp-346666667 {
+					opp-hz = /bits/ 64 <346666667>;
+					required-opps = <&rpmpd_opp4>;
+				};
+
+				opp-520000000 {
+					opp-hz = /bits/ 64 <520000000>;
+					required-opps = <&rpmpd_opp6>;
+				};
+			};
+
 			video-decoder {
 				compatible = "venus-decoder";
 				clocks = <&mmcc VIDEO_SUBCORE0_CLK>;

-- 
2.47.3

