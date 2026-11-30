-- CreateEnum
CREATE TYPE "ItemCategory" AS ENUM ('COMMEMORATIVE_UA', 'INVESTMENT', 'WORLD_COINS', 'MEDALS_TOKENS', 'GRADED_SLABS', 'ACCESSORIES');

-- CreateEnum
CREATE TYPE "ItemSubcategory" AS ENUM ('UA_NICKEL_SILVER', 'UA_SILVER', 'UA_GOLD_PLATINUM', 'UA_SOUVENIR_SETS', 'BULLION_UA', 'BULLION_WORLD', 'WORLD_MODERN', 'WORLD_HISTORICAL', 'MEDALS_NBU', 'TOKENS_BADGES', 'SLAB_NGC', 'SLAB_PCGS', 'ACC_ALBUMS_CAPS', 'ACC_EQUIPMENT');

-- CreateEnum
CREATE TYPE "MetalType" AS ENUM ('GOLD', 'SILVER', 'PLATINUM', 'PALLADIUM', 'NICKEL_SILVER', 'BIMETAL', 'COPPER_NICKEL', 'ZINC_ALLOY', 'BRONZE_COPPER', 'OTHER');

-- CreateEnum
CREATE TYPE "CoinQuality" AS ENUM ('PROOF', 'REVERSE_PROOF', 'PROOF_LIKE', 'SPECIAL_UNC', 'UNC', 'BU', 'CIRCULATION', 'ANTIQUED', 'OTHER');

-- CreateEnum
CREATE TYPE "CoinGrade" AS ENUM ('PROOF', 'IMPAIRED_PROOF', 'BU', 'UNC', 'AU', 'XF', 'VF', 'F', 'VG', 'G', 'DAMAGED');

-- CreateEnum
CREATE TYPE "CoinEdge" AS ENUM ('SMOOTH', 'REEDED', 'LETTERED', 'SEGMENTED_REEDING', 'ORNAMENTED', 'OTHER');

-- CreateEnum
CREATE TYPE "DataSource" AS ENUM ('MANUAL', 'NBU', 'NUMISTA', 'IMPORT');

-- CreateEnum
CREATE TYPE "UserRole" AS ENUM ('ADMIN', 'SHOP_SELLER', 'PRO_DEALER', 'PRIVATE_SELLER', 'BUYER');

-- CreateEnum
CREATE TYPE "KycStatus" AS ENUM ('UNVERIFIED', 'PENDING', 'VERIFIED', 'REJECTED');

-- CreateEnum
CREATE TYPE "PaymentCurrency" AS ENUM ('UAH', 'USD', 'EUR', 'USDT');

-- CreateEnum
CREATE TYPE "DeliveryTerm" AS ENUM ('SAME_DAY', 'DAYS_1_2', 'DAYS_3_5', 'DAYS_7');

-- CreateEnum
CREATE TYPE "OfferStatus" AS ENUM ('PENDING_MODERATION', 'ACTIVE', 'RESERVED', 'SOLD', 'HIDDEN', 'REJECTED');

-- CreateEnum
CREATE TYPE "PaymentMethod" AS ENUM ('ESCROW_CARD', 'COD_NOVAPAY', 'CRYPTO_USDT');

-- CreateEnum
CREATE TYPE "OrderStatus" AS ENUM ('PENDING_PAYMENT', 'PAID_HOLD', 'SHIPPED', 'DELIVERED', 'COMPLETED', 'DISPUTED', 'CANCELLED', 'REFUNDED');

-- CreateEnum
CREATE TYPE "TransactionType" AS ENUM ('BALANCE_TOPUP', 'BONUS_DEPOSIT', 'PRO_SUBSCRIPTION', 'PROMOTION_FEE', 'ESCROW_HOLD', 'ESCROW_RELEASE', 'ESCROW_REFUND', 'COMMISSION_FEE', 'MANUAL_ADJUSTMENT');

-- CreateEnum
CREATE TYPE "BidStatus" AS ENUM ('ACTIVE', 'NOT_ACTIVE', 'FULFILLED', 'CANCELLED', 'EXPIRED');

-- CreateEnum
CREATE TYPE "PreciousMetal" AS ENUM ('GOLD', 'SILVER', 'PLATINUM', 'PALLADIUM');

-- CreateTable
CREATE TABLE "CatalogItem" (
    "id" TEXT NOT NULL,
    "titleUa" TEXT NOT NULL,
    "titleEn" TEXT,
    "descriptionUa" TEXT,
    "descriptionEn" TEXT,
    "category" "ItemCategory" NOT NULL,
    "subcategory" "ItemSubcategory",
    "seriesUa" TEXT,
    "seriesEn" TEXT,
    "country" TEXT NOT NULL DEFAULT 'Україна',
    "year" INTEGER,
    "nominal" TEXT,
    "currency" TEXT,
    "metal" "MetalType",
    "materialUa" TEXT,
    "materialEn" TEXT,
    "fineness" TEXT,
    "weightGrams" DECIMAL(12,2),
    "pureWeightGrams" DECIMAL(12,2),
    "weightOz" TEXT,
    "diameterMm" TEXT,
    "mintQuality" "CoinQuality",
    "mintage" TEXT,
    "catalogNumber" TEXT,
    "edge" "CoinEdge",
    "images" TEXT[],
    "source" "DataSource" NOT NULL DEFAULT 'MANUAL',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "CatalogItem_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "User" (
    "userId" TEXT NOT NULL,
    "userName" TEXT,
    "userSurname" TEXT,
    "userNickname" TEXT,
    "userEmail" TEXT NOT NULL,
    "userPhoneNumber" TEXT,
    "avatarUrl" TEXT,
    "payoutDetails" TEXT,
    "payoutCrypto" TEXT,
    "passwordHash" TEXT,
    "role" "UserRole" NOT NULL DEFAULT 'BUYER',
    "isTwoFactorEnabled" BOOLEAN NOT NULL DEFAULT false,
    "twoFactorSecret" TEXT,
    "kycDocumentUrl" TEXT,
    "status" "KycStatus" NOT NULL DEFAULT 'UNVERIFIED',
    "rating" DECIMAL(3,2) NOT NULL DEFAULT 5.00,
    "reviewsCount" INTEGER NOT NULL DEFAULT 0,
    "balance" DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    "frozenBalance" DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    "defaultDeliveryCity" TEXT,
    "defaultDeliveryWarehouse" TEXT,
    "isBlocked" BOOLEAN NOT NULL DEFAULT false,
    "proExpiresAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "User_pkey" PRIMARY KEY ("userId")
);

-- CreateTable
CREATE TABLE "Offer" (
    "offerId" TEXT NOT NULL,
    "catalogItemId" TEXT NOT NULL,
    "sellerId" TEXT NOT NULL,
    "title" TEXT,
    "images" TEXT[],
    "price" DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    "currency" "PaymentCurrency" NOT NULL DEFAULT 'UAH',
    "isMetalLinked" BOOLEAN NOT NULL DEFAULT false,
    "isUsdLinked" BOOLEAN NOT NULL DEFAULT false,
    "usdPrice" DECIMAL(12,2),
    "premiumPercent" DECIMAL(6,2),
    "quantity" INTEGER NOT NULL DEFAULT 1,
    "grade" "CoinGrade" NOT NULL,
    "description" TEXT,
    "slabNumber" TEXT,
    "slabGrade" TEXT,
    "deliveryTime" "DeliveryTerm" NOT NULL DEFAULT 'DAYS_1_2',
    "deliveryAtSellerCost" BOOLEAN NOT NULL DEFAULT false,
    "itemPlace" TEXT,
    "status" "OfferStatus" NOT NULL DEFAULT 'PENDING_MODERATION',
    "views" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Offer_pkey" PRIMARY KEY ("offerId")
);

-- CreateTable
CREATE TABLE "FavoriteOffer" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "offerId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "FavoriteOffer_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SellerSubscription" (
    "id" TEXT NOT NULL,
    "subscriberId" TEXT NOT NULL,
    "sellerId" TEXT NOT NULL,
    "notifyEnabled" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "SellerSubscription_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Order" (
    "orderId" TEXT NOT NULL,
    "orderNumber" SERIAL NOT NULL,
    "offerId" TEXT NOT NULL,
    "buyerId" TEXT NOT NULL,
    "sellerId" TEXT NOT NULL,
    "quantity" INTEGER NOT NULL DEFAULT 1,
    "itemsSubtotal" DECIMAL(12,2) NOT NULL,
    "buyerFee" DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    "expertCheckFee" DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    "totalAmount" DECIMAL(12,2) NOT NULL,
    "currency" "PaymentCurrency" NOT NULL DEFAULT 'UAH',
    "sellerFee" DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    "sellerPayout" DECIMAL(12,2) NOT NULL,
    "paymentMethod" "PaymentMethod" NOT NULL DEFAULT 'ESCROW_CARD',
    "status" "OrderStatus" NOT NULL DEFAULT 'PENDING_PAYMENT',
    "deliveryCity" TEXT,
    "deliveryWarehouse" TEXT,
    "trackingNumber" TEXT,
    "needExpertCheck" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Order_pkey" PRIMARY KEY ("orderId")
);

-- CreateTable
CREATE TABLE "WalletTransaction" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "orderId" TEXT,
    "type" "TransactionType" NOT NULL,
    "amount" DECIMAL(12,2) NOT NULL,
    "currency" "PaymentCurrency" NOT NULL DEFAULT 'UAH',
    "description" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "WalletTransaction_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PriceHistory" (
    "id" TEXT NOT NULL,
    "catalogItemId" TEXT NOT NULL,
    "price" DECIMAL(12,2) NOT NULL,
    "currency" "PaymentCurrency" NOT NULL DEFAULT 'UAH',
    "grade" "CoinGrade" NOT NULL,
    "slabGrade" TEXT,
    "source" "DataSource" NOT NULL DEFAULT 'MANUAL',
    "soldAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "PriceHistory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review" (
    "id" TEXT NOT NULL,
    "orderId" TEXT NOT NULL,
    "authorId" TEXT NOT NULL,
    "targetId" TEXT NOT NULL,
    "rating" INTEGER NOT NULL,
    "comment" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Review_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Bid" (
    "id" TEXT NOT NULL,
    "catalogItemId" TEXT NOT NULL,
    "buyerId" TEXT NOT NULL,
    "price" DECIMAL(12,2) NOT NULL,
    "currency" "PaymentCurrency" NOT NULL DEFAULT 'UAH',
    "quantity" INTEGER NOT NULL DEFAULT 1,
    "desiredGrade" "CoinGrade" NOT NULL,
    "slabOnly" BOOLEAN NOT NULL DEFAULT false,
    "status" "BidStatus" NOT NULL DEFAULT 'ACTIVE',
    "expiresAt" TIMESTAMP(3) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Bid_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MetalRate" (
    "id" TEXT NOT NULL,
    "metal" "PreciousMetal" NOT NULL,
    "pricePerGram" DECIMAL(12,4) NOT NULL,
    "pricePerOz" DECIMAL(12,2) NOT NULL,
    "rateDate" TIMESTAMP(3) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "MetalRate_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "User_userNickname_key" ON "User"("userNickname");

-- CreateIndex
CREATE UNIQUE INDEX "User_userEmail_key" ON "User"("userEmail");

-- CreateIndex
CREATE UNIQUE INDEX "User_userPhoneNumber_key" ON "User"("userPhoneNumber");

-- CreateIndex
CREATE UNIQUE INDEX "FavoriteOffer_userId_offerId_key" ON "FavoriteOffer"("userId", "offerId");

-- CreateIndex
CREATE UNIQUE INDEX "SellerSubscription_subscriberId_sellerId_key" ON "SellerSubscription"("subscriberId", "sellerId");

-- CreateIndex
CREATE UNIQUE INDEX "Order_orderNumber_key" ON "Order"("orderNumber");

-- CreateIndex
CREATE UNIQUE INDEX "Review_orderId_authorId_key" ON "Review"("orderId", "authorId");

-- CreateIndex
CREATE UNIQUE INDEX "MetalRate_metal_rateDate_key" ON "MetalRate"("metal", "rateDate");

-- AddForeignKey
ALTER TABLE "Offer" ADD CONSTRAINT "Offer_catalogItemId_fkey" FOREIGN KEY ("catalogItemId") REFERENCES "CatalogItem"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Offer" ADD CONSTRAINT "Offer_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES "User"("userId") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FavoriteOffer" ADD CONSTRAINT "FavoriteOffer_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("userId") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FavoriteOffer" ADD CONSTRAINT "FavoriteOffer_offerId_fkey" FOREIGN KEY ("offerId") REFERENCES "Offer"("offerId") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SellerSubscription" ADD CONSTRAINT "SellerSubscription_subscriberId_fkey" FOREIGN KEY ("subscriberId") REFERENCES "User"("userId") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SellerSubscription" ADD CONSTRAINT "SellerSubscription_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES "User"("userId") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Order" ADD CONSTRAINT "Order_offerId_fkey" FOREIGN KEY ("offerId") REFERENCES "Offer"("offerId") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Order" ADD CONSTRAINT "Order_buyerId_fkey" FOREIGN KEY ("buyerId") REFERENCES "User"("userId") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Order" ADD CONSTRAINT "Order_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES "User"("userId") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "WalletTransaction" ADD CONSTRAINT "WalletTransaction_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("userId") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "WalletTransaction" ADD CONSTRAINT "WalletTransaction_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "Order"("orderId") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PriceHistory" ADD CONSTRAINT "PriceHistory_catalogItemId_fkey" FOREIGN KEY ("catalogItemId") REFERENCES "CatalogItem"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review" ADD CONSTRAINT "Review_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "Order"("orderId") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review" ADD CONSTRAINT "Review_authorId_fkey" FOREIGN KEY ("authorId") REFERENCES "User"("userId") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review" ADD CONSTRAINT "Review_targetId_fkey" FOREIGN KEY ("targetId") REFERENCES "User"("userId") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Bid" ADD CONSTRAINT "Bid_catalogItemId_fkey" FOREIGN KEY ("catalogItemId") REFERENCES "CatalogItem"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Bid" ADD CONSTRAINT "Bid_buyerId_fkey" FOREIGN KEY ("buyerId") REFERENCES "User"("userId") ON DELETE CASCADE ON UPDATE CASCADE;
