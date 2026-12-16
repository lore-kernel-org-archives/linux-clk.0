Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797434196;
	b=mabJuYajKnpp1PsJRZlLMdwia9pO56pUr/mxDscP/OaLsMKwd0FbZfLh3DRQcYp6zTi3
	 qYuJ4dxpZRJR06XtmUYsgIQesaty4e3LNNvzPSUgPDZPSYyV711y7gmN4jzc0LIpWlTSs
	 XJpXLkVLpmjBl4gw9cBcvZfkUX4NE31dtf+q/cRjbQ1jIHolpdRDQC4a6gzV8+M8FAV9X
	 /tQ62eQaPCUliAJHwaKQgTvAMBhVy4/ckRTyCre0paTk+mtOR+m7zguMxvOD+2eKGNUi+
	 luTs/H5Orevx2FUs+d/h5x+8YRgu0kx63gnzC6yn6EVEzWvKSMZxv8Cmfruc5UlTN7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434196;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ux1tEzfVQw83aMDgGUsUMWbwWdizhd4TdE310FOMHyk=;
	b=0CuOE6pUA4bhxJ3EYQzEHESeuHazNDLKZbYFxNtWw/hqxRxivvgmTQFh6jAqVLsoihsL
	 wRIEh7xrT2kOA6JvXD7xhD/5LuCYmeTH6qkbuIgVzWMD5QQf98T8S8M93gqpPMLnssm9I
	 sP0PGvE4u7wdkHyQwbjfudb4SFSSMfLwynfi77y4Ur2/vE6bAQyD5aAbMrt1oAlQFYCKE
	 /mBrDNuE/a/tl3PzT61jUxs1vWikb2wnOEMWkqxo5zrn+EV2XlP8/z63EJbVd5SLIVnj3
	 gLWBUarz44I/wox0MNi97iiFZraXFbDsxn65hgC00RVVbz8IFE/aIuZoizskO04YaNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=USNkNBbW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.12
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011012.outbound.protection.outlook.com [52.101.125.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC15606A320;
	Wed, 16 Dec 2026 15:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DC15606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=USNkNBbW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jD8u907+cDSTrA84Gvl7JhdZiiwt60M9snlIxPpw8SELjH6zgsUTN0xdQ0IytsNUf6TlV43zdC7TGHzBYLGvs+0vMP0hOmXNFAZQfSXX78805fIKpdL5IAPzd7YP6bBEsoscojRukXw6w02NvuR4RHaTv8EfXQk95qIU7K41g6tmx+rh4twg3WB6vXcwBvaoSAby99zEp0mNz//2D/ohUms1QUwXluqLGWy1Wa7RuNTWXFemO3mdPf0orc5V60pgpE/sTnTCrulVJ4sRTftp+FuvJvM2AjyOMZhudVXV6mKshRzfNQZ1+4SQ85XKROV+LDwc7femIlW0MmyQlTebTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ux1tEzfVQw83aMDgGUsUMWbwWdizhd4TdE310FOMHyk=;
 b=ZwnxdjoKw74h8xoQ6XTjqZbEJdSd5/oQSDt4JKayGD8tUoiLth6Nk3X9VQ2/pYFR2osUdoNpJEmUxneAVxq6dnDIP0pcPsCPH6UbEwGyOKlmyi8k4w9QJuMcQIFyNHj4hkWCKFE+lg0IgAZKaJ/eE1fOI7ueGbHdJ6umtH33h2UtJ1Kbsv/iOkz+j+7Oz0QB7ZQP3UwkiH05cXSalGlVQbGdCYI3ieKLc0rhlKi/8nUOMk1wDx6Hb8N4bnys3xRegn2E4RuPnt9Q4ZeS6pVPYpn4BRJYT9iyglBjlmaORc+/ia1+44S0hbo/Rdlv+kx2FLELdXTRq+GmDboAU/0V1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ux1tEzfVQw83aMDgGUsUMWbwWdizhd4TdE310FOMHyk=;
 b=USNkNBbWz6Wlzz0NBjubFYDPrlDaDXZiY7cXqhDyc0nZrWSHyz1xlY8RaaLsr1yIUrNw/6sq1Q5gVhn06HPSsiEmYt8HL5wB1XUVzAI0udHFr1ldpc6tPZn++/E1yiP3yAJaFoIsvIWUa6rRJyTVZ3vqcUkjdDWBjJad6/825g8=
Received: from TY4PR01CA0079.jpnprd01.prod.outlook.com (2603:1096:405:36c::14)
 by OS9PR01MB15828.jpnprd01.prod.outlook.com (2603:1096:604:3cd::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 15:16:27 +0000
Received: from TY2PEPF00005621.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:36c:cafe::92) by TY4PR01CA0079.outlook.office365.com
 (2603:1096:405:36c::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 15:16:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TY2PEPF00005621.mail.protection.outlook.com (10.167.240.52) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 15:16:27 +0000
Received: from ramesh-linux-pc.Home (unknown [10.24.8.51])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id DFD403000259;
	Thu, 17 Dec 2026 00:16:23 +0900 (JST)
From: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
To: sashiko-reviews@lists.linux.dev
Cc: biju.das.jz@bp.renesas.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	geert+renesas@glider.be,
	magnus.damm@gmail.com,
	wsa+renesas@sang-engineering.com,
	cosmin-gabriel.tanislav.xa@renesas.com,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: Re: [PATCH 3/4] arm64: dts: renesas: r9a08g046: Add MTU3a node
Date: Wed, 16 Dec 2026 15:16:22 +0000
Message-ID: <20261216151622.147375-1-ramesh.shanmugasundaram.vt@renesas.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-273233@kernel.org>
References: <20261216143034.135345-1-ramesh.shanmugasundaram.vt@renesas.com> <20261216143034.135345-4-ramesh.shanmugasundaram.vt@renesas.com> <sashiko-outbox-273233@kernel.org>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY2PEPF00005621:EE_|OS9PR01MB15828:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: ad409ce0-1844-49eb-aa25-08df5b878e29
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|7416014|36860700016|82310400026|1800799024|11063799006|4143699003|261009223027099003|261021121427099003|22082099003|18002099003|56012099006|261026121527099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	JkBThYNfnz1/Ik3p++rlpDFDsLBMPrqu7A2hFijnkJNtCFh5AwC72dcFXxVTe/iRmsqwSBCUQYJT8v2BjzaNh4wSUfi5PFxo9O/gCfg2peQqWsvywXChS/cUzG86WS6ti+ZE9Y6Gcs15iQDee6QQbfpGmDm3/c2yOlYGTVLanh7edVtHCQ2OvxJ0j4iOz+h5M3FuJA9KqU1+PMt/AZ05VKQkX204squ36yhLHioWuMDAzNUaqPiDDpepR5QY8GXdSHws1WzhGxVQbkLCVRbh0/mf/ko72tQL/B19Wz3hddnekOclI+vTh4SPwBTjGkpN4j2vdnVbrT2WEAUFSn4H6XBAk7lp5DKKbiXifsMZat3ATEoX7+DagKnCXHWnpONw0ceJkel7p/FhOmJjKAnxue+sk1sR921tPfxlRzmztLU+OVj4kjRIEMbyv5l2Z72kY1e1otEZ1KKDNAUD0ZCX0lZDCFIieaT2vz+IOLlkON5Mm9IyoW9P8pgg8ZZN8cvmT0BEBoTnwsoyCcud6/M+50fPx89QtqkFV24NyE93GWhRo/fmIPtY7aaYYlWS/tx7QBMaV4eHlwMAF7QHA3GXRyI2KIk/ttTM2k1bL/4/GqfAr6BMTXyxCbBzOECiWbu2Pg0rhrzjS9WUumFKr5lci7/GhPV+fjufqD5LSn8fAiowkMSVgnI2JbKwgD6GJ0r2dJGDpjRxHIPydcDl6dx0vg==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(36860700016)(82310400026)(1800799024)(11063799006)(4143699003)(261009223027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261026121527099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Y66uMtXPp2Eyqgt3PIr68UKffd1CH7qtv8YYmwIu/CJx2SzUTbqBULIpc17KSbWu1gNsPNWwESjYDePX0tV3wqKzK6NsQexwLy/aE7SGtysHXUZtc2cv9tK4P7QY3M8chO5FEOnNzrt/zjXjv7/pPNgplQqiF2h2RfvIJGQkqkF1qfNDPFDrki+VRg54+7f+T2KHmS4aeS8IvqJVj9tyGy1jRnBmI2GgdewUW9rjP8aapmN+LkuLTzvVHC1CySzaikWyRUPRCOWMCo1x3KFB14Sb0t9sdxiHt5frccvQ2qk4XSDyl1hQWnr5R+kd4RQicaKIDHS/yrcPyDO67uspw5aFDTtAbVaMVKq+Wqw7oxzyPKnyk5XIrdFSQsl2UGQPHi9WpEEDqOXoydo6lCQ4o+843O1kXHMahh2MOSyms50u/WBhQLBtNy+MBCaA5kv5
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:16:27.3202
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ad409ce0-1844-49eb-aa25-08df5b878e29
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY2PEPF00005621.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB15828

Hi,

> Should the mtu3 node route its interrupts through &icu instead of inheriting
> interrupt-parent = <&gic> from the root node?

Not in this series. None of the existing MTU3a drivers (core, PWM,
counter) request interrupts, so this series leaves INTPMSEL untouched.

Also, rzg2l_irqc_shared_irq_alloc() only switches the shared IRQ/TINT
lines through INTTSEL. The ICU driver has no INTPMSEL support today.

> Reparenting mtu3 to <&icu> with 2-cell
> specifiers later will break DT ABI compatibility with existing DTBs.

PWM and counter do not use interrupts, so changing the interrupt parent
would not affect their operation. The MTU3a binding does not fix the
interrupt specifier format. That comes from the interrupt parent.

29 of the 43 MTU3a interrupt lines are shared with GPT. How to describe
the INTPMSEL routing for both timers has yet to be prototyped.

Thanks,
Ramesh
