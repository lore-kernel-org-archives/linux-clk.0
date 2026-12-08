Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701611;
	b=xwMZX4Q/lS/FU/smHVV4yvvmXkcsRbZldWfrbYiQybjxzxeSbkvM2S0L/nK7im8GVkHW
	 f8v7i/Lg6I/iIThQ6/vB0Y0W0MIYAtzl9PFMTum1UGL2wh3wv+coPcEJQmPXMcB4CSwY7
	 yfkHktOWkQoonnGdmlStfJ11Q/zhqqJGMIToFoKRAOvBmUCtsGZ1iPvnm3zUN28WVr11N
	 wFADsT5SohcuWhMjb6GKMfVPRNh0SsOimkLoFbXU6OAONQpB6qNLRXLsR0t/KDB7gsJb7
	 G7gkfgtCTWwxYtnwtP0WeIpG5pRlOx4fu/99Aq03LA2yTLU1AP+fFCv5++toBH+vp7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701611;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UiGOsUmkxj5xuRK3AsV/ucEzDn7WD/r1Kn7VSVBPzVo=;
	b=X6GWp20LSVUtk4xtHj0TGXqMmchxkLoBjC07bgpNNHRom+/kfLmrB6YmKSzxdpMWm55M
	 AWCI/HxVTFyUwk+EErJNxpx7/oEdyK6Fpy9K4Fa7MLTxrRYxT1Elhre0XUSr2nK7y+D7H
	 g7uTJu2midthFoCcVupYXWBMQvYrv5XfpAyf3M0iDCR7Od67in3MRfVlbuc4dtdGu0Q1+
	 YTkkb/aI6q/DSOyg/HwJrc13zILocHS/IB91ZwMcmTUDui6/g2VwlZArQFFRrHxBt+c+W
	 iViquu04PPr52fOwwO/+YGOn5VP8xdfi0muxA/UlvKzzJGUaxqGFSQWDHoDZwngLFiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZqTk6VeU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TmPzsdYO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F103B606A31D
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 03:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F103B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZqTk6VeU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TmPzsdYO
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDLvf1299505
	for <linux-clk@vger.kernel.org>; Tue, 8 Dec 2026 03:46:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UiGOsUmkxj5xuRK3AsV/ucEzDn7WD/r1Kn7VSVBPzVo=; b=ZqTk6VeU3+hIia0I
	ro4hxrhBQUGQiFZU2GGTFY04D+S2O/Y2PwcJ3nl0CXIRjwfCEeu3dh2cbZvUmBVD
	XiGol0jjQnxO9qL9gLRlLip1b/j9ZPvMYfMLa5TgNg7LVS1oNN/yjsSmgME35FP/
	dDxfkYFQyzWJRtKDE8/1XYrIfd+SWNnMCMSeon2WDPJ0QCkMBjqtk6K3Vp4KAVqN
	IXrs17rZteoTEeosvpR5sJ6hO4NoK2unlumsohRIIUW791mS3PcU9HaseCP/cXT+
	bZ0VwUo4c6VDQioYs7gqpPabTm2D5H6zrpQ5VKXzphjs6M9taEn47qF/7rMqDVFf
	EdXYbQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduewbtq7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 03:46:50 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f398eed127so28266835ad.1
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 19:46:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701610; x=1797306410; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UiGOsUmkxj5xuRK3AsV/ucEzDn7WD/r1Kn7VSVBPzVo=;
        b=TmPzsdYOHWkGfP3WaKe5hQRE0dm04uVZY5a3g/eEZCIo1JMbKwDgOPMHT5bLMsEImR
         1dJ2KXwloO0gD9Wwvk/x/rqzslbxyEwsQiMnhwGjwDauMLn2sgih9aBS6nbcrFpqOcxI
         iHc+hN9yIaRLreXL+mi40RBI/GLoWSpa6Q9rWaaWXMYuAUHwGjjVGcl3qs04iC4o4wVW
         jTeDc7uTcaRB4OaaMJSSlTFrlstVN6D/rTTVXN68Q/US7UTImyJM5/UuqsrQm5Eo8uO3
         8NTD4fmvfM3jyp8w8Ji3oFeWLVLSYZQElUOxe3Cp3srXxZrhZ7b7vsO2q86XqNWCiIO7
         XheQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701610; x=1797306410;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UiGOsUmkxj5xuRK3AsV/ucEzDn7WD/r1Kn7VSVBPzVo=;
        b=u6mmCudVHaXwkLNsw5aSSeRQARf5/b+Wqd/jh/9oCC7noDaDBXq9WlCWgiyOy28kNV
         LN2paWGnmCPVslb8+H/KqPAi8FD3e7XXMlN2mYbRsWuw0eNfEUR/Za6utLnNhK4ai0Aj
         PHurezgu7jAA9D/lZOX/65beFil7l+CfbCC/HLs8Gz0vqvULZV6vdMWkNjWycE3YP3h2
         tt4SVt5PooHPeN5NUMbFoE/NNN6QXnLU4LIRziNg1ax0ca1JfFUEVlCfGfIE/7YZ5pJu
         85ornkPb/DqFs5ff29DakYy7O2IWQfq7vTy4dE0IW3XeQ5Q+s5VzDvv2Dl5tzQPuuR/q
         nNIA==
X-Forwarded-Encrypted: i=1; AL+hErFXkEewX3YAUVRpchQa8EIkn4OfWWrA2lRZ9h9UJJxiT/IdAMT6AsiLLxGzcbTEdMoNEm1VX74f4mI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIbQwOxB2LzK+O1A/v6W2Q3RJVZb8KHiixaPveexvNiQ0rbZx0
	TUyJXmf1JzQEkC+rUVwkIg06lpYhuTsQAvVJMHUsLqQ25Dk0MVs001YSpEjKCTQvJk9FIQm5sZj
	StO73solttF9X0UUsewh8p8yESolSjefeOhaeFyzYs8ar4RyssdBAWoaC1o/w3XM=
X-Gm-Gg: AZFdTZeW9WPD6C4B+jeunpPKl7lsjPTnitnkbp1Wj6TO8tcTi3vdooH5N/5LIKCKxos
	+klWMxXgZ6fw01iZ9BJpn17iWv+7zjKLsw76hSjXGquOvvO/JOCGM+x687GrQ9bXLvi8SXMcPZH
	jfBOxBI2rQTHXEDF3prDuLqbG2hhyZ2tNIZTQPyevQ4QPyrDbhIKz1VXa1TCWWKfxjPs/omSGya
	UrZMbYRs+VAzHxOBnA0BoqV2TC8KiqC1iun8kBKmcnpqpokVMi+Lsg63PZiXXu5HFPCJ1p7wRLQ
	y/qSi1BPZTNaPWZBvo3yBX/JmGCkKlpxv/a/o9jtpSr9ChKst8nDaMrrostrR8yHs5zJyj1y6OB
	lBlVlfMfv7OcXKWG0jv+6KoceBGEVJTQPMSj00cv7uKHCyba9EMGKjX6xax1w4ZyJSJDAtuojyz
	hxV1bZ
X-Received: by 2002:a17:902:e847:b0:2ed:352d:c619 with SMTP id d9443c01a7336-2f1ba1f1085mr155254105ad.46.1796701609649;
        Mon, 07 Dec 2026 19:46:49 -0800 (PST)
X-Received: by 2002:a17:902:e847:b0:2ed:352d:c619 with SMTP id d9443c01a7336-2f1ba1f1085mr155253785ad.46.1796701609220;
        Mon, 07 Dec 2026 19:46:49 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:48 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:56 +0530
Subject: [PATCH v2 5/9] clk: qcom: negcc-nord: Register set_hwmode_dev
 callback for USB GDSCs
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
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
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
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX6lfSVQCt58f4
 5/aB1a6l8Tc01rB2yI/n4hmtejHDpePFiNjArjeHVsd/X6YMQJX5y0Vk12kGy/ugcjsuZXUnXFy
 85q8ZjxCsr279piRWmdSGDTUFoFCJ2+0ye1h0SwLH/+L268p4sKv9gj3X7ul4j6qjm6BRN8EVmK
 8oKE/TasqHfO9fD9e4xsr7TeEHJ2Zvqp8JtuFjhVLxJAnM6jR36p8Tkm123zxNelo8djn3N5WXu
 BZtprSuEdw6yVxlk6sXmHDygM7BtRkRvob4o8ZShPzZBVfUCZcFg4NTx2bggA2djVd3LPnNknsv
 aPzc0U0Fh0Udd20gb0mLuT9u5MWCol++AMTb8EQ3IxlFrqRtIZVYCFJHS2xwvFUJbpbjNLNpcD2
 Z9Onji0sve/BZhSJXJ1q7T/c2aGgBl34yOxvVwo+YzfihI1VySph1TQ6i8ojlAq/GyNgdr2uC3G
 AYKWT3mAA6l5wzsWa4Q==
X-Proofpoint-ORIG-GUID: VNGwspuEbbUmjbZo39y21g-uTgWvZAj_
X-Proofpoint-GUID: VNGwspuEbbUmjbZo39y21g-uTgWvZAj_
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b177daa cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=32r6SAiQXB6oHuvut_cA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfXzuosTxyyE24Q
 YUkbxCMsJahDZcsLO3btzZ/1aopSxeQxwyRdbyZlwe0w40PBbiRBAbSJOS3aJ9qHA7UM6BFH/P4
 tuyyjIjOPjb8UUzpTDD9uBv2EkYSR0U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080014

From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB GDSCs to
allow the USB consumer drivers to keep the GDSC ON based on the
requirement in USB host mode.

Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/negcc-nord.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/clk/qcom/negcc-nord.c b/drivers/clk/qcom/negcc-nord.c
index 0e33737475d98f1c37853a5e234831d03dd50aec..78b5f551d61d7f8a5d363adb1f364135ffe1b3bf 100644
--- a/drivers/clk/qcom/negcc-nord.c
+++ b/drivers/clk/qcom/negcc-nord.c
@@ -1711,6 +1711,7 @@ static struct gdsc ne_gcc_usb20_prim_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "ne_gcc_usb20_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1723,6 +1724,7 @@ static struct gdsc ne_gcc_usb31_prim_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "ne_gcc_usb31_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1735,6 +1737,7 @@ static struct gdsc ne_gcc_usb31_sec_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "ne_gcc_usb31_sec_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1747,6 +1750,7 @@ static struct gdsc ne_gcc_usb3_phy_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "ne_gcc_usb3_phy_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1759,6 +1763,7 @@ static struct gdsc ne_gcc_usb3_sec_phy_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "ne_gcc_usb3_sec_phy_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,

-- 
2.56.1

