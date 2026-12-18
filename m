Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591132;
	b=Vjg0RFS29EJZNHSlbIC1YRpvH60GBIIboPwHCBSnZ6RbVW7HAuQ56KGg1GDFSHqWo5JM
	 mFG3j4WGgyIilsLr1VowU8oMaHjTu6lUn2JRCg/CMSE3gVZIGthMQX4fVaBL2yXNMd6ha
	 1+adjhX2fl/TfgZJ6MPkq7kRhe0b+Baf7Mh9GFU7LwFzo2NePFykzZ9/BcfmEKaqfkoVT
	 zx5nroQCC8A7SI5z1h5tUIiVRSRO4Yz7SEr30ztCibGMsuttq8znkVVKAlYpzTunlWLYI
	 pL+dnBt3bBmiC+H81wFfvrEakiquj5oNLeXgDRb2wbxx+UgIusxwGWGABEdPnR814nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591132;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/yu5lHLtpb/brt1bFB6CZQ90JZKhSVbJsnm8CN64EC8=;
	b=hlLIsWxdUavsyOgr+LuXbH8zVJp9N2BhVtWKfD2uldLo186DypiXU3mg5e9TTqo4SxgU
	 0zQDIpeEXn+XC4DCTizOLi+6i5tNybjNzK47qCKXhjlFBNawEOgXiXzYD0YiU0Psg/rz0
	 lr/muqjNjp8ThYy0TPDNcQ9HxcnxYeUj6ZYOFWWGgk51RorrniPsvs7++Lg+UvfGKsr7h
	 3WHg5J3yjzyXdhZxnKHUGT1rVj8lGhayLVi0biLKK1j4iQUI6urrvybvhTMDZPgDrDHc6
	 L44T0w+h7sBQxCfCxow2t9XKB8N4jHvJj5wv9Zem5UUIw9dR7yzqV09gAr0VcWd2OFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=okNF4HJ7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iKXrdq9a;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC6A606A686
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAC6A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=okNF4HJ7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iKXrdq9a
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QBPm923630
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:52:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/yu5lHLtpb/brt1bFB6CZQ90JZKhSVbJsnm8CN64EC8=; b=okNF4HJ7gzTlEsxa
	7iZVAD7wV23JyX1PmfHro93Vv4kBf4IjNrhWM1C0jJwL5t/p5l5puRnbTO1Bfz5D
	1ljVZuWHKYEo0ew6hK9pPmw7psyxL1quNmTQtH35H1OF03RH5dOiYybTToMMxa/3
	AEQNEcx6u+dMvIbpSFfrwlDV6ZwJXjYysxNmK/qfZ6OSXeG3XNkleqe8IbjJ11y7
	eK+c4l9IO8GXUkThJxkbwcCQlopuYKkAFrvaovQu8x7pK9SyRaj4n6niXuv0IHT1
	2bZJaOCcyP9mMinPdiyai4ekuGCqx06yZpS/DMs2IORIcU6LhE6Q2zlj1e0NQ4wr
	HcigPQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hu7vf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:52:10 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso1515121b3a.3
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591130; x=1798195930; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/yu5lHLtpb/brt1bFB6CZQ90JZKhSVbJsnm8CN64EC8=;
        b=iKXrdq9a2yBna4Exs/L4+CyTsbCerw6aCGYOG/T3RC9UjaQPcFMAwBXLVaeFjy4kR/
         90/hUmCFqrgq6AnjtXEtqooL/s5iCpDglyp2ARuWfl5t4wh1dfabs3nKsyInFYuTzw3N
         EGjQ90XhBsE36/o0Il/zzcJ7JHGJ/ZLPNcxcG0v/C+H4J8uBTzkKX+1/l1OrhOlT9xSh
         nC08EeQbRakejyUb8OmQ0JS5bmOA6Edi0IU+/uAQi1vR/5TTyLPPqPW03DiSJ0TMQsBB
         l9wVMXJNCpqr/Y4Fs6Ds1eZK7reUWbOLqmTaoNDZ2V7pRiRAhtmhyS1sqSDjnSS1IFdT
         zPxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591130; x=1798195930;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/yu5lHLtpb/brt1bFB6CZQ90JZKhSVbJsnm8CN64EC8=;
        b=CeX7yCKFIW9r3npRp4RAuJnVBPSpPahpCU6ou5EOBvTTk8Y9wdaqISVZ9rkx/fh6lk
         v5LduFpzXvV5FQraTi0Y4qNevH/SQIZEPSjXV4tbiWm+8Ng0k2z4d1wItajSbhJeajEK
         6Fqi+QMaXMYAI4pbXMqhrecOKkfvjJ1R9ZB5JF7k/5osW6KSZxwSKrtfxu59kTH4rsKm
         NxIXK1qAMgL9QFAxuO/JYoj0bzXdOWdmcBF0UtYddIr0O8wLdFFw/B8i8+aqO3K4CB5Y
         yoIKQQNjTp4se5uYcRuS36HRTwUd+7tO9fRpnNkUokNpgmtAB4Eep92GLoos4D2L2d1a
         AMmA==
X-Forwarded-Encrypted: i=1; AL+hErGR8SK8hb+FDIpHys8SfRigdLb8DMWZBm6+MoM73l39c8oigZKZq51USVnAgaJ/A0VBJcOndclpb9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSOmRI86U87wAZt8BgDsdMvswJcdRaNp4RMQw9T0yb0WWd3dHQ
	j6Mv92zT+bjwqKXZ9Mr1ldgsSxG3FE/mgy8+ZwCI+vrXz4BgsvuvKa831gIlyjezbAMqvh5jvie
	sNOfgLvFejQcc+lBKcLfbcFQb9uFqRzNSSNUnS94/yMrL7nAv42H50f0bymXKmNM=
X-Gm-Gg: AZFdTZcdvhiBnuB40YSQk/DYpowwDkKR4pcELVi7LhERYHvOOg610WM2wC0lzq4Yzja
	xclMDc7AwkWuiNLI2naSHzwZh9pHozvdPiAXyqnLJEFT0oWDtwdPS+dc4u9Y6yzS8U76/fJqDBC
	wMkRDjKEANn1lcY0spKlM7eZYWow0NVZs+p3EM6CE7a0MQc5dqMygv7UdNP6KxktCHCU0loMTqr
	BRvIIAOzbd6OqjAuzusGiyPRxD0wlgyuYcGTOl202Tu5n/iFIqm9Ky/Fd5XzUaYg0ZBXB140ZW7
	j7vcSO3W4lpMQrt/rh/E+LpMs50jvt7jx9SfUU8W8ddT9GFNyWC4JcJZfvPg7d70kXdAVUgJWc3
	VZt/Q9LETMvj0iqSKqRflejsJLTBaUrFVtDeho9dqr7tZMl1ysIVt7U4i6ik/8O55sRCKSOwZdd
	CNYynesUpQXhM1Eak=
X-Received: by 2002:a05:6a00:2e90:b0:8f2:2852:75e5 with SMTP id d2e1a72fcca58-8f22c03a7f8mr1291956b3a.6.1797591130314;
        Fri, 18 Dec 2026 02:52:10 -0800 (PST)
X-Received: by 2002:a05:6a00:2e90:b0:8f2:2852:75e5 with SMTP id d2e1a72fcca58-8f22c03a7f8mr1291938b3a.6.1797591129846;
        Fri, 18 Dec 2026 02:52:09 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.52.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:09 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:21:19 +0530
Subject: [PATCH 7/8] arm64: dts: qcom: sm8650: Add MMNoC interconnects to
 camcc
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
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-7-b4865dc93199@oss.qualcomm.com>
References: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
In-Reply-To: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b25105b cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=9O5dLvDr5SPVWTjaGSMA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: ejiY4ISzsxaJdjDtrcSKg3wpiUZZISL0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX4ndIMakOhgcy
 JodB+HzIrrJdPhSqFlxe8kWunuGLB0Tr3qarWWxqB3WdA1L1kvFm7BKmtWDdMg6Yyz8+gULp2GB
 prjgkt5Dl1ghSDsqKpgnPgC3kUXUEpJmOYI7C9udyCyBGId6U45lJ4JzrMlmvcriCoyswy/ARnN
 FBkHn+p7jFOZEpttbkE8AJ2OotcD93QN03vj6a6TTg7F7YCfvVWpodUyXtE+vAD9lISwB4SlVxV
 o4f8m64cVa+mq/KjBTyJnkXs6RLZ5T4FahX/0ZvBLWA2UhY59mk/iQsiCHINnmfXYbm7UfM9qd7
 XMLRZMMMV57OoQxzSG2Dp1ZdHBJ2xwLoxYCDmyx9xnl34Zzqw9XZOOh27pgaR0hdI6eejqKZL5P
 6wZi5uygm+cxx7PTxqHA741oZzGhplxXddo8M6lyGgcO6INqmnKv5Jnzh7AmQrTB3fK1T5jDzzQ
 S0u8+MejGI1ZOrBDTGQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX9GZtFLcSOBo4
 2yGuScQDNbXXT8hPUcsjw2w/uzzV2Pn0tVNdKPaP5bXAOI7SuvkJ57jjfoZ8J8Z6zqLqDC9+UEW
 mJwGVut+39X6g9hd95Ay295A4HNdWeI=
X-Proofpoint-GUID: ejiY4ISzsxaJdjDtrcSKg3wpiUZZISL0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180043

Add MMNoC interconnects to the camcc node to vote for MMNoC bandwidth
while the camera titan top GDSC is enabled.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8650.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
index b886d850dda074d2d66d5100aba31f79b5f7b9c7..d20a04fc1fbae211de551249dcee020bd5b04b2e 100644
--- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
@@ -5641,6 +5641,8 @@ camcc: clock-controller@ade0000 {
 				 <&sleep_clk>;
 			power-domains = <&rpmhpd RPMHPD_MMCX>,
 					<&rpmhpd RPMHPD_MXC>;
+			interconnects = <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mmss_noc SLAVE_MNOC_HF_MEM_NOC QCOM_ICC_TAG_ALWAYS>;
 			#clock-cells = <1>;
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;

-- 
2.56.1

