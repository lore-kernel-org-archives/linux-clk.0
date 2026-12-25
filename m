Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216158;
	b=ICjFMO2spMkudWOF0GjXIWeUL4Nn4eeEMv9Er8CXlHSKUMqeOyFTg3NrVhc53oAWql4t
	 0Hks8Jsr8pbppRFfRKB9uQLLoNs6AU1K7IbihBBjxDRKQU/Y2qlQa7TLxphaeI+gPlKYk
	 5cx9iyXDkrSDoxHDPb5xUd0LOOIRHyvgbM376Fx1F0SlkXR6oeERXXwmhBr0bimTqQbFM
	 cY1UoDNEL/BQNgAB/vYhTwXPH/IgDJ0uhRGh9t96nB9/1HesW8YJne0by/LQVTmE1WeFT
	 BQqP0TFnLi8oRZ4bn87DICmSyX13cF9KIwQe8MaxDrPFItcAQftbpw3e0regUVPXnGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216158;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Qtb1l6slIolH4TI8/B6QZh16f+Eqy+YrbpzMR/lRbeE=;
	b=laN9+na1cp+GBK3RtS2lo5aPyGBvj2Ij3t8cI3BRi5sExmc0kNeTJRBbcEDiXYo+3THh
	 dLxNARf5wl+gQhCjP0xFqGEy+8oqLaCkqoxdTG8dEX515QdetqivJzUn6EtVoBJFZULqS
	 8WIngh4L4ZkO+FrvHXHxYZMEGlo1ea4zEBIhs7l5iwJBaxfWvayCR5xfhwJVgDJrXORk4
	 EXBH7IqQN02qIdH3xpYVLnWvP7gRB/xbs5/TZnsS+iUNjqU9LfBoVCC489K+R666AzBAn
	 AFcYtG8NEUxQyAFJb5mE232j9/wqmeXvXWuweyABHGbwYv+QUDYTNek02Rq48/9jmFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JdchCffJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kud7MTh3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC86606A321
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 16:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC86606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JdchCffJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kud7MTh3
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1PWv1737098
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 16:29:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Qtb1l6slIolH4TI8/B6QZh16f+Eqy+YrbpzMR/lRbeE=; b=JdchCffJV362KjZo
	rBHGuQc84raG85lFUcDWebcwr6rWGTezhcVd0j7Yd4Wg/xCuMJDTZC6umiid/V6n
	R+9CAghoZx69wC49h+DzOkgHgdx+fYfUBv9KHUfw4BtDPx1C6R+TQ7CT/Zn5NVxX
	boXeMdY4fGTTZOVbYvqLir+Z3I11eahtzozdfZQG/G25Un9hBETFFcKOr7ZoEITG
	/9Of5QRDZlM/WZFFC2deI7U9ZDnObYLg5eEnOnaeCjQrKaNpRujeIaw43W/Wg2Ll
	F0DFc6hnmuAbt4RxBEvH3ub4529BAElWqvsYyLJpMdg2xYc8/QX/C7H6ipmBxCxa
	FRYfgw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3wh471-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 16:29:17 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-139b62317d0so9982384c88.0
        for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 08:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216157; x=1798820957; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qtb1l6slIolH4TI8/B6QZh16f+Eqy+YrbpzMR/lRbeE=;
        b=Kud7MTh39qITGz6N+iZ8X4HE88UFUhf0ChU/lTvspgNXWsegoqWvD+Uwm44snLPrz/
         ay5M9qFCwH34TwvsJkXbYjHxAb1ywSIY+l+m5sKIT4fw4BYV89Dq2kPPPda2YRWz67I5
         g7dp8UkWl8j/7JuHtYz/C0HHxmBBH6f2CJyj2oc7oFAg/kaQ4tLQPFmFSg0kM/qrTCO5
         F7YL9vvsFGrvucQMyOuvY5BpI2xVwgrldEANvYTYHtU2osK9MVQ7e4UnaJEJcYIvbJJH
         o3zrwFNQdzyUd/8GmWxy9JEdF3F1mzuwoREo6uqodPgmOOQLBuScr/r3gZuG++vQlohb
         Z2nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216157; x=1798820957;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qtb1l6slIolH4TI8/B6QZh16f+Eqy+YrbpzMR/lRbeE=;
        b=ru/rsEO+CPOUC32wevORRdWiUtnsMyH6B3KhX82R2VKuATm71qbUkPDjDmrNBb51Ys
         0gQ2lI3anEuaYRT7EdEz1FZueaBOffPhbKFuxnkqoGeU1e7TdQXJOtujQaIggB9N3k8W
         QHtZ1HFDQUXHB21BfEoGv1Ekx6p9Wx8AnYM2p+bmUAuWydFK9MfgIm2MMASUlRBdCXJ5
         Bhv/VYotBgHLzA7TeVAg63563M/mpuYzi7TLFnaU2ftbd2IR4N035l3ihE9a3NJBJh4w
         tD1bXIJF7CDmoh8aH7D9aaiO88TjqSV7e/uOKzCknJQS8lvvU0+O1mVn2XsnrkYGfRHL
         Fs3A==
X-Forwarded-Encrypted: i=1; AL+hErE7cdW/eHNR6v92yVkg8UscEufw/hxRQN/t0tgQFuLfvWP8UhbvH5reNWdZKFnN3x49VfgGafRg+zg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyUQWf6PnBqOZ4O2CPT9g9KCgvyThDfZh4I5iUjW6CA4ITc1o4
	V2Go/1MyMfVZm/7YLxSIesPR4aZ3Mf0te9NszwkffgPNwQ59Vkf+877qTFAWX8Cbhct4AhUhN8s
	qXD12bD8hKaJrEdKiU2PQi218VfCSP5Im5g6SkK4cKy9cUwbQLt6uMzFWUQG7oDA=
X-Gm-Gg: AZFdTZdu+lJ40CcrUGfyMonbLegl4zGBCIyNdIwFyslJjiWVLuEM9NreuwpRdHzUhvn
	meYF2D6nKmfa77/VinYnRX93r8Ihsm+lRXPUdD8Bsj7FxKutUo9RS2Wev5WLeWmYUescAHL9CD4
	rRKocE6VvYnoUkNCFoBS8fz9fgWNI5jhxG0zPkdH1BqHpEqJj1I4AzyJtUk5lJN98LTMF3kMFrx
	l89um8GU4Uaht2sGYuRe0Zdym373H2VHkFYU881Bry8yzI9FZ4GK6uyTjlTkRXEo37PJcCu4Hu6
	FF2r5rjfl1TQzGtYxJi2VvPbbyEg1Jrwpe7jE5Y3JmIgmrXhJvqcYZKFo3qXu+YGJvnqdMKB1Y5
	KJ8d1dWGVk5CGMFP+SwQi9Ifm5y+wNdEdHJcz4dFUdl78lSvojwQTrDPe+2T1gv+J7Wqn1HvlEZ
	FXkiw9lCpOC+hwqjQ=
X-Received: by 2002:a05:701a:cc02:10b0:1b6:2d0a:d745 with SMTP id a92af1059eb24-1c9b94db96bmr12191817c88.30.1798216156819;
        Fri, 25 Dec 2026 08:29:16 -0800 (PST)
X-Received: by 2002:a05:701a:cc02:10b0:1b6:2d0a:d745 with SMTP id a92af1059eb24-1c9b94db96bmr12191781c88.30.1798216156327;
        Fri, 25 Dec 2026 08:29:16 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.29.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:29:16 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:57:47 +0530
Subject: [PATCH v2 11/11] arm64: dts: qcom: sm8750: Add CRM property to
 dispcc node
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
Message-Id: <20261225-cesta-sm870-dispcc-v2-11-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: hsMwdtB5JScPvuvGIUIyA7gkga9sFG3B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX+Jc5ldY2VVng
 R6rOgDMAbHWPqa/L/VlS5AJJJqlq8KbppIkULSQ/5tYyKIhHnlPGqVRFwKU13KBfwI48BtNS7g9
 18j/gejNKMndQ2dJ+gBjc5sbHls+dNxoKucQf7IZ7A6yFUd3HyUT3V00qRXKq7f/idn9hfsrBJ2
 MP8J1Rd8TL+Rh+HmYjt8HOFyeKbb3O+6Fkm7aY/vyFXvHn6rT1CGRUE645iVNIspyAWAuN1Q81r
 qOUBdF3ezeWuzY9S8AOE0q4klV5W+67CWCRehUFsUIXVCQYeQsocwu5P44j7GcwKzwLTlQrELaE
 nJQcVNCbxSALrs/+thIlqMv9dxJvwv+LHYLsSKOwQGpcjpUDJ3W8f7sQobTXG3J2esZ3SEmbwfR
 /RCqRWb82iki/DO3YRRq7CahudheTwPwxUyMDfZ81mg1prQrvA1TTSs7Ty050ErCIDFZIfvyuL/
 Fu33Cd9HzkEPHfKpwjA==
X-Authority-Analysis: v=2.4 cv=R5OWitRX c=1 sm=1 tr=0 ts=6b2e99dd cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=9O5dLvDr5SPVWTjaGSMA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: hsMwdtB5JScPvuvGIUIyA7gkga9sFG3B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX1GRuMkYTzdAK
 isGiGOMACsrmHVC41w5VnopHJvB+QU8T+aQwRRxoIKyMm/4/wm0wuAtZE1BkKq1A05PsbAVfxYy
 EJWqMcDAJMGyoc/OSyEe+Ti1Esu6G5Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 clxscore=1015 malwarescore=0 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250065

On SM8750, some display MDP clocks are controlled by display CESTA
hardware. Add the required CRM property to the dispcc node so it can
communicate with CESTA through display CRM node and control these clocks
using CESTA.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index a8e94e222f609175a3868a347ca7d7c94e3b4890..7de642fc7109a6ceba7f2957fba0e50d97be11bc 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -3981,6 +3981,8 @@ dispcc: clock-controller@af00000 {
 			power-domains = <&rpmhpd RPMHPD_MMCX>;
 			required-opps = <&rpmhpd_opp_low_svs>;
 
+			qcom,crm = <&disp_crm>;
+
 			#clock-cells = <1>;
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;

-- 
2.56.1

