Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833750;
	b=QYGr/eIuIFw4KQWFz9cm7t5GQWbETdLys52JgBbUW6LM0Bh/Rj9lf1ige6+O6BIjFm7U
	 zQgXdPdbmRKphy1KectDqCBH3x+6cTAhLMEoFXk39n9RFYwy7oT9PqjvJ9nVh/AdvldWM
	 zkjuUOsOjuzIDnmmy4wF9rsrNKiZsnk/ng0GId8PNJknYr1eA3H062hgWNredP3QP6uxd
	 AZRuvVCBnIhkvDizUshUza/kJDdQqavJ4VdM01UN5Kj5ybfRawal8cFj/yuNSqz4Ybeba
	 th7r7zrbC+/UDjJ74P54uPuIZS0vRvuxR3nhmrdQEpC+hdKg6bhSH2F2U1rj+OVHshg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833750;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=btlcSdqV5jTYTQSssW3pWW39iKegzCvI972FmwWqElw=;
	b=oLD63qm60p4c3MrxZmSUrmWoZg0gEErEE5tCu9VRDd//ZCmcNlonvpF2bVceUebZsqx0
	 ISBg0mp62eHWhdAK8peIXBGe6TFdm96OEePzQeIfjuYapvWC+cCeVs1HwvAIuuzlgPCET
	 VEeKzIZ2hqTvyUHm3ON+k4w2HS0jPQsSRsj6ww5UpV8Xgc1b4v6CPImhX8wIwno9YHXKs
	 Wnuk4x9BkKRKiuC8gXEryK5JsVnp9IhxzEGVbYHOP6PsCfxgZ1QVel7KwvuyqLHtx8/Ow
	 68R95SnDRNDuPCLGyhJN73KZwupSg1tNSDancjYn9WsZ/WqVLCKXonMWwoKzyhkDXHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dhuU8ai7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WVlcBCQU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D390E606A31A
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D390E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dhuU8ai7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WVlcBCQU
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aluJ1414544
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:15:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	btlcSdqV5jTYTQSssW3pWW39iKegzCvI972FmwWqElw=; b=dhuU8ai76ediYUuF
	TBPCtdVa0ARgoQfPZZDc1GAGJsVMN2Ddc0natEtRap2l1wFXUuLKzxbp4NTiExR1
	o5+cqikVVUp0Oddk8TKRjuE7n8GP8Wt1h8B2G0W56f3M8sPYTu9mxWbA82oBcQQ4
	HRqResQd72Ew/m+bi1F6vSxEJ8m8OUbwmTOJkATc6xrt9hVipCT9NQixTcPAJGgq
	5Yfayhkhr9WCEKCZMMvwWkgmf0vIHkHwKiRAekAFlLnY060VJ4DeXsv3ZYpSD3Lq
	0O5DnG5fEO2unOkNCBssIOUesJ/9XVLcyDCEUIr8BOm61vdgYFXNHL+jwWY3Edxl
	iv19/w==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj544x9t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:15:49 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1426c0ee8so66225375ad.2
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 22:15:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833749; x=1798438549; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=btlcSdqV5jTYTQSssW3pWW39iKegzCvI972FmwWqElw=;
        b=WVlcBCQUX3uWIwr3GI2tJ5fZ8levFTJiinQ/wVL6BOjoO/ci6XI880J6JAlWJ2o2ot
         FoU+J2RVRUY49/kTg7/BpIYddPyQ3dBU6xwCl3yUY9wkGo63nxUJQsg7aG18T86kHhpe
         YYx9vETKgy/jFvf+PLiDlSQRJrJF3hxs85rhnbIz19ewIEnoiT/ZQN3BoY5vdSzj41NF
         rAGrj/s5vQKWA55j3YOFLTmF6lGGKSaL+ZvZr3TlnXW8HF5U4fogD2KlxdGfz8cwRQAs
         pvnpvBh1o0OQ7hI2Tu0TpHzZr/7n4S07r74fkCKw2hJ9c75u4z9YYsKp2epxLoiQ99Nn
         cptA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833749; x=1798438549;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=btlcSdqV5jTYTQSssW3pWW39iKegzCvI972FmwWqElw=;
        b=lc4LcjnjqRBM+aatLzms6XJCRBAUjF3yAQ0VmShytmJGpKVVJnKegqIR0X3OVjIt6W
         F4ZokByG3z5DIbvemyk22GBOHM+ZVqyzzUxX96DeB7uXN2yPVopr1PTS8ooSxPNQFrzK
         G9ozx5sHXilct5OyQk/IWHI5ZYrLNiQmxVL59GW4r1HF8sq49gAvE2ZEmDVJhOe1p/lH
         0o3kdP2eaMHWnftwJOPMyn806kVYRoZJMQdGiVaxQWfIoWB/oKXgumYtjmyXQ6j5JgpZ
         F23gMCEMhOrt+4AbxuFj8ijQz0hm85zPaAxEdMSV3QNM6ScN5TG84MjD7c7Ie95iYj1e
         vqsA==
X-Forwarded-Encrypted: i=1; AL+hErGv/tCyLYtSy3XjJyXbt4VESSvxXzXCr6DukXomt/5FJwM0fY0ArCj8WcUeoReKRRt+CX98IqEhktw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIfJBh6harTtdkt0cm6QES0qJn60eOcoCPsP9QDfl6puzxlOP0
	hkn7enph9QuyuxPHWeRePdSSHSeGJMU1Rx1SInUQ8i5WW5gbKRdJ+JcczNv6HfYCUb5O2QoIDvB
	RMnp17zdzupg0A64RyIrdDUZxomOgUcPY135l967rDZ+belm/q3XShm7y/U1x694=
X-Gm-Gg: AZFdTZcK9t2iGmU9cmYW4usz9FSttl7QErBacGwv5FWBqF+EVnfILj+k3rD9SXPX1on
	Deo0qNSpdxq1k+NzjZYPwA4sGGIr7ArBouyDC+ZYdNukGp+6/e8fdgcQm1F0w7GlrAn3ek7kdI1
	nPyrW7O3tEOYS6gJmmjEQzqE9cXZdxOPzf0AWIAsSSm67U167NmXW0pk+S36vBl1Ajv8mKENdjg
	bAKRAnX9HCImmcLneqw0odgUZPJqlTJrbtNuh6RFnMAZ8EiOVe7bbdGVgYZx7h7fP9aBvpY8IDv
	y9caa7MWUGkoEoBpr/Lz7cFZivQUWPaZAkhLLT5XZvQtByxLDMKfSA8iEaXC7UjGwl0dxmGDzSK
	Wp6nvid2dQMjMw47KP3L4VYqKAiRK9aZAOYmkC+VQd2bafl+C4e0a21+aCxKoDmIlUXefyu4+X5
	HlSxudbQ1j
X-Received: by 2002:a17:902:f711:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f590d89901mr51217175ad.40.1797833748674;
        Sun, 20 Dec 2026 22:15:48 -0800 (PST)
X-Received: by 2002:a17:902:f711:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f590d89901mr51217025ad.40.1797833748227;
        Sun, 20 Dec 2026 22:15:48 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:47 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:04 +0530
Subject: [PATCH v4 06/14] arm64: dts: qcom: sa8775p: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-6-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX6xXyjdMl+VBz
 5XiNG73MmUR8h+8QtilHWnIAfnkwCj0pmQyDbwvjfQhQAXCUhdRv1DXQta79ulhrJbDZ0MZ2nO1
 ZGNc6sN+LlB9LS5tH3dWMARkgYNI1vWHUJ5sjGgtjPCYEz5A3GGNFhrkhZxIa/jDExifouGqUpP
 MezQfr5wRV7FiAytSpyNI4kpFv5f69Mq664lDp5tEHp3HkrkVVVFdAEC+BCHfk6xIse6IFOy06D
 HNoPE6y7iulsbLLxdWT0VVbGca8EKeNW/0Gm3NuA5tO/lW8KOS6D1nMUGl/eJJ67o+ERZS+E/Qs
 /2MhY7D+/u3Tjq9lZ5wAQxx+M1pnn3Lu+0k6a3jARNzvPSmHLg4XtEm4qrwHeQCDB0MAeNlrt+r
 YxS4dHO+8iPBhQ28qdlF+5LTkfToP6h93pBEnpyJzJTD/Y0FiVcrjpeH6O2ww/ZUrGaUlSyUNZ6
 YhgnvliC7MtjUreMamQ==
X-Proofpoint-ORIG-GUID: FsWxzf7hHk8bR4hxglD1CaDks3kfrd5A
X-Proofpoint-GUID: FsWxzf7hHk8bR4hxglD1CaDks3kfrd5A
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b28c415 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=qaJfFEnBwp12TzHMd1oA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX1gS8dTK4qA6p
 WZ1O+i0WbvSlb9Fr2uBSjOD5wTcARwoACQ4xe3hsHjkbUuweju9LkQRfzgQAQ6Neglq4rKlWejS
 q3O45Kb397srVd929N/asmyUktzLbsA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for SA8775P.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio35.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
index 0be39bb9de1e1cdbb7d67a992172861a5a10a05a..4bba23df8a95d306867e22c49981dd8c22d4a6e4 100644
--- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
@@ -1849,6 +1849,20 @@ lpass_ag_noc: interconnect@3c40000 {
 		qcom,bcm-voters = <&apps_bcm_voter>;
 	};
 
+	gp_mn: clock-controller@88d3000 {
+		compatible = "qcom,sa8775p-gp-mnd", "qcom,sc7280-gp-mnd";
+		reg = <0x0 0x088d3000 0x0 0x1000>;
+		clocks = <&gcc GCC_PDM_XO4_CLK>,
+			 <&gcc GCC_PDM_AHB_CLK>;
+		clock-names = "pdm", "ahb";
+		#clock-cells = <0>;
+		pinctrl-0 = <&gp_mn_active>;
+		pinctrl-names = "default";
+		assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+		assigned-clock-rates = <4800000>;
+		status = "disabled";
+	};
+
 	usb_0_hsphy: phy@88e4000 {
 		compatible = "qcom,sa8775p-usb-hs-phy",
 			     "qcom,usb-snps-hs-5nm-phy";
@@ -2515,6 +2529,13 @@ dp1_hot_plug_det: dp1-hot-plug-det-state {
 		bias-disable;
 	};
 
+	gp_mn_active: gp-mn-active-state {
+		pins = "gpio35";
+		function = "gp_mn";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	hs0_mi2s_active: hs0-mi2s-active-state {
 		pins = "gpio114", "gpio115", "gpio116", "gpio117";
 		function = "hs0_mi2s";

-- 
2.34.1

