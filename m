Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833789;
	b=H/Ky4HJMzfX4/2MvuBg+Ns3oji9nhYfNtAI5dV1774LexSMsFSXtXtS+v/bYtnDNy772
	 EOuFFHwSIF10kywbImR9mk8XOsM5X1KrrLhs5nIpFfC7NivwSOIpd3OG+HYocJONRrVqo
	 9aEEvLdKefQFn3TZHRWAUgxzO59GOMdybbsmjsw5ZFs5Y+LperOlEUPv6Ki5pzdIeY7WF
	 KzZZdjRYivVxpxktJnxoCVZkjlxyISLVFtAQQiFxcQIMNSyZQLUrVQiXVl+bw0D5brEii
	 FOPAFKpC8EC59so7Kl7Y3fJNuTKaj5Je+tTE6NlqOJOKN2yKPlcS0CMNBE+8XFjdqFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vCO6bjuU6zrjsZKxFtrmgWpNZtSWh7OE6ae+N2LVAjg=;
	b=HKmFkJUNM0Zbn1+S+9BgW74CuOygsuINfWm0EPqHzW/R4c7lQYv/wPBOYuIoWm5PO76y
	 ABNtI9kv7WtNZLHfuzVTCpfXLj0hQwNNbPyc/rECIF2fr8Ss5zHyo/8dbMyhJk+zWHk/S
	 vaThpGj/KXzdYnBBYcyoLGdsA/D0Sm90Zp0A89HZfWzLXrA+XgdfGRXepbmBf8r6h3n+V
	 JbCe6ILzjh6bJq0PwUL58f1gOaYKI4cjseMZ1oT4Wm2DyUK28rqCWsI9hXKMjQUkU3tHX
	 l6ge9lzzxq/iy60IUcBebiL2BlyY+B71wALz6FQKc3LI3In5lYtuECzsn6vKp0RNj0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DqicViHN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VOrUaVgr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F660606A33A
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F660606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DqicViHN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VOrUaVgr
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aWiV1414277
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:16:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vCO6bjuU6zrjsZKxFtrmgWpNZtSWh7OE6ae+N2LVAjg=; b=DqicViHNU1C4KbgU
	wOkPDlF+Mi4MExTlBNXKmkq87r9vREw4MKQkfM/KZNhFJY85Z1kwCbz5m3LtdKrf
	wm2qcwXI4wLsbqhD0ad6QZse+JXaqcYxEB2WdDi6JfqE0H5AkP2zLgmPHo0iO4Vx
	JBQbEumJB5eWboPrwKNSOduqJlLwXw6tAQqB5s2kc0t1WWq3TGYiLXeXIfAjvnah
	OL/gKRU4inDQSfpTTKtlPv1QHvZUZpJqs2o9RtA06s8p4OESXA+xGX+AejmxRZiD
	gt8S7ajaQbQRmw+dMWgewSHDVW7ZqOyWmF8D8vS7Ogz8T1X8H4Nbps45yifKbP5S
	psnl0A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj544xds-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:16:28 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso3182903a91.0
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 22:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833788; x=1798438588; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vCO6bjuU6zrjsZKxFtrmgWpNZtSWh7OE6ae+N2LVAjg=;
        b=VOrUaVgrb1udwZOYvdiELj4PIn+n1lqaigGE96RZEex/CY2LlIBwa5lIMm1BfR/Y2N
         jIlMWyxRsqkGghG8rMfOeNYUQMRqnsbqMSMzDwDFs0UWhnf4NiXGn7U2kvGMe0YnoUZ0
         6AcxIEqCqT+4wT92QVaAq6Z0fNfenNby+oQIaQeQd+PlK73JpxP9/wrFt27C4Fu/jS5L
         9yPZGqJmjW7dOLzl2SD0DHnHCPUeeiV96MXPY3NE3swy7aw6HKs5mvAmuMCdhNbfKx5q
         8LLWa8Yq1HLqsCNcwnOw62jSC9Vp2XWkQp68cJgeLT0ZMR72uLnMiG+Nla1JrYowgCbf
         9kYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833788; x=1798438588;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vCO6bjuU6zrjsZKxFtrmgWpNZtSWh7OE6ae+N2LVAjg=;
        b=eFyOfIMejVfxVx2qvRKWjaFD0Ki/Poh2EjUjCG5PbPohu30aqaaXfNCGsGtyB1YSRA
         Ig9HJtWaQxZuPV25LQm3ne+T31/GA6DcNBcJuvLAvbotnwL9nXbE5jGuYHsKQgMAgk43
         H9b1Ns06EpHbZrQJoBFfzcvRT2w07AkagDD10530IQHjLyjPATZq78vbpByy1ch1OlZE
         zivlxAvov8TnoZahF04bq2rzaPU0t9fnRf/bpJpGoElMuvunBhOxrYJehtM/VExEbX39
         xQs4oEy6gGhtHmv5AmctzcF9XLQxlcxl9FoFrriHPCY8t+qAzDBdrL6ovxKSK+hnt9Y9
         nD+Q==
X-Forwarded-Encrypted: i=1; AL+hErGR2/LGqSHoWf2QxafLQOjYjUaCKOhTCf6CD/LaVCL7UtZ/HdD0anKN4xTLLFN0ZJGC8CsIDIlzPWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfOex1vaPYo+lzrNKKNT73tUnhwQqGSMqjDtjHXSX2ToTASTC4
	VYambgoKO6/Fqed4l8AojSEnFvaq1YEbL7rIXvRKyv17tz5MrhVLEX5rjc8zKTiOmWB1Sxd9YId
	w9UYxA7w81FTGbq5qrdMAT/RyrCAZryUSejaMw9Dv8Y73F2P0pUoCPCbpUqZ0xHY=
X-Gm-Gg: AZFdTZcPp9Wmhz4kx3a36aePdtvEfdAI1DoG6mMtitykN6MzXw/HifZpeRH0t091hFS
	/mvJnNjSrrtSeyJzp+X1CUDrURFmtM27ROri9iDtD4f/NCiQhEfLTBwXy5dg2OTT1TAZE1SFtiC
	Tn0yXPJX87aQHfkANSSHk8fLmJkmaecpHnhQ0yYUhZ7VPLLKKO27OyHk5HXTie/Vbmj52GeKo0H
	zy5ll7guOczJcdG+Ykhi+MG9NOA0Ow5ZCK5WRum5MKxrit6VeA6f7cvDi8DkxylYW+lcJly2onj
	mLoXJ3wJe5O5dy2GGB1NzpkSkx1FrpdA2Y1mwNNwPkr8JPQwu2Ln5VrfhamDVS9snrybBfNccjs
	LkTfyfvDxcJ02IE+kt9TI3JbzEP4ECDra3eVJoy1vv9bGzc8Bmpiessw2/r5lKxwsLLxeSjUjRo
	yTl0c5NOE8
X-Received: by 2002:a17:902:ce83:b0:2f4:d8ad:d2e4 with SMTP id d9443c01a7336-2f58cfeca5emr44197455ad.73.1797833787351;
        Sun, 20 Dec 2026 22:16:27 -0800 (PST)
X-Received: by 2002:a17:902:ce83:b0:2f4:d8ad:d2e4 with SMTP id d9443c01a7336-2f58cfeca5emr44197205ad.73.1797833786880;
        Sun, 20 Dec 2026 22:16:26 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:26 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:10 +0530
Subject: [PATCH v4 12/14] arm64: dts: qcom: kaanapali: Add GP M/N clock
 controller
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-12-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX0K7YsRQhabyr
 oGU1rkOS27N8TnWSpR8U7pJnZEfedErgMvsguR21S2f5J90nVjyPVgZs1qin6m2U4Vsfwd9GAga
 gIpUe2Ri8WdcmJxzz9VIOyp7pHBPUS7cC2UNw2iyjQdNx/dB+2SqSrvUqm6hi/iz3e3h4GmenLY
 meJwkqaaDWMp41/xNArY2BoTfrUoFzLEMkG2ZDpxu7YsA8ZhUGZ9ilkwfLhhAt53v+GxvydobTi
 o7lxk1B5w56fy4+l3NHmkHuO6KFS06Lf9hOwq0Nn2jD6aYQfbDD1YP+c5daXHvqhg3Ws8pR1+hR
 49xndLecRzcFThWIoav7sMTEjN4zCahNQ9yngLRexWelV5ZFXqVTriJICwtyfu3645Uorl3RHlH
 8NoJNTKZLiIVJZWIqcm7GZ7SMqq0PM6a70R4RQ35jdJf3AlOPJeRuqlBpJyXnVkCKmkoo1YtQTA
 q+qwrvbh6sS9XZhZ7GQ==
X-Proofpoint-ORIG-GUID: YYxnE4FzusBUjHxdBSTFHWerq3y2jtha
X-Proofpoint-GUID: YYxnE4FzusBUjHxdBSTFHWerq3y2jtha
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b28c43c cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=pimPiyicOD4MdmKq59kA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX23IZzPYI+ZrS
 nZFLaIhImCu+bi6jJvPu/1cnsCOD7E6FFc0ICv1S/IcWCUEIoqTz+Z+ECaf05FgV9NAGi7dG0SC
 qZ2vNHdPY6GO1+3psPsTdQaLkY7IXL0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for Kaanapali.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio53. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index cf17ccd20d3a1b02503e3c56bbae85c764629535..9c90ef409ed4cc64fbad8e4d84c6e48f31698c1f 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -3549,6 +3549,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,kaanapali-gp-mnd", "qcom,sc7280-gp-mnd";
+			reg = <0x0 0x088d3000 0x0 0x1000>;
+			clocks = <&gcc GCC_PDM_XO4_CLK>,
+				 <&gcc GCC_PDM_AHB_CLK>;
+			clock-names = "pdm", "ahb";
+			#clock-cells = <0>;
+			pinctrl-0 = <&gp_mn_active>;
+			pinctrl-names = "default";
+			assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+			assigned-clock-rates = <4800000>;
+			status = "disabled";
+		};
+
 		usb_hsphy: phy@88e3000 {
 			compatible = "qcom,kaanapali-m31-eusb2-phy",
 				     "qcom,sm8750-m31-eusb2-phy";
@@ -4998,6 +5012,13 @@ qup_i2c4_data_clk: qup-i2c4-data-clk-state {
 				bias-pull-up;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio53";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			qup_i2c5_data_clk: qup-i2c5-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio52", "gpio53";

-- 
2.34.1

