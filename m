Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701596;
	b=hrw4IAniTQXOG+ghFu0BsWvZVMJaB1fssXIsR/6d0vAOMVuwk6gLtj01HSwd2f95rRvw
	 m9PKuoc/JRztLSf+wzF9tsr7ONdr+xoiklKOeMwDaplNj0Bo5A1H3TYwanBo45OwK6G0U
	 u6dpZEzUiXiiaUMbSe1azS8FUdvNmsYlIqoQ788YynHV8CkNr4Oz0K4B9NbHdItBW6oWa
	 yvv+NkW6Hmnj4FVTp+fYsbQVSWlT6R3VJqBAtKN0IBc+SaCChuImt2o9bNWZyrrxal2YT
	 O0gFx+CbFOrK4Qo31PvsTR0xEjjMf24dbMPXkf/2ZuWvrcfFO0bpHjMCoaNJoVzkK7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701596;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=U76o2UQy3uK4+RAwPLj9SJkBd1wP5GpTKJyOn4qBgtw=;
	b=mMPoBuzIZ+/tgB85+n6AYlu7M7Ukl44A9yj/qjEPJvl8Gln/r2tWEAcq39c2LsoePzj5
	 UXJMKyp1m8K+5E6+VPT4fngOkwSytF2iF93SgfdaWSfERb8h9Mfcycprm5eC0ZD622mf9
	 DWMUaC/sEoXL6oA67X4fIpUaBWPoMR0nMWLXrU+kam29LMP9ZHHhz6mvKaBEEXq0iRtS8
	 wBz/RxDTrl4Yz3tB5+5YbTGYRqjFSWei4Glfa0w+VUZH/QzOjm6IDt21JiHnu/0n1DIwT
	 F7fLsrQoN75dRq+PWCLLpaXZTF8ZYl5y2Am+Ux8HgWfkA61V6LINN1UV9GS1vCoVXKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WC9VPHHl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HaFMv4EQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF3FC606A32F
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 03:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF3FC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WC9VPHHl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HaFMv4EQ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDMFl1299528
	for <linux-clk@vger.kernel.org>; Tue, 8 Dec 2026 03:46:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U76o2UQy3uK4+RAwPLj9SJkBd1wP5GpTKJyOn4qBgtw=; b=WC9VPHHlXfrCBT/4
	if3vyQVoHKFA3Tcun4J+VPIKr5KLUNtwenHvLMsQIvrh5ex4kuU5S4KIouCxL87e
	dzVVbzF+dSTsOgdVWelsYVaMjIXlDAk4Cjsz272+q9+T+99rdz7lHNNvNBBL1oOv
	eJGZ50NwQsnMXy97vkFWBjQ5okaQ4x4FUBQUc8S55a0OwGTPnP+8g9g15fkKTFK4
	ekBl6JT85NcqQYM8g4LzXfgaPuqc4wOhIr9f+UjXTkIYMa0eif0ucRFNQVkI3jLd
	ySWuGK8NuwdY3Os/tgKehjGmBSw47YitMagZqgpI7kVKHz+mr0ottaStKtvfE0HP
	j1RmTg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduewbtp7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 03:46:35 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f19a986336so28521785ad.2
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 19:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701594; x=1797306394; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U76o2UQy3uK4+RAwPLj9SJkBd1wP5GpTKJyOn4qBgtw=;
        b=HaFMv4EQbLJ1dICD9SPFXoNMqYsBtq4J2zxvOIbpX343WFqm7TNNes852Is4RTMF7H
         L6huBE/pW5eojsMKhuvBfHkx8S05FDuMl226SgmJUQMI4y78h2Lni4GyMs9IGcqff4ol
         NaSZQvU8Sbpiy4yHfyqZxF7N8GahSkbma+dhGAs3n9wY21XmXtW3FYqvzT9z7SaKwNz2
         94jArp/27Oa3NPkfTqF+MNO4sUb7fhlhixhln0HFBrnQQch0/ExmAOOHPoempwBiXvKo
         zInmcNH5EAlXQ69lJIg4LmIAEokavPkTKF9Dz8aIa6uAzybl+tBDWjhwTopbRrUrAa+0
         uMLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701594; x=1797306394;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U76o2UQy3uK4+RAwPLj9SJkBd1wP5GpTKJyOn4qBgtw=;
        b=MF3hUu0ARNw8b38P1q0Y8pOlfujDO81zWzf901om8NrHdua7UB9SjTzALvUZ7DiMG9
         jrD0G3MBErAJUurT+P5qcj2jY9gykiA6gS3pVJN2wUA+ORmNUIK6Q/u9XzuQBfKrSutT
         0Z8OdxS4GwAGZvLo/Au7RtA6pfq5cMy8IQ0FeCL5rf75BryGNIDLGWis6UP1nbx584iI
         pYZkOwW0aSZvfHaCUR+UwQbmZuTHQlpoCuLkjGJa2M1zoZbhVdFXrbFGdvlgIqF231No
         3vxyzxmXGCqJBNIkBOw1liNwyaqnIlLSwX+wyTjHvkc3vXLBW+9GFMC4KZBz0xKhR7E+
         24DQ==
X-Forwarded-Encrypted: i=1; AL+hErFfm+uW8DTWc2CwThM2PRI/m0YzfXP26qSsTJaFZHwA8CYdXFnyhnsFo6/yz7HGZyTb5bYyjAJRFAM=@vger.kernel.org
X-Gm-Message-State: AB4q+uESuF4PU6qf7oUO+I9dPyQG4mMBMIs1AQ4TgVnruaPkOqVzALUt
	x3rqXJjqTtuy7SRM5NILc09v3h3Ds/55kIW5G4xoplM82+2Rcda8rpYxSHCLZ51p9w7yMecXnSZ
	+KjeE2vOG+xlEPtItTq8vZ35fGCiVF/ih0BElWFepGQHRU3uo6P4YSd+MeQC6RVo=
X-Gm-Gg: AZFdTZebKyN6vknjFGvhT4KFK4vwQ60YkjpOlTcYRIJQjMoor+P6hkIseYKJOTK/2j7
	YmzxVoTN5YEaXFNKF2M5e0le4JMR3GG7oR/SiiIEihnArPgCKux2hemNgZD6BSOItaL8/kwafER
	uc1mCXlZT0arjrUxJaKTM2dhjlNirNQnzP+ybEI4qUrkJOeJKezS1KmGr5MrxA5afB8FFdojzJ4
	tvwPuUQ9PNZa3CQ5UqQTqu4Zh6QbdYBIW63QxkjzROdV3KwmSdPVVkHovSwWWAEcpoD+jCmYBbb
	YzCHU+BreVl7SNsdc22lFfiaHrOu/7yP1VCKSS2wMeRPFu8mB2Mw+P9UZQUszDehmn4gsRr31Yn
	J3a9XDUDfj0k6LeflEI+OTGwE2czEAwKGaobpZ5iK4BKeddVwnSyXuBz0+52tl6DIp5BIKqDBVS
	PMfici
X-Received: by 2002:a17:902:ec8b:b0:2ed:2e3a:1fa4 with SMTP id d9443c01a7336-2f1ba2569b3mr131978005ad.62.1796701594292;
        Mon, 07 Dec 2026 19:46:34 -0800 (PST)
X-Received: by 2002:a17:902:ec8b:b0:2ed:2e3a:1fa4 with SMTP id d9443c01a7336-2f1ba2569b3mr131977575ad.62.1796701593803;
        Mon, 07 Dec 2026 19:46:33 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:33 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:54 +0530
Subject: [PATCH v2 3/9] clk: qcom: gcc-qcs615: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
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
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-3-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX2nKcDur0gyvy
 OA1SrM1FoKfT8NFEhW7EdKsVubQT8leei2Q61YqDs/Yq2aX56wTChf8sRM2hgPDawiuc4zJvrKq
 9tt+cAUtRBFjWhvVyRyzyyAEQfio8Npgnjio/fPOMKbB1IEnfrXXQI+Qp+Kr4NxXjSCiwj04LTi
 weYrIo4wmhK2VEMo52oi0iHnlHTeARTt6Meb5vsXB49PF7HZzAJFAn1NM8EGKEvxMgMHtWN9l0x
 x5/qcM1ah0kh+s+Hvxr4Nr7cO39DODVDC3c8syFeNDfSA4MtFNIfoJ4QzAYVKfxC8X3Hw5K6jz1
 G12difd6VvuhjHpmI4duWPOAHK0UsG6ltvW3NGDYgvIVBpGRr1VbWIF145n0whoULvnXqP2tdXR
 gBpRKY5ytN4aN+Zrp6gpqF/jwdVYtHpgNEWc5OipkGfRwEP3t2xbpLwGPpF42jG4qwP39/5MQDm
 LpPj5gwMnabtHqEKHRQ==
X-Proofpoint-ORIG-GUID: M5h61advl47k7N1nV05OADBoeVKfLr_K
X-Proofpoint-GUID: M5h61advl47k7N1nV05OADBoeVKfLr_K
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b177d9b cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=zroWNzDgHOBiqxzc7EQA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfXwBciGJLwIW+W
 Sa/psgV+WtbPlGtfDBdYwahV2D7MHhgB/W1s4T22aUt4NhWMgmOOA4U6sHead/S6JSCGon7pKUP
 fCuqP2jfQWgYeRVke7DjYCQ+Vze5/OQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080014

Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
the requirement in USB host mode and PCIe non-D3 cold usecases.

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-qcs615.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/qcom/gcc-qcs615.c b/drivers/clk/qcom/gcc-qcs615.c
index 4c7d44187dae420d8e7358b0caff8b26723286e9..db0d8fa2555e24fa7c16715762254d715ff21239 100644
--- a/drivers/clk/qcom/gcc-qcs615.c
+++ b/drivers/clk/qcom/gcc-qcs615.c
@@ -2654,6 +2654,7 @@ static struct gdsc pcie_0_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "pcie_0_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 };
@@ -2676,6 +2677,7 @@ static struct gdsc usb20_sec_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "usb20_sec_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 };
@@ -2687,6 +2689,7 @@ static struct gdsc usb30_prim_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "usb30_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 };

-- 
2.56.1

