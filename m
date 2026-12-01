Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796124104;
	b=BoddMxLImT01O1MyjjsYvWtBpWOSLac34bin2+QPgOI6sVuF6A2vZyrHFoTy/0hBXPRZ
	 nagISMQaU9A6w97W++pRAg7P5vuxT44TE7tssFZn/PT8AokgZM/QNGsQMJC8duH1tMuoM
	 awdwCfHfDQnCO47wMaWqcH3zjNiOZKdIB+FlzmsZA6bFXvLnQxJzv8IOZlUPItFdPFrOH
	 Afde5Y1LkYqWAgkxOcIaio/8a5INrPR/31cE+q6VHHtd1jcgnW/9QBS/s0JornHzd7oQO
	 2fLn50tqtUj0XKhJiHDqgfWzCzmrhkp7l7QlE/8Z4CPoZscBfvJ54JJElSgUfy/6dsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124104;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gpt9EBhX6VaFq4ZZzPtSKYBW+92/C6J/9xTn5HJmSIE=;
	b=fTJ27lFE7RujPs6X5b8VjthUMo0fJPQ5KJKp0tbsV45PmpWnNmlYcn2kjp/1AQEqBdTW
	 A5p3Sq/VjpesB3agouD8RQfGT9TygFOeIAxtdPqMs9Ne/ejUfuu2MPM2p+ikqnED3u6mP
	 fW3GqnYE7qx0BySgYLfLKpVWIy2v9l0xNcU4sLpx6Zhkw41UCnyQSqoVSxCVS+StCTK6h
	 C1WFmoBkjWwXkbzLfcGJ+BbF2JxIUuqu3ruab8mMRcWw8vCsPnDDeVmiPO2h/WCenhZTY
	 LQVAaE815KIYGzn5fLNNGpDF2yPqUSsbe0JHBHWWZgs7dWWzfLecmbvBUlTTeOhi5UA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PpiVjA9y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="I/nuFjoi";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62ED2606A32A
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 11:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62ED2606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PpiVjA9y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I/nuFjoi
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQUIC2127903
	for <linux-clk@vger.kernel.org>; Tue, 1 Dec 2026 11:21:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gpt9EBhX6VaFq4ZZzPtSKYBW+92/C6J/9xTn5HJmSIE=; b=PpiVjA9yxPkUG7/T
	WqWwSJ2vS5JorQVIKUHGFJDiotcN6Nx5BMLbu9Jti+aeuiaoifSDQazzioMSN+ST
	9FM59jnNmo/iqO/ozemg6oYoNkQdQxX1rLHCD3+57iYKlzwoKAKvMJ+LlstgjOMf
	UknTJi1zobR6p/neDnkB3QcRTD/aD9ExvBqW6QnHmhmlU7s4b7hH2E5HiEHOpzKq
	kAduyPrRO0q0gW9LVQhgkMifG07fkWoAGYkA+ussx1Opdkh/LGdpsYtQkEkUIS1F
	TtYFbonXopoipWzXff1SRAmGiLrDAMhLNL9CTyY38Mblg/4sFYYc37YWqI6A5U8v
	65vAkw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke32esk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 11:21:43 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-89e05d31e54so8188534b3a.1
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 03:21:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796124102; cv=none;
        d=google.com; s=arc-20260327;
        b=iUQcU7ufH0SNAVm0iixtphrwOgTl6j1mOwI40I2MrfrVTsdDFKP+bcPQkcItFCWXpd
         kBlzteFADatskz1dnvj02n/Jy33i3q0+84xUmA1S59zqvoAtQsH2kFvqi8CwRaimggcd
         xjz37s0aXq2295vDOzEAFl8gmP+vFe4ZM4dyvr8R2JF9GauRYNT58QDDJ3EU7+gNMjSn
         QFjuZ4iLIzbPzIefDgdOfixmbTS9ivIlC9gvqaOfQs9CBy1cPryYpGvAgGx0uYW6D8IS
         dZjCdeGL6lfAgjt2PZmjA+lIVA5FRPoLmWdqmAavr5ZSZmiwhXPp9iOBRitJkUFqGQyJ
         ApDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gpt9EBhX6VaFq4ZZzPtSKYBW+92/C6J/9xTn5HJmSIE=;
        fh=P0isvRaeUR6HPR5tW6LAs1Nw6wfW8ZXPnJ/3gXXPOjo=;
        b=TH4YZres55J59+5vlxoTdFBt/bAK0yFmiz2iDoMXBcjtbzPe8+Rgs/D0CcSDhXhWDw
         3fCFOZk42MLnDQc9EWJuO4dFGsu+qa52C37EA5CrRm2WEylTL1VuZigiTozwrscq8ZQG
         qCcLP9kXNBKIgfM3OwIFrQIsHOXVmYx799K1s2CDQpWZLfRQx/vJWMXLJQ3WMH34T/rw
         XgKxxKOhby/IUkiBti/VdG9wPp2sLHJnC+CuKujjBVXmdVEqybrKZR5iqkSJNYAKmXYm
         K3rB5BXIaVHAxPDB8idYqHHcuJMpP3FhBgt8iHV1xFYpDJvCCRpNpjbEzGLwKRSlKoX1
         JMiw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796124102; x=1796728902; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gpt9EBhX6VaFq4ZZzPtSKYBW+92/C6J/9xTn5HJmSIE=;
        b=I/nuFjoixOThRP6RRr5w/eBHLuOC1Ysnx94pDq4J4WhJoWr4dX0Gv2o90n5IBNxIo9
         Fahix8gj+M0In6TzdQj+VR7aGzQuVgrwvIC+JQpmt0gvo7nE7mKO0OpffQ0DAsEPVT9u
         nHyFYvXO7SiK3S43i6nk6IgTYZQdCanvIOU5mxJZF2EQkVtk28qXoyJELKKpzWDVezAU
         wwNY2ZITwIUEr1kEktfgBJExTKaDwaAzhZhj0lKC72yOhgDo2qcJpNUI5PVjAzM5ptIp
         A9BWzoaS8jS+rsTY9FSJI6A3whn1nTrG3c6Bj9kiK17ZyBjK1Ojfjb21/cCC6A7dgUl8
         tlug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124102; x=1796728902;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gpt9EBhX6VaFq4ZZzPtSKYBW+92/C6J/9xTn5HJmSIE=;
        b=y7PWAsHMmrxW3k75Euv5lgYYCfLXF2W7hbdTAjqGbkiqCo/BcoynH2d6e3/7fNbEjr
         +AoIbUep0QxcItCw5LxsTR7IxBmU5x/a3Fi9WG0qbH0k2woNDu/VgBYiM+voCZByqNp7
         JaP6Ezhm+4276/YGEYS8vGcIOdY422i1lIvhLQB4VhtDtp92M1Jrt5IXRR2edI3rmW+K
         ovozRXQ8hV47uUh7c6XrO6WQFyVZMTZNxm+GcBSG+ByYO5xwCOuwuvvJTGuaU/5WNBYJ
         9qkbDZXGAcH31t/ZpGwz0yp+++yLkawB8Rqg5Ll2QjltM+Gjd5xJSsXjsxlyxoS0armN
         2MPA==
X-Forwarded-Encrypted: i=1; AL+hErF9bsonBR0YbwiFYH1ILznzxIHzbI3qA4edePbyq+E/8rjqs2etyL3TU22BFaQiCbe9+Gr1p0qlE6Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SR1t/cc6utkbW0dyFQAgf4LdDmMS68+PhBzlPBlg6FrgaJGcF
	Ok//l1FhjwBf3wm0U3prinovXPct5kxAE+mdlXbZyN8WlSKWd7+d6DLzEFSUGjfaIpjIE86famp
	I7oCg4WND4vVGKCZz101dzKtfnQzOuNofofUKBDCt9k89slB8vZvbLOf3+jlyVbK8j0E9cTM+Eh
	64XWKvpqoRzq02P1Wdb9sfWydf+SnrxXJsxCNuKQ==
X-Gm-Gg: AZFdTZec/4jYawy9nSnJ5/GSG8k2IVf6IRxgazsyWCZTBRD2zz6rn0RlLebMZFtqTQZ
	ZpSsS1pgF2wPLJPwH/fkKqN5X7cI9XUY7UxmAB4tG2hV/UxYh8jsfu+Wd1RHU5PMV1H7IUYGi8G
	WJ/+yU5YAZud8Eo7lc9IKDUhDqPcAOBj9JqiQCiE17pRdVYynN8H/dEgO8AQ==
X-Received: by 2002:a05:6a00:14c9:b0:8b6:2ff7:ab9c with SMTP id d2e1a72fcca58-8c87c09e818mr32375227b3a.27.1796124102124;
        Tue, 01 Dec 2026 03:21:42 -0800 (PST)
X-Received: by 2002:a05:6a00:14c9:b0:8b6:2ff7:ab9c with SMTP id
 d2e1a72fcca58-8c87c09e818mr32375196b3a.27.1796124101591; Tue, 01 Dec 2026
 03:21:41 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com>
In-Reply-To: <20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:21:29 +0100
X-Gm-Features: Aa3M54obKiCHXX9ipsvzmxLeD2ab41juJaiUlS0azHKK4-sIOz4o3nulxhqxAj0
Message-ID: <CAPx+jO8zmqEo+VN33zk4+sAMLU6Wd8k+mUX32RDsihbEQ_d0Yw@mail.gmail.com>
Subject: Re: [PATCH 0/8] clk: qcom: gdsc: Allow USB and PCIe GDSCs to stay
 enabled across suspend
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: ocjtLGOd-DCEX4GCwUuQu-hKQXSho6d1
X-Proofpoint-GUID: ocjtLGOd-DCEX4GCwUuQu-hKQXSho6d1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfX+XgbxMNrzPlR
 X4MpYAYLHB6fTJFWzmxnIGIni2j6P0x/IzSC0yW6LZuG9SnxVe7MVtx917B+JX+KGOXFtH1r20E
 Z89I5RxH4ggXQYqzxE3FHfjPKV6HMa6zuIVKfD0PJ0HT25GLjvzTsazErO39DqR+FpkJJA+tSZ8
 JANw33V00kzahwzqjLyOFd3atZSFQ0hQY9mNw7wsOSqDu8OvCZkWU2yl04Og3fZlDJCLzyqSviz
 LMg4l+fiW0TTzrxL4fpqlqhApn2yWjJ2xkmCV7WGzOIlKigpTugUsctXtCfC5wLKyDcbPFxTMBw
 1lCju+kn1gOlO/+/C/dczX5qo4t5Rg3JcGNK0NJn5SCcGNrQPe1OYfD8UQje8qwMz3n480T+VPs
 ay4BjyEEd33q9ZxQbm0/of+5DAchQqjVNevm/xwcy5kSlLiMI+nukYsbNVRVTDGLK4CAztrma7F
 dQCtyQe8UmOCE4L3EkA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfX1uMdBrRgoB1D
 PWcnmhEB/NWsNEXVxpgxwyKQpEJV01IfD9x/VdVjLgNzkB7fvc89PSCdZ7WmAjM1whjUKpUCKfc
 0KHvG6dPCTHanpWGt+xhsp8DlkIslF8=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0eadc7 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=yxY-ol-KuWQ-sZKbbu8A:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010045

On Thu, Nov 26, 2026 at 7:59=E2=80=AFPM Jagadeesh Kona
<jagadeesh.kona@oss.qualcomm.com> wrote:
>
> USB and PCIe GDSCs on some Qualcomm platforms need to remain enabled
> across system suspend for certain use cases, such as USB host mode and
> PCIe non-D3cold. These GDSCs currently use PWRSTS_RET_ON, which keeps
> them enabled after their first enable even when consumers no longer
> require them.
>
> These GDSCs have a HW mechanism to stay enabled during suspend while
> allowing the parent voltage rails to turn off, with HW handling the
> parent transition to active voltage rails. Use the existing GenPD
> hwmode interface to let consumers request this behavior only when
> required, and clear it once no longer needed, allowing the GDSC to be
> powered off when unused.
>
> This series adds the set_hwmode_dev callback for USB and PCIe GDSCs on
> Qualcomm Glymur, QCS615 and Shikra platforms, and updates the correspondi=
ng
> USB and PCIe consumer drivers to use dev_pm_genpd_set_hwmode() to control
> the GDSC dynamically.
>
> The clock and USB driver patches need to be picked together on Glymur
> to avoid functional issues, since the existing RET_ON flag is removed
> in this series. This approach can be extended to more targets in the
> future.
>
> This series is based on top of below qmp phy suspend/resume series and
> depends on it:
> https://lore.kernel.org/all/20261113103111.156476-1-prashanth.k@oss.qualc=
omm.com/
>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
> Jagadeesh Kona (4):
>       clk: qcom: gdsc: Use GenPD hwmode to keep GDSC enabled across suspe=
nd
>       clk: qcom: gcc-glymur: Register set_hwmode_dev callback for USB, PC=
Ie GDSCs
>       clk: qcom: gcc-qcs615: Register set_hwmode_dev callback for USB, PC=
Ie GDSCs
>       clk: qcom: gcc-shikra: Register set_hwmode_dev callback for USB, PC=
Ie GDSCs
>
> Krishna Chaitanya Chundru (1):
>       PCI: qcom: Keep GDSC enabled during non-D3cold suspend
>
> Krishna Kurapati (1):
>       usb: dwc3: qcom: Add support to keep GDSC On during host mode bus s=
uspend
>
> Prashanth K (2):
>       phy: qcom: combo: Keep the PHY GDSC ON during host bus suspend
>       phy: qcom: usb: Keep the PHY GDSC ON during host bus suspend
>
>  drivers/clk/qcom/gcc-glymur.c             | 46 ++++++++++++++++++++++++-=
------
>  drivers/clk/qcom/gcc-qcs615.c             |  3 ++
>  drivers/clk/qcom/gcc-shikra.c             |  3 ++
>  drivers/clk/qcom/gdsc.c                   | 21 ++++++++++++++
>  drivers/clk/qcom/gdsc.h                   |  2 ++
>  drivers/pci/controller/dwc/pcie-qcom.c    |  6 ++++
>  drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 14 ++++++++++
>  drivers/phy/qualcomm/phy-qcom-qmp-usb.c   | 15 ++++++++++
>  drivers/usb/dwc3/dwc3-qcom.c              |  4 +++
>  9 files changed, 104 insertions(+), 10 deletions(-)
> ---
> base-commit: 47588e4c16d8876d3058bcec030ed8a016794b9e
> change-id: 20261126-usb-pcie-gdsc-suspend-7a99c6b62406
> prerequisite-message-id: 20261113103111.156476-1-prashanth.k@oss.qualcomm=
.com
> prerequisite-patch-id: d39d8cf075595b668e85fbc6c3cf7234c318602e
> prerequisite-patch-id: 5f7421fa9312a84661ff4a87e946f315e8dc27e8
>
> Best regards,
> --
> Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
>

For the series, feel free to add:

Reviewed-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe
