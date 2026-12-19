Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797691284;
	b=PESS5UTboaENoiyQ5huy/Cx1EBKYG8o6PseWImVEN8tW311A9vRZaDSRp0duGlFsXkgo
	 oc/n9ctnMxzrm+klD+IW0+7kVP/4MLrfotV8AeESsQ1lHBR9zZ8/Cv8gYN7M0O23QDfBa
	 sCTCjlaMK7vtzO6DLhr0OITAWVZMDJUBE0VswEaGgqbbPxzlfii79sRKV2wbC0NuGTkHY
	 v7EXHmD9C9KVJMFRWavt9DOUofgu1hZE8kSPpj723vZOdjslL/ZCJUwGbsS+LiFiwom5I
	 oMypjG+L4yBG3n4DgVb1XWTabdvKoMCZb6d5yWsywn2ke8hVtNv6HAIWvyIyDgk03cQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691284;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ok/mmCtTf0NpUpxQ5WQOdl5duKpq6XJcpK8+BjR3Mlg=;
	b=XZ1Qt+BDI88j/+APTiHgSD9VvQ93PsCLQgo5zjfwntHwVzN71O9AHKkfaCsXrJp3kCMJ
	 vpqrEYTmuIbc/o5Mk+qICWI2/sqlAnKe9jyUrtu8Kl3M0DGudBJDkvAvhgy5Q2mi5k4/L
	 24QD5BXQozEXscms9KXlBIcNzCXgQ+N3EdrJv3O3U0Byh4Aja1OYDfonwXZsiSy4+qwAU
	 hkVtcl91/yyQ112Jo8oS1gmrvt+WhgwJU+6SPvyVyvQMLtvpL0ugnf68MniFesdmQatRM
	 adkYLF/un0u0uoKvCKiOtb8rEU1ZM9lT72n8IqpF/+nlIbSCMtS2WYb59h/PEiukf+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="Q/brV6J6";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Nu72aviW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B34606A338;
	Sat, 19 Dec 2026 14:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32B34606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Q/brV6J6;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Nu72aviW
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BJCFVd83837273;
	Sat, 19 Dec 2026 08:41:14 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=ok/mmCtTf0NpU
	pxQ5WQOdl5duKpq6XJcpK8+BjR3Mlg=; b=Q/brV6J6diKALoLudEzQYhYC1GNJE
	ITuwegZ5np2Zh6QlvA3vzcYgerqN8IkEdxAnD5CcneCoelvtLy67KE05D7gsv+Vz
	NiyT6csFMgNKm2Rvydp0wCEvuoAr0LXNBfChISO46jBp0Pgi+VYd+aj4XA8CTX5I
	6geiXRhO40WrBOOsjbfi7ISMhxjfjhQkiBHfKtHgDJf2sF6v0lb8aUMzYUpIOiFZ
	QN8lE3ntTw4JtUP4fzUq1E8EnSPGn0BR82VEdngGW+64qSg927kFsrJgDiHBAaQC
	rIVAXVcisPRGyo/s/N5jcYzD1xNVk9K26tVQ7Xo5EsoHrJkcFxaU58l8w==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010007.outbound.protection.outlook.com [52.101.56.7])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jnspm8dq0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 19 Dec 2026 08:41:13 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hr94AfMWtCZT0D9Uo+p1dKcIDJgXjUqmxxkNPNAwIAtHWL+xYygBVhZNIh/0LsQB6FiKL4CtssvI81PVKUdFECUl4/NA9n1Rx7v6J/Jqys2UFpOQFqMyDyRzMqAxeZq6xuvs4DrnmaPuck/noUXGTJmaL8RrHKaYL4K2Gv0axCsN1CDDfSOGqrSKkyW7oikQavW1owRz9BYqzcJ5YlJrY/rp32nqETeB2N5f9yn/dbzTYBNTmlNvWl6OWOvHj9KPDNho6T5OZSmKNExy3JOery3INd0qu3AB8zqR+kFTWY1nlf63amTHrB9JjkJineKKU9jSmEyyaH3t1iqlDBqucQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ok/mmCtTf0NpUpxQ5WQOdl5duKpq6XJcpK8+BjR3Mlg=;
 b=cguoJcvQRoZq058KhQ7le9g5yidvMElKlzvouOHxKB0K61QQ8HtvBbTufsRzKrToEtpkI5oQ/SNd8dX5exfQVZRbzyQZSa2GexOFG39ym342/0F9JwXRHVX7KD/08A82Wh64Wb6TApfIL6Y87QejFugRuWvAvqsP3WAE228kCKmq46B/f3nZtmIsd8ZOnxhgSf3Q8uV/fZiHE0Y5M1ljiC2K4Qw1e3JpfhnPFc/BWMhym1M51lJnp8Uc0LHE4qqBDa0K9Mksl8vfcY0zxZamYHtxxtOOOpKz9kqi1QpwwV/ylqb3DnhjLJDuEn5tWFyDykLYxXlTTxDjBzWpuxZLhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=redhat.com smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ok/mmCtTf0NpUpxQ5WQOdl5duKpq6XJcpK8+BjR3Mlg=;
 b=Nu72aviWvppnhwgE/n0b0p63MCrAkRu2KrxNQoIINRqYx9Lp5aiaEaBZXTmCKu2VOUf6A7rSdsf2VrPYoNyLDTjy3NJ96IdAREMugDyIeVykNnwykuiFxYKiUuAyxg+3rMAVkYCv5rbPjZTWTXUf+DVsUsjzUkP/1tXnPDgS2wc=
Received: from BLAPR03CA0148.namprd03.prod.outlook.com (2603:10b6:208:32e::33)
 by IA3PR10MB309064.namprd10.prod.outlook.com (2603:10b6:208:70b::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sat, 19 Dec
 2026 14:41:10 +0000
Received: from BL4PEPF000003EE.namprd04.prod.outlook.com
 (2603:10b6:208:32e:cafe::6a) by BLAPR03CA0148.outlook.office365.com
 (2603:10b6:208:32e::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Sat,
 19 Dec 2026 14:41:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 BL4PEPF000003EE.mail.protection.outlook.com (10.167.249.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sat, 19 Dec 2026 14:41:08 +0000
Received: from DFLE203.ent.ti.com (10.64.6.61) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sat, 19 Dec
 2026 08:40:45 -0600
Received: from DFLE209.ent.ti.com (10.64.6.67) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sat, 19 Dec
 2026 08:40:44 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE209.ent.ti.com
 (10.64.6.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Sat, 19 Dec 2026 08:40:44 -0600
Received: from localhost (mz02jj9v.dhcp.ti.com [128.247.75.230])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BJEei9w2353595;
	Sat, 19 Dec 2026 08:40:44 -0600
From: Sen Wang <sen@ti.com>
To: Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney
	<bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        "Linus
 Walleij" <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
CC: Sen Wang <sen@ti.com>, Sascha Hauer <s.hauer@pengutronix.de>,
        =?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
        <mfd@lists.linux.dev>, <linux-clk@vger.kernel.org>,
        <linux-gpio@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, Devarsh Thakkar <devarsht@ti.com>
Subject: [PATCH v10 0/4] clk: add support for TI CDCE6214
Date: Sat, 19 Dec 2026 08:40:19 -0600
Message-ID: <20261219144030.1613133-1-sen@ti.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003EE:EE_|IA3PR10MB309064:EE_
X-MS-Office365-Filtering-Correlation-Id: 7788d5ab-eca4-4649-0d50-08df5dde1e61
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|18002099003|10067099003|261026121527099003|261022115727099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|261026140227099003|261028144727099003|6133799003|5023799004|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	TnO64R3VU8txKngjg1BimSV/N2C2h6PT9CG3A18tn6KjSvSIOjiWxCTuqkcmTkSPmZNDNvRzZWofVP6R4oFDoow80COsIunZXLy/453oyjxP0mwlUtxPrzTpT00Ig/LNLQW/+NOa8pl93c7OPIAc4WyR4zI+aW/eTYAownbuDB6m/VHOK4YLtYhPnVg3wwO6khIJUV9mFRwrv4fWjoyFKqEao5/7i2yWx0BClnGYQmdcXN06x/Dq4dtiCvf/F7wdOQM1W0rL3iJyZVCoO7+N3NpKPAKNKoC4Sdiu0mOGRpqe8GlduwNrrKdJFTPCtI7LNT0ZZmTkW/yAmZuCgq4KRpVSIql9b0B4dF4QNpNWIcHKhkGfigk8AWZ8mNzFwl5VgMOkFTQHNcpjStXpfRz56iKQdmBQiqjcGnMBsLCqQM/dVuU3uiZg9r9p9A5ZfTok5OAFxSee03Ns21lnCvHwj0gYfj99e4DaJM7aks/g52/KqpEL1NvSrz0KDKFxvPio19Uk+xxJm6/7PuftTHlJ8P5ouI54Df94k2jr7/IRT9ey5Kt3o9eN45sGbEW3YD3/EoQPOH+RxIcsat/X1eQXT2RL11z67d8+WkdjUijh9nHtIsy+vD3ZkLIZoEsMjm2bsMYXy+LIOsDsTOQDQjAauw==
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(18002099003)(10067099003)(261026121527099003)(261022115727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026140227099003)(261028144727099003)(6133799003)(5023799004)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	YhMAsc5mRMXWMFkYfPvKuPgjXbJXEGHFguRH0PJekZHNrIz0m8EIB7etNgvC8FqxwGYar1JPk8zFm1UfHosA/UnxkWFprnUrCWCyZ6w0Oe1GfVq5BR8Oi/wdC4Kq09usfhyeHaOc8FTtZvGJhnOBjiFkPO4WMg390Ski5dle+wy3sRdGYdp+lv0qbZ4ToR4oHOWWl4FiULxs7zADa8DyOte8tTUVG/OE8Pht6wbmJvn3Gho1JDYz0dBj4fAFeMWiJk/EioFfp614SEtHaerTHZZaqhmnczNYI2cBQc1h3BPYFnFAK432Vjl6D/wXKvmMKJM+nkQMKMlTPkFY/r3e24DpgwHuW0IWn0dPA7z6AIh98RCl6y8e7kYDBBdWkiLcG++XFWCL/EwXLkpnLKpWe1v/ISkLfUyPekV0KqFYNEKUm53QekUwLpw1DLAJMJ3I
X-Exchange-RoutingPolicyChecked:
	KwaMnNLH2VnA8A9MvCtOPJFGkw0TEYxyXzxtaKpIZJJZngW/Zh5yfj41stj21fNASiwrtLjc9dAzTLGYWXlLsP/3sRqaS3G7m6ePzSZCj0FOgwTF2Ltc3kV1Ykow4UDLeVfyZiU1CzXdC/rXDS2TqDR1lgc4e2o7wvrmz2k3zwBOiPCTHxqyxE+WwBzsXBwWK7h4KWpBwL1mLUzK3G4/DWnuew+sdbu/i70TcqKHFFn2zFbcNpB7plOCl+JkaqAUuzZ9V47Ijm/n/0T2+HY6RjSPK0VZZcp5K/BxKd5rcpCUt8I4QFzjyizJCF5YdXDIr6t5SWDf/ndVXzEgkZyt4g==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 14:41:08.2436
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7788d5ab-eca4-4649-0d50-08df5dde1e61
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL4PEPF000003EE.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR10MB309064
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA1OCBTYWx0ZWRfXxP+5IX39ZC1d
 sOyj+lH0XwUYUQQYjRY78wk5HhejMEiDVoE1eSxww6kZddnT/ZRfo+YVIoho1tFvT4oyaTFgqAh
 XopVXfjXbwZNevF+D7jo0sFeBNurhDg=
X-Proofpoint-ORIG-GUID: d8iMcrP1IKxq791XrICKDT10ZRQ_OJfO
X-Proofpoint-GUID: d8iMcrP1IKxq791XrICKDT10ZRQ_OJfO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA1OCBTYWx0ZWRfX6YIeu2G+dVNr
 +y+RG9SsKyRWrsrlTc/RH6i6Y41WmAFLDA22bs68nLFCyfPxCWsMa9b/wSxe3Cnb5ajHTTokxxg
 DW0fteKbdWNC1Yd7VHpcUyTvoveg5NYF0EprTHGD5s9au5vxkKaDeqBZErEzGS25jcs3hLkTmu2
 HdFN7lxkrhXbBYJxJxXcG2XA+J4Iv71fD6HOELdUQrY1+v0gWiakRny+DwkBe96y+YQZ86cxOUf
 Xz6lsP06FOQ59ZWap5k4KD2+XYWb7eS6UHeui5E21cOR41tSQoUqV5OE7Qi7FEw86aVRNpNZ6US
 Fgz7bue3vkI1pvdfP0NI9K3C/EMgTVsP0angPk2WeC4dfiKF4BWKY3serfAjr1Z/tMIzppDBLAv
 82/ARLoL6erx0pO6f8/Diw93/rZ0wIexk8XccEHXhRNb7x6SmKzOZUcAxUju/ASvWuQqw8lhzyb
 57x7xfKiDZvb8xz0WrA==
X-Authority-Analysis: v=2.4 cv=I9zw19gg c=1 sm=1 tr=0 ts=6b269789 cx=c_pps
 a=ypVNz82j8w6jRDTPl9uZIQ==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=VwQbUJbxAAAA:8 a=5GV03hqW7GAXxU5ULrgA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 phishscore=0 bulkscore=0 adultscore=0 priorityscore=1501 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190058

The CDCE6214 is an Ultra-Low Power Clock Generator With One PLL, Four
Differential Outputs, Two Inputs, and Internal EEPROM.

The series adds a common clk framework driver and a pinctrl driver, both
as children of an MFD parent, along with the dt-bindings document.

This series is picked up from Sascha Hauer's v9 patch series. Addresses
v9 review comments, as well as few edge case bugfixes, as denoted in
changelog.

Tested on the AM62D2-EVM (CDCE6214 OUT1 feeding McASP2) on linux-next
next-20261217.

Best,
Sen Wang

---
Changes in v10:
- Split into clk and pinctrl drivers below an MFD parent, added as an
  entry in simple-mfd-i2c per Jerome's feedback
- binding: simplify clock-names
- binding: use '^conf-' for pin configuration node names
- binding: number the clocks from 0
- binding: add detailed descriptions for ti,xo-cload-femtofarads and
  ti,xo-bias-microamp
- clk: describe the register fields of each output and post divider in
  a table instead of a switch per clock
- clk: take the post divider power-down bit from the table instead
- clk: use divider_recalc_rate(), divider_determine_rate() and
  divider_get_val() for the PLL post dividers
- clk: select SECREF only when a "secref" clock is described
- clk: add an internal reference input clock as the parent of OUT0 and
  of the input clock of OUT1-OUT4, and enable that path in R25
- clk: report the reference input rate for OUT0 and move the reference
  divider and doubler to an internal PFD clock that feeds the PLL, as
  representative of the actual clock topology
- pinctrl: register with the fwnode of the MFD parent
- pinctrl: clear the CMOS enables of OUT1 and OUT4 when LVDS or LP-HCSL
  is selected, and disable the old buffer of OUT2 and OUT3 before
  enabling the new one, as only one output buffer may be enabled
- Link to v9: https://lore.kernel.org/r/20260921-clk-cdce6214-v9-0-f2ea74fd38a2@pengutronix.de

Changes in v9:
- Drop Reviewed-by tags from binding patch due to non-trivial binding changes
- binding: apply per-pin constraints to ti,io-standard instead of the
  non-existent io-standard property (Sashiko)
- binding: reject 0 for ti,cmosp-mode and ti,cmosn-mode (Sashiko)
- binding: disallow duplicate clock-names (Sashiko)
- binding: fix ti,cmosp-mode description (Sashiko)
- binding: reference the pin configuration from pinctrl-0 in the example
  and sort example properties (dt-check-style --mode=strict)
- fix OUT0 parent count, reading past the parent_data array (Sashiko)
- fix OUT0 set_parent writing REF_CH_MUX instead of REFSEL_SW (Sashiko)
- fix OUT0 doubler rate calculation (Sashiko)
- fix LP-HCSL setup for OUT3 and OUT4 writing to wrong registers (Sashiko)
- fix swapped CMOS N/P bits on OUT4 (Sashiko)
- mark unused output mux input invalid instead of falling back to DT
  clock index 0 (Sashiko)
- avoid division by zero for rate 0 and orphaned parents (Sashiko)
- fix PLL rate overflow on 32-bit (Sashiko)
- allow more time for PLL lock (Sashiko)
- write PSA/PSB register value instead of relying on FIELD_PREP()
  truncation (Sashiko)
- match XO property names with binding (ti,xo-cload-femtofarads,
  ti,xo-bias-microamp)
- fix reading back IO standard of PRIREF, SECREF, OUT2 and OUT3
- fix default values of XO pinconf parameters
- drop dead denominator check in PLL set_rate
- Link to v8: https://lore.kernel.org/r/20260909-clk-cdce6214-v8-0-4dfa355c1f65@pengutronix.de

Changes in v8:
- Add reviewed-by tags to binding patch
- Link to v7: https://lore.kernel.org/r/20251001-clk-cdce6214-v7-0-5f8b44da95a5@pengutronix.de

Changes in v7:
- add missing blank line between properties in binding (Rob)
- drop unnecessary #size-cells #address-cells in binding (Rob)
- add vendor prefix to custom properties (Rob)
- Use standard units where appropriate (Rob)
- add dependency to PINCTRL and select GENERIC_PINCONF (0day bot)
- re-add missing SPDX in ti,cdce6214.h
- Link to v6: https://lore.kernel.org/r/20250903-clk-cdce6214-v6-0-b2cc0a6f282b@pengutronix.de

Changes in v6:
- merge split up patches back together (forgot to mention when sending v6)
- use pinctrl subsystem to configure pins
- Link to v5: https://lore.kernel.org/r/20250618-clk-cdce6214-v5-0-9938b8ed0b94@pengutronix.de

Changes in v5:
- Reword commit message for binding patch (Krzysztof)
- Make clock binding yaml simpler (Krzysztof)
- add link to datasheet to driver code (Stephen)
- Drop inclusion of linux/clk.h (Stephen)
- Add missing #include <linux/bitfield.h> (Kernel test robot)
- simplify cdce6214_clk_out0_get_parent() (Stephen)
- Use divider_get_val() where appropriate (Stephen)
- Add Rxx defines for registers (Stephen)
- Add define for magic value 24 (Stephen)
- introduce and use cdce6214_clk_psx_mask() (Stephen)
- Use clamp() instead of open code (Stephen)
- declare const arrays const (Stephen)
- more use of dev_err_probe() (Stephen)
- use determine_rate() instead of round_rate (Stephen)
- split out pin configuration to separate patches
- Link to v4: https://lore.kernel.org/r/20250430-clk-cdce6214-v4-0-9f15e7126ac6@pengutronix.de

Changes in v4:
- add missing '>' modifier in include/dt-bindings/clock/ti,cdce6214.h
- fix clocks maxItems should be 2
- add missing license in include/dt-bindings/clock/ti,cdce6214.h
- Fix checkpatch issues
- Link to v3: https://lore.kernel.org/r/20250410-clk-cdce6214-v3-0-d73cf9ff3d80@pengutronix.de

Changes in v3:
- Use string properties instead of int for enums
- Use units from property-units in dtschema
- Link to v2: https://lore.kernel.org/r/20250409-clk-cdce6214-v2-0-40b25b722ecb@pengutronix.de

Changes in v2:
- Use consistent quotes in binding document
- make clock-names an enum to make each clock fully optional
- drop '|' in binding description where not needed
- encode clock input mode into integer
- encode clock output mode into integer
- do not use defines for reg properties
- support setting load capacity for the oscillator via device tree
- support setting Bias current for the oscillator via device tree
- support setting polarities of CMOS outputs via device tree
- fix compatible string in driver
- remove unused struct cdce6214_config
- Link to v1: https://lore.kernel.org/r/20250408-clk-cdce6214-v1-0-bd4e7092a91f@pengutronix.de

Sascha Hauer (3):
  dt-bindings: clock: Add TI CDCE6214 binding
  clk: Add TI CDCE6214 clock driver
  pinctrl: Add TI CDCE6214 pin configuration driver

Sen Wang (1):
  mfd: simple-mfd-i2c: Add TI CDCE6214 support

 .../bindings/clock/ti,cdce6214.yaml           | 200 +++++
 drivers/clk/Kconfig                           |  10 +
 drivers/clk/Makefile                          |   1 +
 drivers/clk/clk-cdce6214.c                    | 771 ++++++++++++++++++
 drivers/mfd/Kconfig                           |  11 +
 drivers/mfd/simple-mfd-i2c.c                  |  19 +
 drivers/pinctrl/Kconfig                       |  10 +
 drivers/pinctrl/Makefile                      |   1 +
 drivers/pinctrl/pinctrl-cdce6214.c            | 599 ++++++++++++++
 include/dt-bindings/clock/ti,cdce6214.h       |  25 +
 include/linux/mfd/cdce6214.h                  | 275 +++++++
 11 files changed, 1922 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/ti,cdce6214.yaml
 create mode 100644 drivers/clk/clk-cdce6214.c
 create mode 100644 drivers/pinctrl/pinctrl-cdce6214.c
 create mode 100644 include/dt-bindings/clock/ti,cdce6214.h
 create mode 100644 include/linux/mfd/cdce6214.h


base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
-- 
2.56.1

