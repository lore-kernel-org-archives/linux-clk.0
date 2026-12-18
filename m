Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591107;
	b=sPBTFb8J/ga65qvd0T6yuOUHFu64++hKKV/JqN9df0HBpmQIYMg+zy/Ee4P/rsSIwzaB
	 MVeT+djb8uV9pvEuLWwrieYeElTFQYr4dhcDPRtzhazFbJOSV7XQ/UTSAjt27+if/uqWY
	 1nsvkE+xY1/DppXVcxqP9LwSLFfciGtwSZ2LU688teIbzNYAE1UXisLU+FRZPqrk/5xwl
	 EjjI93IOtjhJkthn4mJoAWJfaxzEsKn5Oz6XCklP3vOS345tFQUHuHf0fLZ9veUheR5ay
	 xvC2+Fxjoqsj5aFT3e4XOrSh8pjUeQLFzkNSJUw12uKi1OqBd3BqvrJDHfYnXkCTJhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591107;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6RmKiS+KkJ3cuaoqU8lbrMGNiQVhPVtXaK2Y3q90nIw=;
	b=EU59XudHUVn/6ifayUka5TP0DZ5F2ZdhvM9wO9vogAsLT7ixZ7BhWeKs+fulB4WcU8LM
	 A0JOqHKGiXN/ITSVYAFbPD39VKYvCIs0uyE6ZnzGksrqxFvIWHyexI4tgRD/CWJlzQibE
	 HKvVAGad1wqurvnjeplB6cnxQgv7TZz2v/JK3C8D5s/KRtvOm8NAgxcjQhAWcjON64Kh6
	 obHchYmIfBzJLIyt0CUABqAAfweWA83MOZ0MFN0eoOW8VrkvBrKT7JDjuY0ZMOdon1+0Y
	 cda66fRASYBm7jQX8vBv+dYFLxxL+8kk0GOn4lNiXBGaKwwyGCWFSCTBja/6x6a0YCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SaoKvsfb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dRr6ttly;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F38606A331
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56F38606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SaoKvsfb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dRr6ttly
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIA4mqF3006461
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:51:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6RmKiS+KkJ3cuaoqU8lbrMGNiQVhPVtXaK2Y3q90nIw=; b=SaoKvsfbcKVq3SWL
	JyMrx6yJw2WhRMLRd9vbihInQfXaSoDDzWPUbOPNRjgmBbSp0XoF3cgAAqXyVWJw
	6MW/Pp9iKPTYMObjYJd1pgsIEV661o7QN9uislna6B8tvJDzDrq1Ej1e0tqw4k7Q
	9jurIUa3FswBPKBYywIfVU1eRc5CpqRusHBkp4GXCSiwNkkMEhdss58KMco+Iwvg
	hK2WaMMn+M+9BrcsxbH5iWqoowWcss7F5K1BrkiCNB/eo1PoHh970849pDUeY/jc
	jBPs2Rb1VCKCaXWjRT8b+L18at3Tma2PFP7FPVp8VRZfqmjRO/JZ2/MJ+k+BPSdR
	wYS6gw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryg5nc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:51:46 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e273be9b1aso493695b3a.0
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591105; x=1798195905; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6RmKiS+KkJ3cuaoqU8lbrMGNiQVhPVtXaK2Y3q90nIw=;
        b=dRr6ttlycn1k4NMmdMApYl4nRJvCr+XvlUc2kFW+CbFcMXckU5FreUwJTbY7aHqKmq
         X9sXERkUUcAN2FqtoB/kaE0sUngOFW0VdZqS7mhuUl1CT2ogIFLKnPn0D1GrsLB51gZn
         oTOnEa32eDrVsOAdRq55l1ICZqYWZlN0gAQm0EZNPhxcoeQ9e6VtMluvd1+YJksHKtpA
         apohm9qL115pL/hCM7n4Xjt3KXIavJ8V/v7anqcxKnsf5w9SCjJjd7uBRTmaWWJpmUe4
         /gS2VHPHj3ZUiPzp3qu6zcGKFHShuGKsRUDp/958AAtiOh/z1DIxKNiE3EAtUKBMxVkY
         C4sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591105; x=1798195905;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6RmKiS+KkJ3cuaoqU8lbrMGNiQVhPVtXaK2Y3q90nIw=;
        b=Uw61usFqiNU5kOKNk450AHTHMfhUOoQ97jjIVMlVWndj+xp1BISTPkWcJF2URbAzhl
         vWk8MS4PNRZR6JEuWsV8UMAlBVcA4w1gUoiZgBqIyesdoEekWHb1pap/3N4HZ+nDvkvo
         3Vk8BMC1NenwgjvpLOUL0EqcBQdOn/u60qUSwgigwtuYSIDQwZSRE6DL8k6NKa2NQJ5N
         dMl+Csqi/5j8iT4AzMUBZDiKTh0js+7euGS34A6kguTUe1Gmra87BHiFMRFcCGcgf/O1
         s5Dz5T4B1wx17O59EvvwD9Mo/TkS6ZIjMlp06ggqmfHHpJUGvAuOtl3rGPH/SbxYKngj
         l6Gw==
X-Forwarded-Encrypted: i=1; AL+hErFSETzub/F4xYY9xgwnvUM+MqT3qG+lH6YEpCGbyHvlYCH3vLGqkWuX1MkZ5ncUXXcbV0rIBu81RJ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjKvtQp9I4msctrHmmQCP4STW9W0PYADJB0QTsSolN3Lsk1UNW
	951ry8Ides/benkKej7VRhiiG92MM/ntw3NpuMNOz0LQ1eLq5iOsiBCE1Bl/unuvijO0s1/xu+Z
	os1xWCwMOm5t9yBHpm7qANLFYCp9XsSzfYPKR4ZC+LlF5bE5ktAbAGVW1pIUYfwE=
X-Gm-Gg: AZFdTZfBjHAtOVO2lOiIiTENmSXUSpfe+Vds1BnwsEhXU1H5+ck1FEv4cX7sNvO71wf
	/uu0zbVWmg5taeAn4GRcDzXL5JJ2Qv8Ku89u4ZEQ4Iecur4dE3TbvYF+yib6ha42DqCBN35x52M
	wCWApncR15yqW5BWBAIxAjLxhwMJmzgg1d+8m9HkfHOPNCRW4iAdCasOqLRuxID974ACe5AJKd2
	S/Vt9bmfXWNMQule7SehBJgszzkDO/JpmIHScTUNoORXP6PveE3miyYP7CEEZJzFyq6e+vSN5Vd
	DdhYA9uBDbgAV6QmMp1grMAcFayhAGx4canD+JztnrufjTNVGElZpHWRTdF7tVwyLMtouFj/VUo
	kDwzp8rZj8OebZKyj6KrQ9TR14+vbZ+aorqitMybrFJdPcmDLYdrsgutrLeAhF0ItFRKLYF7wjX
	yGe/7z48Qmls6kFb4=
X-Received: by 2002:a05:6a00:1bc6:b0:8a0:6417:8f9b with SMTP id d2e1a72fcca58-8f188dcc1e8mr3705086b3a.32.1797591105312;
        Fri, 18 Dec 2026 02:51:45 -0800 (PST)
X-Received: by 2002:a05:6a00:1bc6:b0:8a0:6417:8f9b with SMTP id d2e1a72fcca58-8f188dcc1e8mr3705067b3a.32.1797591104800;
        Fri, 18 Dec 2026 02:51:44 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:51:44 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:21:14 +0530
Subject: [PATCH 2/8] clk: qcom: camcc-sm8550: Add MMNoC voting for camera
 titan top GDSC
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
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-2-b4865dc93199@oss.qualcomm.com>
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
X-Proofpoint-GUID: ut_34I2d9kPEJj_q8ceXQQpzrR9PxhFf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX+C6Ymnldz7im
 i1RcrJzGj6OHq6AmdLmcvoMnjS1iPHLfHTIhNw6NjbGjSZ/w00zzH1UslDzPaUF4r1auOHSt6o8
 VMmsUt5nEnF+yR1iXzj2Vssh+Ug99MVBvWHYvBrxjJKMsVxLaEFF5yMTUBPCpBsuA0atSlrGVlE
 4PzJUztLBpBglHZkvoPvJQyZArEZCIHgslnEypBVjokP4cg0ZBLv1/8MMfN3zZ028ag25vhG52n
 kkZRaJCJMIVklvV6iNK9Alk/ktsQiMbzhFzHjKWMFsHkUk6KO/qOOVMdKmrvphYrXDBFOxaPV+g
 nUsMIfg1lOCHoJ3SWdP1eZ2VvzFVZZ4HT9kgr1Bj2KSe4bqICDizjnzxLpTrH2wHnLebKmjAh1c
 XQHj7uUqsRnRJIX4fSLofbAemuzUY7TOylwSLcvRRQKVDcKlUo8DmEGC2l6MB7unAIfQwugohZx
 +bAA2bT6zo0DyUE3j0Q==
X-Proofpoint-ORIG-GUID: ut_34I2d9kPEJj_q8ceXQQpzrR9PxhFf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX1JX8o9Fu3x00
 wb/nZBiIE1O/8+zvJzkvi8upcDWMvu6HpXMVYQEV6hydomnzc4WnGy2teE+1C5zMRJMqBx7ankw
 8ytb3Sh/O8JxaCMtR19KI11BikVhpfk=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b251042 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=FaHtnf7xKVdr_pBR8CwA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180043

If MMNoC collapses while the camera titan top GDSC is still enabled,
MMNoC can get stuck, causing subsequent bandwidth requests also to fail.
Fix this by explicitly voting for MMNoC bandwidth while the camera titan
top GDSC is enabled.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/camcc-sm8550.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/qcom/camcc-sm8550.c b/drivers/clk/qcom/camcc-sm8550.c
index aaae5e6719052c6c7de33d373bb152de84fd0967..d47119df2f39123ae6a2ba86c37db3231c6d1e01 100644
--- a/drivers/clk/qcom/camcc-sm8550.c
+++ b/drivers/clk/qcom/camcc-sm8550.c
@@ -25,6 +25,10 @@ enum {
 	DT_SLEEP_CLK,
 };
 
+enum {
+	DT_ICC_TOP_GDSC,
+};
+
 enum {
 	P_BI_TCXO,
 	P_BI_TCXO_AO,
@@ -3319,6 +3323,8 @@ static struct gdsc cam_cc_titan_top_gdsc = {
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
+	.needs_icc = true,
+	.icc_path_index = DT_ICC_TOP_GDSC,
 };
 
 static struct clk_regmap *cam_cc_sm8550_clocks[] = {

-- 
2.56.1

