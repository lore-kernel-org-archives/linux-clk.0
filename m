Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341152;
	b=ZhDIfhqbIIs8cDZTa3K4MT8rLzpAvjSm4sOtfO9nkJqTusYpcTq+UqZp4TbxU6quTTA1
	 FzM5myz5rW56BPbn/r/Jw0kYFueOxPSWheG4j4PbQxQx1tV3H9tJtfiQWif77F47ZOXT2
	 /BEWR6euJEqVp3gLECSdMqKEr0TzfQl38OL59NDhZVwjo6xrmnIXmfvxL48apI9SQkUva
	 a2gA4NY4VUrdicWkJ02/f7iovd/dN/+iocl1CyhLke496A4X7zYWLQ++13ixNGp7/J6vB
	 TosGM4aGhOe58U9PTocLzGPLGMvZnTsqeqkjMrfZqPEPNmFyhoIajVs+QwrP/C/lfgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341152;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EWbGsEZv9Lhjz0cuqKdsONeYCzm0nJyQNNNFoqHNmtE=;
	b=IvR2HhROE2cX1KKhojPBIzm6/LmFJsZrJlx9loIu4fvomDjf0JhRIergfpYQtY5xXMup
	 v3ss6QfZQc2n6rnOuYXrEd9y0tHHeYXjXpBEjwEsUvHbrBs5Om2ioYYWV3VIv+CzS7eOd
	 vp29WIjKsXoDKE7EbXAZEgbwKxY9E8bqhvf+VLuKMjxRGYqycfF6y8/fNR0CrZaXaiCyG
	 O74krkDQJ29zSw0wa95zxDshN+tQhWVju94vrueIEpWLbNwwp559SrewU8Wiacxdixq+d
	 lbs3C2RvJx24s47w0qSd3b8MjX7yOd9BhvKj4aZ5h0Emb9R9DnN2ZckeEY5iaWmUq7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kN0rzoab;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MJ5418s3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C16BD606A321
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C16BD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kN0rzoab;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MJ5418s3
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1DpP2602872
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:25:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=EWbGsEZv9Lhjz0cuqKdsON
	eYCzm0nJyQNNNFoqHNmtE=; b=kN0rzoabEG1Mwae2IuWq1fCaCAeerR3+8qZNJE
	PJKLLfLGIt6Qjp+02SHmp7sFkbFHGnz4xCxpTuHUCW4mQLedTJUVeK5DjPEBDHEZ
	FlAum97XaiHaXLVFwctE/YYeJgIrz84/1cQf7MsFWOs6CrGab9vb4PAUuuYCGANt
	I6T7jsvFFPEiUwou4RIF2Yp0KbM+bRj8NfGDXNVSYtyGZqSaX47xGBpyhtxUWH9n
	jqM/yCSJl20twfZsz8yLQGAyMVYYhnbzlyW+P5eN0hQbWSDaL8skqUv4OjQY9QQD
	gYhEHTRCSCfedcVsbijvyDDeI3J930Rcj0RxKODBNCDFunLw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1r8r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:25:50 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f033dc37cfso9287955ad.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 05:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341150; x=1797945950; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EWbGsEZv9Lhjz0cuqKdsONeYCzm0nJyQNNNFoqHNmtE=;
        b=MJ5418s3jL+mkwMcfrbyh0Tcp/GWoXzPNqpmMnzn56gXtUbiUzXMZi70IZ/0Pn0OD4
         Yv6ua23jvPkQEQPtRqjUqddXqAwDPTenzVasaHd6ffbl6KErLoZgT8M9B0p6S0JwJFcl
         FV/O0ki5AAMqSdpaF4yZAIRsMwf/QxyUQ4qf/wLLjmfPp08BgTDV7//KJew2IHOFxBpl
         Mi9Goqw1z69/WuFt7VCYLgGbzydRMwKK6ihU6GmQwk1j7BkDDGWnZ9wSzD1JTXwRZwtZ
         XlrCgu8RrbpM5SS9Uvxx3IFoYVKtS7d4bBFPTDq37AO0DIlNecNfXG0xbraIpyIpM5Ea
         AaYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341150; x=1797945950;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=EWbGsEZv9Lhjz0cuqKdsONeYCzm0nJyQNNNFoqHNmtE=;
        b=vhfqCJ5a+AzPjeBjC6AjMEZBoOiTYjIukuSTKnIrX1uPdtI6cvhWFkjD3EKMWXhZCc
         dquPl8ap1CRVIKicYk23LJ0MPEitzJeLykue9TXTkaHID9/2ENAm7sIoM3hlHMYyWlK4
         i+RTCsr/RIr2578ggBydaNGb+wu57zP+zAEedCPjVxLd8KxAgj5NUzEZKUjiwKPrxNpG
         xzybnfo51ck7c692JuYThSs+TX6voWwEd0/DN1s4/1d1/1b43EJ4prHhsA58Cc7tpXL1
         COof4lEk9rAlz0A5rYG98zb/6CfuYZaA5+BpAm+QDB6m7Gu+6fMO3n70YgpDxUoWf77u
         ZmqA==
X-Forwarded-Encrypted: i=1; AL+hErGUu3FIy2vZX72CAwbkl/N8lCfcVqyiRTFAbmXDLpTElI9KobBkcMhFYs+gA5XoH5FIzT8t3ltzc7Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyKIBAoPDeWz4AgmbF6DHG6u1WGsWBuGeA5ce40K1RUVEgJXdW
	4Vtiq8ZhUxaK/Efb3tDM107FHYAwFIQoX4vbYFG4zJtks+nq4F7RX7/ZDcDr1YHCj0O1j7kOIiI
	knWoOptYxiQsplXZNgFAKi/6cvRd6PDLkN7NDsVGMi0qs6wCm7nc7VxSMed/fR28=
X-Gm-Gg: AZFdTZdsfqnlX0qByBAFjbNJGZauhlCB3JhESWsEPNrKul2o1azd+KzTNwHg0KpELtk
	seYzdSHQKBlPC7+zhZEJfQ75x+LN3mPTWYUO5So70gHt4HeqR3vt0+Xzcq1uyVbm7B5fa3htBAf
	iSWAsrRtZRyxw4E9Vc19dji9qVpAU97BP+AgwhXbO30LzhP0slrgd36+xfqkL5OsjnTex6KEx3L
	rT/MZdQFkMgfDwp0xNWy3+a0uWD6E+vp3rBJeiRMS4k6CdXUhmNVk+30tnhb/m4jJynifTDc/bz
	7pk+qcWd6gdpvtMoHFDGuC6Nd1nYwWhzGvuyUS2VEve4QzVcRwGsGWeykcRAioijdFR1Qs0CJxx
	hGNpMZZ6cWpZLohtzzfwwffML8QFKem+S0xacRjXPitg0NgD0QLU96Oba3Er6Ucny/TJ6RCmfa8
	Q0JanN+LUI+MvxbF0=
X-Received: by 2002:a17:902:d98d:b0:2ea:778e:8652 with SMTP id d9443c01a7336-2f5045b1d5emr20354215ad.14.1797341149625;
        Tue, 15 Dec 2026 05:25:49 -0800 (PST)
X-Received: by 2002:a17:902:d98d:b0:2ea:778e:8652 with SMTP id d9443c01a7336-2f5045b1d5emr20353875ad.14.1797341149169;
        Tue, 15 Dec 2026 05:25:49 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e2dsm20290375ad.22.2026.12.15.05.25.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:25:48 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:55:41 +0530
Subject: [PATCH] clk: qcom: gcc-shikra: Mark DISP HF AXI clk as
 CLK_IGNORE_UNUSED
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
Message-Id: <20261215-shikra-splash-clk-support-v1-1-fa343661a749@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIANQ/IWsC/yXMyw6CMBBG4Vchs3YSW7wQX8WwqOXXjhBoZsCYE
 N7dqstvcc5KBhUYXaqVFC8xmcYCt6sopjA+wNIVk9/7k/PuyJak18CWh2CJ49CzLTlPOnMNf0B
 zrtGFhkqfFXd5/97X9m9bbk/E+TukbfsAtUfHV30AAAA=
X-Change-ID: 20261215-shikra-splash-clk-support-3e24e873eda8
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        Imran Shaik <imran.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX3WKc0K9v7+YF
 XsuNJc4PMQWpsFc/XqdxDP7/z67XRKswNiRQ5F/EuwAXhVruFh20UKL+Z/8Mzt2NWmmzGhewvvA
 NTGZWeGKvRt9YyyJHNgsJCsh1Cs/Ozo=
X-Proofpoint-GUID: otJ7XpnhxqyiPqLLjVxKH5in6Pnlb6me
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b213fde cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=dD2_txrACU023sDQfZQA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX7/vOCLKud+4e
 YjFvCnCyCa17m9ZnnHvKr85uTV+mg33CR1bgtJdn/ts5/HPZ/IyNMsjRqyGMSZsNK/tXMwCfKl0
 q3HViTUCCF1cz0osWjgatlG8OJR+r6uhMVb1c9+e9uhuItwfGlQYqSNSl+okmM0iSrNXAPT+pL7
 NpB+KAGVfUDb/wPu0sa+HEALVJ63cYwa1NixLQ7i+CPbjDQkuwwv0FTf71eEYdFmONXh0ZsC9gm
 gy88jpPuLipGoAiLWlwgYn1rGhSmv+qaIXeMRDq37RHjsxoxPVOclbShrpd2/cfICj7Np8kCi++
 KKO5374wGW3w0iXG/qjDZXMFRj2plJ/zspzqG9Ur35U6PKqWF09dkb4+YW+iwUkwwyYvusWXTHC
 diVo8+sFOeTlknaaZw7kaZMwS3HkFNZHTTGlSz0b8dIBxd7PqRdDAIIH0eok7uIStu4dG3yFWuI
 +V7YIdm8avpUB6NNuOg==
X-Proofpoint-ORIG-GUID: otJ7XpnhxqyiPqLLjVxKH5in6Pnlb6me
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053

The bootloader enables the DISP HF AXI clock to drive the splash screen,
and it must remain enabled until the display driver takes over display
management. Mark it CLK_IGNORE_UNUSED so it survives unused clock
disablement.

Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-shikra.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/qcom/gcc-shikra.c b/drivers/clk/qcom/gcc-shikra.c
index 5f717b0c9c39..ab10e3bccf8d 100644
--- a/drivers/clk/qcom/gcc-shikra.c
+++ b/drivers/clk/qcom/gcc-shikra.c
@@ -2489,6 +2489,7 @@ static struct clk_branch gcc_disp_hf_axi_clk = {
 		.hw.init = &(const struct clk_init_data) {
 			.name = "gcc_disp_hf_axi_clk",
 			.ops = &clk_branch2_ops,
+			.flags = CLK_IGNORE_UNUSED,
 		},
 	},
 };

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-shikra-splash-clk-support-3e24e873eda8

Best regards,
--  
Imran Shaik <imran.shaik@oss.qualcomm.com>

