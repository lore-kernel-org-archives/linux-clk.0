Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826403;
	b=KZzn5HACQeagGTA41OYGl9sF1fQQcFvfnMFL9u/M4fxjR3ZLctwS4dq/KJlolUdiwds6
	 T93jzfGboroIAQ5dY/9lIi5eDLveaByqlYQELDHFX9G8HyHPNb2WWh3eGeCwXFN8OwDxT
	 kimax7TRa7FuK6RZB3RZnaLzWPreiQk4IX/Ha03ratkElps906zwnSOYP6V7B/tAx+M2w
	 KsvCzoNHVSlajKoV8Q2fijH7adPHCpi8mwYCK6zJ/TL3S+z6yaFdRIdus6OpzFHWrrdtu
	 XHpTe1f2Foy5I+XO8sNh+7F68IDnlIhXbj8BrPqOIJUCK/KLXxRV4OM62iIfq3ACf+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826403;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+sJexTkI66ARYIqkQ2C7W3BfhH+Nb2xeAeqIJ1kD7RY=;
	b=dwiQ/v8AkDjvYzMFveOJ0JkKfyY/1uJgJi5JlzQb5foorL++SRV9xExPVO29G7STo0KK
	 TXJwOFJVabGMiylaxivFkVeQKgbmiQJ1VrAM76V2+8y7nhJAfqYu1PIzU0Q1629tPyoTE
	 yiLZ/CWpM+SIJwH5xy0hI6vIdw9lhHjCW9LJZvYuGZuN3oUHB+fIzo3zc/DQEhnSnrubZ
	 JMWTE0rgtE5cwVB/QuMA4gSAJ9vKf1JqaOev4Ifb9NxcBEziArtQE/MAHh0zVb8+3/3E9
	 Aely6NBuAq6RfQ+aD8TOXF329SP+iuWylxPAVESJMv3oxVu+WUJhBn0XUTXpI7rnujA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M0DuMebU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Usk375aT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290BA606A31D
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 14:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 290BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M0DuMebU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Usk375aT
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EIC47931602
	for <linux-clk@vger.kernel.org>; Wed, 9 Dec 2026 14:26:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+sJexTkI66ARYIqkQ2C7W3BfhH+Nb2xeAeqIJ1kD7RY=; b=M0DuMebUvP+a6KNe
	mbppXpeYyC5KqR53lH2lJx9nPK0IvX6ZulUvaO7tZkZRmoOZXI++r1WJAaRDu2Ez
	3hrqzeBJkMTChEOEu6SknUisoy3fXvgsCaIjvdRPu604UOAZK3zvXpfEEO6Ugrhb
	Cscqmeu6M6NyyT54Tn/R/yjpBYKnVK4YAPD3MUJfpyO7tlZTpYJEYD/JlN38TJTM
	B8zt6N/u4Jp7ViHz7H2nXgN/6hkqZDTjzsaPUIq+a478qM73Bg4QnT5HziF5wcli
	nzyiqIMfgjJ+s2tyC6F1iqmJvoh3LuI3sgdlVidHhSsStpUbM5WeDPMs9yNh8I11
	aIqTFA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mr8199-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 14:26:41 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5c97957d83bso28697e0c.0
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 06:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826400; x=1797431200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+sJexTkI66ARYIqkQ2C7W3BfhH+Nb2xeAeqIJ1kD7RY=;
        b=Usk375aTZE5ITIPyvlHl7rUBc0eCG0f17wsVqE09HL0DYxpO1dyIrWGZ0jaWfk6G8h
         BnypKZ8AvMcYOmX1AI3OwWiGJ1bcWELOngn18pBA22+fQ1abI8cyuCZIb1/5QhIiawGg
         zf3jspbGN4tjPuKekRsxjYq90LKNs2K5bN95dsrIror6Xuvyp4qpUBg3bv2Mqjj+lV7P
         xBJQk5zwQq26Ywi4sVSMLFB9p7QLVYqTr1jkq7r6En5gOm5CwEJheT53fkPo6VmQvpNj
         8hjAzKYzVka5cHK7xhFW4HFmhv0g+3yETQ4xJCqV0kLWicGNIyMnMRAgwn3sHAO/Gdhf
         GLpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826400; x=1797431200;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+sJexTkI66ARYIqkQ2C7W3BfhH+Nb2xeAeqIJ1kD7RY=;
        b=25ZLEVhHY0WeY92g++gn3vEuC1t4+2Hkww0Y7M8/SLuOBGo8UFYEBiri7i+gIToFvP
         uVmmoBDOe0wPiJP6nurIeD2VIbrS57LNOWQkSKEe8ybViSQmdb6qlh4qGK+3F+gWYl4m
         D9tx0Rn749exHf0v3aWUFh3PFEAKVUkDAkh0LuGZ1N/41Tgmhe1llhmkfWazfND1bIY1
         F+ShBYIj6YMn9DaiJwYEuSKmVdYjtBQcYKXT4ktLnrmzLWPNkgv4whsrzqzVAyu/zRr0
         bIF8y490eNXe+AmX7n3m/xss4zvMXb6dEs4QRFGdo1wpSVEEQ29RqOgTFNVAuuvU4vdV
         yIKg==
X-Forwarded-Encrypted: i=1; AL+hErE7txa6saEpaZPj65d6cbVGmzQ9thUarjroCafeHIYmCsjJ9t4jmgU3K8NJdjznYYAJUOBPA1zn+Y0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKS8+/8WJG75zeOdv0FjflJWujM/+VJwaQM3+IlVIkFZ6QmLaz
	sEjOeEzkHgxuVZh74fk6wPaBWI7p4EXvWk2EZzRuO1Vrqx+VOl4U5Os7cpbN/azFfeoobQIuxav
	hCBF4dvSfiEv/p2nIyVW4o42h53MtkIHP6yzhDn3+x5PQOR+m/W69bZlCgQAoHRk=
X-Gm-Gg: AZFdTZeZ1e1D1LpCkmmPGhDSxxdOenaDW5ppVjsaPuW++/eH/EX2jts79Abk+HZiKlo
	EgwuY3dXAQPjsNpC3LkUjyHSymqqNPFuO0FpmkhWmz3iQJpb7EesmM/Gt/5ZnKxa/0L+9GDCc4h
	n+L3v4/Z8nujDleSr6O5M9CTiqFlJa+/hVFOpq06uukdbrvWYV5EGbkCaFJrgnTSd/teuMLMAfK
	zuZhI0QFAIoWQ1/7LLSoXG8hfY/710Wk7j9O34Oell6GL0KGwOmq/0DWnLvwsEo74RXTr6EM/16
	6y3c+nuwuU/XryiNAP5kV5193mcZiSVwUL3O38qqP+RGEFROoL7zZZ9DtNOwirbyhBaCWYiMzZ7
	PKgBHcxZFVUyVsnbnY2u61ttvC6sB30XAFIuME9j44gnGo93alJZ/mcPilo17MR7UnZUIew==
X-Received: by 2002:a05:6122:8102:b0:5f0:4838:5646 with SMTP id 71dfb90a1353d-5f056536cc9mr615495e0c.0.1796826400406;
        Wed, 09 Dec 2026 06:26:40 -0800 (PST)
X-Received: by 2002:a05:6122:8102:b0:5f0:4838:5646 with SMTP id 71dfb90a1353d-5f056536cc9mr615463e0c.0.1796826399974;
        Wed, 09 Dec 2026 06:26:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c114f5sm84656166b.52.2026.12.09.06.26.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:26:39 -0800 (PST)
Message-ID: <266a9793-305b-463d-ab0e-85b3e2386b0d@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:26:34 +0100
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564
 clock node
To: Alex Elder <elder@riscstar.com>, sboyd@kernel.org, bmasney+clk@redhat.com,
        jbrunet+clk@baylibre.com, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, p.zabel@pengutronix.de, andersson@kernel.org,
        konradybcio@kernel.org, abelvesa@kernel.org, arnd@arndb.de,
        gregkh@linuxfoundation.org
Cc: daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
        lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com,
        alexandre.torgue@foss.st.com, marex@nabladev.com,
        changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261209141839.1235590-1-elder@riscstar.com>
 <20261209141839.1235590-5-elder@riscstar.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209141839.1235590-5-elder@riscstar.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Kft60ifwsH3MXjvnaGgSJbsmMeOqJhWS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX0dARqamgUOSY
 N7ywyrsQgW/0fMeZwY+3NWpVO7dtiHTqbnWIm+kcSwlaTOjJma9My0bJHonwb7M3lpiR3uYFh4Y
 AApqkQ2E6bOdbB992HYiqFgspd+5E8s=
X-Authority-Analysis: v=2.4 cv=Z6V5j3RA c=1 sm=1 tr=0 ts=6b196521 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=ee_2aqc6AAAA:8 a=QLL7eEPBABKIuKF2U1oA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-GUID: Kft60ifwsH3MXjvnaGgSJbsmMeOqJhWS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX1A9esDGSnt7m
 G2nsMil0PXuiRTLHOEwrMTYAOT7U33jkE3qzoAGF00e4fZQyt9lQbWqjJ9HGOvEE4FTPzJ12YlW
 SS2RFoEDG/zvS34OU/YXufBLTAAeny2syNyorlzzt9UyOmXZnZFdIJkZ+fKB3i/Q7k4ADMNzGd1
 kWqkKhN9sLyP2jqoSX4epLbNDoIM34jhm2CGdj2YvFot6KbgklkMLCGk4C+RAqLn9Lcyit/FozZ
 zsQ4cbFG9OzdSwXeAVR9NqM73pP4ibrQx/54dMui561HnHUquyw2xTiicXcLnPu6A2DaB05Dn9C
 B8EF2wCLNmt2PcfMk3LVBy83U3BkYIbWSep7DzkOcbP0fAKxle74Bo6xWYUg20K61I5zxXvD+NJ
 8kUVodDv4c4K+CJ0KhsPALcWeNb64aSYsb/T6dzGhK5lGDHtrzkllmdDee/pdtZPtwb7sJ5EFMH
 LPYHNguBq60k3jgUs5w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090053

On 12/9/26 3:18 PM, Alex Elder wrote:
> Add a node for the clock and reset controller found within the
> Toshiba TC9564 SoC.  Also add a node representing the fixed
> rate 25 MHz crystal that supplies the chip.
> 
> Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
