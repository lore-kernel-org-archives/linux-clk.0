Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591122;
	b=fjPVNrFsQIsJAoHLqCuZxd61bMPnQZZGG0pqcmMtOFfkS73geDHyetRKM/MKbTAbJYRH
	 wMoveUbUU2gVJGsGPLr8s3cHbP+HnK2E681qNgX/Q/RntQ3psTZDo+9YozNA/XYBaC4fz
	 lOjOB+sx0NkHoO+4rMaQqtb9gQymJJBUc//IfnDgnNS6IfI/GJWHwk46wlJijn72CYcu0
	 pMg2/2iMdRp4LPar7mkxwxZ9weslFe0phtrb4Zz35Sd4tJtxpvh/d50nPYr9RoFtOoO1T
	 JLCyLeWGLBqiFYxSd5VeEWN6K7nf+2h9CM4c2MPZJanXteLs5+57emuahf87IH7OURw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591122;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=A1U0qq1YTb4u1PzivUCVhAKkRsbf+PWQW4L94sPmCQo=;
	b=upXc3vJV0lF7DtJGtahmRA1UAUWuaytE+uJebD2Ehgn/0WuO3jO5rTI8rLeng4lwS9V+
	 hKEUKYBX7QTwIbeH9Q/Pt2y6DtUeix6UllZYpnV7aM8HsXWVRf878s/I+H4vtByAyyMwQ
	 7iiuXPRK0wc+THYGXS1vXRBNs6OetrHHKsX3NbhEq0MlQZ2SG/Gj87+oCx0/Ozknib3Ea
	 yka3cx3GLO7wCWeQoP970/+7T7oJcHfw6k8+hokc0mwfJt4IDhkpxy9DsubqDf3jawPeR
	 lvAH53bNy1oYPgm5IqkJEmEpn/JswiPgIhJtuGv6+l6/vyUGUcVbjHD1drmkOrMxt1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ot/r7h1F";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W1q+bQ5M;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4DA3606A32D
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4DA3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ot/r7h1F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W1q+bQ5M
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QF5h3126819
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:52:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A1U0qq1YTb4u1PzivUCVhAKkRsbf+PWQW4L94sPmCQo=; b=ot/r7h1FE36JNV6o
	cX5bQdtH9slrZrWgEFSn38VDgn7G1h2LGv9L7A6BPYyI/0zPtsrb5ALqo/b7lNMh
	xevRea9BCFHkjXQQKV76ZZBCeMZcw7BsP4mSYPLXW1CF+nxeAKR6DCqnw5ZkRW8i
	RWJUwqpe7qCOlTkcsBfagrznz74mP8FuJyTMusSSLOcM0hcCWibUO3hTc5h9K7Tv
	uj1ZwQxpihgnND+pjMI3EKvKaSUi5B9l1aiDT1ixOgShMSD0kkFcH4jTsnSvBiTX
	p1XvO2I6cmB0kmGS+kB+j/k1EfEiESdhBAIAu+0eXnfiVYZRFFIybQgSbH3eRJhe
	ZrTHMA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea91t4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:52:01 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so1425926b3a.0
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591120; x=1798195920; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1U0qq1YTb4u1PzivUCVhAKkRsbf+PWQW4L94sPmCQo=;
        b=W1q+bQ5MHQnjk1Gd6o4oeg3W9T8TxldxoQ7hmojPgfH9fCORbunM8rCVOaRSj8BCWY
         I33LzzXNixvA3M3VLUs97vagBCnLgbKdqL9/uUAdTIgauQagkEU/MPc4AakL9kBJkRAN
         bxuIvHU7dbtHOFuih8lQyz+kOm1l+m4QOjMB0w0v06IwQ6c2mFYY66G2p4q8pyTq0TAr
         oI3fpxPJwxCykxFWy6T7+x6HtNPRg39dHhagM0KazKQTZpFExTiFEOtpPWHPhEk4eqXB
         xqYJpwspNtY7Oe8vqR3yPGdjKt5lex+OIb9pZeB7i8Zi+m6hfCrZGqCSYEpgtmAnqy4B
         BrNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591120; x=1798195920;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A1U0qq1YTb4u1PzivUCVhAKkRsbf+PWQW4L94sPmCQo=;
        b=pM2fo1ah7u1mqIf3ay1YU06HfvGvNp2JLFlF/uPqPxffXo/6qQ9FsuHgQuXQUdHACJ
         SdhW0oml1WXXuOg6mrUrRSSiHXqIQtf+s87Uxkj3PY11dwv8GG/aipzQoDPy9RhsMVJ3
         rEHyK54siLXw9wDBHPBH/Ea08K2p+uM2kpyaQ9MKdFad+zoz9iac2wutqIJcTSVA3E7u
         kfaUwh8iWAtCTDVf/4bOyaY36Nig8AqQ0ZXDwMjToSQwJzIavDSYN5c7zXIpq6/jcfuv
         UUjt4MGY5tHRC/iQHVKhcncbNLujfS8clzmvFcuuFlSO2IOUP7KuAzRn0Q9ZaNePEQLS
         GGnA==
X-Forwarded-Encrypted: i=1; AL+hErEHJSpqbHeJlHaHt2Hz9YRqHb+AB2MZiJwj+7r4a5pI8b3PBC1sT2FTjwq2dJHyX5x+3crkRG7bp5c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhbeZdyGLqQsuYPfosoEm9hnKPuYZ2bK6Trlg+1YB4P0/PGdPE
	X4GVr4zddU+htOgoxgarnghVwOfxri2sH8OISPYMl5ZCDbaOIRm/LLlQE0VywR8eA8U9Lbl/4LH
	Vba4rnuftG5u4gBes+V0B+PYb/ap9JNMmWG2B54465GN451MEy43N61blSbGrnX0=
X-Gm-Gg: AZFdTZc8kgS4nECGywDLaNuuqtOZvhNVy/gXmbTh8UAeCUuidn2cV7gVjQqNfdAGBlw
	6u6xO2IYp2CKVC2FgCOxaK9rTGRJ/vtc6Hqcb7Ske7Ei1dSW69XdVBHJClpNOXsJG5l+wPXIzhA
	5by1abmDMbo5zwFg90X/IjtPzWicRqdR+0YMXvrmoO94jlzmSSqCpzQaB1Fpq136KhrkcSrQRJY
	PqeUe852jrgm65AxKzQArHvoawZ+X0ME5WUw/H4o+5zRdbngz5XqZsja0Fn9Ftql7JUuZPMpoet
	nunxXk+qVgJWAwlkJb3z6zrg3dADnnRUdRANdCtbntlJHiqHyvXyg/nszcAqg3w6ZbTn8zNQnJC
	v1N+PrAKGCYtbAf2GbPvHAFpN5c3ZGSo2r7UFWxjZhkpx/es70rIpHUzivutdlNNEWPWETpVxVX
	ZPfDsghsGKjlE95KI=
X-Received: by 2002:a05:6a00:1413:b0:8e0:4cad:4928 with SMTP id d2e1a72fcca58-8f2123b6e41mr4232953b3a.53.1797591120330;
        Fri, 18 Dec 2026 02:52:00 -0800 (PST)
X-Received: by 2002:a05:6a00:1413:b0:8e0:4cad:4928 with SMTP id d2e1a72fcca58-8f2123b6e41mr4232924b3a.53.1797591119849;
        Fri, 18 Dec 2026 02:51:59 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.51.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:51:59 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:21:17 +0530
Subject: [PATCH 5/8] arm64: dts: qcom: kaanapali: Add MMNoC interconnects
 to camcc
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
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-5-b4865dc93199@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX9BnsKdPbbvPC
 9UpHpa4d5CoUzYSB5n42BQe5TSQAmwneJRUqKdHAvH7K2xJK+Hw8AVJDoUwSkcqTa0fTME9AvzB
 zhJUJH2si2q9ohHwsLEh8Q8WZGcXOt+7J4dIxKsgB48/w7WpziTnqlWp0243tFNdqwJfDECZTzj
 aq3fmlM2bnI/KDyovERLA7M8IBfM91oT/vv5xafY/o3UpN6KSpHU4Zdv/wqthmCjjlGE9qg/zIg
 u5ii5uRZBY0zQkHBBTeKqmkKDK4IZO5a07OUsZ12o1a+je0QM3aFOqv7X7LUms952XD3eTAZNSq
 a/UkstHqwukwFiGlbkZrJAbmeeVF6uPHaP0SaaC8FL3uKik94JzjWCkxR7UZTu4KImzxaSQgwQ/
 S0rdFhuW9ZGE6M75iobyFKRqI947ajb8HjlMRY7tti/PB5ikvN0NgjiAxBXmcjB4tS+297DOKGF
 CGAzjELTJMqysRxWfVA==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b251051 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=9O5dLvDr5SPVWTjaGSMA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: mSy3yi0i3ki0ufQ4z5FM4zv-Q_5yna-r
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX24pNx9ESiTXn
 fYvB7hbWDjwlu6Q/rW2+hGO0N73IoWcDLqxKHerDK8FMyZMjLSCy9hh4TT7oLjhelZC5QLQKDyR
 lSsvhB94fV5/aX4MJNRm0+wazlGjrEc=
X-Proofpoint-GUID: mSy3yi0i3ki0ufQ4z5FM4zv-Q_5yna-r
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180043

Add MMNoC interconnects to the camcc node to vote for MMNoC bandwidth
while the camera titan top GDSC is enabled.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index cf17ccd20d3a1b02503e3c56bbae85c764629535..6c8725e1fb6202cd29293959771f208d00086ed8 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -4121,6 +4121,9 @@ camcc: clock-controller@956d000 {
 			required-opps = <&rpmhpd_opp_low_svs>,
 					<&rpmhpd_opp_low_svs>;
 
+			interconnects = <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mmss_noc SLAVE_MNOC_HF_MEM_NOC QCOM_ICC_TAG_ALWAYS>;
+
 			#clock-cells = <1>;
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;

-- 
2.56.1

