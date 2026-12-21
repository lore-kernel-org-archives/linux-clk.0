Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835562;
	b=sk2hjhXJHUr6gLHvLhFxNIS67zCzIMHi0mQlImsW9CghvrFCl7EoCE9+b1XhbetsP/xL
	 3QmDQTqyZjFMAYGDmvwgXIzFSbTKb+G7Wlu/Uw6mtwtoGsqmj7OZI61PS+ZY9DQ8KtyMB
	 DGPD/t1Ckx1UzBkgZ0yw5OLzvQtMIMuh6jkqa5/rMJwYKCqXSoyy37yHpwFE4LgARZ21I
	 pdvhc7z2sNQ29rqxLMQtKsrOf1wVVrn7FqGphXqb3NfFGf8fnETnlLKOmK6VzIGOQI5Y+
	 6xo2OzHvddJh6vkOhIRJYBPoVf5jhPD6SyO9SwB24f3K0UVFQ8DkzgD+EP1m81Jc+pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835562;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=m4gDeYsq4wfLTn+dE6B2BhEsH7MEe+RC29uRMofjPnw=;
	b=Lu6gR8C1P9+oTF6mtiWM/Ot/th76m2eI5SHxReTGYZMtGZgi+Di58dNXT4QZYVWjtGwk
	 0Ou1fZPJ66pHjdO9HSEdrY807oQHKewXP7E1eyXrnB+Edgu9tApsIxRKGgYOYR//2OmSk
	 tV0oPhSjveQHnDatj80L+5Msp62wUEh2JKiMfrqCXrwkM6wInjSO/DVJrLpRnmDKJaNSC
	 rg4NrhNng/OellHxtesOf0HqXE4/TCi7hdY+zYkw92+4cotGT2XMtj7pRKB3a8Y8cPRp0
	 RyKWXwFySpktredDhmFP/fu5Rx5qKWc7XplrtdZgawypBes7EzpB3ThQ9+r+CZEOgLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nNAzAvAK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z0mDEJSN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F21606A31A
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0F21606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nNAzAvAK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z0mDEJSN
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aR613666122
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:46:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m4gDeYsq4wfLTn+dE6B2BhEsH7MEe+RC29uRMofjPnw=; b=nNAzAvAK/saXB9KK
	LLjlx+u+WqFFrQZVeQjm+mb+CknKzfgVS/Hegyq9atggsJRg7AD2NkXvRfzdE0hB
	iSfpP6eE2JMpa/BtmOkw0pjqYpIwG8m6uefEWFgN7qAphG+1jNsghzCr4utkEeRF
	JIXs3xL46/8gvihno4BzCgg+Dq19MeOf1CEXpJDQkWd7a4X+7jFlqDDiEPOFI2OG
	5guNvLyFsbpgUWC0eNqex22CeQfK1X7i1NX7beSTNFLkpLUc0F5dHvIkBxbFG6gX
	yqRHobwy9EC4O0sli+YtrO7wpfmmapl8K1oq2yEK/wP5cozyWTffDQGl/cmIGFSV
	AG15hg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nwbqp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:46:00 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38ab915dc72so1215006eec.0
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 22:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797835560; x=1798440360; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m4gDeYsq4wfLTn+dE6B2BhEsH7MEe+RC29uRMofjPnw=;
        b=Z0mDEJSNnEZjZhT+OdES6XE4uWmvQaMmVEf6Urs5V7F5W4K2d6yKKf6ydMaBZizq03
         mDjTlnh/g1PH6nIchIiaUOWpMyz/7CoaLrUYKCzkQ3VVMnOe0acpkNfGn/yf3/cdULKF
         JflRIYy85MLtxrPL82YJbIbjZzB5bo1p+i+8HXvpNPnPiP4HrYFGWFdG3eHCmteNOrNy
         5UNmGA5lX5iLtuvAZ/79FOt6VHNHPpYCbD5n8875n1OmOI7jEBpGg5ZDkTX2vxE/ewpb
         Flnl6cvHO2VoDP/VgsvbcPwC30FKilSEU8bhPCTlUM+ZbPhThs/2biuc7Sgga3gqh+XU
         YGXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835560; x=1798440360;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m4gDeYsq4wfLTn+dE6B2BhEsH7MEe+RC29uRMofjPnw=;
        b=VsGh5I0Xaly8Q8gNvycaVtmX+KsWUm8aAAgJccRpCTD/lhOBzMSEQVasUQP8CAMMnN
         1NLz+yi00hN0frV2LVFa1jJwdwo2TN8smibjaHVmasNhheMruS68iJJ6+ZazZQ25FTUL
         OjkU0/6TL3PgfjttbRguMS+OI3fmCQLpw/CSI5bJ2KdLFfAa8CrOoy6KxaB9batvTUmz
         kwp3IDqdJLbrOmq3dB/Egon1IpVS+Sm/eP3JFHzjJmLGJ9Cc6oR+lJBT3XyjcKzNcEE5
         Fs7J9J8yYQAard2x0oh/XM6ztSrI6ODcSxoDqxoOCSxLbGkxL/lBJJeP0cSQHR1HfR77
         MTjA==
X-Forwarded-Encrypted: i=1; AL+hErGEF1ePge71jLv9L4ptV6WVStNHwEtBRtyFmDSRdothgKGrYOVBFgwitS8707bUOdhk36qZdZWM45c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcWZpfMF8+tFl+hB47wUJds3ORRqVD1zIJpD/c/YADyqPww2kL
	0F1AFTOj0MB5mDh0Xc/ssKRbqZ2tPU9iXtyix3oWMZnQbPdCw7ILhrSiBD2YuItNh1KURSQwvtL
	q9hGq8hUyPGoDDh1ACtLds2ea4HBwIacoq9IOni9WJHcziT1CuYMN6YobhtGld2g=
X-Gm-Gg: AZFdTZf86wjUQre/BzYj0RSvG8SDc2MLxkIFXNVU2sMkLNMWPQOsGlYsd7B5/DuD5xM
	vGTpwbRh9dCBQQ7IHHIFTSF2c3kIkSuwn9pXzw+laNmykQpfEyutSjD9M6YUmnr+RyKp6fmUQVr
	2rqLUBbkyE5Jf+O+o0fSou1N+xNCfAXmitsvconIw/RY9eEJ3xgEv+DUM+AyaSx3SHvyOle+LyN
	Npl9j4a1P5YH7XAkaEsnsaOZ6e8Sn7r43qVcgaUJB2+lJfWuUExi94sV0fmu+EQeoLGCNjdd/lK
	t8Js50oykF3ZFWv4k+p8i8lWp/vopuStKlAFa0EQ2MZ7qIYnscdF3H5ggTIjdvAd4tO1xz/Me8i
	TpKt3dSkBCwfixKWX0CfY8rURtLJXNnLGmnsX4RQvUkn0Yz7Byas0Pg9f51i59341sZx/dqtdha
	mEdUnCy9gtmtenewN9ATmvmSGjnlfk/RelX+FzD4TxNHUh7ekrMa9+me4qMXGS/PzQhQ8cjEAZD
	a51qrXw6qawiECcnA==
X-Received: by 2002:a05:7300:50d:b0:38a:9316:a3c0 with SMTP id 5a478bee46e88-38a9a38f3c2mr9626103eec.20.1797835559608;
        Sun, 20 Dec 2026 22:45:59 -0800 (PST)
X-Received: by 2002:a05:7300:50d:b0:38a:9316:a3c0 with SMTP id 5a478bee46e88-38a9a38f3c2mr9626076eec.20.1797835559192;
        Sun, 20 Dec 2026 22:45:59 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm22860092eec.13.2026.12.20.22.45.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:45:58 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:15:31 +0530
Subject: [PATCH v4 3/3] arm64: dts: qcom: ipq5210: Enable interconnect
 capability to clock controller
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
Message-Id: <20261221-icc-v4-3-51f95f1f668a@oss.qualcomm.com>
References: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
In-Reply-To: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b28cb28 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=JR9XVsisKQFD673mhBYA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: sQMUzHyAGWCicZCWzlh_9Ilxc0lleRHl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX8IBfCZ4imgX8
 4w6QxNk+eqtTKB4SVyXkE+X5pX6RriF7faEL1WriI5FUweMrHTvUrA04HKiJnwUUcjzJd5HuCBI
 kUk64uIWNVopf+WgtHj6vW2xcjcCHsxWgsdCVEpRi1hfqQp0Z1YFgO9SYyktu4hXgJhGegHYGk1
 iX/HscpL2Y1aB13q+5NlyyJRmR7T6MkdQUSfnIkECN4EWebSBI3bRoTq82AQmP375K558TFzm6h
 r7JBbb5QOfuI8FqR4BlqPbXGMWjPZKSHkdUHKe0dJACeFEL8qq/CPZKaFY+b7lKRrd98RPfFqpt
 zchMJR+H3dXhR4btGd+fpG+EbwIhwjGeAWntVfnBP9a/yXU4lT7a0edMsrJCONbapNLefdv9iei
 9dV/9y3DfiHrMs+eyL4b3nVsle5YeGoaAslzqdfvbIMdk/v6/iEZKws57Tz8G6FzoW3SHg5j9xB
 YavIo5cWJx7i17hJ3hQ==
X-Proofpoint-ORIG-GUID: sQMUzHyAGWCicZCWzlh_9Ilxc0lleRHl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX4EufrmMtEQIC
 zSL4Y/0G5IwR+0isqGB2arHbIyBj70y7LCNAp6ApuOvE4J4yGe/GF4bMj+hZ3XvrGTW5b4EDJ+Z
 STN6UNS0BOZgb2omGn4b7j3tAphgyJI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210018

Add 'interconnect-cells' to the clock controller node. This will be
used for enabling NOC related clocks using icc-clk framework.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 0bd878629fda..0eb8b9159616 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -177,6 +177,7 @@ gcc: clock-controller@1800000 {
 				 <0>;
 			#clock-cells = <1>;
 			#reset-cells = <1>;
+			#interconnect-cells = <1>;
 		};
 
 		tcsr_mutex: hwlock@1905000 {

-- 
2.34.1

