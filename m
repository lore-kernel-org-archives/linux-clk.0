Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591138;
	b=jcHmxqI4j4GTfHW3cWjFnb/9dT3tTmhiNzJXD3pP2UinBK5NwC8oAuty1T88oBvgShAY
	 KYioNHu5p4YbI2ixvs/53xmYx6cqhMaeSkORcsR++sb0+83EyRxnRx3NCd3ykWoE4lzfr
	 fvxVEAAmOwGBnhaM6/uD24tBfh8a20x/2jkru0kWOiPGUqcK+PSWibWNV/ornT/m0AAbG
	 agEOMk71N1/VTmclBqbcBNxLJLMXdPyXUAqHprVhj9j10B3FSlbW/KDedF6YtSNOznNF6
	 sqTjmYF/95a45E3Lql8VydrYhIvMyVW1HSygnR0iCcTFiieORqbXjsnZwE2oEoJOlhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zSzjkxZdRzg6rNvNBlMpYPW4Z1V1ktwrELuiobkPKBc=;
	b=ezm+vmm5JbtfepdLzcdmaJ9EFW1j5SzY1mmcYiKxwo8jTxAElTLmmqVy70jH0mo56Ml/
	 i8cCZx1w5g1wK8ANg6XyiOJ2NzEyNMxCKdZ7jCrxOk81QJ9Ktew5fjG8cKN91CJ1ErGXk
	 OtvIWPWbWT0LIdPgg/FdQkmPv0K5Yq8GKP/Rb/NP82rjbkFk/xTvruf4hc5Ap2DlqvM0N
	 K3yxiomTezRR+v6Ag81gABpyBg5CQZkucyQAyVAWlUIwIP0VOhqujAF/z7w1xL6pH2haa
	 EBFw2YUP7TSzSx43xyAYpCT1Ozr/hxij9jNzsMYxAtHx3YxkIyAKSR9xehWX5VJwjmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IPuSQ+8P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HPs2McoH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81DF460A261C
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81DF460A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IPuSQ+8P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HPs2McoH
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q8Ku2015403
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:52:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zSzjkxZdRzg6rNvNBlMpYPW4Z1V1ktwrELuiobkPKBc=; b=IPuSQ+8PAwzEaQvh
	4x2ugQXIgkZQMRQJGHD/CZTdhVkbDPNHlzid0riK6e4t/Ens5Cc1F1780wqcxGxK
	2HHhDl1bIegq5vEB/zZWXPCHzz8k9B1wv7MakyrtvDOqfPd8oAuwVz/Y512XSvrv
	S5mNWEEXNfhWyFCg3MztQ0QPnvjR7OMVBs/3JGWErFVfAA1FfcD+X1DRRkfgH0NW
	lxZG2jeBR4BUafctfaIh2VdZk8VkQmdaV+enh8yiYukelwSlaWyVRPvDyIvggaDu
	jqm7442bWgwIda5Fqy9CxH9VTzfw2lD0c8eFJ3b1mCB/SLTXyfCS8ULOQeAWG2yW
	BOTgpw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ab9tt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:52:16 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso1330307b3a.1
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591135; x=1798195935; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zSzjkxZdRzg6rNvNBlMpYPW4Z1V1ktwrELuiobkPKBc=;
        b=HPs2McoHMql6lnS+ehzynTt/o1v9bfiaRUke/dnDUY64GJwjOF6/Hb0PDrDfKWcGjE
         BnF82A/5caOtkseiwDdn8jLKpNzpLfopNB7np7VBOn+KWSIimKdzQmU7Z3fDeT9F1I/k
         JVjGP2VuIHBUy0qaaeFkSlp409MUctexnMVcOel4yc6eFUAPejekieEpQXoiu1HiRMLM
         4sXYCM/OmD1xblv57YB9KjkC4+d/n0MHeO89zSwKTzZCZxRU/FRJkU1N9clZSVvm41hs
         eWJ/KGcbZMuqTFLGVxXSCKcCY9tZAOUOKqHMewNI8Avi4VPSHT86WGIaMSNq5FWpvqxs
         Cu2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591135; x=1798195935;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zSzjkxZdRzg6rNvNBlMpYPW4Z1V1ktwrELuiobkPKBc=;
        b=M3ArY9V/QWPlbLZhiTl5b1Yo9LdUGbPE0zA4InnNEdfIPe7tECDtcJ1QShtoxpz/jR
         8WGdDTYgt9BzCLlj3lj7OBKt6A2eIJ7gCxAsjLEDjHiBsSQvklKnv6g2OLfY4v9Q7Dl5
         SA4IOVDTmAtrNgWDciq8ZVFKjmpQGfYaXve07RgKIJd81dqrOxSAAOTgCsl5P+9QzZo/
         hrV9sjQ9Gywu+Xre/UOc3xE1IId89m4GA7j6Tt4uaZnemPiao8KWL3hNIcOA5yb1NaxV
         sWwSFRKTr9j16RlDRSwiqFryg8UhzN7LzrcgXOtjLvf2a+vwzmeEVeSAyGRmc6rLhGG2
         pIfQ==
X-Forwarded-Encrypted: i=1; AL+hErHCrAaSlaedqpOF7j3WF4zKpecRyRn4WQJ90P7aS3XXcUESAPoYQj2LWG+SILolICwD9ojaXdLvbFE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNNwnq58RpyBx3Na1KcW5mcy2NeDWaPM4avlv4KiCY4XtXAa33
	upQUIL8uUrGSU9pm5Z3hOU++WH88Xs7Pu/cf0+gO9mNSqMc7ntibF/UtiF3qjDSGxLe8FS2lov9
	t7z6nII2wrSUJK4ruWRd2fzNrbpJzAyil22FxBnmigbiJU9MQci9TXrbTbco0c+s=
X-Gm-Gg: AZFdTZdjeET0KrHC5O6bMggePXhb5PLwPR8tuy0gUuG88i0i3mG/Ok+YbjpKMYqRA4V
	uU91YDSsD+hQtldcyXnwhX0Dl+nxtRFLeQ0/7hoDSFocn+etZfFImUPvnCoHbHFV+ZWY3Gn1TQO
	KpSuBjZ0W4WGkwIFYxX9EScAzVbvgr7CjUjOx++xH/WWoTv/w9Y2pWk8sZU//qNRDXVoG0jYUEq
	BooYCZs4g7KMspnPgJt5dW7cnzSb/QHghlnG52oKtDnsRP3CB5cXBkIou4A4T8F3LYO3cLvYwNb
	lISv3HeJOGzirCKBWwkejayrRJ7culj1hyr4yZJYSQtqRzG2lQls8/PWDLnLbivKW2KwLfGnruy
	JTa3y0vYJrOfWYbd9TdrX4FGWxm/DFW6pxGpKP0+EgoH+5vthVeF0PyInzLKnMYpG07UykaZ74r
	Wb5COxTL96ybNzFU4=
X-Received: by 2002:a05:6a00:844:b0:8e0:91dc:994c with SMTP id d2e1a72fcca58-8f21161a3d5mr4122855b3a.22.1797591135351;
        Fri, 18 Dec 2026 02:52:15 -0800 (PST)
X-Received: by 2002:a05:6a00:844:b0:8e0:91dc:994c with SMTP id d2e1a72fcca58-8f21161a3d5mr4122832b3a.22.1797591134870;
        Fri, 18 Dec 2026 02:52:14 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.52.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:14 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:21:20 +0530
Subject: [PATCH 8/8] arm64: dts: qcom: nord: Add MMNoC interconnects to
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
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-8-b4865dc93199@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b251060 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=uYONNsk3pBmi3jaZ6BQA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfXxpClc1YxlYCA
 2/EEKTAiCmlmW9uhTu4K5NOdlMjJjNKg5COpTeKEBYphjwg45NHjo1jmAT9ksF5rsG2NSB/FZoQ
 6wb361AdK8JuRUtbBtVAXjLcKJt+TJU=
X-Proofpoint-GUID: Nk8COTkAjMUQNbFQhUp95HD_taJcRJ9h
X-Proofpoint-ORIG-GUID: Nk8COTkAjMUQNbFQhUp95HD_taJcRJ9h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX/C4J6Fy+QKWu
 zh5NXeiRBXlHxkS1aG2IASSGwi86TDt8KY3bvlE1N2yikgF9RtfMZiltLZcZhqpVJySubt5OEvZ
 Y+oa4IGtQS43vnBh6HR9s0wb8UYn03PIW+86jmj+HsPVUPreSoWX/qLPRqiM/fHF17bF2yPCYNt
 AR7FFCvswCpWsjCz+jGcaTKJtZI3IFWBUaY4tKcwIvlN0XSen6uCIiYdRdgBGKrQoWFHj20/HUX
 A6cDF0jegH1TVS2jTnaXnwfuPlYrM9RNlxNnr+hZAAGq5RzWGBpggZ22TEHf3pKIwBDV+4oZbjE
 +jGQq0lreRLjrs8aHVWnNIQSdh1In9t3dOopxNlgnBSdRes9Ki6zz5e3pKfujG8RJvGrFZlmAVN
 moMKtlzW2KNLOpcNcHIjE9KITdiZKU/6ZmyB1kVIL3OC5BQQ2M16n+iA7p4M5yptv5/2cumswYJ
 f4dNRjBXhD83ik1IRPA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180043

Add MMNoC interconnects to the camcc node to vote for MMNoC bandwidth
while the camera titan top GDSC is enabled.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
index bedbdac1dbde670a6aac2e5dc3af2127f9dfcff8..cd0c92f7007dd8c3ea35a33ad1add52472996957 100644
--- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
@@ -1796,6 +1796,8 @@ camcc: clock-controller@9ce0000 {
 				<&rpmhpd RPMHPD_MXC>;
 		required-opps = <&rpmhpd_opp_low_svs>,
 				<&rpmhpd_opp_low_svs>;
+		interconnects = <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+				 &mmss_noc SLAVE_MNOC_HF_MEM_NOC QCOM_ICC_TAG_ALWAYS>;
 		clocks = <&nwgcc NW_GCC_CAMERA_AHB_CLK>,
 			 <&bi_tcxo_div2>,
 			 <&bi_tcxo_ao_div2>,

-- 
2.56.1

