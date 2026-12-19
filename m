Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678865;
	b=tXG9nAPiitb9wIFb9nGQ1k7shKuBbTOJIkLKLGdRX/iTdnsyM41gESo2ZQuAKVbhIzX8
	 GiyisYTadQTsr2AGD1oQRBl4f1o23iE9qrHwvms4XDjREAIAV9Q+U1cQtNxnaJuPMP8LR
	 302aRQ5ZN0j4suoHd5o2f8dpq6flCJjhGny+D6K+aoQGJVSNTaUHVOQgeFnoZ8bg9QpvH
	 mM4xdE0JlY/2lNItyLTmJZTjsw+dp8abQSUXZyPet4nUQ+xL3uw3dVU7Q2FOLeLy8tXcy
	 mcJ9u0kR3ju8vxgUzm4peI5oiA2ZDwP9G91UqT6ACNNdQvBdo132tyf8+bvdhs5aVFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678865;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EKoaAwGSSjBHdnmCV4oBszVuIsp6d2RnAU4E7VVcCG8=;
	b=5Ls9m8K5ve7x3hHKbtHn7YqIJJO0Z9+LOaiPeDBv7cEIVdDFdx0N6lZlBdve0X8JzMi7
	 MgCb8MmV7Bkwux3jSPdAcwATr7sieSV4uqI9KX4rMRy4u8vKSMs4K67tOB57qZlfLgWar
	 6tlyUHkLHa0t/A4XF6JE/SIIyfuUmjxuoFetWegLkaY2RlIJZs8wTpJeNzzSb08MGTEvh
	 l8/LsEI2qlh3AvrEj1kLgwIHIgaJNWgoQEMHAgP3fN7YYNmlmV5mgVoAMlzSwDq/+TGsP
	 fT9N1NkqZQzHRHNKcP9d6tyugJEvpCFCCQjG2qge85T9qP7h5d9A85R9VCV5d4VxF0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QnY9ua+L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="CZC/upeu";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E2AB606A32F
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E2AB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QnY9ua+L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CZC/upeu
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uAFQ1805405
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:14:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EKoaAwGSSjBHdnmCV4oBszVuIsp6d2RnAU4E7VVcCG8=; b=QnY9ua+LwQ3hh2oX
	I6d75YpaTdArZIJCf+I7Ur7Bu+IapMEj79/BcsA6DrUDlLUMIcYY+L3WE/cCjfd1
	m+qYlL3oOE0zEk7OK3JMSxdREFyZX7Q9uNoApebBhFbglZTm3GgToi5lIo9xdoZQ
	JRv/plrnOTeyY5r5kqIbLWegEzPzb7uiL4XmCCBu2odhZpYItLRg4goHF1sPruFj
	x2G42kX2ZGZjnIoX7JtaQOOEEJcZ/YZ4C7Md0DHhLl3B03sfzQzxCAyu6W4kqxVa
	UuNCWG7z4ixNPo4iem0CXmqjcvvoPT9j1hZ0ly05y49UQN1A+MGvWK6+SZb8Wjtt
	5HCTuw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0ugsqn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:14:24 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b075c37d7so670931785a.2
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 03:14:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678864; x=1798283664; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EKoaAwGSSjBHdnmCV4oBszVuIsp6d2RnAU4E7VVcCG8=;
        b=CZC/upeuq6MEqzw6OortF3Pdl5QeCRj3+dnYu27QCACfsRQ8bhld12Wf330h+xPUCh
         bCYVBxLFmj2Lmy0J+/mKSfgqWukGv92vRWwit+DagtAjh/47idi1aiYvggqOWio2RBhA
         pFyHQwZKn6pVlf8LHc4bKcUm9xfMCAEs1gOnBeYwogAC/i0YHBLneefWMREZrPOeYxqc
         eExjuogamp8Cj6CxiU2TOvn4q7OIbRjgkEQTzYjhWpUFBQub61Dfel0tOnYwLoUeDWLg
         Caz/cG0CXnKwKT95+PzkrwoC9qkGLQ8j4ooTCaMInvkqHgv3739aomRrkZqWvU2MWkbe
         G6dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678864; x=1798283664;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EKoaAwGSSjBHdnmCV4oBszVuIsp6d2RnAU4E7VVcCG8=;
        b=WCJXKe4LuSscLYruWUUn0Pzn1MbkOIVkL7BaotjS/8fXLq0jBorhgi/T3YmH/vyhoX
         ySwOSrSELzTsEGod2A809lqeeoXGxplXDWh5N3+rmlsXpZQsGr9yThG+c8iNW/77QBtP
         2s2rssAUWI18oxZ4VlDPvWiO2ElOpj1x/vOUVmDqVO72f7eITvd2tMDljJVHW9VeTWW2
         QuqwhjgqPaKgjg5CPPQqrvCd5DOO6+YTL5UfCo9LYtVSGUYa18JzsmsqTTfNjK/s+UpB
         k9AVmpKbhsSddGCdafUkCHJOe+qsfRts/23/VhyLzxxTDux60CDWYEFBaajBq/6vCP0p
         6h4g==
X-Forwarded-Encrypted: i=1; AL+hErEDDqu6L94r5md7XsTrvCCAO2YIvM5wJTU7Qn1x5HkguOhnNhbTbntzlZZCtATi/TIIhXmpWtgdJyI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQj8Bz21fzTFFBkx6R4U3R2DuuLsV6R9XZR2yXfsTkLOlUaeJR
	RsmKkJerJgYdxt1bCwmNXhoYTB8BNbDJsdI9/P5R8U6q5g38pq26ItL8/Nkps90n+JECo37oML+
	ibDvYQOJr/dgyTQ7+4n43CpMHMF1ZT1IWOtSHYd6BzITEBNyisGbhfurVPuL6ktI=
X-Gm-Gg: AZFdTZd8lBcTjOltzQLdInMI+dmN9QLy2JvIo/5fiLNAz7HTWPq4n8UkgN4KhieaS7c
	tuSz5s0ds5Wn6aWFg/n3JRsNiUU4WbNLQUNvPZl6D5s2eNNl5JNOXm9FqXqcrJPWagpePcoZyeO
	RQnWjoSjpPQaIE+q+dZo75OKb35ppky0PbNz4LAPbVwTS2uvRWJ4Gtuzz5mNS+I89Sa2sUd/RO1
	ZnDyqXogNZQViYztSt1rlEX51uH2tFHBwXKgCe1LDMSXwIXT+gOFeKyKraSu4Kh3giG/b+KoZL0
	35G5Kea48yv9HBzOLPqljOp9skEHq8tAfWACFTih34XXAXK1AFxXwAVHRFlWQ1jryCfKavtRx9h
	y2mYuMVtP2Ik4ZhsF3Y3mBLZC2bOPvSWMxsVku8L6sOmJeazg4dpyBjE4H09xCz+bU2ihol5cDf
	BRNZ4kjAoikfGU6j8ZuZSuqjeGh/Ewjh/uRVN07M8Zo0NltJG2Arb6BWHQ4yp7RNFqKbegw5I+
X-Received: by 2002:a05:620a:400f:b0:94a:d402:8706 with SMTP id af79cd13be357-951d9dd8172mr236720385a.3.1797678863793;
        Sat, 19 Dec 2026 03:14:23 -0800 (PST)
X-Received: by 2002:a05:620a:400f:b0:94a:d402:8706 with SMTP id af79cd13be357-951d9dd8172mr236715985a.3.1797678863341;
        Sat, 19 Dec 2026 03:14:23 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258d4sm4102631fa.4.2026.12.19.03.14.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:14:21 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:14:02 +0200
Subject: [PATCH v2 7/9] arm64: dts: qcom: msm8996: add CX voting for the
 video codec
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
Message-Id: <20261219-fix-8996-venus-v2-7-ad8a4f82ac14@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2147;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Egajv843gVT4L7wfnArqjdte7U7Ad2cLW8GoH2whTBw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmb4KkvaFkGfPmbdJNO9VU2F8hj/DoI6gzmz0
 M5HWYIg1K6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZm+AAKCRCLPIo+Aiko
 1V1aB/9lFwSSrz0sPRpoi+9KT2y4g7lIPbZsaRoG+uAF594Sg649KR2W+OPCjqJW3n6znt19W29
 Vf523qEnPH3rEzaGgAI8EuNb8/x36o6xRUIeebGVK8MdGgxRKCBVb0gNaAYIWNJnBm+X7OWv0XQ
 006Lpcm1gPssVh/moqdXxdbQ8dZSZ40YDvi4Xah8NwSVcRBbnaxvSC3Eb7BMVbcFQZxpnmWfI0Y
 L0x5IYNwA9KSShZdQAljYmHEZVi/LrmSdTlHZ2gnVqBmYDjavRvlX0xGvhRzbXhLxcOB+mD7k21
 4/fsyfj7g60PJhC4PhNh7/d5CFQEJBgF+TWWo+5EsqCO/wWk
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXzNSC2D+h/jtg
 Z7InQdpRa8nmmbInHtCUKy307Bj74FpazW3A2A/cIW2JrFWQezJeD1pc9sJjjjw5sZZgFcnIFLf
 t9/Tii5738sK0nCTF6dqfU85cbTzjQhdCf9oHrHCxBQu6u1JGTD4pSU9aF3b92eK6vVtLHC+9oj
 MyG8eEa9vS9QYJB2/jAo25G0Gu4amDEAktbLA1LEPqLVHB2mZTDleJ0Ly6gOHbSferVtsqDy7dn
 Vi2RbQRq2nVxXTDEyhxbrzvTBjT7lw1WdP9gtS551i5Xdp5VEe2PiQNvkv/uJ7HqW/Eekdi1qE8
 5toruvXhTg+eBfvgo8sUI4aHjgfqA1Bti+Adpv1IUlUFKHvV6Z7jvjvhTX1caSonsw54dhRGqgy
 dgi/+ZL4hPEMOsjdGgI9wLoHwH80JfOCvCRiWv7PQrwolVeW0VIPFw9JAvHWhIvFZiPmLRb8tlS
 fql9ZvXRIKzaXm21qOQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXywEu87IH3bjP
 ZeT06x4NW6nOEI2tGZeuZw16jftpXASf5Ui+gdWqWW/AJ4+ObuQhhJoewXUXy7jy02u8baswFqE
 BvOaxjsYkstUurDj/2YigGhLGDKNIdU=
X-Proofpoint-ORIG-GUID: pAMdti8weq9_rW38M_f-SWo7RTyFz8MW
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b266710 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=0d5zz_g62M3In1ZW4PEA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: pAMdti8weq9_rW38M_f-SWo7RTyFz8MW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190044

The MMSS clock controller drives clocks whose rate requires a matching
voltage corner on CX, but nothing on MSM8996 votes that corner: the venus
core clock reaches 520 MHz for 4K decoding while CX is left wherever it
happens to be.

Make the MMSS clock controller a consumer of the CX rail, which also
makes its top-level GDSCs subdomains of CX so that performance states
requested by the multimedia devices reach the rail, and give the video
codec an operating-points-v2 table mapping its core clock rates to RPM
corners.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/msm8996.dtsi | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8996.dtsi b/arch/arm64/boot/dts/qcom/msm8996.dtsi
index a75347a2d4f8..2f5d6980c316 100644
--- a/arch/arm64/boot/dts/qcom/msm8996.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8996.dtsi
@@ -935,6 +935,9 @@ mmcc: clock-controller@8c0000 {
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;
 			reg = <0x008c0000 0x40000>;
+
+			power-domains = <&rpmpd MSM8996_VDDCX>;
+
 			clocks = <&xo_board>,
 				 <&gcc GPLL0>,
 				 <&gcc GCC_MMSS_NOC_CFG_AHB_CLK>,
@@ -2425,8 +2428,33 @@ venus: video-codec@c00000 {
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

