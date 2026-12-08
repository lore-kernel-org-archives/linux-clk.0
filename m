Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729634;
	b=f48a+qL8U3VTNrOG6EE1nyCbxlV3ubH3U4+rEkwsAoDHKiDrDOibWOzCbP1h1/ahWZEe
	 b8nvBzdVdCp0KM6rhRY/CuqoOpmrP9Qy2c+PBoxQo0n6oJQEmOeICr9YahoE2lN5nKIMa
	 wdzA7mI/AWriWN6wRebc5WijKFiIJsbgdpiHPJkFciz5aNh4NdISl1S50TJRm3NXQecOX
	 2z8wMbt/g8DUZUZQ2/Wgav1ZdhPcyP0gKfY9jJF37zvQfZ2vDaE/J8K3L5g/qy1lHIaGB
	 xEjSswEH7b/fuVX8Fu7EnmcHxL02sVEwf93JPhSQ2tWh2bq15IVQN9jNmZbQCTBZqXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729634;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wSMHvrQdS3jNuEg4wrP3WACXtD+SrI2djkCAXCUE9kE=;
	b=D6Novi7kAqjUxT5PRE+4QMWX/mO4/qtyWSHW9pPkjFd5Rk6Ug2kt71wH/UmHmOe1BwH2
	 M43L55rCcPuqhBud27/EUkUCx6fY4e8cMbIg9lik3Ptn0LQnpDz+mo53/JUUsxNT58qgl
	 qquIwY6Tnx5mrB7PAyRHAQ29XYvXgAxaQhpgkEJ8rWFoiKltfBAiiEbIKvPGXFxCJCXS3
	 tomjJGR7EEc8pPH7tfSHRWA/mFFKh8cWB8nqJLM9b4Ut/zbywUmh7RAsxG08zJSHNaq8Y
	 2+hK+QUKfTCrPalfU2vo6/kim0FRKcs0LVYxB+2ghUovQEeR24YcwPfH+sViP/23O+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qmf7pn0T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TeNcHvke;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A4EF606A32D
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 11:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A4EF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qmf7pn0T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TeNcHvke
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BQQJY2202235
	for <linux-clk@vger.kernel.org>; Tue, 8 Dec 2026 11:33:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=wSMHvrQdS3jNuEg4wrP3WA
	CXtD+SrI2djkCAXCUE9kE=; b=Qmf7pn0TadIoYgmmGCu1xU2EwoRL1a16oBTWm6
	ohzIMmPMd3RrSvQYKl8WYL/zDITbNQ/qxZISfVTIkk5wCVIqGDHXkgm3/A0gMeo3
	SlwqDo+vwPNZ7LOMBRoACUseD5FIb4qmk12NBXMQeGCVsxqS+t25NkzjNSt9MeMe
	0TbBSm3Lk3Ya0lL7lwfNP2HTYyxay4InhvbJg/Cj6sBZ4cqTfdCBUSWRxiyzNh8y
	QmFK2jG7dZBWlHfkvuf9+a8IFylbnm/oZgzadN+49Eh0UtM+88CZ4fzCvEzK0WIu
	wMCr6t2gQSSquAjcnTCFPciZ+KeDzyHZUHEhrnbQ6JyyhPgQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3erpya-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 11:33:51 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso6125753eec.1
        for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 03:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796729631; x=1797334431; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wSMHvrQdS3jNuEg4wrP3WACXtD+SrI2djkCAXCUE9kE=;
        b=TeNcHvkeb4JY2z7SfY1+EA/A1bw6A6O9oPG95T0+SQCFsfJ8MJ/XVTQn9WrVt0To8h
         xZsgbq/ZpTQtZCKYtoAiIHkdPIwFs6mRDtizGZ8CzCIRwBmTfGiBV4ERt5JBrJ3lpnq3
         UiUCg8W9uzF+IIAiDMW6CHYRhHMiLf6QsUELX9rV8QGgFLxKRGz065DtYJr+hbNntKPP
         5cPX+qsCXN4HEtAi8gbd0iQyDYgV041lvXWOZqY0CkQAmkOpGFm37lWLtsXapGk42y9U
         /d3XJjlQMn39kgTORlxK7sBtFTwHf5j4i2zy9YaldAL7t7+rPqEzxi3CRZ3a5RoKoCij
         AQmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729631; x=1797334431;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wSMHvrQdS3jNuEg4wrP3WACXtD+SrI2djkCAXCUE9kE=;
        b=kDTb6uJMFfoKb7ecpXSHX0KWtdM7L6VNl/k8TySJEeANh9a5xn1NZoHnWWaMUWcnV/
         Oxc7NTkIiBCbjOerK2GAUUkQTqu794eqPaje7hZGtRxc+AYpH1GzQx1aTpkqPHSCvpNN
         wl8NBXL1wTU9IoOSo+nQfwWAQ65XKztIbikTBCjj/Qg3IpCFhONrIrwAurly8e1MnKRs
         qgCVtAJQ1cD4Pt6d3sjEMwGiR+Hry3iHG67JfwDsqZ7GseBSGaDkpi7hoYCdRAqcMpPz
         fAntI8W9cjHHm73nxd7XX/b/ZlykhM3pQa8zlhLbFfLatUf5sHNpsmv8p86vJPp9iJIh
         j/EQ==
X-Forwarded-Encrypted: i=1; AL+hErFJvZm+S3XJs5IioNYpJKp/ic+2iOjlDkfI3FtOufGk+SFi3b6aamcgRhfSfybZUbcduwKnRfzaC6Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFAejIB3wTeaaqfLP+wj7kT/0u6+mD+8eLK2vgWlqmIfbCKb3U
	+BOnXNv7Zj8pyBL6L8RiXUVun5ZCgnjjd8tVQfSyHgHDXR8N7nu8+n8YnRty65D3/U4fPi7wwDY
	cMWhJHdHgVWtf4i+OEffhHznd5Gecc/StaicRLUckb4r3ZQWuPdJYmkOPPmbSp0s=
X-Gm-Gg: AZFdTZdE7f3GyMZMVX4c8MP5JunLZ2Pa0JLBGSo1ckU2cP7Zgiu+JmheDwIdIl+8j4e
	A0hKVVdWnLnOek9cjl+mdlgK6UwQ5VCyqRLkEFoJkT5Jl8EXdKARhixP6tWt+mmUIkWhn1xJByX
	21IDAnTM8qZfAiv5F3AT3Lo1iFTlrQeuYO0mlmy+YfnHRSYYooW4kwRFlPIwj7hGmajgBHV+75o
	fiTHbAjv3Z03Q/Cf7D9VUjkPYOrQVQenUZaNUGgvJSaVm9IYgAIlWNmT7p3gJXAJfdJUAWLUkRp
	wyYk4e68HgODn0D1UgwNvUZfK4V4lCjhFtp2FftjoG2cpkYuZMKV1HyM74JBUSJB2hYBvOk946B
	zy+hgUQS6SkI4haFAkDRstAlzr3rKQrMl38f5Y2f2a6Su+UvNDdQm7s0+O1Z1w8qCce0JLqASC4
	kvkaQt07Kj
X-Received: by 2002:a05:7300:1899:b0:372:14fb:2573 with SMTP id 5a478bee46e88-387521946bfmr19138768eec.20.1796729630825;
        Tue, 08 Dec 2026 03:33:50 -0800 (PST)
X-Received: by 2002:a05:7300:1899:b0:372:14fb:2573 with SMTP id 5a478bee46e88-387521946bfmr19138733eec.20.1796729630162;
        Tue, 08 Dec 2026 03:33:50 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875220c35asm55023625eec.22.2026.12.08.03.33.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:33:49 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 17:03:42 +0530
Subject: [PATCH] clk: qcom: gcc-sm8750: Ignore PMU gating of PCIe0 master
 AXI clock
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
Message-Id: <20261208-b4-gcc_sm8750_pcie0_pmu-v1-1-c3b030c5956e@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIABXrF2sC/yXMywqDMBCF4VeRWTeQDKYJfRUpouPETsELmVoK4
 rs3tZsD3+L8OyhnYYVbtUPmt6gsc4G7VECPbh7ZyFAMaPHq0EbT12YkanWKwdt2JeGy02aSTw5
 DRO8xQHmvmZN8znJz/1u3/sn0+uXgOL6ccJmYewAAAA==
X-Change-ID: 20261208-b4-gcc_sm8750_pcie0_pmu-f5f127825527
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Melody Olvera <quic_molvera@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796729626; l=1537;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=A0NAVvJiRHJz7BcIax+H21+VN9l1jdHbTppA5ZYsYhI=;
 b=KGqF0yY/nUMBA0mdsOog8MeZI1lWY7zMx6zMw1PtoeDjKLgB8IdvQRHA+DElUcsnGSLkSE3qV
 C/d5UXrjTyDCshhOaq+AFR3YpEFZ10UwONOi62VTRqhG65wrC1Nqh53
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: EMcGXae5GO0Drxn5xMYQLgD_9X73_0dW
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17eb1f cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=u4HYgtsdVcYT8gk-9NQA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfXxcxMlEdGxdYV
 5cZcsFFNUh+DVSg6vcpfQwZnokeVA3bcvD57dfwG6cFFIdjgWthFuvCglCBIxBwH1F6na0KiOoI
 zehjx9xVGglOu/sz3tvgEONLMDibZrY=
X-Proofpoint-ORIG-GUID: EMcGXae5GO0Drxn5xMYQLgD_9X73_0dW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX8pHb/gNeXq2j
 3790Fgpud/Od1GagDBtyAsB8mY7nER9GqNa4xs21MHAe4f5pTqZYfrYxqt9M3wKKwiVRE2vvbf7
 xzEiwIlf6oqa3Bz8gUmgzu/HEHlRULBQhqTN1B6BJvET9/9cBHGhOVb2EmH+FlzYhH76x9lLfs2
 C/MKPKHI7bRCQIg7/02AYeWzDHrA9qFuUGLXNwWyhQitrjrqIn5AUCiKuwEYKp4vDlTdoDT7sXw
 z3yoSxVvj9SBG4vON//0L2Ls9bJvcC3TUeSZFGbbFWyCgK81Ny8wReCtZKGhuCm8GRwNOPBj9if
 c9Qr72YmzHKE+vZA6nZcMqY6RgwvTlvvjF2LhAZzrJayLrukkcB2TCceBkEG+01hgUNwzkBIIxL
 oIN7T2vYVAnRdK0Li9AO9mmnpGtV3m4EJDjEgqXzA3r8QFLj/ab+eITI7HQ7vw2llU2z8OJsH67
 fDmC6W46kwXa7yzXOkg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1011 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080038

The PMU can gate GCC_PCIE_0_MSTR_AXI_CLK on its own when the PCIe0 link
enters L1ss.

Reading the link transition counters of the PCIe controller through
debugfs while the clock is gated crashes the system, as the controller
registers are accessed without the clock running.

Set IGNORE_PMU_CLK_DIS in the CBCR so the PMU does not gate the clock.
This keeps the clock running while the link is in L1ss.

Fixes: 3267c774f3ff ("clk: qcom: Add support for GCC on SM8750")
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-sm8750.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/qcom/gcc-sm8750.c b/drivers/clk/qcom/gcc-sm8750.c
index 80b8ec119c55..0144d9f5fcd0 100644
--- a/drivers/clk/qcom/gcc-sm8750.c
+++ b/drivers/clk/qcom/gcc-sm8750.c
@@ -3206,6 +3206,8 @@ static void gcc_sm8750_regs_configure(struct device *dev, struct regmap *regmap)
 	regmap_update_bits(regmap, 0x52010, BIT(20), BIT(20));
 	regmap_update_bits(regmap, 0x52010, BIT(21), BIT(21));
 
+	regmap_update_bits(regmap, 0x6b030, BIT(21), BIT(21));
+
 	/* FORCE_MEM_CORE_ON for ufs phy ice core and gcc ufs phy axi clocks */
 	qcom_branch_set_force_mem_core(regmap, gcc_ufs_phy_ice_core_clk, true);
 	qcom_branch_set_force_mem_core(regmap, gcc_ufs_phy_axi_clk, true);

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261208-b4-gcc_sm8750_pcie0_pmu-f5f127825527

Best regards,
--  
Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

