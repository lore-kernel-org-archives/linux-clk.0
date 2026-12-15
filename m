Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341680;
	b=qUJwUBZfCeBVgfJU6g8WLG7vgeiHNd5YRY0SXTsxlVDkg+oC7i8J9DK6xGxMK+rHyfCQ
	 DpbUaPATC9VEWUY1G8XxV8NJWkurcCNWZcOqkAlkyC8olnG9cS5cEh+h1Ipqz98NZR5cK
	 9fxhnDcLXEPdEPo2I+rSmyOJgfA8LWemC+c3LcIjguVoZ+tY9QjkJ4kbYj2AN90RolL7g
	 9w5Ugts1swW2hzLUJixyeP7RAxAWQMEx5SYgHZwxtKIvZt7TfxVIDVrTRDap3aEvHHej1
	 VNV7ZedS18sx2UbMwsxIHSz3xR1GmYOKyT7nptUmsJbl1dLwhn2T4Sqq/Jxkn0P3DPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341680;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lqIbowQ6PunbAYUlQM3vRY1yAi7Tgyw2bQyqgU8JqxM=;
	b=Q53xV0zCv6s0fkChBN/tLbK/y+NHcOKjHrR9pOt9lisq0FRqbHxJbkTydPQFoD3be7gr
	 v8MlvzBeCSV2nvRSPEzuj2lYKcUB12a62M4UHNi7O9okt2vXeYgRIPEedfpKaLiDwLkrr
	 o07kxvLgMmoBgpfnW+CbKDGNeDff5geU/iIrejEnhQE18jSEhAM3BFumtgkDzJDtvJR7G
	 5K13be+kQ+UFu2W+84bjyxUamXGXF1VYSx+lcBAvjpgr4qtrzNErGC48KHHuCa28A2rz7
	 mzAl3VOEpT6GD9b4LmPz5lwS86dNUVcb6eFVaB90LUlBEVm+frJxfj/eKuTGwWZrsbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xi9vAsMg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VlRpKUm9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F91D606A31D
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F91D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xi9vAsMg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VlRpKUm9
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD15Cj3191582
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:34:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lqIbowQ6PunbAYUlQM3vRY1yAi7Tgyw2bQyqgU8JqxM=; b=Xi9vAsMgnq56dJJ3
	1tUmY0Pj79gcJPUFCyu4reeXcgOPYaOId5OCrUbYFuW4uqm8Yq+Ohq1p8OPTHt2Z
	+8WK0VmXPGKYeY5QhWUghNqJRRkm4zwFRbrTV/CJNdQOnMopLaKq5qYTxog+76uw
	qjZUtWNwfKN7JdZRBbCk07X+pTBjNyDJbAVbv4VCZpUJ7nRh8p0VyexkKhEiGgNH
	92itj6KY3RUzR3Zuone99mwQqupV49h14OLnPhmI+PVUVRtxtaPwF9GLD0liZLsr
	KhsKz+gS3OucJilP43a4/nVI0keftOpvbnjb+cKDA+KYRUaJtkLZ5Y42IBRQ3c1a
	J63JVg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1kx2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:34:39 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b930598cf0so1275678b3a.1
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 05:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341679; x=1797946479; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lqIbowQ6PunbAYUlQM3vRY1yAi7Tgyw2bQyqgU8JqxM=;
        b=VlRpKUm9j9J/pijF05euuQmV71MRyxKyvgqNuOZX5cKs3Nuz3HMvoXXbW7jc6wn8eg
         JWEE8z8Lqjdnty95ZBaNrYDs8s/jeFNaa0E/BrI0/K3n4+QNTpxLNh1oiwVxs5hV/Mka
         MZJUGMN+HL7w9fI+rGFN593699gz4tzawPViNYy626ZEbLYrttg9W4X5mCHc0d8RNlqc
         VDhHpXRf1XJGfuUyyJJYviG7d9N+lt3G+gPAQ9AuiV5AgAG0+XWC4hAMCh/AVLh/cos+
         4WXLy+bF6FqCrtXiD5GgeDUUASi6dVfW8ZbNFdobjM/Yxvx5hdFiwdns18cKmSWiNkbT
         FRHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341679; x=1797946479;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lqIbowQ6PunbAYUlQM3vRY1yAi7Tgyw2bQyqgU8JqxM=;
        b=nqM1mRrhzzatg9GedLtWtu2h3LsaXodRhEOZTdqafll+HtSsImSb9PX+FpvqkuGVIG
         jCAaPOmr6pgb/p6n429gw0svlmW3wtUsMwjGzpaDtKhPRs5gJrzUhA6dNa2hDZjz2bWl
         T3bqnI3+07YcFwyCzqund6Gz3SErHOKyOar0hs2Zlt91KZALJsz7uWoKNMmkwghHBsiC
         pvWPhyR5mX43OoLoH+WTq7ibkHdwjO+rCn4LrjgcbhtWgm9kSLjYKKjRHivrJrn8/mqA
         pnvB/BEew4nDJ4t3BoL9HFkED5CxEvonvAG9kmjczxNKL+p6fVp5DHR7zA7F2W9/BAHQ
         aZCQ==
X-Forwarded-Encrypted: i=1; AL+hErHFxHp/LMW13Gli7zj+1oarON7ryF1tOdhtrGoPS8EOUD/pIRDJpgCbWXvw4mJApAIzzne2EjNddo0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMHLCzaHiabey2GrvaqQnT74p6bv+dIwWbw37g7YZH2aqFepXP
	ma2JLsYFcGeH+enbR1rnbPdGRN9+sk2Tq7Dc4Sevjvi2AD4ETWUe2u0oV5cJ7Rk7mx18PD5yQit
	pHJv9oZ2ijOYdPdenQNAxaDIBF9rMy18J+YXHcy0m/qC2P2pwZwbVwOIg1u86n3g=
X-Gm-Gg: AZFdTZeNNPZALOmmLfgLTlB2xDB/tfmVl3EaJhx6H1iE06kA/6rbvEBrZn/40FguZK6
	FY6QfcrpZR1gaxXBSKfDqUluj5HKbP1oyksZMQj7J5jsVd80dN/xun1HbM0RPp86t92XZioczke
	ZO7P8FmKnamBiTNM1Ans4pqsmPZaCT9JmoFI1hahpNZ3h3vbVPledkaxYsf59IglPrrIj+a8w2w
	52Hdvy8k5mLgqxIDgQ4y8P9UL3fW2+IJzwD6DmEWBScnjj92fy1rmizbOqQ1PK26pqN+QNvQwQI
	xSaB9h4ZRbPHsG8nWXqtp8SPEldrtyY3iqYJ5vzLYQIizXUtFUAxqBSnOgcswhjAI20WPIiwAv1
	+3bbxgEW2We3dV1QXvikpko5d7jrnk0xUo0s/xLNIsOoC0ONd1ZfP68H2HddqCyoa16/0Gv7nDg
	==
X-Received: by 2002:a05:6a00:2e12:b0:8e1:9dec:a1c0 with SMTP id d2e1a72fcca58-8e9ea5d5d55mr7400657b3a.49.1797341679162;
        Tue, 15 Dec 2026 05:34:39 -0800 (PST)
X-Received: by 2002:a05:6a00:2e12:b0:8e1:9dec:a1c0 with SMTP id d2e1a72fcca58-8e9ea5d5d55mr7400616b3a.49.1797341678635;
        Tue, 15 Dec 2026 05:34:38 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:34:38 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:39 +0530
Subject: [PATCH v2 14/17] arm64: dts: qcom: hawi-mtp: Enable GPU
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
Message-Id: <20261215-hawi-gpu-v2-14-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=743;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=tzh3D1027NZkp4yeoEafsHS+TOZ8hHGfKIK0HPuXWSg=;
 b=bNqK/NBjRRtY3EayWWOrINTPg0Y2UNKMq7H3hrqyI2auCXj2b2R4yEE7cSm7q815RdfuMFpFj
 fHMCsHV/NI4B1Qt52qlwDhsrKON1F2GHuIeGpai2MgwWxNFocw7UQO1
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX9sYxM60X8Hic
 w/4z1W13WcuZlWi87802qLWfOFHpNI6qBQ3kHTNIfytlonhnhySBC9xp9Qwm1nq4eY4ZAeQOGuU
 FALzbCd6hH3BodBhs69IYU0BZla1J94=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b2141ef cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=fF9zt-HNKniO5dK11HgA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: -Y6rIdiv-tFvoXdleCc571K98GB49Mcd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX9/0SoJoK4nwc
 fDQaIP/3mAERFNhTADwwMd1WVo8O5Jh8xiaXUrRVFLYF7rprVtxHl1tYy5biplBo6yQO5CvVHB7
 bcLaG1lcSWI4nIMBXzpeGx7tQZyNPjw+eG+FNTS4keK7f6zHHihUYT01qW3Y0Jyf+FMU3nSJv1n
 EsHjvUtncX1Cxm4+xbVj6fyQyjbEbQYCrI88VPWWcYpbQ8dwpn5HE3vQY4Zh12AfYsMGm61cWfO
 UgvsTcYFDdD0KQMGDje7WYONugBOakJOB7Rijq/kUDiZbGQyYxlcniiOJM3awdwmPQL01b9gHTm
 X0oLS74Fiq/r/0rqJAHx4VsevSSKqJkmJQQVUnbW2dnbt3qV/QLjA71zUNBKzvy0t3f27FD8llF
 ZjrR9+y9PybdETdwEoOC2EUnwht4cA==
X-Proofpoint-GUID: -Y6rIdiv-tFvoXdleCc571K98GB49Mcd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0 adultscore=0
 malwarescore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150053

Add the secure firmware name property and enable GPU support on
Hawi MTP device.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi-mtp.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi-mtp.dts b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
index c38e5fab7a2c..26559b1f03e1 100644
--- a/arch/arm64/boot/dts/qcom/hawi-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
@@ -780,6 +780,14 @@ vreg_l7n_3p3: ldo7 {
 	};
 };
 
+&gpu {
+	status = "okay";
+};
+
+&gpu_zap_shader {
+	firmware-name = "qcom/hawi/gen81100_zap.mbn";
+};
+
 &pcie0 {
 	status = "okay";
 };

-- 
2.55.0

