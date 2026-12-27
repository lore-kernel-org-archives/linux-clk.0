Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361217;
	b=O2Kplpu3O4ZBJINWaZd4gxYZxX6RFQ7L7a438TuZz4n31TqB1g0SROdFF3F5iRLjwVWN
	 oFx+4XZCO9EEgVTX0WTwpOuXGois5dMJQkjICSs3ItF3NqrxTsGC0K6a+/oNmzJ0w6DKk
	 7r37DFBND1UkER8apJt6M4p8eNhlzJQvsM+XD5swnOYrDGs0gEvmnF0g+fEeRhy927kTp
	 DY7DeU7d9f1hsTkRbIXBdIl0u9bOXPM7mfN1BujZtU3W80j4CMyrfyQyQulohWK7c1XiM
	 zpMpZVFMo52C9G7/yzxbESsxBNXgG8vZCQ1FFHyBt9jHv1LyqqaDaIIiqSkrW5md5YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361217;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=n5N5A3wkWnja8McAMMfIUmaTQ173NB6z6sNaaBEqHsE=;
	b=qlMrgapJ/FTsOmcW/JijfIpSK06WL/jfQshsjUhlHuSJYz741kdYN1ukZzg7rRSlhWiD
	 yzvQ/ly2+imBubkBe0lu9erxzpmctF4THJbDZ9/1bvwKhBeW8Iu8FybNGOhjZQnBWLA7u
	 txobYXzRGWpsy6235lpdOyC90PSvsjCSPadZ3b0q/l/edXdBc2BfKZAG8rjNv3JZmvqYK
	 Lk1q6qPWbXXg+seUfmVo88CsuO27ZCeVMjwdtBRl1awMnQE+J5vKUB3zB4R5ncfMeLVXo
	 6Qxwg5I5n1D+/vF6fQ61py/Gfi5n4ocONUVqpFJynVy1Khc0ZEK5C9dAp7CqE9Pljdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LhkwepUE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gvg04KWj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 462CD606A323
	for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 08:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 462CD606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LhkwepUE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gvg04KWj
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7uoRc2537623
	for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 08:46:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n5N5A3wkWnja8McAMMfIUmaTQ173NB6z6sNaaBEqHsE=; b=LhkwepUEujhT567B
	iOoomzT6QwS+/Sx89H7ON0yhg8IHi51bqGl2j6P/46gIn0BFNU9gs5N47NdqAk62
	M1HD2TsfnQJ06aZf/ssKHmghJD74BsA2O6MyKT1UFhTlGwzG1oFALOYVxU6CMyKv
	E9cKHr9hN4ZNxX9nOQUoDyR8mkaAnKq/UNj4rGdqyJpBausFtWHCgfnVfZ9XEHY6
	tg0/cZ6rkGATIzAehm7sRNCYT7ftNs22+PF2nl+RAICSyTp++i+RB71qFeqIN5o1
	pH1vyQsO5G7i0s7HlLNc9YxHjr+yCUm9CK9AqoNExompqzKudSfVwMhVjKYQ5CxR
	UYqTiw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfj44c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 08:46:56 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f32050e72so897433385a.1
        for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 00:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798361215; x=1798966015; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n5N5A3wkWnja8McAMMfIUmaTQ173NB6z6sNaaBEqHsE=;
        b=gvg04KWjV7paFMOjwGTghS2SVicWlgGyovUBnFLJljnfV0GfSxw32v9PXPX8A0PDyW
         H+qQGMWGCjV0zBubjgMoj1iVXEQDUHZARS/y2rNwYXnKKt9PdMEICzs9+3G8TDutx6rO
         /mmqhJ4Epgfm4YrDH4HG47llIHzae6WLYXu0yvmRk7YTmDF40+kMvWiw7lxibcE+vfZR
         BCoJbPgbDFpIhgZi+Vycizq7jCbo6RfEPqHthxQI6LoreCp7kqhNCOTOZ6cgZD9/rgJ1
         c9qMn6MByWvFHjaymqRo+9jY2J+nqfwTF0igisNGZuXS1QJpY4FI8LI6VloTzcMIagIu
         0t1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798361215; x=1798966015;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n5N5A3wkWnja8McAMMfIUmaTQ173NB6z6sNaaBEqHsE=;
        b=whZDi6HXvxX0w3PpLHIgUFHe+UIW+zU6Mbe6P3ppQxvg92mQ32ikZvj8fHEi/J+Mm3
         xfEdjF+J/hMdA4w9I+5FB+jUoqxCV+MzMLDl09crLFdBuOrhB35cEg2EKJtaOkvcCd9D
         6tS/8YmBj3p9E9S4MSVgJA7W/csqwhn87wCfMEFWKW7WlojJXY1vN3TfCbsPG3229LcH
         NQwQ4EkEuGUfyqIhlz1zLvf6L5qtAxjPf+NZV5fG8ega0isEpPtn5G9ikzj7RBhe39Ew
         TxpKKfuSDeQshj6tdnehkP1IefRdWGQZ4uoXHnvHlyGmR8um+B2vZEK6HGJRaUtuvgIz
         dcJQ==
X-Forwarded-Encrypted: i=1; AL+hErGuld3JfUiJljAXyEDpHB9q1hehOWXyFhH3iXQVhYeTycTFg5nC5zChC0sDke0kfV9bwqchu31OG/Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+BDc3jx3cXBUqA9k2EQDbwxo1Jjji6zPqaIWcMUPgJVBnezYp
	Z3GfbgheA6UYrXm62s6x1fcB4N7mWPlbi/eN93bYOl/YyDW8C9XUI9cGRt6HdyCBUiQWmiRjpg8
	Ay51rM2/hIo5zadLbEgnf/4dfX1bpO53q10Ut8nbJp1UaeMjj6nXOiWD2E8kYvaM=
X-Gm-Gg: AZFdTZdQYRpD/zbCwIWrX5M7FHcADIUjYEgeEli04SNEzYUDkGJTrvdVcroJHDgedzQ
	7e5cgMhoiyi8ETXkST5DxcwL76dsevAgA4T0iTA0KcBuy/RuU/4Qjn71bz5eegAZ/morICuyGDn
	tY1BHJJnDCpM3CKRVzLv6P/FkbnA2XhtrhvEhqXjxTYKHW/DV4oKKQs52r+X6JRwAb8jMPYxrT8
	V3v+U0F/WyilSYqjtrNutIIqzjreNMujsM3UszGeRsgZ73KlD83eCuNgnm9FDryRnOA/6KeuMAA
	XGwaIgbDbwG/tA+KZPAzIbQbpqnPlUtoOCehr3mYETtsk1jrY9qjbZNRH1x190wXQG5ppYBytwD
	Q33CLw2En0rpi8xYPhgC+T5bhrdLdDIYEIyTEHoF8UNdytV4z818bxlitf2SSDde/hIV7RykMvm
	6MVDaesayOAiyAL2wr3rgnjIN/xaNuHS9EjCPcWxzR4jyfUSIh//cWYbwIEoxUKiu6xxiMP0Zo
X-Received: by 2002:a05:620a:17a0:b0:953:9794:2968 with SMTP id af79cd13be357-9562c0f88e5mr3184622685a.46.1798361215192;
        Sun, 27 Dec 2026 00:46:55 -0800 (PST)
X-Received: by 2002:a05:620a:17a0:b0:953:9794:2968 with SMTP id af79cd13be357-9562c0f88e5mr3184620285a.46.1798361214647;
        Sun, 27 Dec 2026 00:46:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3dbdsm17072521fa.25.2026.12.27.00.46.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:46:52 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:42:32 +0200
Subject: [PATCH 2/5] dt-bindings: remoteproc: qcom,adsp: Describe the
 SDM845 SLPI IMU clock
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
Message-Id: <20261227-sdm845-imu-clk-v1-2-13d6b5290782@oss.qualcomm.com>
References: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Mike Turquette <mturquette@linaro.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1865;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=sYaIdoLxg7onhm0EhegrUpcYr8owc9/fVPeZWm/VgWM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMNBsnU1Smwc2bkrysVF8K7cTCCFNdRSt6ov7P
 hbOt+Yw6lCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDQbAAKCRCLPIo+Aiko
 1WJlB/9bDdwU9lNcx+JzZiw50sL75m6UEEJHYU4EA+kX3Sb0TPRR8kBk9UvvqqO6O7yE+ABTNR1
 6Cplq8Q11NSNJL15bMVrJOJ8khchuvWu3DPI3iB4ZKvZQCgFqntljaKn3rjgkASPCMzXOZTbSWu
 PD1+UG12bL+BalQDeK008v+SxWWBac8uE7PW4SYPaZVuABowtOt9H6q9hJdoFJb3FLU9Gi2PvbR
 kyfyw+NqFtZzH8XlHFPAe3QFrlLD5QD9FMZ/YpMh18LWyupwNEycdQ8XNmCz5nKRaML0OXuZKLd
 4FzdOUbFyzTEhXjW/bbN+h33uuoxXvs8atLcc90sVTqigA5H
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfXzVYO8h6WDLqa
 nvJASRvJ0m0cQjAMu/HMw6L6IkhtSbKa8xxEQYE8betWKwfAR6sEPcw8ybPJ+N9ulfcwlxk6kgN
 36PmoxrMBZztRomt293lh7ld8r3xnl3D8kAUz8AYD0yjZoJNbud+MzDKUjo1W3uOQ/wpMDb/fpK
 qVYjDnQk8C5cUYbdvbUKUbEJFSiJOGhfZCyTUE3tVRwdLmA+P+UQsnMn3KKaQipjGTagj1akvFc
 f7WhR3rgo3m6b4U+ajr6soBgfxZwdOtDHb7UOiat7/KfD73/AnC5/9awhKB+Li/HuZvmbyvxgJu
 Efx02ceP/g+00u/Utelmo4fnMqXAo752ARYhARK0WnXL1lsEUp8AgUA9q0VIxGEEj0yk9hdEHzQ
 dAYdeqUoy961NVPRblt+7fi/Cw+55nUExIQoLLrZTnbmuV53YuyrW29azSs/T1g4wVwWcGdFeRu
 vSj4sZlRcendIN9NNdA==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b30d080 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=tgZ1VJ_3aWoJtRNpfxIA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: 7KHUDwwsN1nMewFvzjqMEGxWxc2Ba-Al
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfX45KqlqcHc+Bv
 TWg1fqKK22fqKa4PVeTk10yHXXuyu/lfMX02t3MWbe/oGzyOvidvsE6G8qf0z+hlbPHs2N6rM1L
 9fsElEIx9RPEqOEFplmS28uwZB/gvDA=
X-Proofpoint-ORIG-GUID: 7KHUDwwsN1nMewFvzjqMEGxWxc2Ba-Al
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270034

The SLPI firmware on SDM845 drives the IMU attached to the sensor
island and always programs it to run from its external CLKIN pin. The
clock for that pin has to come from the application processor: the
firmware cannot enable any GCC general purpose clock itself.

Allow an imu subnode under qcom,sdm845-slpi-pas, describing the clock
fed to the IMU while the SLPI runs and the pin states used to route it
out of the SoC.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/remoteproc/qcom,adsp.yaml  | 26 ++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml
index 6cac1f77993b..9efd8f80a02e 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml
@@ -82,6 +82,31 @@ properties:
     maxItems: 1
     description: The names of the state bits used for SMP2P output
 
+  imu:
+    type: object
+    description:
+      Inertial measurement unit attached to the sensor low power island and
+      controlled by its firmware. Describes the board resources the IMU
+      needs which the SLPI firmware cannot provide by itself.
+
+    properties:
+      clocks:
+        items:
+          - description: IMU external clock input (CLKIN)
+
+      pinctrl-0: true
+      pinctrl-1: true
+
+      pinctrl-names:
+        items:
+          - const: default
+          - const: sleep
+
+    required:
+      - clocks
+
+    additionalProperties: false
+
 required:
   - compatible
   - memory-region
@@ -161,6 +186,7 @@ allOf:
     else:
       properties:
         cx-supply: false
+        imu: false
 
   - if:
       properties:

-- 
2.47.3

