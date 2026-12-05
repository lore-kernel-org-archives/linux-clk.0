Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508309;
	b=4e0NOG8b0kaMbvbyTabRxpeXC0pgjRsGKY8p2j72YWElDnhXKXY/jX76F337zoPYkGNX
	 SRy5d7ZpJisD1z6B/BMT2SqfgBecwLGkDuLHBzWTNiTZO5y1eBn7evw9/ifVXonKwv78u
	 F2t6x/kfIF4935UqNcGqh8Z+Yk/4b6+zqtsXw3tD+Vy9OAd6Zx5tFGs4TrXo3qAV1tAUP
	 7K/yfO6mXfXLsUmc24ekRm4UdWS7CHhWysz2j6+upX6VvSQqucvXxdkSrEgCQQjN0LAQj
	 20Qc0gp7NMU5N3UNCPws7Tg3XVIndp+K5zYDOy/Abwf3wYs1xVyhtOxclqgW9rtO7/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508309;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4DU5h/8yCGontoWpB9dV/XI0oVF0vjb0cFw+zsA5Qn4=;
	b=iv62BLhwIHi9MKZBQ/qZcMa8aZ7z7SwKSH7mPbiH9L5p1+146yj0C4UxJRqwbNRz+j1f
	 j4jiKob2fM4Sk903ev4rvEtzmP6Duqd74TMfCtKyTDB1ZmEP/zwyHa+C3iZRoiri3B3I5
	 c6yzCHIBfUBKqbthXOifcv4zRBcZXSZEeF5wvI5x5bWP+GTnhADh3ch+BIoIX4Bc8R3Lh
	 ZDJfDmFkIki3FHo5YNlm/0nxv/tcd6UPWmi+9xW5G6Yqs3T5rQi+Dqw/cmA7YjpetQfqm
	 XnXtVi7LfWcvD1b2fcwttAdBQ5kuLgyTQq4gIPNm9m0TB2jMaDjDjpmCVKJZ2jr75lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XYScxxBs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kriB5hpV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D99606A31F
	for <linux-clk@vger.kernel.org>; Sat,  5 Dec 2026 22:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1D99606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XYScxxBs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kriB5hpV
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K65qt2238866
	for <linux-clk@vger.kernel.org>; Sat, 5 Dec 2026 22:05:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4DU5h/8yCGontoWpB9dV/XI0oVF0vjb0cFw+zsA5Qn4=; b=XYScxxBs157pT0Cz
	IuYZ4INTKZAF+UeV2W/MoTScFlDcfnz4dBsZWhGSSq75r6M8HdpMvEpUpJ2vP/yI
	3inLXZNFX/9SFRN6+ldl8YFcgPdVz7W8DSGdeVrfpAaRZrdlQGqjUe1ZpBSpAgDI
	EWywbn6wfxx+OTNuvF4AMSFETafZWLd44xbSJa0+aEBz36z5O7oVP7kgfXag1PN4
	E7qYruZb9MvBgzo/j29FCjvh3f3O5L5vKcEIvOdlUH/tehr6iodDzo2fPlTyRE8t
	2HdaxvV1M/Z8+40G06MTHUNMy2FWLIgtrtL3JNfGCB1hQEmpVkPKGSxdMdZtiMLc
	RM/Acw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj2600-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 05 Dec 2026 22:05:07 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc4149b885so1718193137.2
        for <linux-clk@vger.kernel.org>; Sat, 05 Dec 2026 14:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796508307; x=1797113107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4DU5h/8yCGontoWpB9dV/XI0oVF0vjb0cFw+zsA5Qn4=;
        b=kriB5hpVNoDYi+nxNsoKxDRIhfRIgniEwVm8ckLUrEtUcVcpaV52ggFwvViFcS0XjC
         JDcSauBrcHN79mR0pTZo+6XZ9z8m5uKgwZbYgNRBp4JSF6veposGxZ3JOxPH7c452ig1
         pMHUDiWd/Auy/Ai87zi2lluyP0VlAbP2BzxWRBaceFoUPyS4vpQ2lIwd6FGq7HIAZsIz
         084jBYM1QP806N/bn6ZTEYX7KYKDor2oLuuPkgMGhG4tfNJYUCdchVEK4MOg166BHmnK
         A6giougKUh5orInoX/RVFFoXvXAR1Z4jWjw2fqs2q9WIYeFxK9E9qb0xJofs6bfgtGi/
         HJlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508307; x=1797113107;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4DU5h/8yCGontoWpB9dV/XI0oVF0vjb0cFw+zsA5Qn4=;
        b=RLHsXM+IP7gNIQDEEvWnJxbdE5u8PQXMIDFMb7BzOZE8VNpDZBzRSsNTOe8/sLD8uC
         mDm7ud9dKZDVO4mc+fYT/Un5pQKs48quZ3qexhyJtZI/EByJnywPJ4iklz/m8AAQa3JM
         E5cevTnHraO8MdpxwFmr+eOS3Gl7+e06PX9iY7g2eML2CuN81U599sJfhLLvIrFo37IL
         DVMOf7DFp2j/9U+LFzS/SYokUzODoSIZ+cjBxFNbWCopJl2RAgKlYy2BsmanDkbT2RHy
         2khxsgEuTd86MXqDMcGrpC2RKJrpRqrVv/dn7OBZFzzZVHTE/vlhRM3BAvwqpQ4qQJ0A
         jiEQ==
X-Forwarded-Encrypted: i=1; AL+hErEX52Sm0I902QTjdgVJFtJVHz/DvlEIoftSFurT41XB/bRTF0wqv/pHEqkhYJjGosaGOd0ta+DiPUY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXesIgxOVIXOfvYu4+5EljYLNW/bVVm7BPKKh0eVuRdpj6s8+n
	012usxli+IaheNB1HrIupzV6n+Tj5asaR7qVftDfi53f8icwfAgwLsI4Vx+FwAplR6lPAzgilOX
	JcHaSjqiUYhXIEbiNrYDECKLXLI9O9Z1xBMcGaImAKK3+PZbpIHHW/6ocgR9FHME=
X-Gm-Gg: AZFdTZcEA8v/oVcDplBXxjZsINRCxIhx5QOBYdmq7bzYgGDlJMjn66aQIpPBKYZBJMf
	AyDRi/Rp8rBI/9aMv5vN9r/PT7PocdYkH2sFbMhvKLevTq+TD6db+Bxtqt5s7YqX3lmkwOS/ota
	VcB1+0yYYOS4RPXuFmbHpiz+ohzMQ68hK5PObs4QSEHn+Jbh3aFrmjhm9RaaRL0mNGQd66x9iKt
	38c2VH7kqh0T2gAYq2/0Vdfdd3zcxl+kqAQ9RF13jtdtdGD/owD1+G2J4XiVsFSd0UDaywA7huV
	OwFpWQ894p3mXM/EwKVbNOj3nXYDi4ptkjpH5+ybpxebiWtyFFtnVUHZaledN1bePFlKiOAn9us
	t+LK9sTFYr7413Xm3IbtS+0oJR1F/qG92Jdg+wKncEQrRTGNgoY81XEovoJVqrMa4FybZRqBXyP
	k=
X-Received: by 2002:a05:6102:5121:b0:7db:10b1:6508 with SMTP id ada2fe7eead31-7db10b17be9mr140252137.37.1796508307027;
        Sat, 05 Dec 2026 14:05:07 -0800 (PST)
X-Received: by 2002:a05:6102:5121:b0:7db:10b1:6508 with SMTP id ada2fe7eead31-7db10b17be9mr140220137.37.1796508306453;
        Sat, 05 Dec 2026 14:05:06 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426821asm12998462f8f.45.2026.12.05.14.05.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:05:05 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: abelvesa@kernel.org, peng.fan@nxp.com, sboyd@kernel.org,
        bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, Frank.Li@nxp.com,
        s.hauer@pengutronix.de, daniel.baluta@nxp.com,
        Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: kernel@pengutronix.de, festevam@gmail.com, linux-clk@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Florin Pavelescu <florin.pavelescu@nxp.com>
Subject: Re: [PATCH v3] clk: imx: pll14xx: Fix potential integer overflow
Date: Sun,  6 Dec 2026 00:04:59 +0200
Message-ID: <179650806958.1763228.5699169277632432327.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261109134032.139050-1-stefan.ghetu@nxp.com>
References: <20261109134032.139050-1-stefan.ghetu@nxp.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA4NyBTYWx0ZWRfX2FQdY68KvEiF
 /HQBPauwvj8j9P5WQ9YvOPYdY9S3GDBntPVpnTeGsUc1co3qaTSdn4ZV8Svemn9cvKea/KOOaCm
 6EFaPJZeUe/dl6oIYKyBY/DGTedL1Pw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA4NyBTYWx0ZWRfXzzVCgIGDVW/5
 EZFJey5d/VuKjl0bfyYa9gpzf/pBLaXzt1EV0/DgF+c2OnXTCnoz0yImMMlTSymO0vSWpj1c+K4
 4H5uTeUEHWqfR+TySvuxnuTRiNJY9Bg7YR9RBZIA2T3lONyMqVWuSoDYq1sZ0OTa4YyiBAq/iOO
 qGWAM49EfUv101uUv091kamHXI7UjzhoOlCaT8k7ETAk98hKRCrBgP2cJgbYuxOVIZsK+txavGa
 GpXe6PZWBlwWTQJ2/BN5uT9KF8OkGBCm881CUvg81czljYr7FLDPQeHOp7s11Ilw7DUchzTyRuz
 +pbtEnmYHK0D/GOoeXE/KQ2dS3bbaJ8Y/zRDrlNgpN9vwOi8cmZU0SpH+XPEVUlTV6rI1edz43K
 LGWmCaLMS9qpQk5KkhyLB7WHGbYjCfw+UJBpCjpIXNL3e9htEH7/Lj8P058YJy9RNbeiQAplAxg
 JfxYLk8O/96V2Ek/dtA==
X-Proofpoint-ORIG-GUID: GVVj7pQ4LhVsNt20CVAxWtGsd-fuh0Y9
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b148a93 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=bNxPa79DB6-aC-XuIkIA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: GVVj7pQ4LhVsNt20CVAxWtGsd-fuh0Y9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050087


On Mon, 9 Nov 2026 15:40:32 +0200, Stefan Ghetu wrote:
> Cast to u64, so that multiplications and additions will be done
> in 64-bit arithmetic and the possibility of integer overflow is eliminated.
> 
> To silence the Coverity warning.
> 
> 

Applied, thanks!

[1/1] clk: imx: pll14xx: Fix potential integer overflow
      commit: 79114a37ce4751d295d30d04121474fe36f019d7

Best regards,
-- 

Abel

