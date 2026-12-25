Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216094;
	b=1bVxx0lO9bhD2HZoyb6pUTQkbrMQXhA76gaUQi6+6fo+Cd/iWMs2ccaG5j96yj6EgKW0
	 Yblia9gi+kJOeR77zV3Gw+5E754F8KU4sAsYzw6qdgSBZgLZnm+10DT7HStJmt9BmjDEe
	 izvOlIQODUZfTw1QTeQ0qas7Iu7cN3uH1s1rFyaiCxyvSKi2E7gxcjORe9Sb+58nGNirZ
	 efONTNngYuAjecxVmD3MS1LIjTKjmF/RYgnUVuakqA/qyYPYZjhx4v5FHKRl0mxHZXd2J
	 7F6tgJ77SjOWQbmMCoqvBYakBa/S2yqoxw+7wPnbKDuzUqk5XaUG3u18kQGmGoqV8Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216094;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OE6EmT27nIz/q9jdcgcTQYS45fz1kAArst8/AozB+Fk=;
	b=j1sKTQViAakBi24/e0490QWeB+4gz64sygearUS7igq4QLursNGmY7mVlkGovrFUWpcj
	 /FpqOoKAgdk+ulChj7EToBLPRBzuexjJaya+dOOPlU44WCJBRUmWi4d8nCbhPerpecWqI
	 I5AdzWBM1Dbyu2MKtoYM+xO59ZOVrPapl8CvxHcGy/qi4EP82Pd/xBVEuwOZ8uTH2Ye/4
	 mvYrWkTORAXcEmPRP0VGvfWK88L/IWSL0bZ6mM++Fcdg3xEFl/j5bB6AvKjbgqiEtrucu
	 +jiJPZPENVLNsfhy8npoAvHhisgjQaJgg6+MhXI4MdDW04gumsvuQ2gdhrV6QvTNdww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TKSoBxEa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QRaTfh5Q;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B23C7606A320
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 16:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B23C7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TKSoBxEa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QRaTfh5Q
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1ICC528057
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 16:28:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OE6EmT27nIz/q9jdcgcTQYS45fz1kAArst8/AozB+Fk=; b=TKSoBxEaTczn5CdR
	9SfkcgXfYQxnNuc4Qk5blW/dR7cAIH0Ul9fM5K7UUekzoIHgwRGC4JbC5XhcZlB+
	V5bVb0MSoyRHQ4Vplq+nEpEjI7KQUXl+TJKg6JvuZXSvVYWEQOe8l4qb7IcqGsTB
	q2AOfcNZnhBfDaklZtGSULE0zlJ0eQIUCm9rsIIJ6XkETQqI+/8AdOfCbagyGS8e
	FaAV2VaM8XVWBylk3YA6K3qg/lKUO4Enh8jMAvu7ljDjcDxWhT89ThFpl178PMI6
	nnxZ35ZRmrruHEaeOBZ7TKKgpXB6XQD+6SksjvKsHFHucfR7apB+qujOMYOpChJ7
	2PNSdA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26wbj25-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 16:28:12 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aa8523538so4001494eec.1
        for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 08:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216092; x=1798820892; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OE6EmT27nIz/q9jdcgcTQYS45fz1kAArst8/AozB+Fk=;
        b=QRaTfh5Qtgorcxgm+jmSyPJ0JpDR7Gd+pMfkQDCOVUSGzvane6WJrmpaBopi45q31N
         NC3I0XBOWOuA/0Nn6RMlWmrcr/+2Tj+iHnxDc1DOxgsKOTmVR9mSTZLRxBkdVk/w8ifQ
         UTcVWQxqR9IhB+rfERdSBe0uzNKcmawZC1hRTNdY/zrgTAgrqC5JROFC6uuehYD5JrxM
         r9ain5e/7t1F+uowU6uKIFnuqjhjSzFLDMb1Fqs4M6OMT08HxgxfnlPdvYU06A9koamy
         qDKTr/poYX+h0eTBFdUTJe6yJLlqGnMy8VrHC/etqtWhUq+6Hu3Tg9pWTK48/g26/C9Z
         6l9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216092; x=1798820892;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OE6EmT27nIz/q9jdcgcTQYS45fz1kAArst8/AozB+Fk=;
        b=laYndWGIT85CLcNNDd7c4tMHurTf3x1rj5x825OexuYyfzcS5kYqIqJ4mU+thPBEak
         F0iUyvoIMoSjTkMCUeQXbDtqYgeNEAFujYB6MEu2q2HrEJVTzh5LmcC3gp8K92zQFG9J
         4NtBV6eS+6yKnx+1Tngeu86Vhom+CXH/R5/YafmQdYczTByha1R6ckpUXngna2a3cREC
         9kQ+lBrxE2A3UPEXDN91Pjw+2n1VpEzzWX+qXNI6EmT/C7p4uTRGGO2a8AZoVgywIQ0W
         XEI4ET7xkAToaOMa+Yr4f4hdFi8+sUoe/ZwDvDjKqziIYk7k2qKm461SG3VQgozH2qHc
         UnxQ==
X-Forwarded-Encrypted: i=1; AL+hErF1Q9ialyYVRUqQU4VgwkF2O75RAgTvF/H2HkwMFRji+OobA8uVk4qRS1x4dWgbHQhT62Mn6x/KovU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGY/I5Jgas71x8whRsdbofpdURRx4MA0oDbevEbBgIuI94FZB3m
	hGGfBxuWc1KTlX4VMDhe9K3S3ZTshsESDAqWtxgutoj8I8YobA6c6QqTNodzaoQ6Mr9CHEbU/SM
	9aEcB5PhGrw1uUhF896QprcFuLwKJh4yjiQYmEpbfwQj2Y5MNHpghjJQ3xdBWldnLM3qQNgI=
X-Gm-Gg: AZFdTZfKSq4xmnNT4Ag9tZDM7ZWbyjOgr6i6KjjwEvYjY5UrYDNcrEuZ3XjVe0oD3rw
	5TsmB/eTF9R0YM1AqrXXRbW1t8OWO6a5lxoPUtZn6i+ZXBQppgPyjY7MPPX41b1u6PookXFe1RX
	W3znJOYSg7Nr+v3oYjUI43zWGyTlkwH5y3peZLll00fKOptPh+2Gk24VmD45kb8ozNrcrcWEWC9
	haTAq5avs1FZdRH5wO5uz4CHZU64iOYEOTCexnIkR8Qj6mtFDllZPOqvSNHKoRw3DUPJWaft4TT
	zNUaF5nctY9UW/tP9seBIkksVYOXxrVH48AogRjCc1+CK+xRmFyRBPuk2z7KAvYd3/iTSnzXKo2
	wbTaYoF6PiHB5aDjpyO4e+y9eSPVZGpQNDiW9Sip919XEpra2wY18gTMaO1uOn8AXc4wdgiqQCN
	W52U2qz03LRK7xNO8=
X-Received: by 2002:a05:7300:7481:b0:361:167c:2364 with SMTP id 5a478bee46e88-38b2783baeamr21310543eec.8.1798216091578;
        Fri, 25 Dec 2026 08:28:11 -0800 (PST)
X-Received: by 2002:a05:7300:7481:b0:361:167c:2364 with SMTP id 5a478bee46e88-38b2783baeamr21310510eec.8.1798216091026;
        Fri, 25 Dec 2026 08:28:11 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.28.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:28:10 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:57:38 +0530
Subject: [PATCH v2 02/11] dt-bindings: clock: qcom,sm8550-dispcc: Add
 display CESTA support on SM8750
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
Message-Id: <20261225-cesta-sm870-dispcc-v2-2-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: OiuPNBUXVXS1PMF8BXh_3Z0msU8Uf2UL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX2OrclaHbFory
 0I9LmArJde6a/Ew0OwIri5ilneiGrSuBnaMSDH9zFfD4neq2z18UOUABi5/87zRLKGV+H7UjvmK
 IOj8Lw50cybTCAyyskpqBpIJ/UPSPo8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX9AQ9kzbxTGaD
 6kMjzJv/YVcqG5zRj9f/qOClFMvifuSyc5Fpx5PldSqdCufXBrUMGYzytrCLH4/swsPoao10BJ8
 povw3BMIsD6qaDsLix7og7vbN1YpG4iuoSeF6lMhOT5z6UH1QTamAouPuyo8ff0/6Zk9L6C4563
 7yojpOd+b4eP+slFiGDPhk3omwhFvlSx2yPjGi3y7504rfZAa/DTmwHsC8gAMURaSm2a47BWt45
 nbB1LVgGRZTlvvauQgIdQWLwP/obP4ixQ8DWr5plBmKmcnoIu+bAjVKoN9iv6+NedrJwT9OXiGC
 ehvTo1s7CpxirjbYuh0mjpV/DZMRVZLN7Kw32ydjlUTC8rAGsrXHjjCUBL8SbWwXgTJHh5JVXwb
 dFlinHfHsogSRNtCdf6oiXtny3O+8FqIFTX7ZptKjgi+bkbtn7hM3qHFcaOKvcOL0++HC0uDovF
 171ooitDwVa4qtdJchQ==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2e999c cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Bd7kHppF4c2EC3bXB3MA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: OiuPNBUXVXS1PMF8BXh_3Z0msU8Uf2UL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250065

On SM8750, a subset of DISPCC clocks is controlled by the display CESTA
(Client State Aggregator) hardware. These clocks can be scaled to the
desired frequency by sending votes to the display CRM(CESTA Resource
manager) instead of programming DISPCC registers directly. Add bindings
to allow the DISPCC node to reference the display CRM node for sending
votes to CESTA hardware.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 .../bindings/clock/qcom,sm8550-dispcc.yaml         | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
index 61f58fbd5bd21c7f36081e7ae066176fd19a5811..ce77dc946cf37a14030c899aef66bf34f0384cc8 100644
--- a/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
@@ -63,6 +63,12 @@ properties:
       A phandle to an OPP node describing required MMCX performance point.
     maxItems: 1
 
+  qcom,crm:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the display CRM (CESTA Resource Manager) node, used to communicate
+      with the display CESTA (Client State Aggregator) hardware.
+
 required:
   - compatible
   - clocks
@@ -103,4 +109,39 @@ examples:
       power-domains = <&rpmhpd RPMHPD_MMCX>;
       required-opps = <&rpmhpd_opp_low_svs>;
     };
+
+  - |
+    // Display clock controller node that controls some clocks
+    // using display CESTA(Client state Aggregator) hardware
+    #include <dt-bindings/clock/qcom,rpmh.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    clock-controller@af00000 {
+      compatible = "qcom,sm8750-dispcc";
+      reg = <0x0af00000 0x20000>;
+      clocks = <&rpmhcc RPMH_CXO_CLK>,
+               <&rpmhcc RPMH_CXO_CLK_A>,
+               <&gcc GCC_DISP_AHB_CLK>,
+               <&sleep_clk>,
+               <&dsi0_phy 0>,
+               <&dsi0_phy 1>,
+               <&dsi1_phy 0>,
+               <&dsi1_phy 1>,
+               <&dp0_phy 0>,
+               <&dp0_phy 1>,
+               <&dp1_phy 0>,
+               <&dp1_phy 1>,
+               <&dp2_phy 0>,
+               <&dp2_phy 1>,
+               <&dp3_phy 0>,
+               <&dp3_phy 1>;
+      power-domains = <&rpmhpd RPMHPD_MMCX>;
+      required-opps = <&rpmhpd_opp_low_svs>;
+
+      qcom,crm = <&disp_crm>;
+
+      #clock-cells = <1>;
+      #power-domain-cells = <1>;
+      #reset-cells = <1>;
+    };
 ...

-- 
2.56.1

