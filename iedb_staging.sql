--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.2)
-- Dumped by pg_dump version 14.18 (Ubuntu 14.18-0ubuntu0.22.04.1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: AdditionalInfoStatus; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."AdditionalInfoStatus" AS ENUM (
    'SENT'
);


ALTER TYPE public."AdditionalInfoStatus" OWNER TO postgres;

--
-- Name: CreditCheckStatus; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."CreditCheckStatus" AS ENUM (
    'PENDING',
    'DECLINED',
    'APPROVED'
);


ALTER TYPE public."CreditCheckStatus" OWNER TO postgres;

--
-- Name: DepositStatus; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."DepositStatus" AS ENUM (
    'PENDING',
    'PARTIAL',
    'DONE',
    'FAILED'
);


ALTER TYPE public."DepositStatus" OWNER TO postgres;

--
-- Name: InstallationStatus; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."InstallationStatus" AS ENUM (
    'PENDING',
    'DONE'
);


ALTER TYPE public."InstallationStatus" OWNER TO postgres;

--
-- Name: PaymentCategory; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."PaymentCategory" AS ENUM (
    'asset',
    'bill',
    'merchant',
    'ev',
    'deposit'
);


ALTER TYPE public."PaymentCategory" OWNER TO postgres;

--
-- Name: PaymentPlan; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."PaymentPlan" AS ENUM (
    'outright_buy',
    'lease_to_own'
);


ALTER TYPE public."PaymentPlan" OWNER TO postgres;

--
-- Name: PaymentStatus; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."PaymentStatus" AS ENUM (
    'pending',
    'failed',
    'successful'
);


ALTER TYPE public."PaymentStatus" OWNER TO postgres;

--
-- Name: PaymentType; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."PaymentType" AS ENUM (
    'credit',
    'debit'
);


ALTER TYPE public."PaymentType" OWNER TO postgres;

--
-- Name: ProductStatus; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."ProductStatus" AS ENUM (
    'pending',
    'approved',
    'declined',
    'active',
    'inactive'
);


ALTER TYPE public."ProductStatus" OWNER TO postgres;

--
-- Name: Provider; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."Provider" AS ENUM (
    'PAYSTACK',
    'QUIDPAY',
    'FLUTTERWAVE'
);


ALTER TYPE public."Provider" OWNER TO postgres;

--
-- Name: RequestPaymentStatus; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."RequestPaymentStatus" AS ENUM (
    'pending',
    'partial',
    'completed'
);


ALTER TYPE public."RequestPaymentStatus" OWNER TO postgres;

--
-- Name: RequestStatus; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."RequestStatus" AS ENUM (
    'SENT'
);


ALTER TYPE public."RequestStatus" OWNER TO postgres;

--
-- Name: ScheduleType; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."ScheduleType" AS ENUM (
    'daily',
    'weekly',
    'monthly'
);


ALTER TYPE public."ScheduleType" OWNER TO postgres;

--
-- Name: Status; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."Status" AS ENUM (
    'PENDING',
    'SUCCESSFUL',
    'FAILED'
);


ALTER TYPE public."Status" OWNER TO postgres;

--
-- Name: codeType; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."codeType" AS ENUM (
    'email',
    'phone',
    'password',
    'device',
    'pin'
);


ALTER TYPE public."codeType" OWNER TO postgres;

--
-- Name: kycStatus; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."kycStatus" AS ENUM (
    'verified',
    'notverified',
    'pending'
);


ALTER TYPE public."kycStatus" OWNER TO postgres;

--
-- Name: kycStep; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."kycStep" AS ENUM (
    'tandc',
    'business_info',
    'bank_info',
    'upload_docs',
    'card_info',
    'completed'
);


ALTER TYPE public."kycStep" OWNER TO postgres;

--
-- Name: merchantRegStep; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."merchantRegStep" AS ENUM (
    'basic_info',
    'verify_email',
    'business_info',
    'completed'
);


ALTER TYPE public."merchantRegStep" OWNER TO postgres;

--
-- Name: subscriptionStatus; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."subscriptionStatus" AS ENUM (
    'active',
    'inactive'
);


ALTER TYPE public."subscriptionStatus" OWNER TO postgres;

--
-- Name: userRegStep; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."userRegStep" AS ENUM (
    'basic_info',
    'verify_email',
    'security_pin',
    'completed'
);


ALTER TYPE public."userRegStep" OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: ActivityLog; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."ActivityLog" (
    id integer NOT NULL,
    type text NOT NULL,
    content text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."ActivityLog" OWNER TO postgres;

--
-- Name: ActivityLog_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."ActivityLog_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public."ActivityLog_id_seq" OWNER TO postgres;

--
-- Name: ActivityLog_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."ActivityLog_id_seq" OWNED BY public."ActivityLog".id;


--
-- Name: Admin; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Admin" (
    id integer NOT NULL,
    uuid text NOT NULL,
    firstname text NOT NULL,
    lastname text NOT NULL,
    fullname text,
    email text NOT NULL,
    phone text,
    password text NOT NULL,
    "profileImage" text,
    "createdBy" text,
    "lastLogin" timestamp(3) without time zone,
    "lastLoginIp" text,
    status boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "roleId" integer
);


ALTER TABLE public."Admin" OWNER TO postgres;

--
-- Name: AdminAccessToken; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."AdminAccessToken" (
    id integer NOT NULL,
    "accessToken" text NOT NULL,
    "adminId" integer NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    revoked boolean DEFAULT false NOT NULL
);


ALTER TABLE public."AdminAccessToken" OWNER TO postgres;

--
-- Name: AdminAccessToken_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."AdminAccessToken_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public."AdminAccessToken_id_seq" OWNER TO postgres;

--
-- Name: AdminAccessToken_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."AdminAccessToken_id_seq" OWNED BY public."AdminAccessToken".id;


--
-- Name: AdminRole; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."AdminRole" (
    id integer NOT NULL,
    "roleTitle" text NOT NULL,
    "CustomerManagement" boolean DEFAULT false,
    "StaffManagement" boolean DEFAULT false,
    "AssetRequestManagement" boolean DEFAULT false,
    "PaymentManagement" boolean DEFAULT false,
    "AssetManagement" boolean DEFAULT false,
    "MerchantManagement" boolean DEFAULT false,
    "ProductManagement" boolean DEFAULT false,
    "ExplorePageManagement" boolean DEFAULT false,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."AdminRole" OWNER TO postgres;

--
-- Name: AdminRole_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."AdminRole_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public."AdminRole_id_seq" OWNER TO postgres;

--
-- Name: AdminRole_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."AdminRole_id_seq" OWNED BY public."AdminRole".id;


--
-- Name: Admin_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Admin_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public."Admin_id_seq" OWNER TO postgres;

--
-- Name: Admin_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Admin_id_seq" OWNED BY public."Admin".id;


--
-- Name: Appliance; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Appliance" (
    id integer NOT NULL,
    uuid text NOT NULL,
    name text NOT NULL,
    shortname text NOT NULL,
    quantity integer NOT NULL,
    usage_hours integer NOT NULL,
    power_rating double precision NOT NULL,
    "averagePeakPower" integer NOT NULL,
    energy_profile_id integer NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."Appliance" OWNER TO postgres;

--
-- Name: Appliance_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Appliance_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public."Appliance_id_seq" OWNER TO postgres;

--
-- Name: Appliance_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Appliance_id_seq" OWNED BY public."Appliance".id;


--
-- Name: AssetLoan; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."AssetLoan" (
    id integer NOT NULL,
    asset_request_id integer NOT NULL,
    repayment_start_date timestamp(3) without time zone NOT NULL,
    repayment_end_date timestamp(3) without time zone NOT NULL,
    duration integer NOT NULL,
    monthly_amount double precision NOT NULL,
    next_amount_due double precision NOT NULL,
    next_due_date timestamp(3) without time zone NOT NULL,
    interest_rate double precision NOT NULL,
    total_amount double precision NOT NULL,
    amount_paid double precision NOT NULL,
    remaining_balance double precision NOT NULL,
    status text NOT NULL,
    user_id integer NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    uuid text
);


ALTER TABLE public."AssetLoan" OWNER TO postgres;

--
-- Name: AssetLoan_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."AssetLoan_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public."AssetLoan_id_seq" OWNER TO postgres;

--
-- Name: AssetLoan_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."AssetLoan_id_seq" OWNED BY public."AssetLoan".id;


--
-- Name: AssetRequest; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."AssetRequest" (
    id integer NOT NULL,
    product_id integer NOT NULL,
    energy_profile_id integer NOT NULL,
    payment_plan public."PaymentPlan" NOT NULL,
    total_amount double precision NOT NULL,
    amount_paid double precision,
    payment_status public."RequestPaymentStatus" DEFAULT 'pending'::public."RequestPaymentStatus" NOT NULL,
    user_id integer NOT NULL,
    installation_address text,
    repayment_tenure integer,
    preferred_upfront integer,
    payment_account_number text,
    payment_bank text,
    payment_account_name text,
    "assetRequestInvoiceFile" text,
    request_status public."RequestStatus" DEFAULT 'SENT'::public."RequestStatus" NOT NULL,
    additional_info_status public."AdditionalInfoStatus",
    credit_check_status public."CreditCheckStatus",
    deposit_status public."DepositStatus",
    installation_status public."InstallationStatus",
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    uuid text
);


ALTER TABLE public."AssetRequest" OWNER TO postgres;

--
-- Name: AssetRequest_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."AssetRequest_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public."AssetRequest_id_seq" OWNER TO postgres;

--
-- Name: AssetRequest_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."AssetRequest_id_seq" OWNED BY public."AssetRequest".id;


--
-- Name: Code; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Code" (
    id integer NOT NULL,
    "userId" integer,
    "adminId" integer,
    "merchantId" integer,
    code integer NOT NULL,
    type public."codeType" NOT NULL,
    email_sent_at timestamp(3) without time zone,
    sms_sent_at timestamp(3) without time zone,
    is_used boolean DEFAULT false NOT NULL,
    used_at timestamp(3) without time zone,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."Code" OWNER TO postgres;

--
-- Name: Code_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Code_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public."Code_id_seq" OWNER TO postgres;

--
-- Name: Code_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Code_id_seq" OWNED BY public."Code".id;


--
-- Name: EMeter; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."EMeter" (
    id integer NOT NULL,
    meter_number text NOT NULL,
    distributor text NOT NULL,
    type text NOT NULL,
    name text NOT NULL,
    service_code text NOT NULL,
    biller_id text NOT NULL,
    nickname text NOT NULL,
    address text NOT NULL,
    user_id integer,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    uuid text
);


ALTER TABLE public."EMeter" OWNER TO postgres;

--
-- Name: EMeter_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."EMeter_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public."EMeter_id_seq" OWNER TO postgres;

--
-- Name: EMeter_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."EMeter_id_seq" OWNED BY public."EMeter".id;


--
-- Name: EnergyProfile; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."EnergyProfile" (
    id integer NOT NULL,
    uuid text NOT NULL,
    profile_name text NOT NULL,
    address text NOT NULL,
    total_appliance integer DEFAULT 0 NOT NULL,
    total_added_watts double precision DEFAULT 0 NOT NULL,
    average_daily_hours double precision DEFAULT 0 NOT NULL,
    recommended_system_power double precision DEFAULT 0 NOT NULL,
    user_id integer NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."EnergyProfile" OWNER TO postgres;

--
-- Name: EnergyProfile_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."EnergyProfile_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public."EnergyProfile_id_seq" OWNER TO postgres;

--
-- Name: EnergyProfile_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."EnergyProfile_id_seq" OWNED BY public."EnergyProfile".id;


--
-- Name: ExploreContent; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."ExploreContent" (
    id integer NOT NULL,
    type text NOT NULL,
    title text NOT NULL,
    description text NOT NULL,
    "createdBy" text NOT NULL,
    link text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."ExploreContent" OWNER TO postgres;

--
-- Name: ExploreContent_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."ExploreContent_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public."ExploreContent_id_seq" OWNER TO postgres;

--
-- Name: ExploreContent_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."ExploreContent_id_seq" OWNED BY public."ExploreContent".id;


--
-- Name: Merchant; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Merchant" (
    id integer NOT NULL,
    uuid text NOT NULL,
    "directorFirstName" text,
    "directorLastName" text,
    "directorFullName" text,
    "directorPhoneNumber" text,
    "directorIdFile" text,
    "businessEmail" text NOT NULL,
    "businessName" text,
    "businessDescription" text,
    "businessRegNo" text,
    currency text,
    "businessBankName" text,
    "businessAccountNumber" text,
    "businessAccountName" text,
    address text,
    password text,
    latitude double precision,
    longitude double precision,
    zip_code text,
    city text,
    state text,
    country text,
    "isEmailVerified" boolean DEFAULT false NOT NULL,
    "kycStatus" public."kycStatus" DEFAULT 'notverified'::public."kycStatus" NOT NULL,
    "subscriptionStatus" public."subscriptionStatus" DEFAULT 'inactive'::public."subscriptionStatus" NOT NULL,
    incorporation_number text,
    date_of_incorporation text,
    "utilityBillFile" text,
    "memartFile" text,
    "cacDocumentFile" text,
    "merchantLogo" text,
    status boolean DEFAULT true,
    "regStep" public."merchantRegStep" DEFAULT 'basic_info'::public."merchantRegStep" NOT NULL,
    "kycStep" public."kycStep" DEFAULT 'tandc'::public."kycStep" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."Merchant" OWNER TO postgres;

--
-- Name: MerchantAccessToken; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."MerchantAccessToken" (
    id integer NOT NULL,
    "accessToken" text NOT NULL,
    "merchantId" integer NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    revoked boolean DEFAULT false NOT NULL
);


ALTER TABLE public."MerchantAccessToken" OWNER TO postgres;

--
-- Name: MerchantAccessToken_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."MerchantAccessToken_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public."MerchantAccessToken_id_seq" OWNER TO postgres;

--
-- Name: MerchantAccessToken_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."MerchantAccessToken_id_seq" OWNED BY public."MerchantAccessToken".id;


--
-- Name: Merchant_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Merchant_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public."Merchant_id_seq" OWNER TO postgres;

--
-- Name: Merchant_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Merchant_id_seq" OWNED BY public."Merchant".id;


--
-- Name: Notification; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Notification" (
    id integer NOT NULL,
    "userId" integer,
    "adminId" integer,
    "merchantId" integer,
    title text NOT NULL,
    content text NOT NULL,
    is_read boolean DEFAULT false NOT NULL,
    read_at timestamp(3) without time zone,
    sent_by text DEFAULT 'system'::text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."Notification" OWNER TO postgres;

--
-- Name: Notification_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Notification_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public."Notification_id_seq" OWNER TO postgres;

--
-- Name: Notification_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Notification_id_seq" OWNED BY public."Notification".id;


--
-- Name: Payment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Payment" (
    id integer NOT NULL,
    payment_ref text NOT NULL,
    date_paid timestamp(3) without time zone NOT NULL,
    amount_paid double precision NOT NULL,
    payment_status public."PaymentStatus" NOT NULL,
    balance_amount double precision,
    station_id integer,
    meter_number text,
    payment_category public."PaymentCategory" NOT NULL,
    payment_type public."PaymentType" NOT NULL,
    biller text,
    commission double precision,
    energy_unit double precision,
    energy_token text,
    asset_request_id integer,
    user_id integer,
    merchant_id integer,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    uuid text,
    is_scheduled boolean DEFAULT false NOT NULL,
    schedule_end timestamp(3) without time zone,
    schedule_freq public."ScheduleType" DEFAULT 'monthly'::public."ScheduleType" NOT NULL,
    schedule_start timestamp(3) without time zone
);


ALTER TABLE public."Payment" OWNER TO postgres;

--
-- Name: Payment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Payment_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public."Payment_id_seq" OWNER TO postgres;

--
-- Name: Payment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Payment_id_seq" OWNED BY public."Payment".id;


--
-- Name: Repayment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Repayment" (
    id integer NOT NULL,
    asset_loan_id integer NOT NULL,
    payment_ref text NOT NULL,
    date_paid timestamp(3) without time zone NOT NULL,
    amount_paid double precision NOT NULL,
    user_id integer NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    uuid text
);


ALTER TABLE public."Repayment" OWNER TO postgres;

--
-- Name: Repayment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Repayment_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public."Repayment_id_seq" OWNER TO postgres;

--
-- Name: Repayment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Repayment_id_seq" OWNED BY public."Repayment".id;


--
-- Name: SolarDevice; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."SolarDevice" (
    id integer NOT NULL,
    uuid text NOT NULL,
    asset_request_id integer,
    device_id text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."SolarDevice" OWNER TO postgres;

--
-- Name: SolarDevice_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."SolarDevice_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public."SolarDevice_id_seq" OWNER TO postgres;

--
-- Name: SolarDevice_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."SolarDevice_id_seq" OWNED BY public."SolarDevice".id;


--
-- Name: SolarInverter; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."SolarInverter" (
    id integer NOT NULL,
    brand text,
    model text NOT NULL,
    "powerRating" double precision NOT NULL,
    "inverterCapacityWh" double precision NOT NULL,
    durability double precision NOT NULL,
    voltage double precision NOT NULL,
    efficiency double precision,
    "outputVoltage" double precision NOT NULL,
    "maxCurrent" double precision NOT NULL,
    "batteryVoltage" double precision NOT NULL,
    "maxSolarPanelPower" double precision NOT NULL,
    weight double precision NOT NULL,
    dimensions text NOT NULL,
    "displayType" text NOT NULL,
    communication text NOT NULL,
    "warrantyPeriod" integer NOT NULL,
    "productFile" text NOT NULL,
    status public."ProductStatus" DEFAULT 'pending'::public."ProductStatus" NOT NULL,
    "unitPrice" double precision NOT NULL,
    "installationFee" double precision NOT NULL,
    "maintenanceFee" double precision NOT NULL,
    "deliveryFee" double precision NOT NULL,
    mppt boolean NOT NULL,
    "modbusTelemetry" boolean NOT NULL,
    "loadShedding" boolean NOT NULL,
    "modbusAccessibility" boolean NOT NULL,
    "smartMonitoring" boolean NOT NULL,
    "batteryBackup" boolean NOT NULL,
    "merchantId" integer NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    uuid text,
    description text,
    depth integer,
    images jsonb,
    length integer,
    title text,
    width integer
);


ALTER TABLE public."SolarInverter" OWNER TO postgres;

--
-- Name: SolarInverter_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."SolarInverter_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public."SolarInverter_id_seq" OWNER TO postgres;

--
-- Name: SolarInverter_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."SolarInverter_id_seq" OWNED BY public."SolarInverter".id;


--
-- Name: User; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."User" (
    id integer NOT NULL,
    uuid text NOT NULL,
    firstname text,
    lastname text,
    fullname text,
    email text,
    phone text,
    password text,
    security_pin text,
    "profileImage" text DEFAULT 'https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png'::text,
    "lastLogin" timestamp(3) without time zone,
    "lastLoginIp" text,
    "appVersion" text,
    platform text,
    "walletBalance" integer DEFAULT 0 NOT NULL,
    "transactionPin" text,
    "regStep" public."userRegStep" DEFAULT 'basic_info'::public."userRegStep" NOT NULL,
    "isEmailVerified" boolean DEFAULT false NOT NULL,
    "isPhoneVerified" boolean DEFAULT false NOT NULL,
    "isPinSet" boolean DEFAULT false NOT NULL,
    "isTagSet" boolean DEFAULT false NOT NULL,
    status boolean DEFAULT true NOT NULL,
    "isDeleted" boolean DEFAULT false NOT NULL,
    "isCompleted" boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."User" OWNER TO postgres;

--
-- Name: UserAccessToken; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."UserAccessToken" (
    id integer NOT NULL,
    "accessToken" text NOT NULL,
    "userId" integer NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    revoked boolean DEFAULT false NOT NULL
);


ALTER TABLE public."UserAccessToken" OWNER TO postgres;

--
-- Name: UserAccessToken_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."UserAccessToken_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public."UserAccessToken_id_seq" OWNER TO postgres;

--
-- Name: UserAccessToken_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."UserAccessToken_id_seq" OWNED BY public."UserAccessToken".id;


--
-- Name: User_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."User_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public."User_id_seq" OWNER TO postgres;

--
-- Name: User_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."User_id_seq" OWNED BY public."User".id;


--
-- Name: _prisma_migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public._prisma_migrations (
    id character varying(36) NOT NULL,
    checksum character varying(64) NOT NULL,
    finished_at timestamp with time zone,
    migration_name character varying(255) NOT NULL,
    logs text,
    rolled_back_at timestamp with time zone,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    applied_steps_count integer DEFAULT 0 NOT NULL
);


ALTER TABLE public._prisma_migrations OWNER TO postgres;

--
-- Name: cards; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cards (
    id integer NOT NULL,
    user_id integer NOT NULL,
    last_four text,
    authorization_code text,
    type text,
    expiry text,
    bank text,
    reference text NOT NULL,
    is_default boolean DEFAULT false NOT NULL,
    status public."Status" DEFAULT 'SUCCESSFUL'::public."Status" NOT NULL,
    provider public."Provider" DEFAULT 'PAYSTACK'::public."Provider" NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    uuid text
);


ALTER TABLE public.cards OWNER TO postgres;

--
-- Name: cards_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cards_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.cards_id_seq OWNER TO postgres;

--
-- Name: cards_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cards_id_seq OWNED BY public.cards.id;


--
-- Name: ActivityLog id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."ActivityLog" ALTER COLUMN id SET DEFAULT nextval('public."ActivityLog_id_seq"'::regclass);


--
-- Name: Admin id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Admin" ALTER COLUMN id SET DEFAULT nextval('public."Admin_id_seq"'::regclass);


--
-- Name: AdminAccessToken id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."AdminAccessToken" ALTER COLUMN id SET DEFAULT nextval('public."AdminAccessToken_id_seq"'::regclass);


--
-- Name: AdminRole id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."AdminRole" ALTER COLUMN id SET DEFAULT nextval('public."AdminRole_id_seq"'::regclass);


--
-- Name: Appliance id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Appliance" ALTER COLUMN id SET DEFAULT nextval('public."Appliance_id_seq"'::regclass);


--
-- Name: AssetLoan id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."AssetLoan" ALTER COLUMN id SET DEFAULT nextval('public."AssetLoan_id_seq"'::regclass);


--
-- Name: AssetRequest id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."AssetRequest" ALTER COLUMN id SET DEFAULT nextval('public."AssetRequest_id_seq"'::regclass);


--
-- Name: Code id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Code" ALTER COLUMN id SET DEFAULT nextval('public."Code_id_seq"'::regclass);


--
-- Name: EMeter id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."EMeter" ALTER COLUMN id SET DEFAULT nextval('public."EMeter_id_seq"'::regclass);


--
-- Name: EnergyProfile id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."EnergyProfile" ALTER COLUMN id SET DEFAULT nextval('public."EnergyProfile_id_seq"'::regclass);


--
-- Name: ExploreContent id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."ExploreContent" ALTER COLUMN id SET DEFAULT nextval('public."ExploreContent_id_seq"'::regclass);


--
-- Name: Merchant id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Merchant" ALTER COLUMN id SET DEFAULT nextval('public."Merchant_id_seq"'::regclass);


--
-- Name: MerchantAccessToken id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."MerchantAccessToken" ALTER COLUMN id SET DEFAULT nextval('public."MerchantAccessToken_id_seq"'::regclass);


--
-- Name: Notification id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Notification" ALTER COLUMN id SET DEFAULT nextval('public."Notification_id_seq"'::regclass);


--
-- Name: Payment id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Payment" ALTER COLUMN id SET DEFAULT nextval('public."Payment_id_seq"'::regclass);


--
-- Name: Repayment id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Repayment" ALTER COLUMN id SET DEFAULT nextval('public."Repayment_id_seq"'::regclass);


--
-- Name: SolarDevice id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."SolarDevice" ALTER COLUMN id SET DEFAULT nextval('public."SolarDevice_id_seq"'::regclass);


--
-- Name: SolarInverter id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."SolarInverter" ALTER COLUMN id SET DEFAULT nextval('public."SolarInverter_id_seq"'::regclass);


--
-- Name: User id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."User" ALTER COLUMN id SET DEFAULT nextval('public."User_id_seq"'::regclass);


--
-- Name: UserAccessToken id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."UserAccessToken" ALTER COLUMN id SET DEFAULT nextval('public."UserAccessToken_id_seq"'::regclass);


--
-- Name: cards id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cards ALTER COLUMN id SET DEFAULT nextval('public.cards_id_seq'::regclass);


--
-- Data for Name: ActivityLog; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."ActivityLog" (id, type, content, "createdAt", "updatedAt") FROM stdin;
2	merchant	Ayobami Added a new product	2024-07-14 13:45:29.506	2024-07-14 13:45:29.506
3	merchant	Ayobami Added a new product	2024-07-16 08:31:26.639	2024-07-14 13:45:29.506
4	merchant	Ayobami Added a new product	2024-07-13 12:00:00	2024-07-14 13:45:29.506
5	merchant	Ayobami Added a new product	2024-07-12 12:00:00	2024-07-14 13:45:29.506
6	merchant	Ayobami Added a new product	2024-07-11 13:45:29.506	2024-07-14 13:45:29.506
7	merchant	Ayobami Added a new product	2024-07-16 08:31:26.639	2024-07-14 13:45:29.506
\.


--
-- Data for Name: Admin; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Admin" (id, uuid, firstname, lastname, fullname, email, phone, password, "profileImage", "createdBy", "lastLogin", "lastLoginIp", status, "createdAt", "updatedAt", "roleId") FROM stdin;
1	c637a01e-e6f0-4dd7-a385-d04e204d3e6d	OluwaTobiloba	Ikeoluwa	Toba Ikeoluwa	ike@gmail.com	+2348068989821	$2b$10$pYjRLxfF6NSbqbojs9IecOKGD0N6Uhk2/4zrKy6XUh8ubkXC4khzW	https://res.cloudinary.com/dqt98b4gg/image/upload/v1727979093/admin-profile-pictures/hs1vbcpyjai5v6kzgjei.jpg	\N	\N	\N	t	2024-04-28 18:17:25.665	2024-10-03 18:20:40.015	1
6	f20e73a7-6464-4d1a-9468-734737c20d6e	Ayo	Ade	Ayo Ade	g@gmail.com	+2348148681485	$2b$10$wZOmdAGZrBCkqM/UxA14T..dg/CQeuIZ1Sk/psctMkDSgK87nSAym	https://res.cloudinary.com/dqt98b4gg/image/upload/v1719096173/admin-profile-pictures/isketiiycupfdfn3fu7v.jpg	\N	\N	\N	f	2024-06-22 22:43:11.656	2024-06-22 22:43:11.656	3
11	148a6966-00b6-463f-a0d1-ae47c1145453	AyoB	Ade	AyoB Ade	adesinaayobami68@gmail.com	+2348148681488	$2b$10$/BVdi/y54iFjZ0tQy0VWq.IyfV7ScFRjaVWAQv2b4oQ8xKAUSiN0m	https://res.cloudinary.com/dqt98b4gg/image/upload/v1719174369/admin-profile-pictures/w36seunl15oqrqdxrryh.png	\N	\N	\N	f	2024-06-23 20:26:14.894	2024-06-23 20:26:14.894	6
10	307d13f4-f01d-45ea-8207-cde334af0743	Ayomikun	AyomiPosi	Ayo Ade	adesinaayobami67@gmail.com	+2348148681486	$2b$10$Nejzmet8a6mQPK3THVZjguzoCHP1pAwTKDWe7NQzccWgbYAduCJT6	https://res.cloudinary.com/dqt98b4gg/image/upload/v1727979782/admin-profile-pictures/t3afeoy3epddt0srfyvn.jpg	\N	\N	\N	t	2024-06-22 23:42:35.038	2024-10-03 18:23:16.532	1
13	edda7618-c844-4577-8300-d14e01c99232	Ikeoluwa	Oloruntoba	Ikeoluwa Oloruntoba	oloruntoba.ikeoluwa@gmail.com	+2349034318665	$2b$10$u3/29IAupDPF/sk0j67nNOQuNSB5lbagtCj5jk2EjmcVkL0AqxfgO	https://res.cloudinary.com/dqt98b4gg/image/upload/v1727903088/admin-profile-pictures/lqjvk8juqta4zkzjsyva.jpg	\N	\N	\N	t	2024-10-02 21:05:12.716	2024-10-03 16:20:39.225	1
12	fbc4be61-a9af-4520-8917-879aa5381492	Ikeoluwa	Oloruntoba	Ikeoluwa Oloruntoba	oloruntobaikeoluwa@gmail.com	+2349034318666	$2b$10$qOTHQSjlfhSt3TB6T8wQ7OrZHAcpz95qfqpoeVA.mw3jhs2Jw.HSu	https://res.cloudinary.com/dqt98b4gg/image/upload/v1727901596/admin-profile-pictures/qbyrysuohdzi7sxyk5rv.jpg	\N	\N	\N	t	2024-10-02 20:40:07.724	2024-10-03 16:54:23.582	1
14	813eb10b-93a9-4e0b-b7cf-a8270df7b588	Jerry		Jeremiah Shallangwa	Jeremiah@instantenergy.com.ng	+2349020620711	$2b$10$G9vMLLTyrP0WnFU2M9pPpOferTqSDdqvpZ1PyXdrhmUVTKKFMnuy.	https://res.cloudinary.com/dqt98b4gg/image/upload/v1728054536/admin-profile-pictures/d2zookpbrarr6x4hgksy.png	\N	\N	\N	t	2024-10-04 15:09:03.252	2024-10-04 18:04:00.011	1
4	dca30e02-57ae-4cfa-a40e-206f4180b72c	Ayobami	Adesina	Ayobami Adesina	ades@gmail.com	+2348148681484	$2b$10$mQvqOUEbkat8dR73/nsocus3MtEqwgQ.JClpUdN38pSoR89y79IBO	https://res.cloudinary.com/dqt98b4gg/image/upload/v1718289315/admin-profile-pictures/a5gwvuhenba5pdyn0a9q.jpg	\N	\N	\N	t	2024-06-13 14:35:19.571	2024-10-19 21:16:14.026	1
\.


--
-- Data for Name: AdminAccessToken; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."AdminAccessToken" (id, "accessToken", "adminId", "createdAt", revoked) FROM stdin;
1	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxNzU0MzEzNywiZXhwIjoxNzE3NTcxOTM3fQ.i1RMXXooqHxyvTiqF_TiwlnEEA70SSrjmcV7d8iDDlk	1	2024-06-04 23:18:57.256	f
2	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxNzk0MzM2NiwiZXhwIjoxNzE3OTcyMTY2fQ.CXUIhSiLnUgf8MVwHtjuIgFAlmSohsOqXErcX5jzQS4	1	2024-06-09 14:29:26.712	f
3	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxNzk1MDkwMywiZXhwIjoxNzE3OTc5NzAzfQ.7Nt0snl935QixBEXgB-tqvJRyskDWm5VrVtRTDdAATA	1	2024-06-09 16:35:03.387	f
4	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxNzk1NTQ3OCwiZXhwIjoxNzE3OTg0Mjc4fQ.Npe8zXYupi6HE4BMs1eqxTUixdDaa5u9zzRLicgwmZA	1	2024-06-09 17:51:18.825	f
5	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxNzk1OTg0MSwiZXhwIjoxNzE3OTg4NjQxfQ.POEeetCWI_mWRxgVjk2CCTg_RTW7jsg2Ae4LCnTq2MY	1	2024-06-09 19:04:01.48	f
6	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxNzk2MjcwOSwiZXhwIjoxNzE3OTkxNTA5fQ.bUQkTADYEa6hfgd2v8xeLBzxki_mzPKYQHlI-10J84Y	1	2024-06-09 19:51:49.158	f
7	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxNzk2OTM1MCwiZXhwIjoxNzE3OTk4MTUwfQ.e84HzzPmiQ4e3hKa-2Tq3Zm0jH_dfs_72wZ_z6ZbhK0	1	2024-06-09 21:42:30.643	f
8	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODAwODQwMCwiZXhwIjoxNzE4MDM3MjAwfQ.xZi0Cqs7f0nzpHV2Tjo99Mo0XTq39bgM1mftt3vgCgc	1	2024-06-10 08:33:20.85	f
9	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODA0MDIyOSwiZXhwIjoxNzE4MDY5MDI5fQ.hJ3S_TiLewOqIxF4eqHvKGUnAH44VpkFPl6Rt-tggfU	1	2024-06-10 17:23:49.735	f
10	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODA0MDI0MSwiZXhwIjoxNzE4MDY5MDQxfQ.RuPWu-Q9wAgSNOihHZttnI0ffSXBfJNX7YYALCVlPEk	1	2024-06-10 17:24:01.393	f
11	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODEwNTc2MywiZXhwIjoxNzE4MTM0NTYzfQ.pasWjV8T1N-hBkeVBWQiTiixs5GnogayPBXBJnxeafg	1	2024-06-11 11:36:03.859	f
12	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODExNDk1MCwiZXhwIjoxNzE4MTQzNzUwfQ.kNgYjbinTCoyVXhzylLLLBxlyuv2wgLgz7Edj-BzBe4	1	2024-06-11 14:09:10.809	f
13	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODEzNTc0NywiZXhwIjoxNzE4MTY0NTQ3fQ.R7970NoAE4RSn19Q0h1-lVoZshQfajwBwT2gYIiDyCw	1	2024-06-11 19:55:47.578	f
14	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODEzOTc5MywiZXhwIjoxNzE4MTY4NTkzfQ.zKH94kB4craR7x1JwlsEsFapkUJUosopc0rO7WOwnas	1	2024-06-11 21:03:13.451	f
15	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODE0NTMwNywiZXhwIjoxNzE4MTc0MTA3fQ.23QcX9udkIO7ieMVBiBurL-rWrRtWXxMNzXlzQKbxSo	1	2024-06-11 22:35:07.917	f
16	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODE0NTMxOSwiZXhwIjoxNzE4MTc0MTE5fQ.WNgH3mkbhhgWJ72EZL6FkW8_qmaHloBZIUBZvWlEi1o	1	2024-06-11 22:35:19.993	f
17	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODE0NTMyNywiZXhwIjoxNzE4MTc0MTI3fQ.wP57CXcikQkmkZfa0sQvGBFo0Uyi342c75pQVvX5wDY	1	2024-06-11 22:35:27.674	f
18	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODE0NTQ0MiwiZXhwIjoxNzE4MTc0MjQyfQ.rcEFbi3t2Z2hLgHFrB8UkgAsqRzAeNQQ_88r7S0ruLo	1	2024-06-11 22:37:22.437	f
19	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODE0NTY4MiwiZXhwIjoxNzE4MTc0NDgyfQ.1YWQF1Z0B00gtr3cHSHvAWSYerHxLB3LtVcWkPlP0_w	1	2024-06-11 22:41:22.058	f
20	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODE0NTY5NSwiZXhwIjoxNzE4MTc0NDk1fQ.HCZlO_6HwQidXp3haPz4k_pZrS1FE7YgrO1ScBh_JSg	1	2024-06-11 22:41:35.959	f
21	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODE1MDE3NiwiZXhwIjoxNzE4MTc4OTc2fQ.9kXS5ugUDChmiqw7DYsJrPaUV-z0M0CkfCBydf5ow9o	1	2024-06-11 23:56:16.325	f
22	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODE1MDE4MSwiZXhwIjoxNzE4MTc4OTgxfQ.792eU65-ImD71cAQlNG3QwKa-OJNDm7hFq1D7K2-1VE	1	2024-06-11 23:56:21.649	f
23	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODE1MDE5MSwiZXhwIjoxNzE4MTc4OTkxfQ.xK-35ivaPJwX5IkKmSpFOFah_19OXS43fj5T_zCL8lk	1	2024-06-11 23:56:31.091	f
24	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODE1MDM3NiwiZXhwIjoxNzE4MTc5MTc2fQ.8rjOGWCntaGObq_kjZ8nOIaioKTWwNWIp6zeARXutYo	1	2024-06-11 23:59:36.414	f
25	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODIyMjc3MCwiZXhwIjoxNzE4MjUxNTcwfQ.nspnbQbNWnZiOI3cNT1HtXppNOlwjLeb_U_CwraAL9k	1	2024-06-12 20:06:10.355	f
26	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODIzODQ5MCwiZXhwIjoxNzE4MjY3MjkwfQ.FPdXTzW96LJfxE3Yy2044xJPglEI3pZGiTc6SWgPmdc	1	2024-06-13 00:28:10.923	f
27	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODI4MDg1MywiZXhwIjoxNzE4MzA5NjUzfQ.9N3VMiyMYdMT5mNA15Pf8d0yJuWJrGpSXqoT2162pdg	1	2024-06-13 12:14:13.107	f
28	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODI5MTIyOCwiZXhwIjoxNzE4MzIwMDI4fQ.l4YF3QnhpyOidWh9qMam8jh78cgxiiQAx5E9Y1E5E-c	1	2024-06-13 15:07:08.084	f
29	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODI5Mjc2OSwiZXhwIjoxNzE4MzIxNTY5fQ.CdLsgMq4tOH90nWasXWeUJIX3JYB08iPHLVCL4VtwjA	1	2024-06-13 15:32:49.113	f
30	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODM0ODQzNiwiZXhwIjoxNzE4Mzc3MjM2fQ.ZH8L89Pb04PaqfXWm7g-wc7QDzDbo4IcU4A3txO1kak	1	2024-06-14 07:00:36.979	f
31	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODM1NDQzNiwiZXhwIjoxNzE4MzgzMjM2fQ.t8T3DZHKOHAJbwqpSd9KDY-HbvENlnzsH23KpoWioiQ	1	2024-06-14 08:40:36.174	f
32	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODM1NjU2NSwiZXhwIjoxNzE4Mzg1MzY1fQ.jDwuQbYWZHsuXPNTLfQJpKFWhnCmsl07PqEmCvRR6k8	1	2024-06-14 09:16:05.674	f
33	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODM3MDQ4MywiZXhwIjoxNzE4Mzk5MjgzfQ.Ldt3L6jQG4sv5r6AOiBDT8nr8cWeJ5x8eTduuDNeoWU	1	2024-06-14 13:08:04.001	f
34	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODM3MDU4OCwiZXhwIjoxNzE4Mzk5Mzg4fQ.rBgvdeP7PApOqCu0Gs6kTDOi_ywgr4LyWdpi3cqN3KQ	1	2024-06-14 13:09:48.93	f
35	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODM3MDg2MiwiZXhwIjoxNzE4Mzk5NjYyfQ.1H49nl6JmqY-INFwXEgtdsSl_SpecbcXGcWxi3c8FjA	1	2024-06-14 13:14:22.225	f
36	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODM3MTIyNCwiZXhwIjoxNzE4NDAwMDI0fQ.FePECLL6R4My7Pg6cTYfXDt30MQn9hCNxZOpf2J9Ec0	1	2024-06-14 13:20:24.537	f
37	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODM4MjM4NSwiZXhwIjoxNzE4NDExMTg1fQ.YaBufY3JKg9V7vYb6angIeZAR0sbKSc2GD-MfiamcnY	1	2024-06-14 16:26:25.448	f
38	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODM4MjcyNiwiZXhwIjoxNzE4NDExNTI2fQ.c_2kRF8JMyHutSoPjyttj0v5zDM7K4LZL3FPDT1hMf0	1	2024-06-14 16:32:06.492	f
39	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODQzNjY0MCwiZXhwIjoxNzE4NDY1NDQwfQ.dun3VhFLxCHOjGjKZkalKuRAs9PYM2yL17hXg7zNs0o	1	2024-06-15 07:30:40.907	f
40	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODQ0MTYyNiwiZXhwIjoxNzE4NDcwNDI2fQ.t8peL5gPyYXeaCv-snEOrOXATq4WwrBXy8aNZSngcSY	1	2024-06-15 08:53:46.631	f
41	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODQ0MTc3NywiZXhwIjoxNzE4NDcwNTc3fQ.cEIfhoIJy5SNJMxkUaAzLABmq-VNlD5NhadLy5bLPAA	1	2024-06-15 08:56:17.316	f
42	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODQ0MTg3OSwiZXhwIjoxNzE4NDcwNjc5fQ.KQNw9-0KYY-WId2Nz3NrYX8oIDzHfnKbKC8ynKtt_2M	1	2024-06-15 08:57:59.591	f
43	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODQ1NTkzOSwiZXhwIjoxNzE4NDg0NzM5fQ.FvPZdsvkUKKEum4ofdBGIuuyPBVdbEfisCoQT0Sg8_g	1	2024-06-15 12:52:19.154	f
44	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODQ1NTk1MiwiZXhwIjoxNzE4NDg0NzUyfQ.NyRJE_zkQhYRaJu_LdN33aoaWXs7BlHywxl6zBOj5Pw	1	2024-06-15 12:52:32.714	f
45	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODUzMzMyNCwiZXhwIjoxNzE4NTYyMTI0fQ.Ri5CLzNl0koGZdQxZ_dZr1GJ5nbtgDHU2Kb2a_-ox70	1	2024-06-16 10:22:04.401	f
46	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODU0MzI3MiwiZXhwIjoxNzE4NTcyMDcyfQ.7y6bctx50HYSTH8SxylVVco6dvIQ4ZRkef_a6hmpJTE	1	2024-06-16 13:07:52.187	f
47	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODU0MzU0MSwiZXhwIjoxNzE4NTcyMzQxfQ.rslgRqE4DIwQKcMHzG79UkFEvnGF2Ppd6pDWG9chJN4	1	2024-06-16 13:12:21.719	f
48	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODU2MjM4NiwiZXhwIjoxNzE4NTkxMTg2fQ.KaYreVyIOoSVVtTcSJ-D87ZO4g1eINxDrsE0fqwD8mo	1	2024-06-16 18:26:26.178	f
49	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODYxMjMzNiwiZXhwIjoxNzE4NjQxMTM2fQ.9YsF2sAJu08dMxl_xkWmZ6dSo0mVoI4bCk0SGVldiHg	1	2024-06-17 08:18:56.156	f
50	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODczMzgyOSwiZXhwIjoxNzE4NzYyNjI5fQ.7uL31smJqlZmj2m0vv86u28YfC1h-jDn0eOuYffAomY	1	2024-06-18 18:03:49.075	f
51	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODc5MTM3NSwiZXhwIjoxNzE4ODIwMTc1fQ.zRUE8zs5Kh1K_cJF_NdLhsc1hI8Q28AHvoAEG5Chegs	1	2024-06-19 10:02:55.478	f
52	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODc5NDI5NywiZXhwIjoxNzE4ODIzMDk3fQ.heChoAClFvaNYEBUCFPZ-sCO9PKILKP-85fEdFFaISE	1	2024-06-19 10:51:37.872	f
53	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODc5NDkxNSwiZXhwIjoxNzE4ODIzNzE1fQ.3tFJhyP6Ftim_87DCD0JI9gBT63yR4oTghb6O2g1Gco	1	2024-06-19 11:01:55.711	f
54	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODc5NTIwMCwiZXhwIjoxNzE4ODI0MDAwfQ.H_P7FnNqT41p2vDMGOELT8AXrNHor8V80SFxv_d3DE8	1	2024-06-19 11:06:40.027	f
55	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODgwMjU0MywiZXhwIjoxNzE4ODMxMzQzfQ.jFb63HdVQpM8aasnTfciwuiHOf7vDoLjmoO0qepo6Xg	1	2024-06-19 13:09:03.928	f
56	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODkxMzk4NCwiZXhwIjoxNzE4OTQyNzg0fQ.ww2IcUBHvMsKQbnnPaUMJ_wjxvE-bWpg6JJypDvwJpQ	1	2024-06-20 20:06:24.545	f
57	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODkxNDAwOCwiZXhwIjoxNzE4OTQyODA4fQ.-mQqL7B3PBbqI7HK6i7reFQ5DIFnKbGSwuNeH-7KRsM	1	2024-06-20 20:06:48.078	f
58	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODkyMTM1NywiZXhwIjoxNzE4OTUwMTU3fQ.sb73jwhYp-_nDwKwVmwus761vTyJMRpgmXs2aQ_fsSI	1	2024-06-20 22:09:17.559	f
59	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODk1OTQ4NSwiZXhwIjoxNzE4OTg4Mjg1fQ.p07wbOlwcgsN9sIj2YNTG6cexTNg-5zieBUyrLgoCxU	1	2024-06-21 08:44:45.623	f
60	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODk2MjUxMSwiZXhwIjoxNzE4OTkxMzExfQ.O78fFYN85-jJw33mLkZ6mfoSLvWOYG91Y_ZDh_3yEKM	1	2024-06-21 09:35:11.766	f
61	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODk2MzE5OSwiZXhwIjoxNzE4OTkxOTk5fQ.oLXA5lWVCIrhRX7GJvRY_sXjbp2mpweQ351SOKsImic	1	2024-06-21 09:46:39.606	f
62	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODk2MzIwNSwiZXhwIjoxNzE4OTkyMDA1fQ.u2_m8r5PdyVMMdVZxxsRGl161f9YXQ2YD2ESN5vi3qI	1	2024-06-21 09:46:45.861	f
63	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODk2MzIxOCwiZXhwIjoxNzE4OTkyMDE4fQ.BstUoiuR6KaCcQV1Squa-j47PlCtp5ddt4r469mQrh4	1	2024-06-21 09:46:58.074	f
64	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODk2MzIyNCwiZXhwIjoxNzE4OTkyMDI0fQ.rIUOa9y1DZo-90Jfc3_GGpZmQLZ8snj17SJZuFgNTsg	1	2024-06-21 09:47:04.294	f
65	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxODk4MTY0MSwiZXhwIjoxNzE5MDEwNDQxfQ.c8AX9xQcH9mIoIb7RUWzEUTnmQscD4oBETUdrneLtQs	1	2024-06-21 14:54:01.655	f
66	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxOTAwMzE1OSwiZXhwIjoxNzE5MDMxOTU5fQ.Kg10oyBYD0_yLsitCqXMDdTfo4-XzACXbM_KajblC_o	1	2024-06-21 20:52:39.663	f
67	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxOTAxMTY2MCwiZXhwIjoxNzE5MDQwNDYwfQ.DEZA9XaEGiE-UGcyw_G-KbblR4WcYtHGbYR0HYY2Cww	1	2024-06-21 23:14:20.458	f
68	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxOTAxMjY3MiwiZXhwIjoxNzE5MDQxNDcyfQ.Wu1c0XTRapssVA5RdcVl6rlJx9hmCpDw-JOpXqNtC3M	1	2024-06-21 23:31:12.383	f
69	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxOTA5NDkwOSwiZXhwIjoxNzE5MTIzNzA5fQ.yRS_NcxJdJBUpsuiHdfNR3lY9sYzYk8bzKFCq4-Ir2w	1	2024-06-22 22:21:49.583	f
70	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxOTEyNTI5NiwiZXhwIjoxNzE5MTU0MDk2fQ.3o2nzljV3fppVX3WKfUIYRgocBvRTl1e5ZdAhYWiOVI	1	2024-06-23 06:48:16.203	f
71	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxOTE3MjY4MiwiZXhwIjoxNzE5MjAxNDgyfQ.MFIi8FYWln2Ng0zPURtLdiMzo-Dl3uNYd738dud0cYs	1	2024-06-23 19:58:02.711	f
72	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxOTE3Mjc1MywiZXhwIjoxNzE5MjAxNTUzfQ.6r_LhFAuR2vfgDFOjWrhzxAh3_pjQnQr2b3g2-pZ0Kc	1	2024-06-23 19:59:13.261	f
73	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxOTE3MzM1MCwiZXhwIjoxNzE5MjAyMTUwfQ.rbHACWiOCazLBZpDfknI1b3s20iTF7BhvfJSHELZ_EI	1	2024-06-23 20:09:10.457	f
74	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxOTE4MDgxMiwiZXhwIjoxNzE5MjA5NjEyfQ.Nnj3TELCSbq0L2mwewolK_HhzxzJmaPz4KINA4GMBJU	1	2024-06-23 22:13:32.088	f
75	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxOTE4MTUzNCwiZXhwIjoxNzE5MjEwMzM0fQ.dVwlVyEFZDd71dquXqO40vgJDpR7ER284tMXFMVxzl4	1	2024-06-23 22:25:34.362	f
76	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxOTIyMzA4MiwiZXhwIjoxNzE5MjUxODgyfQ.eW22tMwUKtt2MIVBMVDGoFaKqnncXzeqbie6-ZY0wis	1	2024-06-24 09:58:02.225	f
77	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxOTIyMzA5NiwiZXhwIjoxNzE5MjUxODk2fQ.JEAexDb9p60zTEpHMQ3LHpjZpwy08xE59sdJA1pF7Vw	1	2024-06-24 09:58:16.738	f
78	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxOTIyMzkzNCwiZXhwIjoxNzE5MjUyNzM0fQ.Xfk41HgPoLLaO-Dq4h1A_4B7t1tUq_5KjacUbS1WthI	1	2024-06-24 10:12:14.386	f
79	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxOTIyMzk1OCwiZXhwIjoxNzE5MjUyNzU4fQ.5l1kve8WPvbQiUCofu8ZrbHrTtQ5qqOb7fBJBRvfDrs	1	2024-06-24 10:12:38.261	f
80	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxOTIzOTUwMCwiZXhwIjoxNzE5MjY4MzAwfQ.qo9AWPI_KP4FM18BkK-iwpajFAhRN4PbJpeNIUig4yk	1	2024-06-24 14:31:40.429	f
81	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxOTI0MDY4NywiZXhwIjoxNzE5MjY5NDg3fQ.n6rmvHQWY8PMfiiWoH0qLqX0To9iTCjEaY7B_NKd_hQ	1	2024-06-24 14:51:27.443	f
82	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxOTI0OTkzMSwiZXhwIjoxNzE5Mjc4NzMxfQ.5JGIBBwDa6lVhStQPetc9p1pfxcYIVj6EBoVSjD_k_k	1	2024-06-24 17:25:31.267	f
83	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxOTI2MDQ5NCwiZXhwIjoxNzE5Mjg5Mjk0fQ.HnCP2wBjXb0YyP6e_s4cZ-NdzVmkIL49Ip6AVpokIq0	1	2024-06-24 20:21:34.117	f
84	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxOTg2MDE5MSwiZXhwIjoxNzE5ODg4OTkxfQ.CLD7ofN_RG1Nb-d58RCswu7H8LFIDxRtojzbZN6CAJo	1	2024-07-01 18:56:31.171	f
85	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcxOTg2Mzg1NywiZXhwIjoxNzE5ODkyNjU3fQ.ZLOGtQIKCXTXmjN5OHT6BUMPZBqrU6gAolf1cVzg9Io	1	2024-07-01 19:57:37.768	f
86	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMDQ2MDkxMiwiZXhwIjoxNzIwNDg5NzEyfQ.MHMNrVJStmfpFEdfO2CL64zCn5RcT0qcGoqlyi4GTF0	1	2024-07-08 17:48:32.663	f
87	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMDY5OTU2NiwiZXhwIjoxNzIwNzI4MzY2fQ.WDdR7lMYsXUYPJYz0MJ_jJQfYNdMq9BycnV6KMeZJDg	1	2024-07-11 12:06:06.123	f
88	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMDk2NTE1NCwiZXhwIjoxNzIwOTkzOTU0fQ.03N1yxL3N5DS6AccOBH2r-vOQ37giIwG-MmQST6RctU	1	2024-07-14 13:52:34.369	f
89	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMDk3NjMxNSwiZXhwIjoxNzIxMDA1MTE1fQ.ENyr3vY4OE8fUIpkXzkRj2SIcCm9dJchqLipLNN1r3I	1	2024-07-14 16:58:35.271	f
90	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMTAyOTc5OCwiZXhwIjoxNzIxMDU4NTk4fQ.x91q4RCQ1v9jHZFhEAkqUYTxcvNfPcA_YauUsC9jM2w	1	2024-07-15 07:49:58.08	f
91	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMTA1OTI5MSwiZXhwIjoxNzIxMDg4MDkxfQ.ZF9jclgSuuUsRW6VvhZ1WpdYyfdJZTMXqoiFSdSSLUY	1	2024-07-15 16:01:31.79	f
92	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMTA2Mjk0MywiZXhwIjoxNzIxMDkxNzQzfQ.crZ7mzvVU960kUX6fHR1qubUTxrFkHzsNZpHkH1tAco	1	2024-07-15 17:02:23.627	f
93	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMTA2MzExOSwiZXhwIjoxNzIxMDkxOTE5fQ._X_FTxeKkPUDE6XA2hzZu4csl_RTtru5tbtsH-fN1_0	1	2024-07-15 17:05:19.092	f
94	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMTA2OTA3MCwiZXhwIjoxNzIxMDk3ODcwfQ.6BDAcN00tTN65hK81acDaZ8WcpedW5pz3fJLEJBaYjs	1	2024-07-15 18:44:30.485	f
95	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMTA3MDY3OSwiZXhwIjoxNzIxMDk5NDc5fQ.JryHEsDPEi3rtQNAwtAt8UHjlLBvYFIxXRhTR5sqw4w	1	2024-07-15 19:11:19.557	f
96	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMTExOTMwNCwiZXhwIjoxNzIxMTQ4MTA0fQ.XTcFj_pCdWwGVhDsyQ4y3BmzY1e32jHaCOU8gwLOv4k	1	2024-07-16 08:41:44.977	f
97	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMTE0MjM5MiwiZXhwIjoxNzIxMTcxMTkyfQ.N35vYrkmiJhmqv3plRDxhHA6qdJAGX8qDXHAKQ8qE_k	1	2024-07-16 15:06:32.582	f
98	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMTE0MzQwMiwiZXhwIjoxNzIxMTcyMjAyfQ.eurdHTkU25Lzsq22KIRM_JH0mvBf6XOBOrR5RJnskTc	1	2024-07-16 15:23:22.985	f
99	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMTIzMzc3MiwiZXhwIjoxNzIxMjYyNTcyfQ.YGbHcDam1oJcocp2JWf-23yjrzhYxcEoSRPk6AM_pTM	1	2024-07-17 16:29:32.363	f
100	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMTIzMzc3OCwiZXhwIjoxNzIxMjYyNTc4fQ.ERrhQgDVQQn-CWxA_bUmf0W_NaGQreXpp1RLLylLyXU	1	2024-07-17 16:29:38.777	f
101	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMTMxMDU2NiwiZXhwIjoxNzIxMzM5MzY2fQ.a6yjuI0xpta3E9Q-yKE5m131YsuJivK8fpYHrulecSA	1	2024-07-18 13:49:26.779	f
102	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMTQxODkzMiwiZXhwIjoxNzIxNDQ3NzMyfQ.MLuggy-k2MopV-MOdPSi_XkRU8wIM2IC2eRq9cMynwA	1	2024-07-19 19:55:32.725	f
103	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMTQ2Mjc4MywiZXhwIjoxNzIxNDkxNTgzfQ.Wa08_Bdxzo2EkLVBgKA1L3ZugSr-NhWOqC-rGiReiKY	1	2024-07-20 08:06:23.52	f
104	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMTQ3NzMwOCwiZXhwIjoxNzIxNTA2MTA4fQ.UGapeWESrkTQQyeDFtK4HU01DRfqIWdiekXKXiILUcM	1	2024-07-20 12:08:28.761	f
105	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMTUxMDMwOCwiZXhwIjoxNzIxNTM5MTA4fQ.Ts7dnzAXcwy2wwqOk7IcRv_5KWZIMGtoiI04Ol1SNSE	1	2024-07-20 21:18:28.75	f
106	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMTUxMDkzNiwiZXhwIjoxNzIxNTM5NzM2fQ.Z9uOho4w_wSMEmmOSkL90T6Ie_CCNmR54scHlcmImQo	1	2024-07-20 21:28:56.468	f
107	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMTU5MzE1NSwiZXhwIjoxNzIxNjIxOTU1fQ.M0fJMeAva9A7l7HclTf3TH-ItUcXA9D6Jv-B7xqKrP0	1	2024-07-21 20:19:15.53	f
108	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMTU5MzMwMywiZXhwIjoxNzIxNjIyMTAzfQ.kWQf_Ww3E5KOfv4FcG8zIpuddIcPOjqU7QybTY7KmdQ	1	2024-07-21 20:21:43.461	f
109	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMTY2NDQ1NSwiZXhwIjoxNzIxNjkzMjU1fQ.3awNBnCS2CnSXe0dC7oGVI4pq0Wgpuh9S2z5v4GqqJs	1	2024-07-22 16:07:35.566	f
110	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMTk5ODQ0MywiZXhwIjoxNzIyMDI3MjQzfQ.p7e75_HifCqFszpD2ZVw9QGsRy7xuASNMEBNzG_LvHw	1	2024-07-26 12:54:03.427	f
111	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMTk5ODU2MSwiZXhwIjoxNzIyMDI3MzYxfQ.PukxTwVg3NGlc-IxqE8XVwDAIRe9X90Oq37QJj4gGqQ	1	2024-07-26 12:56:01.223	f
112	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMjAxOTIwMCwiZXhwIjoxNzIyMDQ4MDAwfQ.ckHlBio6-uQKxz2_kfSL7TwJK6uElg7-9hCgbOevTI8	1	2024-07-26 18:40:00.927	f
113	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMjA5MTkzMiwiZXhwIjoxNzIyMTIwNzMyfQ.YGp6ejR32bnBCeL0tCL7g6t8kX_LVunTPrz1BlGEOSM	1	2024-07-27 14:52:12.326	f
114	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMjM0NTk1MCwiZXhwIjoxNzIyMzc0NzUwfQ.2NI_aI84qKnE7OSj2Fb3bD0CGOpwWqbCY9tBpP2oY8Q	1	2024-07-30 13:25:50.703	f
115	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMjM3ODMyMiwiZXhwIjoxNzIyNDA3MTIyfQ.dcw2xJ3kKNYD6SUKWDhS67oyJYXHsgpAhlAgpOX0URc	1	2024-07-30 22:25:22.342	f
116	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMjQzOTUyNCwiZXhwIjoxNzIyNDY4MzI0fQ.JN0RCwsdfAz0g9P4v6lTH2gZiOtl2FGzyGvwgmhHkpY	1	2024-07-31 15:25:24.689	f
117	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMjUwMzQyMiwiZXhwIjoxNzIyNTMyMjIyfQ.vAVrC3V2yUo-3-GdwPd_gFm929KcEU9-YRxePDliRxI	1	2024-08-01 09:10:22.375	f
118	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMjUyMjgxNywiZXhwIjoxNzIyNTUxNjE3fQ.UBT2O_UZMIl253PIZ6EN8GlgJF_jgGA4lajt_kRQL44	1	2024-08-01 14:33:37.041	f
119	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMjU5Nzc2OSwiZXhwIjoxNzIyNjI2NTY5fQ.6DWpdtiUSgM7JqDzh8oFGpDye3oEIbWNSPPVq9tv3Q0	1	2024-08-02 11:22:49.054	f
120	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMjY3MjAzOCwiZXhwIjoxNzIyNzAwODM4fQ.EZxex2rEC1DCSLxhUedZEPD44XapdAD6jWy5VtkH28M	1	2024-08-03 08:00:38.411	f
121	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMjc3NTg3NCwiZXhwIjoxNzIyODA0Njc0fQ.uoSLsHmxRuil2G1YSLXktrXavQEnW25kIzdFOcwMQ3o	1	2024-08-04 12:51:14.425	f
122	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMjg0NzU4NSwiZXhwIjoxNzIyODc2Mzg1fQ.KKvVyZ0c7faDl4cEeOIZ4RCMUz0MJeCfjUpezukmQ0s	1	2024-08-05 08:46:25.355	f
123	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMjg1MzczOCwiZXhwIjoxNzIyODgyNTM4fQ.tsigbgKneMHLSjYFBfL_YUdsDPGabdIekUEMjFq1UWY	1	2024-08-05 10:28:58.536	f
124	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMjg2Njc4NSwiZXhwIjoxNzIyODk1NTg1fQ.FWBkntwi5UAqRbfxPLK5z_7jOeIoghjfON03ngdIr8U	1	2024-08-05 14:06:25.47	f
125	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMjg4OTU0NCwiZXhwIjoxNzIyOTE4MzQ0fQ.u4la7WOddD2GAZ5-rYynuQBS4_rkUvsHaL07dBfO7wM	1	2024-08-05 20:25:44.639	f
126	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyMjk0NDIwOCwiZXhwIjoxNzIyOTczMDA4fQ.xD7nt3AOB3QGOfv2-N8hG3_1tKALSOzPI-hfvwPAFfM	1	2024-08-06 11:36:48.7	f
127	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyNDkyMDI3NywiZXhwIjoxNzI0OTQ5MDc3fQ.WyPCuCvpfI2SoBD0uq8dZ9WTLXPUpr9iqHKnEq9En50	1	2024-08-29 08:31:17.255	f
128	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyNDkyMjMyNiwiZXhwIjoxNzI0OTUxMTI2fQ.AZtI4vCPaE73IA_2h2r1Xv0oE_SHySAHnIEpECqbk2s	1	2024-08-29 09:05:26.595	f
129	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyNzkwMTUxMSwiZXhwIjoxNzI3OTMwMzExfQ.PNhwAPWKLdDzgAJelSPV6LvhqYx5KZHIbzvvQXI2f0Q	1	2024-10-02 20:38:31.352	f
130	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyNzkwMzk1NSwiZXhwIjoxNzI3OTMyNzU1fQ.jilthERfgyrIse6bFPthlwhydvlRgid9_fKyHgGVmps	1	2024-10-02 21:19:15.552	f
131	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyNzkwMzk4MywiZXhwIjoxNzI3OTMyNzgzfQ.AUBAHQfx3YhktyPLtQnMQujQ-QFWaQ_FDu9Y6Y3F9AQ	1	2024-10-02 21:19:43.07	f
132	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyNzkwNzAzOSwiZXhwIjoxNzI3OTM1ODM5fQ.6zMvJQdjhXItJX2jJXU7jQk-I4JwGIOdgwX5JKhZjvM	1	2024-10-02 22:10:39.266	f
133	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyNzkwNzMxMiwiZXhwIjoxNzI3OTM2MTEyfQ.iM_7lpP_5fLkyoR3nCHmB0rxOzQ7m6L66YSnZcRjUyo	1	2024-10-02 22:15:12.689	f
134	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyNzkwODgyMiwiZXhwIjoxNzI3OTM3NjIyfQ.6f1oCkp3QHHXfOCYuD1VG1l6MY4tUhKsiglNEoPyc84	1	2024-10-02 22:40:22.604	f
135	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyNzk3MTc3MiwiZXhwIjoxNzI4MDAwNTcyfQ.8rAc6NKzdwPV9nh7Ulmx8LrUKn-3du0UsOVmpOmYDmY	1	2024-10-03 16:09:32.159	f
136	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyNzk3MTc3NSwiZXhwIjoxNzI4MDAwNTc1fQ.gbiuHcDs5Bl7JZELZvYiivSE4GbJM8W3NBVT-1t5o4M	1	2024-10-03 16:09:35.361	f
137	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyNzk3MTc3NywiZXhwIjoxNzI4MDAwNTc3fQ.C8sI_ZobvcIPDwsHux8gzZ3nIsDrLsk_WgDxTFGUVO0	1	2024-10-03 16:09:37.817	f
138	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyNzk3MTc4MCwiZXhwIjoxNzI4MDAwNTgwfQ.s4-2VxxL4MnKyCU-a7MNIK2DFMMNxttj1ww3Qk5VdGQ	1	2024-10-03 16:09:40.034	f
139	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyNzk3MTc4MSwiZXhwIjoxNzI4MDAwNTgxfQ.P791mqmYsYsZNgnkT2xobJRItX3VJS2I0xpWTIdPjG0	1	2024-10-03 16:09:41.612	f
140	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyNzk3MTc4MywiZXhwIjoxNzI4MDAwNTgzfQ._6cQXwKSmitanwXYv7yI-DFOfvtUm0Kkm2rim5Ntawk	1	2024-10-03 16:09:43.378	f
141	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyNzk3MTc4NSwiZXhwIjoxNzI4MDAwNTg1fQ.eiky-E0Zb3Umt_2uo26qXw1stuqH6_VkJ9OM322CsAU	1	2024-10-03 16:09:45.33	f
142	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyNzk3MTc5OCwiZXhwIjoxNzI4MDAwNTk4fQ.NUih919kLYexFAggQ_NZ9fnqn2dPm8Cfu1AT71o_yLI	1	2024-10-03 16:09:58.894	f
143	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyNzk3MTk3NywiZXhwIjoxNzI4MDAwNzc3fQ.Kqo-0CSFnd6caBQsnTqKmF3D9jcwEmS7_CrHwhWAqW4	1	2024-10-03 16:12:57.343	f
144	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyODAwMTA4OCwiZXhwIjoxNzI4MDI5ODg4fQ._nRAN1i0Jwugo9QctmQO4nKSqts3Hm3wj2jKYvINtm8	1	2024-10-04 00:18:08.271	f
145	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyODAzMDczOCwiZXhwIjoxNzI4MDU5NTM4fQ.Wjq0nvByZJjoCCcLnrLPpSrLwzbEBCgCyC3TSCTnSus	1	2024-10-04 08:32:18.818	f
146	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyODAzMDgwMiwiZXhwIjoxNzI4MDU5NjAyfQ.MeBbdLgN-c2UjGxXaUAqJl95CuhWQ4CYkQ_m39maClE	1	2024-10-04 08:33:22.134	f
147	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyODAzMjY1OSwiZXhwIjoxNzI4MDYxNDU5fQ.C28y6SRPCqVKXu33BD2e5gDkhLyJ1xBFlsX9OWsN10U	1	2024-10-04 09:04:19.761	f
148	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEzLCJlbWFpbCI6Im9sb3J1bnRvYmEuaWtlb2x1d2FAZ21haWwuY29tIiwiaWF0IjoxNzI4MDU0Mzc3LCJleHAiOjE3MjgwODMxNzd9.FK6uqHkdvRLPRCef2kLuYjCyvuU--4wnK5xOJMTIUak	13	2024-10-04 15:06:17.069	f
149	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjE0LCJlbWFpbCI6IkplcmVtaWFoQGluc3RhbnRlbmVyZ3kuY29tLm5nIiwiaWF0IjoxNzI4MDY0ODYxLCJleHAiOjE3MjgwOTM2NjF9.M1bdfiIBYWhBLmFz0WumXjtqQn2EioD_tv9XP-1wAco	14	2024-10-04 18:01:01.214	f
150	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjE0LCJlbWFpbCI6IkplcmVtaWFoQGluc3RhbnRlbmVyZ3kuY29tLm5nIiwiaWF0IjoxNzI4MDY1MTczLCJleHAiOjE3MjgwOTM5NzN9.y3e-GA7OpBMJki_B1-gMy2ORIE2yUDpJYEDafGoFWjQ	14	2024-10-04 18:06:13.575	f
151	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyODA2NzE2NCwiZXhwIjoxNzI4MDk1OTY0fQ.0wsFIuyr1biq5z_hP9YONg1MbWt16zvTfhfVj4hacoo	1	2024-10-04 18:39:24.952	f
152	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyODA2NzE2OSwiZXhwIjoxNzI4MDk1OTY5fQ.nlzkufeIeomFOjiD2YiT9Or0pMEpoa3DbHRLC1ZYgL0	1	2024-10-04 18:39:29.08	f
153	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyOTM3MjA0NywiZXhwIjoxNzI5NDAwODQ3fQ.77pq_YkDMw5HDk5yUeNBKLP4lA6lPKW6Bbxu-Dv8Auw	1	2024-10-19 21:07:27.921	f
154	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTcyOTM3NTI0OSwiZXhwIjoxNzI5NDA0MDQ5fQ.A4QqRVPiwQMtn-cV5QdJLrAGsKNVsPI4tDdFjD3zkQw	1	2024-10-19 22:00:49.09	f
155	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTczMTQ4ODM1MSwiZXhwIjoxNzMxNTE3MTUxfQ.Q3Mux2fABFA-pNui3FeQaw9HP9a8hD4eR91_46vkFe8	1	2024-11-13 08:59:11.963	f
156	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTczMTQ4ODM4NiwiZXhwIjoxNzMxNTE3MTg2fQ.u7gHi0utIt2u6QDaliXGfGZvauwx6ts-XGe_Fs-1ZVQ	1	2024-11-13 08:59:46.494	f
157	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTczMjU1NTA0NywiZXhwIjoxNzMyNTgzODQ3fQ.EVzpBEFeFDFgn7GnVW80Z170_CZhXNYkHc6ngN0G9qk	1	2024-11-25 17:17:27.524	f
158	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTczMjk5MDUxMywiZXhwIjoxNzMzMDE5MzEzfQ.pmNCt9iNwjgC5kLCDsMEFzcwdwGmqTA4UXx0mGUrbnM	1	2024-11-30 18:15:13.805	f
159	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTczNDk1NTMxMSwiZXhwIjoxNzM0OTg0MTExfQ.EyR1KjKaz3CdBwcvZJ_Kp38rwqjdNSYRyCVIIVyCl-k	1	2024-12-23 12:01:51.594	f
160	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTczNDk4Njc0MiwiZXhwIjoxNzM1MDE1NTQyfQ.VYOvM2XsgSy32WgglvycqOQiiHee8HsX3h5pZxypuMU	1	2024-12-23 20:45:42.76	f
161	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTc0NjQzNzc5NywiZXhwIjoxNzQ2NDY2NTk3fQ.TCSSwbAEoFhWwD_akAprQY-6RX4fpLWMhzlbD-wuXi8	1	2025-05-05 09:36:37.035	f
162	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTc0NzE1MTQxOCwiZXhwIjoxNzQ3MTgwMjE4fQ.ZrPnJ6DD6Ap5gAZPqrDp_Q0VWNQytxJwRMlfM-TEwP0	1	2025-05-13 15:50:18.607	f
163	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTc0NzIzMzA2NiwiZXhwIjoxNzQ3MjYxODY2fQ.UAfFgCkQPBxdBmhEN35MC84IhemKGtXV2uu_svXbICs	1	2025-05-14 14:31:06.587	f
164	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTc0ODk2NTUwMiwiZXhwIjoxNzQ4OTk0MzAyfQ.iS5Gg8JLEqe9HEqPjCictSVRg5FPw0xwEvfTJ72wATw	1	2025-06-03 15:45:02.116	f
165	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTc0ODk2NTUyMCwiZXhwIjoxNzQ4OTk0MzIwfQ.CerUqZYZQ8P7zrgP_BhmFB2TRJONKWW_YaSWveAJAt4	1	2025-06-03 15:45:20.967	f
166	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTc1MjE2MzQwMCwiZXhwIjoxNzUyMTkyMjAwfQ.MjuxRItM0a3co6hsfmaABmlitAyRoMEuT0zbMdKCCko	1	2025-07-10 16:03:20.64	f
167	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImVtYWlsIjoiaWtlQGdtYWlsLmNvbSIsImlhdCI6MTc1MjU5MDY1OCwiZXhwIjoxNzUyNjE5NDU4fQ.jQjidz-3rqUhgOQP8WK0ef6BpoyWusUXw-HZpnRItek	1	2025-07-15 14:44:18.504	f
\.


--
-- Data for Name: AdminRole; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."AdminRole" (id, "roleTitle", "CustomerManagement", "StaffManagement", "AssetRequestManagement", "PaymentManagement", "AssetManagement", "MerchantManagement", "ProductManagement", "ExplorePageManagement", "createdAt", "updatedAt") FROM stdin;
1	Director	t	t	t	t	t	t	t	t	2024-04-28 18:09:25.307	2024-06-19 10:15:17.08
5	Sales Manager	f	f	f	f	f	f	f	f	2024-06-19 10:19:11.248	2024-06-19 10:19:46.27
2	Manager	f	t	t	t	f	f	f	f	2024-06-09 19:10:39.106	2024-06-19 13:24:42.264
3	Super Director	t	f	t	f	t	f	f	t	2024-06-15 20:09:49.087	2024-06-22 22:43:08.45
4	Super Admin	t	f	f	f	f	f	t	f	2024-06-16 10:23:25.927	2024-06-22 23:06:57.231
6	Super Asistant	t	f	t	f	t	f	f	f	2024-06-23 20:24:01.282	2024-06-23 20:24:59.044
\.


--
-- Data for Name: Appliance; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Appliance" (id, uuid, name, shortname, quantity, usage_hours, power_rating, "averagePeakPower", energy_profile_id, "createdAt", "updatedAt") FROM stdin;
1	51c07bb6-9380-4473-b720-d4b80fb6ff52	Air Conditioner 3HP (dual inverter)	ac	1	4	2200	2600	1	2024-04-28 14:44:25.785	2024-04-28 14:51:52.087
2	3ccbeb2b-9c88-40b1-96b6-8ad06f4b091a	Air Conditioner 1.5HP (Single inverter)	ac	1	4	1170	1400	1	2024-04-28 14:54:06.988	2024-04-28 14:54:06.988
3	0c077885-2bfc-4ec6-9608-b246df7a52d8	Central Water Heater	heater	1	2	2000	2200	1	2024-04-28 15:12:17.214	2024-04-28 15:12:17.214
4	7633fe7c-7b28-4f92-9ace-8fac82209cf7	Light Bulbs	bulb	15	10	50	70	1	2024-04-28 15:14:55.147	2024-04-28 15:14:55.147
5	d76bbb1a-c06e-4de4-94b5-e6ee62657eed	Microwave	microwave	1	1	1200	1400	1	2024-04-28 15:16:28.074	2024-04-28 15:16:28.074
6	888aef88-2ddc-481d-aa5f-7102a759580c	Washing Machine (Big Size)	washer	1	1	1000	1200	1	2024-04-28 15:17:49.52	2024-04-28 15:17:49.52
7	084a2320-7120-4618-ad13-e8549b5fd70d	Standing Refrigerator (Medium Size)	fridge	1	10	200	250	1	2024-04-28 15:19:11.8	2024-04-28 15:19:34.738
14	51c07bb6-9380-0473-b720-d4b80fb6ff52	Air Conditioner 3HP (dual inverter)	ac	1	4	2200	2600	5	2024-04-28 14:44:25.785	2024-04-28 14:51:52.087
15	3ccbeb2b-8c88-40b1-96b6-8ad06f4b094a	Air Conditioner 1.5HP (Single inverter)	ac	1	4	1170	1400	5	2024-04-28 14:54:06.988	2024-04-28 14:54:06.988
16	0c077885-2bfc-4ec6-9608-b246df7a5278	Central Water Heater	heater	1	2	2000	2200	5	2024-04-28 15:12:17.214	2024-04-28 15:12:17.214
17	7633fe7c-7b28-4f92-9a6ce-8fac82209cf7	Light Bulbs	bulb	15	10	50	70	5	2024-04-28 15:14:55.147	2024-04-28 15:14:55.147
18	d76bbb1a-c06e-4de4-94b5-e6ee62657ed	Microwave	microwave	1	1	1200	1400	5	2024-04-28 15:16:28.074	2024-04-28 15:16:28.074
19	888aef88-2ddc-481d-aa5f-7102a759r80c	Washing Machine (Big Size)	washer	1	1	1000	1200	5	2024-04-28 15:17:49.52	2024-04-28 15:17:49.52
20	084a2320-7120-4618-ad13-e8549b5fd76d	Standing Refrigerator (Medium Size)	fridge	1	10	200	250	5	2024-04-28 15:19:11.8	2024-04-28 15:19:34.738
21	51c07bb6-9380-c173-b720-d4b81fb6ff52	Air Conditioner 3HP (dual inverter)	ac	1	4	2200	2600	4	2024-04-28 14:44:25.785	2024-04-28 14:51:52.087
22	3ccbeb2b-9c88-40b1-96b6-8ad06f4b391g	Air Conditioner 1.5HP (Single inverter)	ac	1	4	1170	1400	4	2024-04-28 14:54:06.988	2024-04-28 14:54:06.988
23	0c077885-2bfc-4ec6-9608-b246df7af2d8	Central Water Heater	heater	1	2	2000	2200	4	2024-04-28 15:12:17.214	2024-04-28 15:12:17.214
24	7633fe7c-7b28-4f92-97ce-8fac82209cf7	Light Bulbs	bulb	15	10	50	70	4	2024-04-28 15:14:55.147	2024-04-28 15:14:55.147
25	d76bbb1a-c06e-4de4-94b5-e6ee62657e6d	Microwave	microwave	1	1	1200	1400	4	2024-04-28 15:16:28.074	2024-04-28 15:16:28.074
26	888aef88-2ddc-481d-aa5f-7102a759580f	Washing Machine (Big Size)	washer	1	1	1000	1200	4	2024-04-28 15:17:49.52	2024-04-28 15:17:49.52
27	084a2320-7130-4618-ad13-e8549b5fd70d	Standing Refrigerator (Medium Size)	fridge	1	10	200	250	4	2024-04-28 15:19:11.8	2024-04-28 15:19:34.738
29	3ccbeb2b-9c88-40b1-96b6-8ad06f4b991a	Air Conditioner 1.5HP (Single inverter)	ac	1	4	1170	1400	3	2024-04-28 14:54:06.988	2024-04-28 14:54:06.988
30	0c077885-2bfc-4ec6-9608-b246df7a72d8	Central Water Heater	heater	1	2	2000	2200	3	2024-04-28 15:12:17.214	2024-04-28 15:12:17.214
31	7633fe7c-7b28-4f92-9ace-8fa82209cf7	Light Bulbs	bulb	15	10	50	70	3	2024-04-28 15:14:55.147	2024-04-28 15:14:55.147
32	d76bbb1a-c06e-4de4-94b5-e6ee62657ee0	Microwave	microwave	1	1	1200	1400	3	2024-04-28 15:16:28.074	2024-04-28 15:16:28.074
33	888aef88-2ddc-481d-aa5f-7102a659580c	Washing Machine (Big Size)	washer	1	1	1000	1200	3	2024-04-28 15:17:49.52	2024-04-28 15:17:49.52
35	51c07bb6-9380-4473-b7e20-d4g80fb6ff52	Air Conditioner 3HP (dual inverter)	ac	1	4	2200	2600	5	2024-04-28 14:44:25.785	2024-04-28 14:51:52.087
36	3ccbeb2b-9c88-40b1-96b6-8ad098436f4b091ae	Air Conditioner 1.5HP (Single inverter)	ac	1	4	1170	1400	5	2024-04-28 14:54:06.988	2024-04-28 14:54:06.988
37	0c077885-2bfc-4ec6-9e608-b2da46df7a52d8	Central Water Heater	heater	1	2	2000	2200	5	2024-04-28 15:12:17.214	2024-04-28 15:12:17.214
38	7633fe7c-7b28-4f92-9eace-8fac82209cf743	Light Bulbs	bulb	15	10	50	70	5	2024-04-28 15:14:55.147	2024-04-28 15:14:55.147
39	d76bbb1a-c06e-4de4-94eb5-e6ee6265gheed	Microwave	microwave	1	1	1200	1400	5	2024-04-28 15:16:28.074	2024-04-28 15:16:28.074
40	888aef88-2ddc-481d-aade5f-7102a759580c	Washing Machine (Big Size)	washer	1	1	1000	1200	5	2024-04-28 15:17:49.52	2024-04-28 15:17:49.52
41	084a2320-7120-4618e-ad1t53-e8549b5fd70d	Standing Refrigerator (Medium Size)	fridge	1	10	200	250	5	2024-04-28 15:19:11.8	2024-04-28 15:19:34.738
42	151c5071bb6-9380-4473-b720-d4b80fb6ff52	Air Conditioner 3HP (dual inverter)	ac	1	4	2200	2600	7	2024-04-28 14:44:25.785	2024-04-28 14:51:52.087
43	23ccb1e3b2b-9c88-40b1-96b6-8ad06f4b091a	Air Conditioner 1.5HP (Single inverter)	ac	1	4	1170	1400	7	2024-04-28 14:54:06.988	2024-04-28 14:54:06.988
44	30c02727885-2bfc-4ec6-9608-b246df7a52d8	Central Water Heater	heater	1	2	2000	2200	7	2024-04-28 15:12:17.214	2024-04-28 15:12:17.214
45	476343f3e7c-7b28-4f92-9ace-8fac82209cf7	Light Bulbs	bulb	15	10	50	70	7	2024-04-28 15:14:55.147	2024-04-28 15:14:55.147
46	5d76bb2b1a-c06e-4de4-94b5-e6ee62657eed	Microwave	microwave	1	1	1200	1400	7	2024-04-28 15:16:28.074	2024-04-28 15:16:28.074
47	6888a4ef88-2ddc-481d-aa5f-7102a759580c	Washing Machine (Big Size)	washer	1	1	1000	1200	7	2024-04-28 15:17:49.52	2024-04-28 15:17:49.52
48	7084a62320-7120-4618-ad13-e8549b5fd70d	Standing Refrigerator (Medium Size)	fridge	1	10	200	250	7	2024-04-28 15:19:11.8	2024-04-28 15:19:34.738
49	152c5071bb6-9380-4473-b720-d4b80fb6ff52	Air Conditioner 3HP (dual inverter)	ac	1	4	2200	2600	8	2024-04-28 14:44:25.785	2024-04-28 14:51:52.087
50	24ccb1e3b2b-9c88-40b1-96b6-8ad06f4b091a	Air Conditioner 1.5HP (Single inverter)	ac	1	4	1170	1400	8	2024-04-28 14:54:06.988	2024-04-28 14:54:06.988
51	310c02727885-2bfc-4ec6-9608-b246df7a52d8	Central Water Heater	heater	1	2	2000	2200	8	2024-04-28 15:12:17.214	2024-04-28 15:12:17.214
52	446343f3e7c-7b28-4f92-9ace-8fac82209cf7	Light Bulbs	bulb	15	10	50	70	8	2024-04-28 15:14:55.147	2024-04-28 15:14:55.147
53	5d576bb2b1a-c06e-4de4-94b5-e6ee62657eed	Microwave	microwave	1	1	1200	1400	8	2024-04-28 15:16:28.074	2024-04-28 15:16:28.074
54	6878a4ef88-2ddc-481d-aa5f-7102a759580c	Washing Machine (Big Size)	washer	1	1	1000	1200	8	2024-04-28 15:17:49.52	2024-04-28 15:17:49.52
55	7184a62320-7120-4618-ad13-e8549b5fd70d	Standing Refrigerator (Medium Size)	fridge	1	10	200	250	8	2024-04-28 15:19:11.8	2024-04-28 15:19:34.738
34	084a2320-7120-4618-ad13-e8549b5fd3fd	Standing Refrigerator (Medium Size)	fridge	5	19	300	300	3	2024-04-28 15:19:11.8	2024-07-16 21:31:41.678
56	1525071bb6-9380-4473-b720-d4b80fb6ff52	Air Conditioner 3HP (dual inverter)	ac	1	4	2200	2600	9	2024-04-28 14:44:25.785	2024-04-28 14:51:52.087
57	24cb1e3b2b-9c88-40b1-96b6-8ad06f4b091a	Air Conditioner 1.5HP (Single inverter)	ac	1	4	1170	1400	9	2024-04-28 14:54:06.988	2024-04-28 14:54:06.988
58	31002727885-2bfc-4ec6-9608-b246df7a52d8	Central Water Heater	heater	1	2	2000	2200	9	2024-04-28 15:12:17.214	2024-04-28 15:12:17.214
59	4433f3e7c-7b28-4f92-9ace-8fac82209cf7	Light Bulbs	bulb	15	10	50	70	9	2024-04-28 15:14:55.147	2024-04-28 15:14:55.147
60	5d76bb2b1b-c06e-4de4-94b5-e6ee62657eed	Microwave	microwave	1	1	1200	1400	9	2024-04-28 15:16:28.074	2024-04-28 15:16:28.074
61	68a4ef88-2ddc-481d-aa5f-7102a759580c	Washing Machine (Big Size)	washer	1	1	1000	1200	9	2024-04-28 15:17:49.52	2024-04-28 15:17:49.52
62	714a62320-7120-4618-ad13-e8549b5fd70d	Standing Refrigerator (Medium Size)	fridge	1	10	200	250	9	2024-04-28 15:19:11.8	2024-04-28 15:19:34.738
63	1525071bb6-19380-4473-b720-d4b80fb6ff52	Air Conditioner 3HP (dual inverter)	ac	1	4	2200	2600	10	2024-04-28 14:44:25.785	2024-04-28 14:51:52.087
64	24cb1e3b2b-29c88-40b1-96b6-8ad06f4b091a	Air Conditioner 1.5HP (Single inverter)	ac	1	4	1170	1400	10	2024-04-28 14:54:06.988	2024-04-28 14:54:06.988
65	31002727885-32bfc-4ec6-9608-b246df7a52d8	Central Water Heater	heater	1	2	2000	2200	10	2024-04-28 15:12:17.214	2024-04-28 15:12:17.214
66	4433f3e7c-47b28-4f92-9ace-8fac82209cf7	Light Bulbs	bulb	15	10	50	70	10	2024-04-28 15:14:55.147	2024-04-28 15:14:55.147
67	5d76bb2b1b-5c06e-4de4-94b5-e6ee62657eed	Microwave	microwave	1	1	1200	1400	10	2024-04-28 15:16:28.074	2024-04-28 15:16:28.074
68	68a4ef88-26ddc-481d-aa5f-7102a759580c	Washing Machine (Big Size)	washer	1	1	1000	1200	10	2024-04-28 15:17:49.52	2024-04-28 15:17:49.52
69	714a62320-77120-4618-ad13-e8549b5fd70d	Standing Refrigerator (Medium Size)	fridge	1	10	200	250	10	2024-04-28 15:19:11.8	2024-04-28 15:19:34.738
70	1525071bb6-119380-4473-b720-d4b80fb6ff52	Air Conditioner 3HP (dual inverter)	ac	1	4	2200	2600	11	2024-04-28 14:44:25.785	2024-04-28 14:51:52.087
71	24cb1e3b2b-229c88-40b1-96b6-8ad06f4b091a	Air Conditioner 1.5HP (Single inverter)	ac	1	4	1170	1400	11	2024-04-28 14:54:06.988	2024-04-28 14:54:06.988
72	31002727885-332bfc-4ec6-9608-b246df7a52d8	Central Water Heater	heater	1	2	2000	2200	10	2024-04-28 15:12:17.214	2024-04-28 15:12:17.214
73	4433f3e7c-474b28-4f92-9ace-8fac82209cf7	Light Bulbs	bulb	15	10	50	70	11	2024-04-28 15:14:55.147	2024-04-28 15:14:55.147
74	5d76bb2b1b-5c406e-4de4-94b5-e6ee62657eed	Microwave	microwave	1	1	1200	1400	11	2024-04-28 15:16:28.074	2024-04-28 15:16:28.074
75	68a4ef88-266ddc-481d-aa5f-7102a759580c	Washing Machine (Big Size)	washer	1	1	1000	1200	11	2024-04-28 15:17:49.52	2024-04-28 15:17:49.52
76	714a62320-767120-4618-ad13-e8549b5fd70d	Standing Refrigerator (Medium Size)	fridge	1	10	200	250	11	2024-04-28 15:19:11.8	2024-04-28 15:19:34.738
77	15250bb6-119380-4473-b720-d4b80fb6ff52	Air Conditioner 3HP (dual inverter)	ac	1	4	2200	2600	12	2024-04-28 14:44:25.785	2024-04-28 14:51:52.087
78	24cb1eb2b-29c88-40b1-96b6-8ad06f4b091a	Air Conditioner 1.5HP (Single inverter)	ac	1	4	1170	1400	12	2024-04-28 14:54:06.988	2024-04-28 14:54:06.988
79	310022785-332bfc-4ec6-9608-b246df7a52d8	Central Water Heater	heater	1	2	2000	2200	12	2024-04-28 15:12:17.214	2024-04-28 15:12:17.214
80	44333e7c-474b28-4f92-9ace-8fac82209cf7	Light Bulbs	bulb	15	10	50	70	12	2024-04-28 15:14:55.147	2024-04-28 15:14:55.147
81	5dbb2b1b-5c406e-4de4-94b5-e6ee62657eed	Microwave	microwave	1	1	1200	1400	12	2024-04-28 15:16:28.074	2024-04-28 15:16:28.074
82	68a4f88-266ddc-481d-aa5f-7102a759580c	Washing Machine (Big Size)	washer	1	1	1000	1200	12	2024-04-28 15:17:49.52	2024-04-28 15:17:49.52
83	7162320-767120-4618-ad13-e8549b5fd70d	Standing Refrigerator (Medium Size)	fridge	1	10	200	250	12	2024-04-28 15:19:11.8	2024-04-28 15:19:34.738
84	1250cb6-119380-4473-b720-d4b80fb6ff52	Air Conditioner 3HP (dual inverter)	ac	1	4	2200	2600	13	2024-04-28 14:44:25.785	2024-04-28 14:51:52.087
85	24bb1eb2b-29c88-40b1-96b6-8ad06f4b091a	Air Conditioner 1.5HP (Single inverter)	ac	1	4	1170	1400	13	2024-04-28 14:54:06.988	2024-04-28 14:54:06.988
86	311022785-332bfc-4ec6-9608-b246df7a52d8	Central Water Heater	heater	1	2	2000	2200	13	2024-04-28 15:12:17.214	2024-04-28 15:12:17.214
87	44r33e7c-474b28-4f92-9ace-8fac82209cf7	Light Bulbs	bulb	15	10	50	70	13	2024-04-28 15:14:55.147	2024-04-28 15:14:55.147
88	5dbtb2b1b-5c406e-4de4-94b5-e6ee62657eed	Microwave	microwave	1	1	1200	1400	13	2024-04-28 15:16:28.074	2024-04-28 15:16:28.074
89	68ay4f88-266ddc-481d-aa5f-7102a759580c	Washing Machine (Big Size)	washer	1	1	1000	1200	13	2024-04-28 15:17:49.52	2024-04-28 15:17:49.52
90	716y2320-767120-4618-ad13-e8549b5fd70d	Standing Refrigerator (Medium Size)	fridge	1	10	200	250	13	2024-04-28 15:19:11.8	2024-04-28 15:19:34.738
91	34aea547-4b5d-4147-993b-8a9a4f5c36dd	ac	ac	5	5	3	1400	19	2024-06-23 13:57:34.751	2024-06-23 13:57:43.271
108	fc7ca13b-a7a3-40c0-9b03-4dddaa09b6b6	airfryer	airfryer	1	10	120	1700	27	2024-06-23 19:30:48.168	2024-06-23 19:30:48.168
92	ffc049d0-80c9-492d-983e-c4097701515c	microwave	microwave	2	5	200	1400	21	2024-06-23 16:58:27.015	2024-06-23 17:02:20.793
93	58c379df-9144-4e5c-97dd-51bc59e4d410	kettle	kettle	4	32	32	2200	21	2024-06-23 17:03:15.077	2024-06-23 17:03:15.077
94	a83ea016-373f-44d6-b30c-b410e56b87f4	airfryer	airfryer	10	100	50	1700	24	2024-06-23 17:05:25.047	2024-06-23 17:05:56.946
95	c85afb03-3578-4cee-bef9-62500658806b	bulb	bulb	10	20	20	2200	25	2024-06-23 17:07:32.967	2024-06-23 17:07:32.967
106	952943e4-d499-4bd8-b37d-ed42d6cb1c16	ac	ac	2	15	200	2600	27	2024-06-23 19:28:16.346	2024-06-23 19:32:22.484
109	25ce943d-6884-48d9-9b73-340c922c9c83	kettle	kettle	2	20	20	2200	28	2024-06-23 20:09:54.265	2024-06-23 20:21:50.171
105	5969a483-641b-49da-96f7-d4b0e04725e0	kettle	kettle	1	20	30	2200	27	2024-06-23 18:59:55.696	2024-06-23 19:29:38.676
107	8cf5c919-0943-45b5-aff4-26a34883d9b3	bulb	bulb	5	20	10	2200	27	2024-06-23 19:30:10.173	2024-06-23 19:30:10.173
111	1a13eede-f47e-44de-bf90-9ebca10325af	microwave	microwave	1	30	200	1400	32	2024-06-23 21:42:55.316	2024-06-23 21:42:55.316
114	3638986c-ed5b-4098-a637-e8d97e106ecc	ac	ac	10	20	2800	2800	34	2024-06-30 04:36:39.464	2024-06-30 04:36:39.464
115	f76a22ab-8e97-4092-999d-96ae98c7fb29	ac	ac	2	10	2650	2650	35	2024-07-01 17:50:05.45	2024-07-01 17:50:05.45
116	d40992bf-449c-4c41-a187-e55d1d83b7a2	ac	ac	2	4	2650	2650	36	2024-07-01 18:35:54.695	2024-07-01 18:35:54.695
117	fbffa2d6-50a9-43f5-9817-88d75acbb793	ac	ac	2	2	1400	1400	40	2024-07-01 18:53:28.684	2024-07-01 18:53:28.684
118	be05e133-eb66-4813-a832-7c93f3506685	ac	ac	2	2	1400	1400	42	2024-07-01 19:30:32.215	2024-07-01 19:30:32.215
119	4db9bc7a-bd1d-405f-8810-910ca3866945	kettle	kettle	2	20	2200	2200	43	2024-07-06 08:13:10.691	2024-07-06 08:13:10.691
121	ecac615d-495e-47bd-bebb-c140b457255f	ac	ac	1	20	2650	2650	44	2024-07-06 08:20:52.298	2024-07-06 08:20:52.298
123	41e557aa-c2ad-422a-9e55-fc4c89b981c1	freezer	freezer	2	12	280	280	2	2024-07-10 11:09:57.166	2024-07-10 11:09:57.166
120	d05f59da-3ec1-49de-aea6-9c8888749714	ac	ac	2	10	2000	2000	43	2024-07-06 08:13:33.139	2024-07-08 21:03:24.99
124	0cef694d-e5b4-4cbb-a385-89cc26e9f08a	freezer	fritz	1	12	200	10	15	2024-07-10 11:12:01.936	2024-07-10 11:12:01.936
125	130e3660-8394-4e7e-8dcf-c7c03b69e289	freezer	fritz	1	12	200	10	16	2024-07-10 11:12:56.374	2024-07-10 11:12:56.374
170	26068c0e-9213-4c93-a28a-47ce11d597cf	Microwave	microwave	1	1	1400	1400	64	2024-07-31 22:44:20.914	2024-07-31 22:44:20.914
126	43837c4e-efc1-4352-8d38-ce5597c354aa	ac	ac	3	12	2000	2000	32	2024-07-10 11:15:53.43	2024-07-10 11:24:53.475
128	5cf6b3b3-1571-4d4f-8a72-7d99972090f7	freezer	freezer	2	12	400	400	32	2024-07-10 11:26:05.554	2024-07-10 11:26:05.554
129	52e7b00d-5341-4dc7-8235-e624867640f5	freezer	freezer	1	12	200	10	17	2024-07-10 11:33:33.627	2024-07-10 11:33:33.627
131	b16b9e66-2f6d-4a10-9f8d-ec0ad4c4f130	freezer	freezer	2	12	400	400	46	2024-07-10 11:41:07.947	2024-07-10 11:41:07.947
130	411d8935-a1e7-4dc0-8491-43618a6872ac	fridge	fridge	2	12	500	500	46	2024-07-10 11:38:05.256	2024-07-10 11:41:47.29
132	ddf0f067-60fe-4e6e-8b44-3ea05cdbc9aa	fridge	fridge	2	12	180	180	50	2024-07-10 12:22:17.741	2024-07-10 12:22:17.741
133	d52e701d-ceb7-4888-a95d-ed065c066519	freezer	freezer	3	12	280	280	52	2024-07-10 12:31:37.923	2024-07-10 12:31:37.923
103	4d66fd9d-ef46-4ccc-a555-7c093ed97016	ac	ac	2	13	850	850	26	2024-06-23 18:54:06.322	2024-07-10 12:42:00.969
134	db07de47-05b7-4302-8645-e333fefd7843	ac	ac	2	12	2350	2350	21	2024-07-10 12:45:58.777	2024-07-10 12:45:58.777
171	243f31bd-aa1a-4bf2-95e9-1da2bc160900	TV 50”	tv	1	12	235	235	64	2024-07-31 22:45:27.267	2024-07-31 22:45:27.267
135	3a89a097-965d-4236-ae0d-f04b51bbe738	ac	ac	2	12	2600	2600	52	2024-07-10 14:07:17.444	2024-07-10 14:23:03.154
136	735d4b17-6069-4193-96bc-9c06609cdfc6	Standing Refrigerator (Big Size)	fridge	2	21	500	500	52	2024-07-11 11:41:08.561	2024-07-11 11:41:08.561
137	6b00c355-3592-4c81-a926-df96fb4b65fc	Air Conditioner 3HP (dual inverter)	ac	3	12	2600	2600	52	2024-07-11 11:44:20.048	2024-07-11 11:44:20.048
138	a17064b3-4eca-4200-a704-cad425d73562	TV 92”	tv	3	17	440	440	52	2024-07-11 11:44:52.664	2024-07-11 11:44:52.664
139	e6faf042-a06e-436e-b06d-840347d3cf19	TV 92	tv	3	10	440	440	52	2024-07-11 12:00:09.21	2024-07-11 12:00:09.21
140	3ff06722-c5a2-4d14-b2b3-d77d69806611	Central Water Heater	heater	2	12	2200	2200	52	2024-07-11 12:06:25.216	2024-07-11 12:06:25.216
141	0d9f6a4c-906d-46e3-a88d-126a533d2355	Decoder	decoder	1	4	25	25	52	2024-07-11 12:10:25.302	2024-07-11 12:10:25.302
142	1cf77bde-cf8a-4bcc-a7a1-5ef3ce08c642	Deep freezer (Big Size)	freezer	2	12	400	400	18	2024-07-11 12:11:51.383	2024-07-11 12:11:51.383
143	63834e46-5317-4cea-b33b-86cfc72d61b9	Microwave	microwave	1	3	1400	1400	40	2024-07-11 12:16:00.902	2024-07-11 12:16:00.902
144	fa2e9e6c-94e7-43b4-8351-a5354d45bb1e	Air Fryer	airfryer	2	12	1700	1700	20	2024-07-11 12:23:35.892	2024-07-11 12:23:35.892
145	72ef222e-3c00-4f2a-805c-ea41703da2d9	Ceiling Fan	fan	1	2	75	75	20	2024-07-11 12:26:20.092	2024-07-11 12:26:20.092
146	56d6ebf8-c2fd-4d62-b1e1-0dc05656abd9	Blender	blender	2	1	850	850	41	2024-07-11 12:28:44.554	2024-07-11 12:28:44.554
147	347e40fa-ce21-489e-9cfb-88c287c0b197	Deep freezer (Small Size)	freezer	1	2	190	190	41	2024-07-11 12:29:25.76	2024-07-11 12:29:25.76
149	9ef9cf87-29c1-40b7-bf4f-774b83b24925	Cake Mixer	mixer	4	23	310	310	3	2024-07-13 10:53:01.16	2024-07-13 10:53:18.169
150	88044d5e-5e52-43ba-97f0-525e59ad3d41	Air Conditioner 3HP (Single inverter)	ac	12	5	2650	2650	18	2024-07-13 15:21:06.803	2024-07-13 15:21:16.034
151	a822c045-3c9a-4959-b2bb-06bc629e54d4	Microwave	microwave	2	12	1400	1400	18	2024-07-13 22:33:56.109	2024-07-13 22:33:56.109
153	238e7cfd-c990-4796-ac5a-926df7b9bba2	Cake Mixer	mixer	3	12	310	310	32	2024-07-16 21:33:39.192	2024-07-16 21:33:39.192
154	215cfcae-ceba-41b0-8f70-7781168d16e5	Ceiling Fan	fan	12	13	75	75	32	2024-07-16 21:33:58.09	2024-07-16 21:33:58.09
155	d397bb7f-f5f7-4f53-b6fd-bea184628272	Air Conditioner 3HP (dual inverter)	ac	12	18	2600	2600	32	2024-07-16 21:34:17.362	2024-07-16 21:34:17.362
156	1672f464-9dd7-4ed4-9438-94c1fcae4387	Standing Refrigerator (Big Size)	fridge	15	23	500	500	32	2024-07-16 21:34:36.826	2024-07-16 21:34:36.826
157	40800fec-07ed-40fe-b8ca-4a80204c5bf0	Air Conditioner 3HP (Single inverter)	ac	2	22	2650	2650	32	2024-07-16 21:34:48.954	2024-07-16 21:34:48.954
148	c5631c04-2989-48e7-9de4-fcb8bb7017b6	Air Conditioner 3HP (Single inverter)	ac	2	12	2650	2650	3	2024-07-11 12:43:54.963	2024-07-17 21:08:47.302
159	bedec620-30d8-4e12-a2c5-f2a20d88a479	Air Conditioner 1HP (dual inverter)	ac	3	12	800	800	3	2024-07-17 21:09:24.03	2024-07-17 21:09:24.03
160	88985816-3bd5-4594-ac32-40e2b9d12028	Air Conditioner 3HP (Single inverter)	ac	2	12	2650	2650	19	2024-07-17 21:36:07.356	2024-07-17 21:36:07.356
161	5053c3ed-6ad2-4368-a16d-cf18d0b1cd5e	Air Conditioner 1.5HP (dual inverter)	ac	12	3	1350	1350	19	2024-07-17 21:37:13.669	2024-07-17 21:37:13.669
162	3c16ea36-aba2-45fb-9299-b66b61bf0fdc	Air Conditioner 3HP (dual inverter)	ac	12	3	2600	2600	19	2024-07-17 21:38:28.287	2024-07-17 21:38:28.287
164	ba0bc79b-0294-4a0f-b937-169a6abaed57	Air Conditioner 3HP (dual inverter)	ac	2	12	2600	2600	54	2024-07-18 21:26:26.881	2024-07-18 21:26:26.881
165	e32005a4-973d-4099-99b3-9e32de86787e	Air Conditioner 1.5HP (dual inverter)	ac	2	12	1350	1350	56	2024-07-19 20:03:39.199	2024-07-19 20:03:39.199
166	5903b00a-5fcd-40a5-93bc-2db09bbad4b4	Air Conditioner 2HP (Non- inverter)	ac	2	12	2600	2600	58	2024-07-19 20:07:34.117	2024-07-19 20:07:34.117
167	d6a58822-7a1c-495d-af05-c73bac53ca23	Air Conditioner 3HP (Non- inverter)	ac	1	15	2800	2800	60	2024-07-21 20:08:25.995	2024-07-21 20:08:25.995
168	d32116bd-0d03-4c6d-81a5-91165e9350ea	Standing Refrigerator (Medium Size)	fridge	2	14	300	300	60	2024-07-21 20:10:29.631	2024-07-21 20:10:29.631
169	e8a7694d-dfea-48dd-9568-61b3d0200511	Air Conditioner 1.5HP (Single inverter)	ac	10	10	1400	1400	64	2024-07-31 22:43:35.539	2024-07-31 22:43:35.539
172	608396d6-26dd-4a2e-8848-5fa3c19bb68f	Light Bulbs	bulb	12	16	2200	2200	64	2024-07-31 22:46:34.193	2024-07-31 22:46:34.193
173	79b346fa-21fc-4e3f-9639-9443298c5602	Air Conditioner 2HP (dual inverter)	ac	5	5	2000	2000	66	2024-07-31 22:56:12.24	2024-07-31 22:56:12.24
174	4d1e6c3e-f263-4ede-b148-33e3b0e34b47	TV 55”	tv	5	12	295	295	66	2024-07-31 22:56:43.105	2024-07-31 22:56:43.105
175	0c928644-8873-4d22-aa78-be2e4d2c4f76	Washing Machine (Small Size)	washer	1	2	2200	2200	68	2024-11-30 17:57:01.379	2024-11-30 17:57:01.379
176	002b2a55-efe3-4d56-8f15-baf82e798f4b	Air Conditioner 1.5HP (dual inverter)	ac	1	5	1350	1350	68	2024-11-30 17:57:36.634	2024-11-30 17:57:36.634
177	e4d38f30-5fea-4754-9975-083dcce9b81b	Air Fryer	airfryer	1	1	1700	1700	68	2024-11-30 17:57:55.83	2024-11-30 17:57:55.83
178	b386a94c-94e8-4b2d-a7b0-564aa167cfd0	Standing Refrigerator (Big Size)	fridge	1	24	500	500	68	2024-11-30 17:58:24.641	2024-11-30 17:58:24.641
179	797f52d3-28bc-4f7d-b63f-21e88312852e	Air Conditioner 3HP (dual inverter)	ac	1	5	2600	2600	70	2025-05-12 12:52:34.333	2025-05-12 12:52:34.333
180	bdc66b1b-aa3c-46da-9171-dee0a02ba64b	Deep freezer (Medium Size)	freezer	2	18	280	280	70	2025-05-12 12:53:01.516	2025-05-12 12:53:01.516
181	765cf2e5-3bdf-4870-9ee7-ffe58b05ec3f	Standing Refrigerator (Big Size)	fridge	10	20	500	500	70	2025-05-12 12:53:35.06	2025-05-12 12:53:35.06
182	22074133-7e2a-485c-b4ba-066c4a7534ed	Standing Fan (Mordern Type)	fan	3	15	80	80	70	2025-05-12 12:54:04.055	2025-05-12 12:54:04.055
183	7ae484cf-16e0-45f2-8331-bc4dbf479111	TV 92”	tv	1	10	440	440	70	2025-05-12 12:54:36.449	2025-05-12 12:54:36.449
\.


--
-- Data for Name: AssetLoan; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."AssetLoan" (id, asset_request_id, repayment_start_date, repayment_end_date, duration, monthly_amount, next_amount_due, next_due_date, interest_rate, total_amount, amount_paid, remaining_balance, status, user_id, "createdAt", "updatedAt", uuid) FROM stdin;
4	4	2024-02-19 00:15:30.698	2026-02-19 00:15:30.698	24	1064109.375	1064109.375	2024-06-19 00:15:30.698	20	28376250	6029953.125	22346296.875	pending	14	2024-04-29 00:15:30.731	2024-04-29 21:40:13.221	30235032-e5c7-451f-b3d1-d701c4617d6d32
3	3	2024-02-19 00:14:54.671	2026-02-19 00:14:54.671	24	1064109.375	1064109.375	2024-06-19 00:14:54.671	20	28376250	6029953.125	22346296.875	pending	15	2024-04-29 00:14:54.701	2024-04-29 21:44:40.512	30235032-e5c7-451f-b3d1-d701c4617d6d7
2	2	2024-02-19 00:14:30.728	2026-02-19 00:14:30.728	24	1064109.375	1064109.375	2024-06-19 00:14:30.728	20	28376250	6029953.125	22346296.875	pending	26	2024-04-29 00:14:30.756	2024-04-29 00:14:30.756	30235032-e5c7-451f-b3d1-d701c4617d677
1	1	2024-02-19 00:10:40.955	2026-02-19 00:10:40.955	24	1064109.375	1064109.375	2024-06-19 00:10:40.955	20	28376250	6029953.125	22346296.875	pending	27	2024-04-29 00:10:40.975	2024-04-29 00:10:40.975	30235032-e5c7-451f-b3d1-d701c4617d32d
5	5	2024-02-19 00:15:30.698	2026-02-19 00:15:30.698	24	1064109.375	1064109.375	2024-06-19 00:15:30.698	20	26462408.45	24510574.19	1951834.26	pending	14	2024-04-29 00:15:30.731	2024-04-29 21:40:13.221	30235032-e5c7-451f-b3d1-d701c4617d5d32
13	14	2024-02-19 00:15:30.698	2026-02-19 00:15:30.698	24	1064109.375	1064109.375	2024-06-19 00:15:30.698	20	26462408.45	24510574.19	1951834.26	pending	42	2024-04-29 00:15:30.731	2024-04-29 21:40:13.221	30235032-e5c7-451f-b3d1-d123401p617d5d32
12	13	2024-02-19 00:15:30.698	2026-02-19 00:15:30.698	24	1064109.375	1064109.375	2024-06-19 00:15:30.698	20	26462408.45	24510574.19	1951834.26	pending	41	2024-04-29 00:15:30.731	2024-04-29 21:40:13.221	30235032-e5c7-451f-b3d1-d701p617d5d32
11	12	2024-02-19 00:15:30.698	2026-02-19 00:15:30.698	24	1064109.375	1064109.375	2024-06-19 00:15:30.698	20	26462408.45	24510574.19	1951834.26	pending	40	2024-04-29 00:15:30.731	2024-04-29 21:40:13.221	30235032-e5c7-451f-b3d1-d701f617d5d32
10	11	2024-02-19 00:15:30.698	2026-02-19 00:15:30.698	24	1064109.375	1064109.375	2024-06-19 00:15:30.698	20	26462408.45	24510574.19	1951834.26	pending	39	2024-04-29 00:15:30.731	2024-04-29 21:40:13.221	30235032-e5c7-451f-b3d1-d701c46o7d5d32
9	10	2024-02-19 00:15:30.698	2026-02-19 00:15:30.698	24	1064109.375	1064109.375	2024-06-19 00:15:30.698	20	26462408.45	24510574.19	1951834.26	pending	38	2024-04-29 00:15:30.731	2024-04-29 21:40:13.221	30235032-e5c7-451f-b3d1-d701c4r17d5d32
8	9	2024-02-19 00:15:30.698	2026-02-19 00:15:30.698	24	1064109.375	1064109.375	2024-06-19 00:15:30.698	20	26462408.45	24510574.19	1951834.26	pending	37	2024-04-29 00:15:30.731	2024-04-29 21:40:13.221	30235032-e5c7-451f-b3d1-d701c4317d5d32
7	8	2024-02-19 00:15:30.698	2026-02-19 00:15:30.698	24	1064109.375	1064109.375	2024-06-19 00:15:30.698	20	26462408.45	24510574.19	1951834.26	pending	36	2024-04-29 00:15:30.731	2024-04-29 21:40:13.221	30235032-e5c7-451f-b3d1-d701c4617d5y32
6	6	2024-02-19 00:15:30.698	2026-02-19 00:15:30.698	24	1064109.375	1064109.375	2024-06-19 00:15:30.698	20	26462408.45	24510574.19	1951834.26	pending	35	2024-04-29 00:15:30.731	2024-04-29 21:40:13.221	30235032-e5c7-451f-b3d1-d701c461745d32
\.


--
-- Data for Name: AssetRequest; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."AssetRequest" (id, product_id, energy_profile_id, payment_plan, total_amount, amount_paid, payment_status, user_id, installation_address, repayment_tenure, preferred_upfront, payment_account_number, payment_bank, payment_account_name, "assetRequestInvoiceFile", request_status, additional_info_status, credit_check_status, deposit_status, installation_status, "createdAt", "updatedAt", uuid) FROM stdin;
4	3	5	lease_to_own	28376250	6029953.125	partial	14	Plot 527, Brick City Estate,Kubwa, Abuja	24	2837625	9344590591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	SENT	APPROVED	PARTIAL	PENDING	2024-04-28 22:41:19.485	2024-04-29 21:40:13.421	30235032-e5c7-451f-b3d1-d701c4617d6d
3	3	4	lease_to_own	28376250	6029953.125	partial	15	Plot 527, Brick City Estate,Kubwa, Abuja	24	2837625	9344610591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	SENT	APPROVED	PARTIAL	PENDING	2024-04-28 22:41:18.454	2024-04-29 21:44:40.586	30235032-e5c7-451f-b3d1-d701c4617d6c
2	3	3	lease_to_own	28376250	2837625	partial	26	Plot 527, Brick City Estate,Kubwa, Abuja	24	2837625	9344650591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	SENT	APPROVED	DONE	PENDING	2024-04-28 22:41:17.017	2024-04-29 00:14:30.729	30235032-e5c7-451f-b3d1-d701c4617d6b
5	3	5	outright_buy	28376250	28376250	completed	26	Plot 527, Brick City Estate,Kubwa, Abuja	24	2837625	9344520591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	SENT	DECLINED	DONE	PENDING	2024-04-28 22:41:19.485	2024-06-13 16:15:12.018	30235032-e5c7-451f-b3d1-d701c4617d22d
26	4	19	outright_buy	20570000	\N	pending	27	Lagos	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-15 12:21:21.922	2024-07-15 12:21:22.292	4d93dcbc-5765-42df-a3f0-c3c9aaa040b1
1	3	1	lease_to_own	28376250	2837625	partial	27	Epe	24	2837625	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	SENT	APPROVED	DONE	PENDING	2024-04-28 22:37:32.979	2024-07-08 20:57:01.401	30235032-e5c7-451f-b3d1-d701c4617d6a
8	3	7	lease_to_own	14307959.25	14307959.25	completed	36	Suite 410 Nawa Complex Jahi, Abuja	24	2837625	9344590591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	SENT	APPROVED	DONE	DONE	2024-04-28 22:41:19.485	2024-04-29 21:40:13.421	30235032-1e5c7-451f-b3d1-d701c4617d6d7
9	3	8	lease_to_own	12400000	12400000	completed	37	India Close, Phase 3, Efab Metropolis Estate, Karsana	24	2837625	9344590591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	SENT	APPROVED	DONE	DONE	2024-04-28 22:41:19.485	2024-04-29 21:40:13.421	30235032-2e5c7-451f-b3d1-d701c4617d6d7
10	3	9	lease_to_own	12400000	12400000	completed	38	18 Isa Khalid crescent, Marcus Poli Estate Gwarinpa Abuja\n	24	2837625	9344590591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	SENT	APPROVED	DONE	DONE	2024-04-28 22:41:19.485	2024-04-29 21:40:13.421	30235032-3e5c7-451f-b3d1-d701c4617d6d7
12	4	11	lease_to_own	20056862.5	20056862.5	completed	40	Kebbi State	24	2837625	9344590591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	SENT	APPROVED	DONE	DONE	2024-04-28 22:41:19.485	2024-04-29 21:40:13.421	30235032-5e5c7-451f-b3d1-d701c4617d6d7
11	4	10	lease_to_own	3627236.9	3627236.9	completed	39	Plot 721, Tai D Ladeji Crescent, Mabushi, Abuja	24	2837625	9344590591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	SENT	APPROVED	DONE	DONE	2024-04-28 22:41:19.485	2024-04-29 21:40:13.421	30235032-4e5c7-451f-b3d1-d701c4617d6d7
27	4	19	outright_buy	20570000	\N	pending	27	Lagos	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-15 12:23:22.002	2024-07-15 12:23:22.279	782d7b10-0abf-45d0-b9fb-2cd0bd8f0e74
14	6	13	lease_to_own	26462408.46	24510574.19	completed	42	Kano State	24	2837625	9344590591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	SENT	APPROVED	DONE	DONE	2024-04-28 22:41:19.485	2024-04-29 21:40:13.421	30235032-7e5c7-451f-b3d1-d701c4617d6d7
6	3	6	lease_to_own	26462408.46	26462408.46	completed	35	Suite 409 Nawa Complex Jahi, Abuja	24	2837625	9344590591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	SENT	APPROVED	DONE	DONE	2024-04-28 22:41:19.485	2024-06-23 20:20:07.412	30235032-e5c7-451f-b3d1-d701c4617d6d7
13	8	12	lease_to_own	256511	256511	completed	41	 Rainbow Estate, Lugbe	24	2837625	9344590591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	SENT	APPROVED	DONE	DONE	2024-04-28 22:41:19.485	2024-04-29 21:40:13.421	30235032-6e5c7-451f-b3d1-d701c4617d6d7
16	8	43	outright_buy	20520000	\N	pending	27	Adelani House, Ikeja	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-06 08:15:17.483	2024-07-06 08:15:19.086	9e24d68f-d844-4dc3-a865-5b6f9d7c9788
17	4	26	lease_to_own	20000000	\N	pending	27	\N	7	4982004	\N	\N	\N	\N	SENT	SENT	PENDING	\N	\N	2024-07-15 09:52:10.264	2024-07-15 09:52:10.264	9f5500a4-29d2-4871-b21c-a3b4c8129184
18	4	26	lease_to_own	20000000	\N	pending	27	\N	7	12637495	\N	\N	\N	\N	SENT	SENT	PENDING	\N	\N	2024-07-15 10:23:08.137	2024-07-15 10:23:08.137	75221466-9bdb-49e5-9a04-e7909352aef4
19	3	26	outright_buy	20570000	\N	pending	27	Epe	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-15 11:30:27.086	2024-07-15 11:30:27.47	c7c6f725-caa7-4d25-97d3-5abdf1966898
20	3	26	outright_buy	20570000	\N	pending	27	Epe	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-15 11:40:09.723	2024-07-15 11:40:10.127	62fc8d22-8540-4614-86b8-ae96edd7076d
21	4	3	outright_buy	20570000	\N	pending	27	Epe	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-15 11:42:50.491	2024-07-15 11:42:50.823	368f198b-b6b5-4b74-9ef1-f6fb5e7be0d2
22	4	3	outright_buy	20570000	\N	pending	27	Epe	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-15 11:43:27.677	2024-07-15 11:43:28.01	eec50992-ac14-4cd5-a0c1-db7f55408894
23	4	26	outright_buy	20570000	\N	pending	27	Somewhere on eart	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-15 11:46:51.432	2024-07-15 11:46:51.77	1d388c90-9412-4eb7-a95c-0140dc7b0c0c
24	4	19	outright_buy	20570000	\N	pending	27	hh	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-15 12:19:33.403	2024-07-15 12:19:34.157	5a836137-47ae-4838-93e6-2dc6a5ec4878
25	4	19	outright_buy	20570000	\N	pending	27	hh	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-15 12:20:34.055	2024-07-15 12:20:34.358	bb594424-3a68-4585-a51f-3c25de024868
28	4	42	outright_buy	20570000	\N	pending	27	Ghana	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-15 12:25:20.276	2024-07-15 12:25:20.615	021229e1-4437-4eea-84f8-d4b70317578e
29	4	42	outright_buy	20570000	\N	pending	27	Ghana	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-15 12:25:44.324	2024-07-15 12:25:44.637	fa8b3c17-14d0-4131-9403-64772428a812
30	4	23	outright_buy	20570000	\N	pending	27	Fam	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-15 12:27:49.945	2024-07-15 12:27:50.568	067294c1-29d2-43e2-85b8-21a914d376a3
31	4	23	outright_buy	20570000	\N	pending	27	Fam	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-15 12:39:54.846	2024-07-15 12:39:55.4	3d3cf4bb-3bf5-4428-bd81-02bf1a27c84f
32	3	29	lease_to_own	20000000	\N	pending	27	\N	6	2000000	\N	\N	\N	\N	SENT	SENT	PENDING	\N	\N	2024-07-15 13:46:24.308	2024-07-15 13:46:24.308	9acc786b-43c3-49a2-8742-45c02d4945df
33	4	15	lease_to_own	20000000	\N	pending	27	\N	6	2000000	\N	\N	\N	\N	SENT	SENT	PENDING	\N	\N	2024-07-15 14:13:43.374	2024-07-15 14:13:43.374	11204777-7d34-4272-a0f7-02ef750e224a
34	4	26	outright_buy	20570000	\N	pending	27	Epe	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-15 15:14:33.388	2024-07-15 15:14:33.765	0e241ddd-55bc-472e-8b31-629b804c5308
35	4	26	outright_buy	20570000	\N	pending	27	Epe	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-15 15:14:48.823	2024-07-15 15:14:49.172	ad0ab090-9d15-4938-bc9c-547bcef21d58
36	4	26	outright_buy	20570000	\N	pending	27	Epe	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-15 15:29:12.323	2024-07-15 15:29:12.676	02408f0a-5542-4e7e-8c0b-617a1e3307f1
37	4	26	outright_buy	20570000	\N	pending	27	Epe	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-15 15:29:20.498	2024-07-15 15:29:20.842	5aa0d608-36f1-4660-9b7a-4a1cc94cf517
38	4	26	outright_buy	20570000	\N	pending	27	Epe	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-15 15:29:49.156	2024-07-15 15:29:49.482	80f2e772-221e-4df0-952a-dba8bbf1c427
39	4	22	outright_buy	20570000	\N	pending	27	Lagos	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-15 16:45:07.254	2024-07-15 16:45:07.605	e306a5b0-d67b-4fc9-8869-646b6d298731
40	4	22	outright_buy	20570000	\N	pending	27	Lagos	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-15 16:47:09.293	2024-07-15 16:47:09.613	6511824a-9386-4bd4-948d-38e286737355
15	3	36	outright_buy	20520000	10000000	partial	27	Ikeja =	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	PARTIAL	\N	2024-07-01 18:36:29.539	2024-07-20 10:23:52.79	2252592b-a7ac-436a-9842-a0409ababfb6
41	4	22	outright_buy	20570000	\N	pending	27	Lagos	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-15 16:49:29.66	2024-07-15 16:49:29.989	7db4152b-e5ef-4127-90fb-72c1195a2f21
42	4	22	outright_buy	20570000	\N	pending	27	Lagos	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-15 16:55:27.998	2024-07-15 16:55:28.377	3234b84b-1b41-425e-80f5-3ac650ed6f61
43	4	22	lease_to_own	20000000	\N	pending	27	\N	6	5570529	\N	\N	\N	\N	SENT	SENT	PENDING	\N	\N	2024-07-15 16:57:04.369	2024-07-15 16:57:04.369	355a906b-ae92-45a3-808e-1c9bf7e4daa3
44	4	22	lease_to_own	20000000	\N	pending	27	\N	6	5570529	\N	\N	\N	\N	SENT	SENT	PENDING	\N	\N	2024-07-15 16:59:09.512	2024-07-15 16:59:09.512	ac2fba88-1a8d-49e0-a156-e7fe04da80a8
45	4	26	lease_to_own	20000000	\N	pending	27	\N	7	4393478	\N	\N	\N	\N	SENT	SENT	PENDING	\N	\N	2024-07-15 22:09:49.944	2024-07-15 22:09:49.944	3dd56a5a-ec92-4f33-a3ea-5aed4e234cbd
46	3	32	lease_to_own	20000000	\N	pending	27	\N	8	7173058	\N	\N	\N	\N	SENT	SENT	PENDING	\N	\N	2024-07-16 21:37:03.086	2024-07-16 21:37:03.086	a40ea798-971e-4e69-b153-5a5c81709ab4
47	4	22	lease_to_own	20000000	\N	pending	27	\N	9	6552000	\N	\N	\N	\N	SENT	SENT	PENDING	\N	\N	2024-07-18 16:01:41.374	2024-07-18 16:01:41.374	a24e3e77-2d36-4577-85e1-625bf9d3bf17
48	3	26	lease_to_own	20000000	\N	pending	27	\N	7	2520000	\N	\N	\N	\N	SENT	SENT	PENDING	\N	\N	2024-07-18 20:24:12.024	2024-07-18 20:24:12.024	4f1b75a7-4c49-466e-acf0-da659d0db62e
49	4	54	lease_to_own	20000000	\N	pending	27	\N	7	14587880	\N	\N	\N	\N	SENT	SENT	PENDING	\N	\N	2024-07-18 21:27:17.542	2024-07-18 21:27:17.542	c63a61c8-468c-4632-b8f0-2f435c5e533d
50	4	54	lease_to_own	20000000	\N	pending	27	\N	7	14587880	\N	\N	\N	\N	SENT	SENT	PENDING	\N	\N	2024-07-18 21:27:33.624	2024-07-18 21:27:33.624	d36cfaa9-6c0c-4189-aac4-3f66684dc9c8
51	4	54	lease_to_own	20000000	\N	pending	27	\N	7	14587880	\N	\N	\N	\N	SENT	SENT	PENDING	\N	\N	2024-07-18 21:27:58.695	2024-07-18 21:27:58.695	3dc83206-d028-4d9f-be10-a03a486bd1fc
52	4	54	lease_to_own	20000000	\N	pending	27	\N	7	14587880	\N	\N	\N	\N	SENT	SENT	PENDING	\N	\N	2024-07-18 21:29:35.572	2024-07-18 21:29:35.572	0fcf3d5a-a74c-4b52-bfcd-343d86880c6f
53	4	54	lease_to_own	20000000	\N	pending	27	\N	7	14587880	\N	\N	\N	\N	SENT	SENT	PENDING	\N	\N	2024-07-18 21:29:50.385	2024-07-18 21:29:50.385	45b0db53-add7-4e96-82c2-b7939aa26e4c
54	4	54	lease_to_own	20000000	\N	pending	27	\N	7	14587880	\N	\N	\N	\N	SENT	SENT	PENDING	\N	\N	2024-07-18 21:31:02.31	2024-07-18 21:31:02.31	41700a91-4796-44fb-bedb-8ebb25aa4b46
55	4	26	lease_to_own	20000000	\N	pending	27	\N	7	2520000	\N	\N	\N	\N	SENT	SENT	PENDING	\N	\N	2024-07-18 21:33:14.624	2024-07-18 21:33:14.624	e94a6ac5-71c7-42f7-a989-bd6bd1a5a395
56	4	32	lease_to_own	20000000	\N	pending	27	\N	11	16665764	\N	\N	\N	\N	SENT	SENT	PENDING	\N	\N	2024-07-18 21:41:53.897	2024-07-18 21:41:53.897	18cc96f4-d493-465e-bd62-6dc996097ba0
57	4	54	outright_buy	20570000	\N	pending	27	Epe	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-18 21:45:49.644	2024-07-18 21:45:50.111	cafc8ee7-e6a6-4a90-b51a-5bef327ceb34
58	4	54	outright_buy	20570000	\N	pending	27	Epe	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-18 21:47:01.94	2024-07-18 21:47:02.237	1caac3f7-bd8e-4cdd-858b-bc40108ae626
59	6	26	outright_buy	20570000	\N	pending	27	Epe	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-18 21:48:20.628	2024-07-18 21:48:20.975	0a00f8ad-c84a-4141-9235-3ffb0f3caf07
60	6	26	outright_buy	20570000	\N	pending	27	Epe	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-18 21:48:28.865	2024-07-18 21:48:29.514	70506734-4a0e-4da2-86ad-0d9bcf1228c7
61	6	26	outright_buy	20570000	\N	pending	27	Epe	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-18 21:48:41.732	2024-07-18 21:48:42.056	f26b9803-30ac-452f-bbec-2bfd0cc1fdd5
62	6	26	outright_buy	20570000	\N	pending	27	Epe	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-18 21:49:43.794	2024-07-18 21:49:44.171	d85a0307-ea99-4595-9c1f-fb2214fedc7b
63	6	26	outright_buy	20570000	\N	pending	27	Epe	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-18 21:51:03.328	2024-07-18 21:51:03.679	3956962a-9d91-4e20-9581-2ca39d2a901b
64	6	26	outright_buy	20570000	\N	pending	27	Epe	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-18 21:51:49.143	2024-07-18 21:51:49.467	3cc9ec14-d3f8-4d70-91ea-b4e29f468b9c
65	6	26	outright_buy	20570000	\N	pending	27	Epe	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-18 21:52:45.173	2024-07-18 21:52:45.561	6fb2f509-f59b-41db-95f7-d34a31c23134
66	6	26	outright_buy	20570000	\N	pending	27	Epe	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-18 21:54:05.701	2024-07-18 21:54:06.022	7b1df4c4-613c-4f29-8d2e-df58fe74a9e6
67	4	32	outright_buy	20570000	\N	pending	27	Epe	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-18 22:06:42.954	2024-07-18 22:06:43.315	2484bf22-1a28-4c9e-a724-945ef96dc85d
68	4	26	outright_buy	20570000	\N	pending	27	Epe	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-18 22:21:26.033	2024-07-18 22:21:26.342	9075ee30-aa3b-4903-9a07-d06117223de3
71	4	58	outright_buy	20570000	\N	pending	27	Jos	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-19 20:12:06.913	2024-07-19 20:12:07.308	a75a8ed7-8a67-46e9-9697-2957a5ada543
79	4	64	lease_to_own	20000000	\N	pending	27	\N	24	2520000	\N	\N	\N	\N	SENT	SENT	PENDING	\N	\N	2024-07-31 22:49:34.901	2024-07-31 22:49:34.901	145febe0-e67c-4128-819c-6ce296941d61
72	4	43	outright_buy	20570000	20570000	completed	27	Epe	\N	\N	9345690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	DONE	PENDING	2024-07-19 20:22:23.467	2024-07-20 11:16:19.153	0f09859a-4c09-48cc-a9dc-5e77a3c13858
74	4	60	lease_to_own	20000000	\N	pending	27	\N	8	2520000	\N	\N	\N	\N	SENT	SENT	PENDING	\N	\N	2024-07-21 20:16:54.96	2024-07-21 20:16:54.96	7fa06ca2-b4db-4e62-b0b9-1137af323ea9
75	4	60	lease_to_own	20000000	\N	pending	27	\N	8	2520000	\N	\N	\N	\N	SENT	SENT	PENDING	\N	\N	2024-07-21 20:17:08.112	2024-07-21 20:17:08.112	e78491c2-0b57-43d4-96a4-a6ad77f0dff8
70	3	58	lease_to_own	20000000	\N	pending	27	\N	9	10373416	\N	\N	\N	\N	SENT	SENT	APPROVED	\N	\N	2024-07-19 20:10:00.083	2024-07-21 20:22:39.557	60db393f-71b1-45e3-a2ba-bedd8c3e8778
69	3	56	lease_to_own	20000000	\N	pending	27	\N	8	7553991	\N	\N	\N	\N	SENT	SENT	APPROVED	\N	\N	2024-07-19 20:04:23.632	2024-07-21 20:22:49.766	3ef7192a-398e-44cb-99c8-8087adb59975
80	4	66	outright_buy	20570000	\N	pending	27	Abuja	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-31 22:58:04.235	2024-07-31 22:58:04.577	c00d0ca0-5efe-4acb-9ece-cb52cb31a185
76	4	42	outright_buy	20570000	\N	pending	27	Abuja	\N	\N	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	\N	\N	\N	\N	2024-07-21 20:24:28.033	2024-07-21 20:24:28.43	11a3cefd-a42f-4317-9c17-9d7f1de7665b
73	4	56	lease_to_own	20000000	9601547	partial	27	Epe	9	9601547	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	SENT	APPROVED	DONE	PENDING	2024-07-20 11:22:50.401	2024-07-22 11:24:22.101	4b097bc1-03b1-4f52-b056-c8c91a09c862
78	4	26	lease_to_own	20000000	\N	pending	27	\N	9	8847794	\N	\N	\N	\N	SENT	SENT	APPROVED	\N	\N	2024-07-23 14:00:34.093	2024-07-26 14:15:28.151	0136632a-6fe8-4d87-9ef8-cb0d98a617f0
77	4	32	lease_to_own	20000000	\N	pending	27	\N	8	2520000	\N	\N	\N	\N	SENT	SENT	DECLINED	\N	\N	2024-07-23 13:47:16.639	2024-07-26 19:58:12.298	b0ffdecb-3e9e-42b2-9ee6-9b7eabfed897
82	4	22	lease_to_own	20000000	\N	pending	27	\N	6	8433699	\N	\N	\N	\N	SENT	SENT	PENDING	\N	\N	2024-12-13 10:09:19.571	2024-12-13 10:09:19.571	ea0b99fa-dcd8-459b-902a-d06f02f38837
83	6	70	lease_to_own	20000000	\N	pending	57	\N	9	2520000	\N	\N	\N	\N	SENT	SENT	PENDING	\N	\N	2025-05-12 13:00:39.765	2025-05-12 13:00:39.765	a504789e-2639-440e-95fc-12467d8e0ea7
81	3	68	lease_to_own	20000000	\N	pending	27	Ikeja Address	14	11801717	9344690591	Wema Bank	INSTANTENERGY/NSIKAK IE	\N	SENT	SENT	APPROVED	\N	\N	2024-11-30 18:01:52.186	2024-11-30 18:20:37.816	20f6b099-a359-4bf8-9416-804a8d569e08
\.


--
-- Data for Name: Code; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Code" (id, "userId", "adminId", "merchantId", code, type, email_sent_at, sms_sent_at, is_used, used_at, "createdAt", "updatedAt") FROM stdin;
1	2	\N	\N	7193	email	2024-06-08 16:47:25.064	\N	f	\N	2024-06-08 16:47:25.073	2024-06-08 16:47:25.073
2	3	\N	\N	2097	email	2024-06-08 16:47:59.309	\N	f	\N	2024-06-08 16:47:59.311	2024-06-08 16:47:59.311
3	4	\N	\N	1770	email	2024-06-08 16:49:39.24	\N	f	\N	2024-06-08 16:49:39.242	2024-06-08 16:49:39.242
4	5	\N	\N	9261	email	2024-06-08 16:53:35.382	\N	f	\N	2024-06-08 16:53:35.385	2024-06-08 16:53:35.385
5	6	\N	\N	7167	email	2024-06-08 17:10:00.011	\N	f	\N	2024-06-08 17:10:00.02	2024-06-08 17:10:00.02
6	7	\N	\N	4992	email	2024-06-08 17:28:46.311	\N	f	\N	2024-06-08 17:28:46.314	2024-06-08 17:28:46.314
7	8	\N	\N	6544	email	2024-06-08 17:29:40.698	\N	f	\N	2024-06-08 17:29:40.7	2024-06-08 17:29:40.7
8	9	\N	\N	5564	email	2024-06-08 17:31:45.502	\N	f	\N	2024-06-08 17:31:45.506	2024-06-08 17:31:45.506
9	10	\N	\N	3393	email	2024-06-08 17:33:46.208	\N	f	\N	2024-06-08 17:33:46.21	2024-06-08 17:33:46.21
10	11	\N	\N	4783	email	2024-06-08 17:36:31.616	\N	f	\N	2024-06-08 17:36:31.62	2024-06-08 17:36:31.62
11	12	\N	\N	2582	email	2024-06-08 17:37:32.004	\N	f	\N	2024-06-08 17:37:32.006	2024-06-08 17:37:32.006
12	13	\N	\N	3145	email	2024-06-08 17:48:53.825	\N	f	\N	2024-06-08 17:48:53.828	2024-06-08 17:48:53.828
13	16	\N	\N	9909	email	2024-06-08 18:00:41.923	\N	f	\N	2024-06-08 18:00:41.927	2024-06-08 18:00:41.927
14	17	\N	\N	2977	email	2024-06-08 18:04:24.104	\N	f	\N	2024-06-08 18:04:24.106	2024-06-08 18:04:24.106
15	18	\N	\N	2151	email	2024-06-08 18:17:37.471	\N	f	\N	2024-06-08 18:17:37.476	2024-06-08 18:17:37.476
16	19	\N	\N	3789	email	2024-06-08 18:18:30.192	\N	f	\N	2024-06-08 18:18:30.195	2024-06-08 18:18:30.195
17	20	\N	\N	6413	email	2024-06-08 18:19:24.521	\N	f	\N	2024-06-08 18:19:24.524	2024-06-08 18:19:24.524
18	21	\N	\N	7131	email	2024-06-08 18:25:25.739	\N	f	\N	2024-06-08 18:25:25.742	2024-06-08 18:25:25.742
19	22	\N	\N	9506	email	2024-06-08 18:28:52.338	\N	t	2024-06-08 18:29:53.047	2024-06-08 18:28:52.34	2024-06-08 18:29:53.048
20	23	\N	\N	1529	email	2024-06-08 18:46:59.324	\N	t	2024-06-08 18:50:04.219	2024-06-08 18:46:59.326	2024-06-08 18:50:04.22
21	24	\N	\N	5224	email	2024-06-08 18:51:23.468	\N	f	\N	2024-06-08 18:51:23.469	2024-06-08 18:51:23.469
22	25	\N	\N	5067	email	2024-06-08 18:51:58.835	\N	t	2024-06-08 18:52:13.89	2024-06-08 18:51:58.837	2024-06-08 18:52:13.891
23	28	\N	\N	7582	email	2024-06-08 19:02:57.781	\N	t	2024-06-08 19:03:17.517	2024-06-08 19:02:57.784	2024-06-08 19:03:17.518
24	30	\N	\N	4010	email	2024-06-09 17:23:22.411	\N	f	\N	2024-06-09 17:23:22.414	2024-06-09 17:23:22.414
25	31	\N	\N	9945	email	2024-06-09 19:57:37.758	\N	t	2024-06-09 19:58:39.246	2024-06-09 19:57:37.761	2024-06-09 19:58:39.249
26	32	\N	\N	9080	email	2024-06-09 20:02:30.669	\N	f	\N	2024-06-09 20:02:30.671	2024-06-09 20:02:30.671
27	33	\N	\N	9380	email	2024-06-09 20:03:21.768	\N	t	2024-06-09 20:04:09.646	2024-06-09 20:03:21.774	2024-06-09 20:04:09.649
28	43	\N	\N	5204	email	2024-06-19 13:12:34.044	\N	f	\N	2024-06-19 13:12:34.048	2024-06-19 13:12:34.048
29	44	\N	\N	8582	email	2024-06-22 06:56:54.705	\N	f	\N	2024-06-22 06:56:54.711	2024-06-22 06:56:54.711
30	45	\N	\N	7404	email	2024-06-25 17:25:07.231	\N	f	\N	2024-06-25 17:25:07.239	2024-06-25 17:25:07.239
31	46	\N	\N	5463	email	2024-06-28 12:17:42.464	\N	f	\N	2024-06-28 12:17:42.468	2024-06-28 12:17:42.468
32	47	\N	\N	6783	email	2024-06-28 12:29:16.504	\N	f	\N	2024-06-28 12:29:16.51	2024-06-28 12:29:16.51
33	48	\N	\N	8778	email	2024-06-28 13:50:45.588	\N	f	\N	2024-06-28 13:50:45.592	2024-06-28 13:50:45.592
34	\N	\N	2	2397	email	2024-06-29 22:38:05.214	\N	f	2024-06-29 22:37:46.293	2024-06-29 22:37:04.281	2024-06-29 22:38:05.219
35	\N	\N	4	2238	email	2024-06-30 22:39:09.533	\N	t	2024-06-30 22:39:25.917	2024-06-30 22:39:09.54	2024-06-30 22:39:25.918
36	\N	\N	6	2789	email	2024-07-01 11:37:57.797	\N	t	2024-07-01 11:38:25.397	2024-07-01 11:37:57.805	2024-07-01 11:38:25.398
37	\N	\N	7	2483	email	2024-07-01 11:42:20.629	\N	t	2024-07-01 11:42:34.957	2024-07-01 11:42:20.639	2024-07-01 11:42:34.958
38	\N	\N	8	9829	email	2024-07-01 11:46:17.824	\N	t	2024-07-01 11:46:32.432	2024-07-01 11:46:17.826	2024-07-01 11:46:32.433
39	\N	\N	10	2632	email	2024-07-01 19:51:17.52	\N	t	2024-07-01 19:51:46.641	2024-07-01 19:51:17.523	2024-07-01 19:51:46.643
40	\N	\N	12	9321	email	2024-07-04 18:58:05.995	\N	t	2024-07-04 19:03:32.796	2024-07-04 18:58:06.005	2024-07-04 19:03:32.797
41	\N	\N	18	2601	email	2024-07-21 19:48:37.069	\N	t	2024-07-21 19:49:19.536	2024-07-21 19:48:37.073	2024-07-21 19:49:19.537
42	\N	\N	20	8707	email	2024-07-21 20:56:44.069	\N	f	\N	2024-07-21 20:56:44.075	2024-07-21 20:56:44.075
43	49	\N	\N	7964	email	2024-07-22 21:50:54.038	\N	t	2024-07-22 21:58:52.679	2024-07-22 21:50:54.042	2024-07-22 21:58:52.681
44	51	\N	\N	8876	email	2024-07-23 14:54:32.614	\N	t	2024-07-23 14:55:14.803	2024-07-23 14:54:32.618	2024-07-23 14:55:14.804
45	53	\N	\N	3246	email	2024-07-23 17:33:04.284	\N	f	\N	2024-07-23 17:33:04.288	2024-07-23 17:33:04.288
46	54	\N	\N	7650	email	2024-07-24 22:51:48.479	\N	t	2024-07-24 22:54:10.417	2024-07-24 22:51:48.483	2024-07-24 22:54:10.418
47	\N	\N	21	5841	email	2024-10-14 19:09:33.002	\N	t	2024-10-14 19:10:04.975	2024-10-14 19:09:33.005	2024-10-14 19:10:04.977
48	\N	\N	23	9165	email	2024-10-18 15:39:14.614	\N	t	2024-10-18 15:39:54.145	2024-10-18 15:39:14.622	2024-10-18 15:39:54.146
49	\N	\N	25	8512	email	2024-10-19 18:06:03.246	\N	t	2024-10-19 18:06:25.054	2024-10-19 18:00:44.353	2024-10-19 18:06:25.055
50	\N	\N	27	2101	email	2024-10-19 18:25:56.396	\N	t	2024-10-19 18:26:09.537	2024-10-19 18:25:56.4	2024-10-19 18:26:09.538
51	55	\N	\N	8016	email	2024-11-30 18:25:39.461	\N	t	2024-11-30 18:26:12.393	2024-11-30 18:25:39.464	2024-11-30 18:26:12.394
52	57	\N	\N	8581	email	2025-05-12 12:49:49.535	\N	t	2025-05-12 12:50:57.099	2025-05-12 12:49:49.542	2025-05-12 12:50:57.1
53	59	\N	\N	9342	email	2025-05-12 13:08:52.719	\N	f	\N	2025-05-12 13:08:52.729	2025-05-12 13:08:52.729
\.


--
-- Data for Name: EMeter; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."EMeter" (id, meter_number, distributor, type, name, service_code, biller_id, nickname, address, user_id, created_at, updated_at, uuid) FROM stdin;
1	43901777128	Ikeja Electric Plc	grid	OLAYINKA LANRE	PP	8F195A43-78B2-491B-A498-0AAB1088BC3F	Nickname	PLOT 5 BLOCK 9, OMOBOLAJI OGUNRINDE CRESCENT, MAGODO PHASE 2, LAGOS	27	2024-06-09 18:57:47.66	2024-06-09 18:57:47.66	f6ff401c-dfbe-47da-8958-59cc08f59667
2	43901777128	Ikeja Electric Plc	grid	OLAYINKA LANRE	PP	8F195A43-78B2-491B-A498-0AAB1088BC3F	Nickname	PLOT 5 BLOCK 9, OMOBOLAJI OGUNRINDE CRESCENT, MAGODO PHASE 2, LAGOS	27	2024-06-09 18:59:12.5	2024-06-09 18:59:12.5	46b724d9-763e-4e81-aa6b-6c31bc2e8a3d
3	43901777128	Ikeja Electric Plc	grid	OLAYINKA LANRE	PR	8F195A43-78B2-491B-A498-0AAB1088BC3F	Nickname 	PLOT 5 BLOCK 9, OMOBOLAJI OGUNRINDE CRESCENT, MAGODO PHASE 2, LAGOS	33	2024-06-09 20:32:13.991	2024-06-09 20:32:13.991	c764e2d3-6cd4-4a2b-a19d-e04870e19e89
4	43901777128	Ikeja Electric Plc	grid	OLAYINKA LANRE	PP	8F195A43-78B2-491B-A498-0AAB1088BC3F	Nickname	PLOT 5 BLOCK 9, OMOBOLAJI OGUNRINDE CRESCENT, MAGODO PHASE 2, LAGOS	27	2024-06-09 20:45:27.317	2024-06-09 20:45:27.317	787b1161-db0d-4a8c-af9d-bdc3020262ae
5	43901777128	Ikeja Electric Plc	grid	OLAYINKA LANRE	PR	8F195A43-78B2-491B-A498-0AAB1088BC3F	Nickname	PLOT 5 BLOCK 9, OMOBOLAJI OGUNRINDE CRESCENT, MAGODO PHASE 2, LAGOS	27	2024-06-23 14:22:42.878	2024-06-23 14:22:42.878	5c915e11-35a5-460d-8b84-fe0d9dc03bb7
6	43901777128	Ikeja Electric Plc	grid	OLAYINKA LANRE	PR	8F195A43-78B2-491B-A498-0AAB1088BC3F	nickname	PLOT 5 BLOCK 9, OMOBOLAJI OGUNRINDE CRESCENT, MAGODO PHASE 2, LAGOS	27	2024-06-23 21:12:45.43	2024-06-23 21:12:45.43	0dcbdd4f-e795-437f-8ff6-24acc721d0e4
7	02160254468	Abuja Electricity Distribution Company	grid	AKINWUNMI AKOLA .  	MY003	13B5041B-7143-46B1-9A88-F355AD7EA1EC	nickname	PLT NO 117 CAD ZN BO2 DURUMI FLT 5, Und St. Durumi 1	27	2024-06-28 18:21:09.589	2024-06-28 18:21:09.589	2be047d6-2ec1-4416-ad84-cd2b1499b4e6
\.


--
-- Data for Name: EnergyProfile; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."EnergyProfile" (id, uuid, profile_name, address, total_appliance, total_added_watts, average_daily_hours, recommended_system_power, user_id, "createdAt", "updatedAt") FROM stdin;
1	332efe04-7ea5-4d37-bf73-5b27d993010c	Nsikak's Home	Plot 527, Brick City Estate,Kubwa, Abuja	7	7820	4	11.5	26	2024-04-28 14:06:46.655	2024-04-28 15:19:34.821
4	332efe04-7ea5-4d37-bf73-5b27d993710c	Earnest's Home	Plot 1682, Katampe Extension, Abuja.	7	7820	4	11.5	15	2024-04-28 14:06:46.655	2024-04-28 15:19:34.821
5	332efe04-7ea5-4d37-bf73-5b27d943010c	Adesuwa's Home	Plot 304, Off Aso Drive, Kubwa, Abuja.	7	7820	4	11.5	14	2024-04-28 14:06:46.655	2024-04-28 15:19:34.821
6	332efe04-7ea5-4d37-bf73-5b276943010c	Kairos's Home	Suite 409 Nawa Complex Jahi, Abuja	7	7820	4	11.5	35	2024-04-28 14:06:46.655	2024-04-28 15:19:34.821
7	332efe04-7ea5-4d037-bf73-5b27d993010c	Agros Priciso	Suite 410 Nawa Complex Jahi, Abuja	7	7820	4	11.5	36	2024-04-28 14:06:46.655	2024-04-28 15:19:34.821
8	332efe04-7ea7-4d137-bf73-5b27d993010c	Garba Residence	India Close, Phase 3, Efab Metropolis Estate, Karsana	7	7820	4	11.5	37	2024-04-28 14:06:46.655	2024-04-28 15:19:34.821
9	332efe04-7ea5-4d237-bf73-5b27d993710c	Maurice's Home	18 Isa Khalid crescent, Marcus Poli Estate Gwarinpa Abuja	7	7820	4	11.5	38	2024-04-28 14:06:46.655	2024-04-28 15:19:34.821
10	332efe04-7ea5-4d347-bf73-5b27d943010c	Bright's Home	Plot 721, Tai D Ladeji Crescent, Mabushi, Abuja	7	7820	4	11.5	39	2024-04-28 14:06:46.655	2024-04-28 15:19:34.821
11	332efe04-7ea5-4d637-bf73-5b27d943010c	Mustapha's Home	Kebbi State	7	7820	4	11.5	40	2024-04-28 14:06:46.655	2024-04-28 15:19:34.821
12	332efe04-7ea5-4d737-bf73-5b27d943010c	Kelvins's Home	Rainbow Estate, Lugbe	7	7820	4	11.5	41	2024-04-28 14:06:46.655	2024-04-28 15:19:34.821
13	332efe04-7ea5-4d837-bf73-5b27d943010c	Bari's Home	Rainbow Estate, Lugbe	7	7820	4	11.5	42	2024-04-28 14:06:46.655	2024-04-28 15:19:34.821
19	ad34d31e-ba23-460f-b647-c06fffe1f061	Housing Solar	Ikeja, Lagos	5	6603	4.6	10.2	27	2024-06-23 13:46:10.472	2024-07-17 21:38:28.293
32	85ac03d8-45db-4b7b-ae7b-337247b5a646	Jerry’s VI Estate	VI, Lagos	18	8735	7.888888888888889	12.6	27	2024-06-23 21:31:20.282	2024-09-05 12:49:12.734
26	3fab3bce-9587-48e6-a315-5281f2676294	Energy profile	Ikeja Lagos	36	850	0.3611111111111111	1.9	27	2024-06-23 17:09:07.975	2024-11-30 17:55:04.141
22	93141126-b739-4101-b887-16f1a7661a81	Energy Profile Seven	Ikeja Lagos	0	0	0	0	27	2024-06-23 17:03:52.482	2024-06-23 17:03:52.482
23	743c6a32-88e5-4ba8-ba1d-9c38081aa2ce	Energy Profile Seven	Ikeja Lagos	0	0	0	0	27	2024-06-23 17:04:19.139	2024-06-23 17:04:19.139
42	a86e2aaf-5a63-4183-8ef9-f098d51a5d85	Danny	Lagos	1	1400	2	3.1	27	2024-07-01 19:29:46.588	2024-07-01 19:30:32.223
24	c5c06f45-d552-46d6-9304-9e8919764cdd	For Kelli house	I am in the Lekki house	2	50	50	2	27	2024-06-23 17:05:03.001	2024-06-23 17:05:56.951
25	024d2e59-5e3c-450d-ab1b-ac2a245acefc	For My Father house	I am in the Lekki house	1	20	20	2.5	27	2024-06-23 17:06:59.811	2024-06-23 17:07:32.974
3	332efe04-7ea7-4d37-bf73-5b27d993010c	Kizito's Home	Block 13A, Efab ,Metropolis Karsana	18	9480	4.666666666666667	13.4	27	2024-04-28 14:06:46.655	2024-07-17 21:09:24.034
33	df37f4b9-6af0-49a9-86c3-1aee55586235	Jerry Energy Profile	Lagos, Ikeja	0	0	0	0	27	2024-06-30 04:01:01.899	2024-06-30 04:01:01.899
34	69292eb8-4d2a-4713-a670-78530f6a5a04	Profile name 	Profile two	1	2800	20	6.2	27	2024-06-30 04:17:34.884	2024-06-30 04:36:39.472
35	d4403ee2-86b9-49e9-9495-ee7fb0229a48	Energy profile one	Ikeja	1	2650	10	5.9	27	2024-07-01 17:49:39.043	2024-07-01 17:50:05.46
27	8a3028d8-3431-47e5-88f4-39f0a1a3dbc4	Lekki House	Ikeja Lagos	9	360	7.222222222222222	3.3	27	2024-06-23 18:59:03.704	2024-06-23 19:32:22.49
28	b534cf6d-b3f5-4e3e-96be-c74f56605cd2	Ikeja House	Lagos, Ikeja	2	20	10	2.5	27	2024-06-23 20:09:22.968	2024-06-23 20:21:50.177
29	bd31a5f0-ebba-4adb-bff5-daac734601d9	Jerry’s VI Estate	VI, Lagos	0	0	0	0	27	2024-06-23 21:25:56.599	2024-06-23 21:25:56.599
30	4c6e3bd1-e17f-4e60-8300-8a005e8d4731	Jerry’s VI Estate	VI, Lagos	0	0	0	0	27	2024-06-23 21:26:52.519	2024-06-23 21:26:52.519
31	01876af5-2602-4cff-9bae-41346225e1df	Jerry’s VI Estate	VI, Lagos	0	0	0	0	27	2024-06-23 21:27:17.733	2024-06-23 21:27:17.733
36	681a4459-e4b3-47b5-a320-911864078368	Ikeja Profile	Lagos 	1	2650	4	5.9	27	2024-07-01 18:27:51.453	2024-07-01 18:35:54.701
37	7d8324e5-037f-458d-9b0c-1233ffdc93ff	Mr Man	Lagos	0	0	0	0	27	2024-07-01 18:43:18.613	2024-07-01 18:43:18.613
38	950a12d4-cd9f-4a3b-a916-679d4b886901	Mr Man	Lagos	0	0	0	0	27	2024-07-01 18:43:18.995	2024-07-01 18:43:18.995
39	53379c82-4b55-4d81-b7d3-792e0207ea73	Abolaji	Lagos	0	0	0	0	27	2024-07-01 18:51:59.673	2024-07-01 18:51:59.673
44	612c9598-72a4-4ceb-8a60-5ea17d3f0ec2	Adelani House	Lagos	1	2650	20	5.9	27	2024-07-06 08:20:32.88	2024-07-06 08:20:52.309
43	da104f69-2e39-48d2-a3eb-0e2012a9a3a9	Adelani House	Lagos	7	4200	4.285714285714286	7.1	27	2024-07-06 08:12:35.945	2024-07-08 21:05:12.435
18	c88764f4-9480-4e08-954e-1f85958b6b2f	Housing Solar	Ikeja, Lagos	4	4450	7.25	7.9	27	2024-06-23 13:26:39.825	2024-07-13 22:33:56.119
2	b6296a0e-9151-4a04-a195-bcea5c4a6db3	My home profile	Ikeja, Lagos, Nigeria	1	280	12	0.7	27	2024-06-18 11:52:06.579	2024-07-10 11:09:57.175
15	85c987d7-1d83-40c9-9a6b-ba84c92965a5	My home p	Ikeja, Lagos, Nigeria	1	200	12	0.3	27	2024-06-18 13:02:48.966	2024-07-10 11:12:01.947
16	b66fc630-b398-47a6-a096-1c870e125b7a	My home p	Ikeja, Lagos, Nigeria	1	200	12	0.3	27	2024-06-18 13:33:00.314	2024-07-10 11:12:56.384
17	db707f76-648d-49bb-8259-9d46da0e5183	sdsoiudfsifdsijofdsioj	sdoidfildflidfkdfkldf	1	200	12	0.3	27	2024-06-18 13:35:12.384	2024-07-10 11:33:33.633
45	d5509fc8-2dd6-4d7b-b81d-6a0f6ad2141e	Test. 	Lagos	0	0	0	0	27	2024-07-10 11:37:37.928	2024-07-10 11:37:37.928
46	feadb35c-a767-42c2-baba-507baa5dcf60	Test. 	Lagos	3	900	8	1.6	27	2024-07-10 11:37:38.125	2024-07-10 11:41:47.297
47	5ba0a78e-da96-4853-be68-32cb71bbbc39	Delete	Abuja	0	0	0	0	27	2024-07-10 12:06:27.422	2024-07-10 12:06:27.422
48	e05526c4-ac02-4dfa-81bd-072ccd447f03	Delete	Abuja	0	0	0	0	27	2024-07-10 12:06:27.621	2024-07-10 12:06:27.621
49	939cf20a-b1b1-4113-ad68-803c91a12f35	Delete Again	Lagos	0	0	0	0	27	2024-07-10 12:21:56.021	2024-07-10 12:21:56.021
50	1a15434f-c5fe-4ef7-859c-692879dfa2ab	Delete Again	Lagos	1	180	12	0.4	27	2024-07-10 12:21:56.212	2024-07-10 12:22:17.752
51	00894ba3-8608-42a8-a7f1-fb67e3804ba4	Tempoary	Lagos	0	0	0	0	27	2024-07-10 12:29:38.507	2024-07-10 12:29:38.507
21	8403481d-6ae8-4bf5-ac74-3cc568cc8428	Energy Profile One	Ikeja Lagos	6	2582	8.166666666666666	5.5	27	2024-06-23 16:57:57.929	2024-07-10 12:45:58.79
40	baef7823-a196-40b5-9848-29d4c1556cf4	Abolaji	Lagos	2	2800	2.5	4.7	27	2024-07-01 18:51:59.866	2024-07-11 12:16:00.913
20	16f1dcc3-c961-42b7-94b1-a05999d2b1de	Energy Name	Lagos, Ibadan Expressway	2	1775	7	3.9	27	2024-06-23 14:41:29.779	2024-07-11 12:26:20.105
41	9f7b7a8d-9a46-4e23-a6ae-45b62b185df7	Danny	Lagos	2	1040	1.5	2.1	27	2024-07-01 19:29:46.329	2024-07-11 12:29:25.767
52	6f30b5d7-d491-4878-84c2-0e4fa5e6b4a7	Tempoary	Lagos	10	9085	10	12.9	27	2024-07-10 12:29:38.702	2024-07-11 12:10:25.311
53	2e3b5fd5-a364-434d-9fa8-0c75fb5e7c82	New Test	Zamfara	0	0	0	0	27	2024-07-18 21:26:13.783	2024-07-18 21:26:13.783
54	a0194b1c-df79-4ea9-b83b-cb488aa5f160	New Test	Zamfara	1	2600	12	5.8	27	2024-07-18 21:26:13.954	2024-07-18 21:26:26.887
55	96fe7366-8289-4a08-bf91-e90996d07790	Standard	Ikoyi	0	0	0	0	27	2024-07-19 20:03:13.934	2024-07-19 20:03:13.934
56	aab35c2d-629a-4ddb-873b-db4ca8425181	Standard	Ikoyi	1	1350	12	3	27	2024-07-19 20:03:14.094	2024-07-19 20:03:39.22
57	4f0e1434-0df7-41b8-9ce3-146a64569ebb	Checs	JOs	0	0	0	0	27	2024-07-19 20:06:48.601	2024-07-19 20:06:48.601
58	31eecdee-deb4-418c-995a-57a47538e2b4	Checs	JOs	1	2600	12	5.8	27	2024-07-19 20:06:48.757	2024-07-19 20:07:34.123
59	3e10f77d-4734-4035-9fd0-38c4c8bd5a4c	Test Case	Abuja	0	0	0	0	27	2024-07-21 20:08:09.792	2024-07-21 20:08:09.792
60	709304e6-cc6b-4b6c-bc0b-1a4ed34029f2	Test Case	Abuja	2	3100	14.5	6.5	27	2024-07-21 20:08:09.963	2024-07-21 20:10:29.64
63	6097afa4-843d-4102-94a6-4b5a5d5180ac	my house 	Abuja 	0	0	0	0	27	2024-07-31 22:42:43.128	2024-07-31 22:42:43.128
64	0a8ca3b2-7233-4c2b-a515-843faf521bb1	my house 	Abuja 	4	5235	9.75	8.2	27	2024-07-31 22:42:48.911	2024-07-31 22:46:34.197
65	6eab82e5-b8cc-4f4c-acca-778f7bf54f3e	Agro office	Abuja	0	0	0	0	27	2024-07-31 22:55:52.041	2024-07-31 22:55:52.041
66	43f038f3-06ca-4362-bd01-88a44fa60f42	Agro office	Abuja	2	2295	8.5	4.8	27	2024-07-31 22:55:52.391	2024-07-31 22:56:43.107
67	73df743e-0f54-4dcb-a452-90dcabac13a7	Ikereoluwa Flavor	Lagos	0	0	0	0	27	2024-11-30 17:55:58.582	2024-11-30 17:55:58.582
68	b0126bf0-ff1b-418a-ba5d-3d6b24676ff6	Ikereoluwa Flavor	Lagos	4	5750	8	8.8	27	2024-11-30 17:56:00.242	2024-11-30 17:58:24.644
69	1133b4c6-1d72-4a32-a8dd-71f57a647b79	Ayeni House	Lagos	0	0	0	0	57	2025-05-12 12:52:02.163	2025-05-12 12:52:02.163
70	e071476a-35cd-41b1-9ba9-53b9776da4f8	Ayeni House	Lagos	5	3900	13.6	7.2	57	2025-05-12 12:52:02.537	2025-05-12 12:54:36.461
71	9ca91b38-8bdc-42c7-82c9-a373fdc775b5	Quduz House	Abuja	0	0	0	0	57	2025-05-13 20:43:48.425	2025-05-13 20:43:48.425
72	e861ff7e-a427-48c9-b207-d491bb09d7e8	Quduz House	Abuja	0	0	0	0	57	2025-05-13 20:43:49.245	2025-05-13 20:43:49.245
\.


--
-- Data for Name: ExploreContent; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."ExploreContent" (id, type, title, description, "createdBy", link, "createdAt", "updatedAt") FROM stdin;
15	video	Test Video	<p class="ql-align-center"><strong class="ql-size-large">TESTING VIDEO CONTENT</strong></p><p>What is going on ... How do you ... Checking ... Testing... Let's dive in, Hurray!!</p>	OluwaTobiloba	https://res.cloudinary.com/dqt98b4gg/video/upload/v1722673456/explore/szqyllsk2x5ixdrdjm63.mp4	2024-08-03 08:25:24.231	2024-08-03 08:25:24.231
20	photo	What are the Benefits of Stooorageee	<p>Test 2</p>	OluwaTobiloba	https://res.cloudinary.com/dqt98b4gg/image/upload/v1728028748/explore/z1z4o7kfrenrkxdf9vsl.jpg	2024-10-04 07:59:18.918	2024-10-04 07:59:18.918
21	photo	Solar in Nigeria	<p>Test 3</p>	OluwaTobiloba	https://res.cloudinary.com/dqt98b4gg/image/upload/v1728028783/explore/wxlldwu1vdaqwkr2907e.jpg	2024-10-04 08:00:05.16	2024-10-04 08:00:05.16
22	photo	EV Infrastructure	<p>Test 4</p>	OluwaTobiloba	https://res.cloudinary.com/dqt98b4gg/image/upload/v1728028838/explore/ieew9vmgm14pvgdnv0a4.jpg	2024-10-04 08:01:01.279	2024-10-04 08:01:01.279
23	photo	Monitoring All Asset in a Spot	<p><strong class="ql-size-huge">Tes</strong>t <em><u>5 how is</u> it going to be</em></p>	OluwaTobiloba	https://res.cloudinary.com/dqt98b4gg/image/upload/v1734987050/explore/yt6icw8rysdrtuauu2g0.jpg	2024-10-04 08:02:16.072	2024-12-23 20:51:14.54
\.


--
-- Data for Name: Merchant; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Merchant" (id, uuid, "directorFirstName", "directorLastName", "directorFullName", "directorPhoneNumber", "directorIdFile", "businessEmail", "businessName", "businessDescription", "businessRegNo", currency, "businessBankName", "businessAccountNumber", "businessAccountName", address, password, latitude, longitude, zip_code, city, state, country, "isEmailVerified", "kycStatus", "subscriptionStatus", incorporation_number, date_of_incorporation, "utilityBillFile", "memartFile", "cacDocumentFile", "merchantLogo", status, "regStep", "kycStep", "createdAt", "updatedAt") FROM stdin;
1	0abec499-8714-4bef-b522-f2f3e6c67185	Ikeoluwa	Oloruntoba	\N	09034318666	\N	oloruntobaikeoluwa@gmail.com	\N	\N	\N	\N	\N	\N	\N	\N	$2b$10$x9LDXSK3vN086DpPXeNXO.8eUdfw88qJcUZDOURqcX3mpEvhucxqe	\N	\N	\N	\N	\N	\N	f	notverified	inactive	\N	\N	\N	\N	\N	\N	t	business_info	tandc	2024-03-12 08:05:32.54	2024-03-12 08:06:31.276
3	994eb437-d0f3-4fc0-883b-ee2c82f04404	\N	\N	\N	\N	\N	kairos.energy@gmail.com	Kairos Energy	\N	\N	\N	\N	\N	\N	12345678	\N	\N	\N	\N	Lagos	09034318666	\N	f	notverified	inactive	\N	\N	\N	\N	\N	https://logoooo.com	t	completed	tandc	2024-04-28 17:13:02.662	2024-04-28 17:13:02.662
15	221e95b3-4595-4dfd-b6d0-75744cc1a7e5	\N	\N	\N	+2348148681484	\N	adesinaayoba.mi67@gmail.com	Nigeria CanSat / Rocketry Championship	\N	\N	\N	\N	\N	\N	7A, Ilupeju	$2b$10$i0nwtuR4OTIzyFllKTMzCevG7kbDiGqF1T0azB.60m5ENbl9k2sj.	\N	\N	\N	cityBoy	LagosBoy	\N	f	notverified	inactive	\N	\N	\N	\N	\N	https://res.cloudinary.com/dqt98b4gg/image/upload/v1721064630/merchant-profile-pictures/qh2q5mgcf8cd59c4ul19.png	t	basic_info	tandc	2024-07-15 17:30:45.097	2024-07-15 17:30:45.097
16	8a6d3975-c3e7-4f89-ab6b-babe662a9b76	\N	\N	\N	+2348148681484	\N	adesinaayobam.i67@gmail.com	Nigeria CanSat	\N	\N	\N	\N	\N	\N	7A, Ilupeju	$2b$10$weFIj.DyvaJiZPQxN//a/ed1/MC/SqKCnhUIRrec2jNLauMMofEp6	\N	\N	\N	cityBoy2	LagosBoy2	\N	f	notverified	inactive	\N	\N	\N	\N	\N	https://res.cloudinary.com/dqt98b4gg/image/upload/v1721065010/merchant-profile-pictures/kebwfat8vbo1r4t2jydq.png	t	basic_info	tandc	2024-07-15 17:37:20.097	2024-07-15 17:37:20.097
17	0cc8fa4e-c19c-4d5a-8003-e2d153b56a74	\N	\N	\N	+2348148681484	\N	a.desinaayobami67@gmail.com	Nigeria2	\N	\N	\N	\N	\N	\N	7A, Ilupeju	$2b$10$M2M/WQR2aaEKqvJYM0eJ1O.PWryO5TiDjj3soED7FpOuYoVTFOu9u	\N	\N	\N	cityBoy2	LagosBoy2	\N	f	notverified	inactive	\N	\N	\N	\N	\N	https://res.cloudinary.com/dqt98b4gg/image/upload/v1721065072/merchant-profile-pictures/zfyas7obllqlithswlzw.png	t	basic_info	tandc	2024-07-15 17:38:20.944	2024-07-15 17:38:20.944
18	ea957799-d1ff-4b50-81a8-df68ea93e91f	Sunday	Okpoluaefe	\N	+2348051524444	\N	sunday.okpoluaefe@gmail.com	\N	\N	\N	\N	\N	\N	\N	\N	$2b$10$VV4XE4GLiulLHi206An0/OpURmbk/kUP/9pGqw83CjOfIGgy7TFwO	\N	\N	\N	\N	\N	\N	t	notverified	inactive	\N	\N	\N	\N	\N	\N	t	business_info	tandc	2024-07-21 19:48:37.042	2024-07-21 19:49:19.529
2	16a456f8-5982-45cb-875e-dcefb008ef93	Ayobami	Adesina	Ayo Joshua	+2348148681484		adesinaayobami67@gmail.com	9	\N	0902345678888					7, Florida, Canada	$2b$10$kI9J7ZP9qloSJwWBtOH37eRM6EbmrV/aSqS1pBZxjjsx16AicaB8K	\N	\N	\N	kgi	Ogun		t	notverified	inactive	\N	2024-06-30				https://res.cloudinary.com/dqt98b4gg/image/upload/v1719752576/merchant-logo/yyhsxs8qo1iy2wjoxrvg.png	t	completed	card_info	2024-06-29 22:37:04.248	2024-07-14 20:44:09.594
8	2c775320-9e7d-4fdb-8d7a-49ee2618837c	Jacu	Jam	Ayo Joshua	+2348148681484	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1719835465/merchant-docs/satpps8jmgkpeqadsfg3	adesi.naayobami67@gmail.com	AfiraT	\N	000089767	Nigerian naira	Zenith Bank	2150316891	AYOBAMI BOLUTITO ADESINA	9, JiraState, JiraCity	$2b$10$4v2hDQG3pR74yUMY.58/B.gvNZz/uvbkWWaHhhEUfvBMTfxpXAPc6	\N	\N	\N	JiraCity	JiraState	Nigeria	t	verified	active	\N	2024-07-02	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1719859573/merchant-docs/fnpw6ofnemg2wo2zcipe	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1719859600/merchant-docs/i2olgg1y24t7xxe48xsx	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1719859513/merchant-docs/nazjb7obud8gdj7il5hd	https://res.cloudinary.com/dqt98b4gg/image/upload/v1721596025/admin-profile-pictures/b85ceftvvkp6jd6zpqn1.png	t	completed	completed	2024-07-01 11:46:17.82	2024-07-21 21:07:38.986
20	60d0718c-dfcb-4cf3-83a9-05180e005598	Naimy	Bitok	\N	+23480159025771	\N	naimybitok@gmail.com	\N	\N	\N	\N	\N	\N	\N	\N	$2b$10$mswA3Qqh2t4zog2LO7QzUOlMkEbT2kUMfBzB30ElWgSAkMs7EU/Zu	\N	\N	\N	\N	\N	\N	f	notverified	inactive	\N	\N	\N	\N	\N	\N	t	verify_email	tandc	2024-07-21 20:56:44.061	2024-07-21 20:56:44.061
12	01c5637a-6bdd-456e-8fa4-8f6465170572	Ayobami	Adesina	Ayobami Adesina	+2348148681484	https://res.cloudinary.com/dqt98b4gg/image/upload/v1729247340/merchant-docs/ueurdtt9gzfhu0imsua0.jpg	adesina.adio43@gmail.com	Shopify	\N	QWERTYUIOP9887	Nigerian naira	Zenith Bank	2150316891	AYOBAMI BOLUTITO ADESINA	15, Animashaun street, Lagos	$2b$10$E0N8AbX4hhfHpw.wdRvyheNqDwle6nUeBbCaWJD2Z8adLrZltqCrC	\N	\N	\N	florida	Lagos State	Nigeria	t	verified	active	\N	2024-10-01	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1729250017/merchant-docs/y6zl5pcr5b4vgif2bwpu	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1729250063/merchant-docs/vuhciwx4aaddudvzytep	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1729249996/merchant-docs/bz41d7ytmso8bgqvqstx	https://res.cloudinary.com/dqt98b4gg/image/upload/v1720119864/merchant-logo/ujvxctk6zccadpdaspdq.png	t	completed	completed	2024-07-04 18:58:05.977	2024-10-19 21:09:36.989
10	1796c082-1460-42de-ba2f-149183865110	Ayobami	Adesina	Ayo Joshua	+2348148681484	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1719863637/merchant-docs/o1f8yrsyb74q9hv6vbxd	ades.inaayobami67@gmail.com	JiraR	\N	000089767	Nigerian naira	Zenith Bank	2150316891	AYOBAMI BOLUTITO ADESINA	9, JigaC, jigaR	$2b$10$dAen0YXlDSPIQhjerFItzuMD1mHvT1.osL9.vOJt2A94kAhkNkQlW	\N	\N	\N	JigaC	jiga	Nigeria	t	notverified	inactive	\N	2024-07-02	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1719863714/merchant-docs/fdmg3wgxavvnb41rky87	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1719863734/merchant-docs/rnpn84nfycd2aeod4s7q	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1719863685/merchant-docs/g9v9kcluay05pmztvodc	https://res.cloudinary.com/dqt98b4gg/image/upload/v1719863593/merchant-logo/lwe2ghgjs2nheckefoq2.png	t	completed	card_info	2024-07-01 19:51:17.511	2024-07-01 19:55:36.947
4	cf7d0076-c39c-48a5-a20f-e0f5a7361eda	Ayobami	Adesina	Ayo Joshua	+2348148681484	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1719787610/merchant-docs/jycbofrpvzj5qitxhw8u	adesinaadio43@gmail.com	FunnyBro	\N	000089767	Nigerian naira	Zenith Bank	2150316891	AYOBAMI BOLUTITO ADESINA	8, Ijebu-Ode, Ogun	$2b$10$z.FH3Xxi9sMTLC/.92beU.9dl3FACXq8huRglpizlWUOdYWPUBKZi	\N	\N	\N	Ijebu-Ode	Ogun State	Nigeria	t	notverified	inactive	\N	2024-06-30	\N	\N	\N	https://res.cloudinary.com/dqt98b4gg/image/upload/v1719787523/merchant-logo/l7hj5sjiasjam6zzajj2.png	t	completed	upload_docs	2024-06-30 22:39:09.515	2024-07-04 18:56:23.828
6	1887633a-09bf-48cd-b0d1-213c9cf7bc36	Ayobami	Adesina	\N	+2348148681484	\N	adesina.ayobami67@gmail.com	ShoppingTHings	\N	\N	\N	\N	\N	\N	15, Animashaun street, Lagos	$2b$10$5jm0iR7Shxpi4.m3KkjzVOTk15okEuCV1ZecOsL0j5yXs8ouDgAR.	\N	\N	\N	florida	Lagos State	\N	t	notverified	inactive	\N	\N	\N	\N	\N	https://res.cloudinary.com/dqt98b4gg/image/upload/v1720959868/admin-profile-pictures/asn7tlqua63nnlsma8m7.png	t	completed	tandc	2024-07-01 11:37:57.782	2024-07-14 12:24:30.795
23	4b4e9781-735f-41c5-ab49-86e7bb23ab89	Ayobami B	Adesina	Ayobami B Adesina	+2348148681484	https://res.cloudinary.com/dqt98b4gg/image/upload/v1729266902/merchant-docs/kmrmsbcivxsmvd6uhymg.jpg	adesin.aadio43@gmail.com	IndexPackard	\N	QWERTYUIOP9887	Nigerian naira	Zenith Bank	2150316891	AYOBAMI BOLUTITO ADESINA	7, Florida, Canada	$2b$10$zNk6Np2DdH6Oo7QlKd296epHLW.WLSWiLPimbRcLVuR.j2ha5cx7q	\N	\N	\N	San Jose	Florida	Nigeria	t	pending	active	\N	2024-10-01	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1729267036/merchant-docs/xbuawzczy45ntxsapqil	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1729267050/merchant-docs/j0rqrplyqsryyagzhkdk	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1729267011/merchant-docs/h9qsguhdkcqsrqu7zo8h	https://res.cloudinary.com/dqt98b4gg/image/upload/v1729267709/admin-profile-pictures/cx09rvag4m8k77pmpry8.jpg	t	completed	completed	2024-10-18 15:39:14.603	2024-10-18 16:08:31.283
21	f826c37d-3d7f-4da4-bd82-f1d834d1726f	Boluwatife	Adesina	Ayobami Adesina	+2348148681484	https://res.cloudinary.com/dqt98b4gg/image/upload/v1729188934/merchant-docs/tkphsjcivnoxb5ks95md.jpg	aremopipeloluwa@gmail.com	Gorrilla Steaks	\N	QWERTYUIOP9887	Nigerian naira	Zenith Bank	2150316891	AYOBAMI BOLUTITO ADESINA	7, Florida, Canada	$2b$10$XWGnHAO2c5Oe70GJgjtFBOjhEZ.qijDZyIljbEknRwn62MEE3ZACu	\N	\N	\N	San Jose	Florida	Nigeria	t	notverified	inactive	\N	2024-02-22	\N	\N	\N	https://res.cloudinary.com/dqt98b4gg/image/upload/v1728933032/merchant-logo/dbspdl6ky7yyipc6obnq.jpg	t	completed	upload_docs	2024-10-14 19:09:32.983	2024-10-17 18:57:49.636
7	c19a7c8c-f8c1-4e7b-93b6-a5c971df26b3	Ayobami	Adesina	Ayo Joshua	+2348148681484	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1721595316/merchant-docs/cp6jg8ndghfl8fixn9ly	adesin.aayobami67@gmail.com	JiraTest	\N	000089767	Nigerian naira	Zenith Bank	2150316891	AYOBAMI BOLUTITO ADESINA	TestAddress	$2b$10$y9gBbG/DSPqsxkWhf20asOW2n9gpni7oEMeBEbZEQ6QxqcSsxeaui	\N	\N	\N	TestCity	TestState	Nigeria	t	verified	active	\N	2024-07-02	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1721595356/merchant-docs/pxhnbx1nx3ulqqq8s7lw	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1721595361/merchant-docs/p9lt6pohashlterlfgtk	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1721595351/merchant-docs/zywb3su1idscghiovwja	https://res.cloudinary.com/dqt98b4gg/image/upload/v1721595236/merchant-logo/sn4pcjzdaasizlbfad7i.png	f	completed	completed	2024-07-01 11:42:20.62	2024-10-04 20:21:23.555
27	1166b117-5cee-47ac-94eb-330be95f3322	Ayomi	Adesina	Ayomi Adesina	+2348148681484	https://res.cloudinary.com/dqt98b4gg/image/upload/v1729362439/merchant-docs/t30ro67quq2fopw37udd.jpg	ades.inaadio43@gmail.com	IndexCars	\N	QWERTYUIOP9889	Nigerian naira	Zenith Bank	2150316891	AYOBAMI BOLUTITO ADESINA	7, Florida, Canada	$2b$10$n/ZIxi.YnQj5wG42LsAkjeQg3nGnb7ybf76uQK2jgEK.kdnFjdROy	\N	\N	\N	San Jose	Florida	Nigeria	t	pending	active	\N	2024-10-18	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1729362522/merchant-docs/mcfnrcbcpz8dksdavemt	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1729362535/merchant-docs/rwwbqqcncmjn3fkppkhv	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1729362509/merchant-docs/ajc4vzp1zhmicavsomzv	https://res.cloudinary.com/dqt98b4gg/image/upload/v1729362383/merchant-logo/xmzaxwsqwkdo7dtyypv8.jpg	t	completed	completed	2024-10-19 18:25:56.381	2024-10-19 18:29:04.566
25	a3cd69c7-c99f-44d1-8f3f-598f808ebb95	Ayotobi	Adesina	Ayomide Adesina	+2348148681480	https://res.cloudinary.com/dqt98b4gg/image/upload/v1729361369/merchant-docs/afimffehpepgdrhu32as.jpg	adesi.naadio43@gmail.com	Nigeria CanSat / Rocketry Championship	\N	QWERTYUIOP9889	Nigerian naira	Zenith Bank	2150316891	AYOBAMI BOLUTITO ADESINA	7, Florida, Canada	$2b$10$7x371uc9Ho2b0XZlh3PdSe.5e7tce.qi.N3ih1FdFm5tI1YgtHs1C	\N	\N	\N	San Jose	Florida	Nigeria	t	pending	active	\N	2024-10-18	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1729361501/merchant-docs/wmzmz9gezt2qyqd5p93y	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1729361516/merchant-docs/pu8yklzfe55sckrfhoil	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1729361492/merchant-docs/q5xhk3p7asqpc5gxcbzb	https://res.cloudinary.com/dqt98b4gg/image/upload/v1729371851/admin-profile-pictures/xhfghekt6gbpsxtzfpo8.jpg	t	completed	completed	2024-10-19 18:00:44.326	2024-10-19 21:04:16.404
\.


--
-- Data for Name: MerchantAccessToken; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."MerchantAccessToken" (id, "accessToken", "merchantId", "createdAt", revoked) FROM stdin;
1	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIsImVtYWlsIjoiYWRlc2luYWF5b2JhbWk2N0BnbWFpbC5jb20iLCJpYXQiOjE3MTk3NTI1ODAsImV4cCI6MTcxOTc2Njk4MH0.l1p7Jg9ewZHqIQVr1I3Ofw5tQaAq31A07WuDk-fuUoE	2	2024-06-30 13:03:00.099	f
2	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIsImVtYWlsIjoiYWRlc2luYWF5b2JhbWk2N0BnbWFpbC5jb20iLCJpYXQiOjE3MTk3NTM5NjcsImV4cCI6MTcxOTc2ODM2N30.6ggyfn7kUdqemK-Zw7rcOlIcaw2DY-tsKJvCiW8Kcuw	2	2024-06-30 13:26:07.967	f
3	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIsImVtYWlsIjoiYWRlc2luYWF5b2JhbWk2N0BnbWFpbC5jb20iLCJpYXQiOjE3MTk3NTQ3NTQsImV4cCI6MTcxOTc2OTE1NH0.y5csSjlPIy99idB837GzDyFmq_Uj-tufr7sBNcMjLvA	2	2024-06-30 13:39:14.073	f
4	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIsImVtYWlsIjoiYWRlc2luYWF5b2JhbWk2N0BnbWFpbC5jb20iLCJpYXQiOjE3MTk3NTUzMjcsImV4cCI6MTcxOTc2OTcyN30.Ya6ycv9G6dBjRijamwO039Nt_nlg4S9JFeOpfb38Ms4	2	2024-06-30 13:48:47.785	f
5	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIsImVtYWlsIjoiYWRlc2luYWF5b2JhbWk2N0BnbWFpbC5jb20iLCJpYXQiOjE3MTk3NTUzOTgsImV4cCI6MTcxOTc2OTc5OH0.0VSSh4vEK7lxDmj4eBSzRI72Xlfc-ZYy3SdURU4k7m8	2	2024-06-30 13:49:58.243	f
6	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIsImVtYWlsIjoiYWRlc2luYWF5b2JhbWk2N0BnbWFpbC5jb20iLCJpYXQiOjE3MTk3NTc0OTAsImV4cCI6MTcxOTc3MTg5MH0.1hvXkkcq6w93WQmoyx2ipDoJCRfVbR0UiAGaXTy3xpw	2	2024-06-30 14:24:50.829	f
7	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIsImVtYWlsIjoiYWRlc2luYWF5b2JhbWk2N0BnbWFpbC5jb20iLCJpYXQiOjE3MTk3NTc5OTUsImV4cCI6MTcxOTc3MjM5NX0.BR7CvfuFkccamIKWcnGM7_KrPTlrWpc1e3NGuaqTqss	2	2024-06-30 14:33:15.52	f
8	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIsImVtYWlsIjoiYWRlc2luYWF5b2JhbWk2N0BnbWFpbC5jb20iLCJpYXQiOjE3MTk3NTg0MjAsImV4cCI6MTcxOTc3MjgyMH0.AA_LWYr_pzsKUAo_KN3KokeYxwEkSrRDmcYHyHEtgIY	2	2024-06-30 14:40:20.964	f
9	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIsImVtYWlsIjoiYWRlc2luYWF5b2JhbWk2N0BnbWFpbC5jb20iLCJpYXQiOjE3MTk3NzQ4NzcsImV4cCI6MTcxOTc4OTI3N30.5b8RyxBfFk4cmSO_qNkxj7rNYBu2V27_cpbZRPHtLsE	2	2024-06-30 19:14:37.017	f
10	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjQsImVtYWlsIjoiYWRlc2luYWFkaW80M0BnbWFpbC5jb20iLCJpYXQiOjE3MTk3ODc1NTcsImV4cCI6MTcxOTgwMTk1N30.GugVUFQplxLgoFRKRny30TBQA3L3qaOxfely4nFLydk	4	2024-06-30 22:45:57.581	f
11	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjQsImVtYWlsIjoiYWRlc2luYWFkaW80M0BnbWFpbC5jb20iLCJpYXQiOjE3MTk3ODc3MjksImV4cCI6MTcxOTgwMjEyOX0.etszSq6IPssHxyo5gjeHfT42dzLM1RhMBPxtR77bKQk	4	2024-06-30 22:48:49.708	f
12	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIsImVtYWlsIjoiYWRlc2luYWF5b2JhbWk2N0BnbWFpbC5jb20iLCJpYXQiOjE3MTk3ODkyODUsImV4cCI6MTcxOTgwMzY4NX0.tzyrP75FGYxSCmAWYMn6_AKnDIQGf4WkHRWNEFlPlgQ	2	2024-06-30 23:14:45.319	f
13	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIsImVtYWlsIjoiYWRlc2luYWF5b2JhbWk2N0BnbWFpbC5jb20iLCJpYXQiOjE3MTk4MjE2NzEsImV4cCI6MTcxOTgzNjA3MX0.WsnAc_rQIHlqZhFt39HRgF2hOXUy1sdBdTLoYJAxjP4	2	2024-07-01 08:14:31.75	f
14	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIsImVtYWlsIjoiYWRlc2luYWF5b2JhbWk2N0BnbWFpbC5jb20iLCJpYXQiOjE3MTk4MjkwNTIsImV4cCI6MTcxOTg0MzQ1Mn0.j4tGZqtJTLzqtKhGWbZ7FErvEEEoVgxK0Gl5fcgo_Z8	2	2024-07-01 10:17:32.237	f
15	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIsImVtYWlsIjoiYWRlc2luYWF5b2JhbWk2N0BnbWFpbC5jb20iLCJpYXQiOjE3MTk4MzI4NDksImV4cCI6MTcxOTg0NzI0OX0.cSBDSM-asgeX7yQL3IxUa-55tTJj5iAXTjzLlUhuWEk	2	2024-07-01 11:20:49.673	f
16	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIsImVtYWlsIjoiYWRlc2luYWF5b2JhbWk2N0BnbWFpbC5jb20iLCJpYXQiOjE3MTk4MzMzMzMsImV4cCI6MTcxOTg0NzczM30.eAZsLew2Pnm8bU4IR8FnL2q7GYbLCPEWrpMWIfQFr-w	2	2024-07-01 11:28:53.661	f
17	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzE5ODM0NjEyLCJleHAiOjE3MTk4NDkwMTJ9.4fJe09ANvOt5rGQ_mFp-XgsF_bsekqghGRqm9_nIi0g	8	2024-07-01 11:50:12.774	f
18	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzE5ODM1MDQ0LCJleHAiOjE3MTk4NDk0NDR9.VX9BFN2Mok8lhdk988qAU5PRKyYlvK4shrnAMuZ4114	8	2024-07-01 11:57:24.191	f
19	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIsImVtYWlsIjoiYWRlc2luYWF5b2JhbWk2N0BnbWFpbC5jb20iLCJpYXQiOjE3MTk4MzUzMTMsImV4cCI6MTcxOTg0OTcxM30.1laPZ0mIXamBMYN421oUCQmkvyiYvG-RpHgxA3zyW0I	2	2024-07-01 12:01:53.007	f
20	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzE5ODM1Mzk0LCJleHAiOjE3MTk4NDk3OTR9.NFl19pOvz5VQ3Trx0_qk8wiW9yp92PPjGD7ONUjXz-c	8	2024-07-01 12:03:14.371	f
21	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzE5ODM3NzIxLCJleHAiOjE3MTk4NTIxMjF9.WqCHaZa1qSVJu1WT69XO3mpH5ak5f2NwUXW8zq4BvH4	8	2024-07-01 12:42:01.771	f
22	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzE5ODM3NzQyLCJleHAiOjE3MTk4NTIxNDJ9.2JOPRRc8F-AmqjdKzhOcFI-aGJ056Q_dMamqC0QPT2M	8	2024-07-01 12:42:22.139	f
23	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzE5ODQ4Mjg2LCJleHAiOjE3MTk4NjI2ODZ9.1FSKBesWafT4_xQuGvkeGAVhgJ9HWTgh1vRlAMiAkEU	8	2024-07-01 15:38:06.033	f
24	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEwLCJlbWFpbCI6ImFkZXMuaW5hYXlvYmFtaTY3QGdtYWlsLmNvbSIsImlhdCI6MTcxOTg2MzYwMCwiZXhwIjoxNzE5ODc4MDAwfQ.b6legOW-sovieYzIZRro4bhijuT7tD6jfJyROEgDFzE	10	2024-07-01 19:53:20.93	f
25	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzE5OTMzNDIzLCJleHAiOjE3MTk5NDc4MjN9.e4wVdrplVjiJtMRO_CV4QGB7zr98M5HWKr9yjWzuIfE	8	2024-07-02 15:17:03.207	f
26	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzE5OTQ1MDkxLCJleHAiOjE3MTk5NTk0OTF9.6m7QBWEDfl6iNBBvOYUVyVAMGAqvQiRLkMeJywnwlQc	8	2024-07-02 18:31:31.004	f
27	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzE5OTkzNjEwLCJleHAiOjE3MjAwMDgwMTB9.acMMSrHVQhfsPTHtJKwcVnk2RgMfqKSGAuoXmxQnJME	8	2024-07-03 08:00:10.07	f
28	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzE5OTkzODAxLCJleHAiOjE3MjAwMDgyMDF9.Dvwo6Qq5ECEqJ1GjpeYEPAuQjg7eESd0WvbPH3fkEAU	8	2024-07-03 08:03:21.183	f
29	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwMDMzNDkzLCJleHAiOjE3MjAwNDc4OTN9.hJiQacHEVDWKFx0TeLygTUewmETyjT6VW_hTWiNUSN0	8	2024-07-03 19:04:53.166	f
30	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIsImVtYWlsIjoiYWRlc2luYWF5b2JhbWk2N0BnbWFpbC5jb20iLCJpYXQiOjE3MjAxMTg5NDMsImV4cCI6MTcyMDEzMzM0M30.7fsl5EaegaDG1wM84ML-jTcd7p1ROnIZsXbHYSPQdPQ	2	2024-07-04 18:49:03.153	f
31	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjQsImVtYWlsIjoiYWRlc2luYWFkaW80M0BnbWFpbC5jb20iLCJpYXQiOjE3MjAxMTg5ODcsImV4cCI6MTcyMDEzMzM4N30.QWt9DBE8DR8s8s3787l-R2qtMKCnBxFLhLmplS1Xwso	4	2024-07-04 18:49:47.397	f
32	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEyLCJlbWFpbCI6ImFkZXNpbmEuYWRpbzQzQGdtYWlsLmNvbSIsImlhdCI6MTcyMDExOTg5OSwiZXhwIjoxNzIwMTM0Mjk5fQ.sbah3wX_-rTa6u40J3akR-nKsw9eBP5Cgl3eHg-KmBk	12	2024-07-04 19:04:59.584	f
33	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEyLCJlbWFpbCI6ImFkZXNpbmEuYWRpbzQzQGdtYWlsLmNvbSIsImlhdCI6MTcyMDExOTk2OCwiZXhwIjoxNzIwMTM0MzY4fQ.PVWvyGxydxLx_7DZj0OhScLvf3rT0eoazy9UqXycQBg	12	2024-07-04 19:06:08.299	f
34	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEyLCJlbWFpbCI6ImFkZXNpbmEuYWRpbzQzQGdtYWlsLmNvbSIsImlhdCI6MTcyMDEyNTQzMiwiZXhwIjoxNzIwMTM5ODMyfQ.HbiO9hZPVJQKVEVJbP6zNfANazT-eYOw4ftilryhSY8	12	2024-07-04 20:37:12.934	f
35	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEyLCJlbWFpbCI6ImFkZXNpbmEuYWRpbzQzQGdtYWlsLmNvbSIsImlhdCI6MTcyMDEyNTg5MSwiZXhwIjoxNzIwMTQwMjkxfQ.JiwOO8gcaLxgRm9FQ-70tXPfNy-zUAOg8AGLGZwzTMM	12	2024-07-04 20:44:51.976	f
36	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEyLCJlbWFpbCI6ImFkZXNpbmEuYWRpbzQzQGdtYWlsLmNvbSIsImlhdCI6MTcyMDE2NDI5NywiZXhwIjoxNzIwMTc4Njk3fQ.3MQBYVKk0lNUrMUIAqNEvsliFopbEllkLsdfWWZp7e8	12	2024-07-05 07:24:57.009	f
37	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEyLCJlbWFpbCI6ImFkZXNpbmEuYWRpbzQzQGdtYWlsLmNvbSIsImlhdCI6MTcyMDE4OTQxMCwiZXhwIjoxNzIwMjAzODEwfQ.1PBgdDFNpiMuKL0deKKCXR0CBe1MHi1RHDVQBS4Qi4I	12	2024-07-05 14:23:30.787	f
38	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEyLCJlbWFpbCI6ImFkZXNpbmEuYWRpbzQzQGdtYWlsLmNvbSIsImlhdCI6MTcyMDE4OTQyMywiZXhwIjoxNzIwMjAzODIzfQ.DY6PROzXG3SE3TFEGWB1HBtNZi_3Sa3YBuy3mx0krAw	12	2024-07-05 14:23:43.725	f
39	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEyLCJlbWFpbCI6ImFkZXNpbmEuYWRpbzQzQGdtYWlsLmNvbSIsImlhdCI6MTcyMDI0OTkzNywiZXhwIjoxNzIwMjY0MzM3fQ.P_kPcx2Pcb-eHMooSMdz8UAPEQuPNx2l-Gde9eBalEA	12	2024-07-06 07:12:17.989	f
40	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwMzc2MzIzLCJleHAiOjE3MjAzOTA3MjN9.P8rF4XonU8y6IXAhhpBLGwt3Ayp47CaIM3TIpBJqxCQ	8	2024-07-07 18:18:43.263	f
41	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwNDY5NTU5LCJleHAiOjE3MjA0ODM5NTl9.PWm6eHfln3I-hG1vZKDkXZSYSbZ1jX3wV59uCsI5pMM	8	2024-07-08 20:12:39.983	f
42	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwNDY5NTgxLCJleHAiOjE3MjA0ODM5ODF9.W0mZf8VGW_-kWMqlIxySgAWWiI0NGZWzbNT11lDwUy8	8	2024-07-08 20:13:01.112	f
43	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwNDY5OTQyLCJleHAiOjE3MjA0ODQzNDJ9.tLw2zttXoMvXZH-knuwLT6-kKJv4eNdusDZjJPf4VwQ	8	2024-07-08 20:19:02.901	f
44	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIsImVtYWlsIjoiYWRlc2luYWF5b2JhbWk2N0BnbWFpbC5jb20iLCJpYXQiOjE3MjA0NzA4MDksImV4cCI6MTcyMDQ4NTIwOX0.JWHj_aWWjl32FKCuQsyhD2sjZg-a8ALZg1ngeMUTES0	2	2024-07-08 20:33:29.507	f
45	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwNDcwOTMxLCJleHAiOjE3MjA0ODUzMzF9.gZY-jDDGfu-ripjf7zoctHeMnXstIh7kvYKfgR_AqYE	8	2024-07-08 20:35:31.913	f
46	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjQsImVtYWlsIjoiYWRlc2luYWFkaW80M0BnbWFpbC5jb20iLCJpYXQiOjE3MjA0NzU1NjEsImV4cCI6MTcyMDQ4OTk2MX0.ATZwNWN_mHY0W6vIgc_Z78m8-gpBctNTlIbExY6OhxA	4	2024-07-08 21:52:41.271	f
47	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjQsImVtYWlsIjoiYWRlc2luYWFkaW80M0BnbWFpbC5jb20iLCJpYXQiOjE3MjA0NzU2NzUsImV4cCI6MTcyMDQ5MDA3NX0.CQJooGnDDhkj6JBvETatmaQci6X4QxwxnG9OHYS-X9A	4	2024-07-08 21:54:35.04	f
48	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwNDc1NjkyLCJleHAiOjE3MjA0OTAwOTJ9.NmdInK5qTU4WQBWeJohN6nAiFeA83I6WHpRCUwF1azE	8	2024-07-08 21:54:52.788	f
49	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwNjM0NjM3LCJleHAiOjE3MjA2NDkwMzd9.adUXSS1T8u8sYWw0n_oJmRwFinj498BfADiaA3-xu1M	8	2024-07-10 18:03:57.815	f
50	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwNjM1Mjg1LCJleHAiOjE3MjA2NDk2ODV9.fkKhEqDLfR_aWsC2n3zQsbNGZ4cmdpbWlk5S_wSrj4w	8	2024-07-10 18:14:45.188	f
51	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjYsImVtYWlsIjoiYWRlc2luYS5heW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwNjM5NTc4LCJleHAiOjE3MjA2NTM5Nzh9.qL1Js3sjs5xHtT78j-bQTWOwGop6vlPWkzJIbhiC3ho	6	2024-07-10 19:26:18.398	f
52	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjYsImVtYWlsIjoiYWRlc2luYS5heW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwNjQ4OTk0LCJleHAiOjE3MjA2NjMzOTR9.kzHkz5LyHhl4SJVRWlk1-SWxElQtXqghsBCUfQvDY8A	6	2024-07-10 22:03:14.938	f
53	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjYsImVtYWlsIjoiYWRlc2luYS5heW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwNjQ5MDYwLCJleHAiOjE3MjA2NjM0NjB9.ke9gK614Og4LeV7-FciDhkqKLhZRNrRGQCi8nGy4q34	6	2024-07-10 22:04:20.217	f
54	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjYsImVtYWlsIjoiYWRlc2luYS5heW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwNjQ5MTg1LCJleHAiOjE3MjA2NjM1ODV9.7p2bEpZB5JiwtAaFiYws0ziTsOTUYAzQ5wt7jxUm6vo	6	2024-07-10 22:06:25.127	f
55	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjYsImVtYWlsIjoiYWRlc2luYS5heW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwNjQ5ODAyLCJleHAiOjE3MjA2NjQyMDJ9.rYt2DJgIJuICEHnTR6iu5T8LLc0px3pIxD6vuRznq10	6	2024-07-10 22:16:42.499	f
56	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjYsImVtYWlsIjoiYWRlc2luYS5heW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwNjUwMzAzLCJleHAiOjE3MjA2NjQ3MDN9.l5Gi-RXqWp_GN_liQ6VuoO9WQfRg-R9DoYAoveL1EQ4	6	2024-07-10 22:25:03.139	f
57	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjYsImVtYWlsIjoiYWRlc2luYS5heW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwNjgzMjA5LCJleHAiOjE3MjA2OTc2MDl9.ym8PKsMM7MelsFhIt7F0a2venV2L4o-WEvvZHcgxmbE	6	2024-07-11 07:33:29.501	f
58	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwNjg2MTk5LCJleHAiOjE3MjA3MDA1OTl9.nkNVO6a3O0SC-iG3u_c5-yGUMx1aDBLKmE5VtM8pOzc	8	2024-07-11 08:23:19.425	f
59	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwNjk5NTYwLCJleHAiOjE3MjA3MTM5NjB9.32wRMaSswo2AMBNrTeOA5gGkgq7CHpmAletu5QpMqDo	8	2024-07-11 12:06:00.057	f
60	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwNzAyODY0LCJleHAiOjE3MjA3MTcyNjR9.C05hoSSyCg3qq0vpbP_9TqYRiKw0kcARAcBgx4ODTj4	8	2024-07-11 13:01:04.425	f
61	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwNzAzMDc0LCJleHAiOjE3MjA3MTc0NzR9.Wn9JEIo-Gqmu8nkTSo8-dITL9eBe0Alb7gE6Xsy08fc	8	2024-07-11 13:04:34.328	f
62	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwNzE4MjcwLCJleHAiOjE3MjA3MzI2NzB9.VRZcZp_bkOQP7bbLir6DQ0KrlB4zoBpdgZdmpC5MirU	8	2024-07-11 17:17:50.801	f
63	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwNzcwNDk1LCJleHAiOjE3MjA3ODQ4OTV9.oGuE0jRqdpVk4PhYDwgYAxCTC8MUCNgblOND-ChooU0	8	2024-07-12 07:48:15.638	f
64	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwOTA0MzgyLCJleHAiOjE3MjA5MTg3ODJ9.hg_L7-bRcC4TdwVMEYmCaH0Ui_b2u2DpyA6_ym9d0u4	8	2024-07-13 20:59:42.732	f
65	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwOTA0MzkwLCJleHAiOjE3MjA5MTg3OTB9.AWqDv45jDI8XM-Qt3tgjaMk8YRi8WLsgt23e3WIrfVA	8	2024-07-13 20:59:50.783	f
66	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwOTA0NTkxLCJleHAiOjE3MjA5MTg5OTF9.sikCFqiAWdzS1CQcj_d6DJ6L7Oo4wfZI6B9uA_cLHHc	8	2024-07-13 21:03:11.093	f
67	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjYsImVtYWlsIjoiYWRlc2luYS5heW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwOTA0NjMyLCJleHAiOjE3MjA5MTkwMzJ9.axeVJxwLJ9WeWnrgwa8Yp6fRs8xUNWMTqs4BqvEmTZE	6	2024-07-13 21:03:52.958	f
68	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjYsImVtYWlsIjoiYWRlc2luYS5heW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwOTUwMDQzLCJleHAiOjE3MjA5NjQ0NDN9.jY2m1BKE84Qrfz625w8dZUYUnwm5TUq2F2LqfC1Ai5U	6	2024-07-14 09:40:43.151	f
69	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjYsImVtYWlsIjoiYWRlc2luYS5heW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwOTUwMDQ5LCJleHAiOjE3MjA5NjQ0NDl9.fs4hWXETmhEuVbqsIhkYbMO5c1EKnWdXQ0Ac6eqNPYY	6	2024-07-14 09:40:49.818	f
70	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjYsImVtYWlsIjoiYWRlc2luYS5heW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwOTU5MTYzLCJleHAiOjE3MjA5NzM1NjN9.VAO1OuRCjEKNaH-nJKCSlMyUkVv_KXVhZWuSEWWED-g	6	2024-07-14 12:12:43.291	f
71	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjYsImVtYWlsIjoiYWRlc2luYS5heW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwOTU5NzI2LCJleHAiOjE3MjA5NzQxMjZ9.lCkxPQ4DBhy56ggqNpKzED0wfbpmtbR1tFyvs0X5kVw	6	2024-07-14 12:22:06.169	f
72	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwOTYwMTU5LCJleHAiOjE3MjA5NzQ1NTl9.ViHFkLxd4kkZ95mJKDii4nW4NBq_b0eLsrDv9W6tKjs	8	2024-07-14 12:29:19.508	f
73	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwOTYyNjkyLCJleHAiOjE3MjA5NzcwOTJ9.Wm7Hpdd78Vz9oIKLBi0ky3MzdZo23g6rTE6beHYrPAI	8	2024-07-14 13:11:32.127	f
74	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwOTYzMDI0LCJleHAiOjE3MjA5Nzc0MjR9.bmh4-PRXv4qpcSPOIUWY7ScMVDbDjpx1A0GZbQS2oDE	8	2024-07-14 13:17:04.342	f
75	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwOTYzMzAxLCJleHAiOjE3MjA5Nzc3MDF9.kvYSLwT7KuP3pearc5z4zToLN1XzC6mTZvOtXks_TCA	8	2024-07-14 13:21:41.139	f
76	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwOTY0OTE4LCJleHAiOjE3MjA5NzkzMTh9.0vpO4Ml_AkuU-bTiwnHDNw3fDOHBAhG6jnlg6yCqziA	8	2024-07-14 13:48:38.643	f
77	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwOTY2OTQ1LCJleHAiOjE3MjA5ODEzNDV9.7Ky86ueOKUAh8JZmOD5lz6TOL6dJg_PYXQnosnXINGM	8	2024-07-14 14:22:25.456	f
78	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwOTk1MzYyLCJleHAiOjE3MjEwMDk3NjJ9.g1ngVyhaOfHWHn78amQj78vyfucTB6rnpRQ-UN7sxAE	8	2024-07-14 22:16:02.255	f
79	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIwOTk1OTc2LCJleHAiOjE3MjEwMTAzNzZ9.4JrehOBV8ldN5FOAxD9QJR-kjK2QjLEtieBZnXswm4s	8	2024-07-14 22:26:16.049	f
80	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxMDcyMTg0LCJleHAiOjE3MjEwODY1ODR9.XSOGVjXx8eez6pC6rnglEg9aHl77BNfJWfSj5KNrBXA	8	2024-07-15 19:36:24.217	f
81	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxMTE4NDQ2LCJleHAiOjE3MjExMzI4NDZ9.YvutvJL1Vqv_5GLzRtdMop_vUbX5_FIiWzxaLxX6Xjs	8	2024-07-16 08:27:26.22	f
82	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxMTM1MDk5LCJleHAiOjE3MjExNDk0OTl9.WK5DmwKBoRYykq6QakfQ7nQafQ2-mN2FI7RfzZzOwVg	8	2024-07-16 13:04:59.95	f
83	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxMTQyMjI2LCJleHAiOjE3MjExNTY2MjZ9.sa_-vdrKvVPQ1dAYNh8jX1173n8WzvG7YcUl-X_DcnQ	8	2024-07-16 15:03:46.664	f
84	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxMTQyMjc4LCJleHAiOjE3MjExNTY2Nzh9.BfITLfqwN2YDVYgENndoUsP1kpE3q7eiPag3DXURgRI	8	2024-07-16 15:04:38.962	f
85	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxMTQyMzAxLCJleHAiOjE3MjExNTY3MDF9.XfFOvEkxtmAHn-WWbnxaVVV6XGaf6FBt8M5k-6kEYSw	8	2024-07-16 15:05:01.763	f
86	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxMTQzODI5LCJleHAiOjE3MjExNTgyMjl9.Wos2ot8MlpsMHfqchPVtam0_1EhKOZ-TlaNv8SuzRrk	8	2024-07-16 15:30:29.927	f
87	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxMTUxOTY3LCJleHAiOjE3MjExNjYzNjd9.ab1zR337gS15FAYQ0yaNWTLM2uSRJiHquxNNtuHh8tM	8	2024-07-16 17:46:07.828	f
88	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxMTUyNjk1LCJleHAiOjE3MjExNjcwOTV9.joeoQYWpZbHc93CjJX2pjmrBYa-2YvIwRwkBjVbd8i0	8	2024-07-16 17:58:15.094	f
89	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxMTU0MzQzLCJleHAiOjE3MjExNjg3NDN9.mb1rjzuwx5yh9mDWgnE7ZI4vWrAxWlwBt-Om2PF68p8	8	2024-07-16 18:25:44.001	f
90	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxMjIxMDUxLCJleHAiOjE3MjEyMzU0NTF9.YUqQK-vhb-BgYgJLB_iGbOK1I4lXmvFzM9QY1T8vBpY	8	2024-07-17 12:57:31.22	f
91	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxMjIyMTE1LCJleHAiOjE3MjEyMzY1MTV9.umKyK4AVg6olVhlWWwoSNimPo-_s_S3t5EkzGe1WA98	8	2024-07-17 13:15:15.164	f
92	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxMjI1ODI5LCJleHAiOjE3MjEyNDAyMjl9.GLJjcBtHqT5Mjjj7fhkTJzkgCz0JNM7G81qMK_fB04I	8	2024-07-17 14:17:09.465	f
93	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxMjI1OTY2LCJleHAiOjE3MjEyNDAzNjZ9.djCvIDrBj6SbIzKxLspAL0S8mK_QeDbUZdEnLr_SbMA	8	2024-07-17 14:19:26.256	f
94	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxMjM3NTA0LCJleHAiOjE3MjEyNTE5MDR9.uZTSxWBMOq3ncWkGvGDb6ybkKY3Lukv8WJ2rAQQ7MpQ	8	2024-07-17 17:31:44.626	f
95	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxMjQwODk2LCJleHAiOjE3MjEyNTUyOTZ9.dqtkEMYOzWvQPu-svmuPiBj-ej8O_nOB0fx7tQ-ARUQ	8	2024-07-17 18:28:16.416	f
96	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxMjYwMTI1LCJleHAiOjE3MjEyNzQ1MjV9.anVAOopMAtK9kOrQeDNeervRsu2toVhwZkrFUnNFd9k	8	2024-07-17 23:48:45.932	f
97	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxMjk3NDY4LCJleHAiOjE3MjEzMTE4Njh9.vrCDP2AzeFRoSeZAvh039TwgFzwze6m2gCnjQKZAFio	8	2024-07-18 10:11:08.838	f
98	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxMzI0ODYzLCJleHAiOjE3MjEzMzkyNjN9.bfgTt4scouvMlme9R7EHW5D5zQboyyaTOuJzu2ffuoM	8	2024-07-18 17:47:43.673	f
99	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxMzM5MzA4LCJleHAiOjE3MjEzNTM3MDh9.HgCt4NY4giuT-Jl36yXnNy_Nez53YCYqp1QUrvzX1bE	8	2024-07-18 21:48:28.565	f
100	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxMzk3MTkxLCJleHAiOjE3MjE0MTE1OTF9.P_Ll1rQOpjzKZJyVSLoNRD-zkcsDCSDiitoYkip8sj0	8	2024-07-19 13:53:11.083	f
101	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxMzk3MjUxLCJleHAiOjE3MjE0MTE2NTF9.FTEy-wcsOSPDNtogBa3U6HWwnO3rQxOIpI-BH4d4Qos	8	2024-07-19 13:54:11.851	f
102	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxNDEyMjIwLCJleHAiOjE3MjE0MjY2MjB9.WJFEG6WBjX-7YvlkgYMJw-ILoMI38iWx122McPESA1Q	8	2024-07-19 18:03:40.86	f
103	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxNDYzMzEwLCJleHAiOjE3MjE0Nzc3MTB9.MiIEYnnGsVtajc67mVLr4cgVCkeCqVCxkB5YZluO_VQ	8	2024-07-20 08:15:10.46	f
104	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxNDYzNDA1LCJleHAiOjE3MjE0Nzc4MDV9.IsrGubcLX2XR7ZEg43yZVMalFgmBtQKQe5ThCG8ozYo	8	2024-07-20 08:16:45.635	f
105	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxNDcwNzQ1LCJleHAiOjE3MjE0ODUxNDV9.tTMBlK0UMjMdtJ2lnknSx9N8cV-o2ghowknUlnu6KXI	8	2024-07-20 10:19:05.677	f
106	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxNDczODAwLCJleHAiOjE3MjE0ODgyMDB9.sol9OQDSQYGh_yoWS46N-lwTDApIkdqkKYdtLbUZOgs	8	2024-07-20 11:10:00.335	f
107	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxNTEwMTcxLCJleHAiOjE3MjE1MjQ1NzF9.xRiPmIsK7b5zucRLhA641CzLvKoUfIWqIKfA4vx4abM	8	2024-07-20 21:16:11.213	f
108	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxNTg5MjQxLCJleHAiOjE3MjE2MDM2NDF9.V90IbwBLp-s_U3ewsZYXrVOA9ZeebAPxtkJyBcIPTOs	8	2024-07-21 19:14:01.92	f
109	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxNTkwNTIwLCJleHAiOjE3MjE2MDQ5MjB9.P4M1GT2zlhJFPgYmXrJqDgz81LqEYsePZ4WK9fxZnWY	8	2024-07-21 19:35:20.237	f
110	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxNTkyNjE3LCJleHAiOjE3MjE2MDcwMTd9.9CH5wQ5c3uZC6jccxAwHgmo74dXBCdwe3JwDWcy-xLQ	8	2024-07-21 20:10:17.571	f
111	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxNTkyNjI4LCJleHAiOjE3MjE2MDcwMjh9.lcUcLbWKIXJN8--_hWSiekxveZh6Z6A1D7uPI10XntY	8	2024-07-21 20:10:28.25	f
112	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxNTkyODI1LCJleHAiOjE3MjE2MDcyMjV9.ejAcEY2IwSRV6BotjdCVWM31XJxn8mL_2PcJBwPkG80	8	2024-07-21 20:13:45.096	f
113	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxNTk1MDAzLCJleHAiOjE3MjE2MDk0MDN9.Lqc3aQLEU1W1uHX3IbdJGzc4ovSep33BbO6DVlPJx-E	8	2024-07-21 20:50:03.911	f
114	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxNTk1MDMxLCJleHAiOjE3MjE2MDk0MzF9.ZO9XJUw70YFnXGb4IuNyM1r81o7PEbZXk2f-q8Ffmbc	8	2024-07-21 20:50:31.885	f
115	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjcsImVtYWlsIjoiYWRlc2luLmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxNTk1MjU3LCJleHAiOjE3MjE2MDk2NTd9.fDwwQm5VL0Z5M2WAJjfKTn-W7nTZLJMk5sOSuauOEBw	7	2024-07-21 20:54:17.076	f
116	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxNTk1NDAwLCJleHAiOjE3MjE2MDk4MDB9.d6ovjBrYCfin4pnu7rEXvtXv6L70M1IDbnJzEdHYpz4	8	2024-07-21 20:56:40.795	f
117	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIxNTk1OTc1LCJleHAiOjE3MjE2MTAzNzV9.WKpI0UpGpvuMhf5KBVIt-uC1obzmOYiOtYPJkTKAR-o	8	2024-07-21 21:06:15.888	f
118	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIyNjkxMjk2LCJleHAiOjE3MjI3MDU2OTZ9.RLu5p2hMsv2-2oAYx8vmfowioCNW8CT3BieUmSfx7uA	8	2024-08-03 13:21:36.038	f
119	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIyNjkxMzM4LCJleHAiOjE3MjI3MDU3Mzh9.Zp7R6YPcGNdtxYVDF581-2Ez6smCC1K5ZMF0GDquLbM	8	2024-08-03 13:22:18.948	f
120	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIyNjkxNDAzLCJleHAiOjE3MjI3MDU4MDN9.Me9PKSTdae463Q2OK3WiOsvB5iwhEZhsTMxXNInD2Mo	8	2024-08-03 13:23:23.797	f
121	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIyNjkxNTU2LCJleHAiOjE3MjI3MDU5NTZ9._w6L9O0sZ5TiV2IFYyTfYjUHaT5CbuK3-aHsQH8wONE	8	2024-08-03 13:25:56.784	f
122	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIyNjkxNTY0LCJleHAiOjE3MjI3MDU5NjR9.PKMAifsrzX36WkYtetL9d3tVMtgmbAyXrs9eljVOtgU	8	2024-08-03 13:26:04.648	f
123	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIyNjk0NDg2LCJleHAiOjE3MjI3MDg4ODZ9.GtyQ9CWWJ5ms3BG3wcEOAq5RdHA0HThNXK6t3kTrWlM	8	2024-08-03 14:14:46.224	f
124	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIyNjk0NDkzLCJleHAiOjE3MjI3MDg4OTN9.OIYtx85LzTB981RwPYVu4bmGfaxLZwrRKA0drTf9YOE	8	2024-08-03 14:14:53.305	f
125	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIyNjk0NTA5LCJleHAiOjE3MjI3MDg5MDl9.hzDxWFV555Cqs4mZ8Wk6IFOfJLeuJTthg1vYSgoXtok	8	2024-08-03 14:15:09.089	f
126	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIyNjk0NTM1LCJleHAiOjE3MjI3MDg5MzV9.FjLHhpAIpuGvh630jwitYPaSuLZiIsmTES3PWkyNdnI	8	2024-08-03 14:15:35.648	f
127	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIyNjk0NTQzLCJleHAiOjE3MjI3MDg5NDN9.Sz8JhPX4TI2mKy2SCZP_o2uoShHNcruxoJ_3E4vb63M	8	2024-08-03 14:15:43.264	f
128	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIyNjk0NTQ4LCJleHAiOjE3MjI3MDg5NDh9.prOwOvaH9-Gza_GfMQK6-OnG5fHzdaAM1Az0j6KlK2g	8	2024-08-03 14:15:48.998	f
129	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIyNjk0NTU0LCJleHAiOjE3MjI3MDg5NTR9.YkAecaKKE5q4zqlOfjR390UeIMbxWHdncueKSCA3HYA	8	2024-08-03 14:15:54.585	f
130	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIyNjk0NTkzLCJleHAiOjE3MjI3MDg5OTN9.4NjoZBUJdGQv61DRJ9lEQhkuZNwztwOURzgINKI9ZZU	8	2024-08-03 14:16:33.835	f
131	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIyNjk0NjA0LCJleHAiOjE3MjI3MDkwMDR9.9y7PehE_USTaGfiBTci_1xs6iN4jpVw5rcoCurnpfkk	8	2024-08-03 14:16:44.718	f
132	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIyNjk0NjE0LCJleHAiOjE3MjI3MDkwMTR9.stzS0Q6O1DgHQ_0pnd47NB4flxSSFEu3oDTyR-LxjiA	8	2024-08-03 14:16:54.737	f
133	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIyNjk0NjIyLCJleHAiOjE3MjI3MDkwMjJ9.-LC2_fhlF6ngDT-LJ_AeDS6nDTr63ZPlaO_rZIW7rHI	8	2024-08-03 14:17:02.198	f
134	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIyNjk0Njg1LCJleHAiOjE3MjI3MDkwODV9.BlygMXczuRzcjLzhaLdUjsjvJ-wjs5jh7NUQXB6dUEM	8	2024-08-03 14:18:05.795	f
135	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIyNjk0NzYwLCJleHAiOjE3MjI3MDkxNjB9.f9gr9tSBurrG4rfUWiF7vhNg8_rZk5MSmVhHCOwEmPY	8	2024-08-03 14:19:20.631	f
136	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIyNjk0Nzg2LCJleHAiOjE3MjI3MDkxODZ9.viopN5PYqU1EAE19bs1EOfk-7-0CwdujfsZsL6eoZaQ	8	2024-08-03 14:19:46.042	f
137	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIyNjk0NzkxLCJleHAiOjE3MjI3MDkxOTF9.J-pWL-Fh-kPGsLTiirW54gCEuYLoVwUZfzfjJj7IpeY	8	2024-08-03 14:19:51.923	f
138	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIyNjk0ODQ0LCJleHAiOjE3MjI3MDkyNDR9.stkaY87FWwp_xNjZsKuUAkRe3KrlcmJuwDNBlPds0_s	8	2024-08-03 14:20:44.069	f
139	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIyNjk0OTczLCJleHAiOjE3MjI3MDkzNzN9.r2RZeY-P72HkWWg0RCncuj2S9LR1Pc0l32XxamZMU8k	8	2024-08-03 14:22:53.4	f
140	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzIyNzc2MTUzLCJleHAiOjE3MjI3OTA1NTN9.J1nKKjf__EzBkMH6wOEgQzOAT_GL2m8X1r8W_v2XHyg	8	2024-08-04 12:55:53.259	f
141	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzI0OTIwNTcxLCJleHAiOjE3MjQ5MzQ5NzF9.jcCr6WonF4Pl-TeZGrlWKssgA_XQ1iDgIZfMBXeUKkA	8	2024-08-29 08:36:11.676	f
142	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzI0OTIwNzI3LCJleHAiOjE3MjQ5MzUxMjd9.v5Ac81OOk0hTEnQziJS5451caiHERKv_sj0uKyl1nEo	8	2024-08-29 08:38:47.397	f
143	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzI0OTIxNDc0LCJleHAiOjE3MjQ5MzU4NzR9.eyxxtJUfmwsmYzxjPkFv_nJoNe3Lbbv5vRDI2K3Ot7A	8	2024-08-29 08:51:14.136	f
144	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzI1NzE3MjUyLCJleHAiOjE3MjU3MzE2NTJ9.UqkikKezT6ieLdanNX0WWHwgINJy0XVMfVtMVmxxJKk	8	2024-09-07 13:54:12.109	f
145	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzI1NzE3NDM4LCJleHAiOjE3MjU3MzE4Mzh9.Mz3FVvgqFQpZnoYutZRq0LcqRnwwwCx-6uE3vTVsWuQ	8	2024-09-07 13:57:18.605	f
146	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzI1NzE3NTYyLCJleHAiOjE3MjU3MzE5NjJ9.aTDwUurzgkOaVLc7SXc76t7mnA4VlQ0_Uc5_r2r3aI4	8	2024-09-07 13:59:22.07	f
147	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzI1NzE3NzA2LCJleHAiOjE3MjU3MzIxMDZ9.DNNFZc0fpuwBf3A9wKyEg3WUxOG88d76c2jZU4_ZYvI	8	2024-09-07 14:01:46.266	f
148	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzI3OTAxNDMwLCJleHAiOjE3Mjc5MTU4MzB9.Y65EFnJcx9FQi946C22YV2XWMK0CaA9TFuoufzUOyHE	8	2024-10-02 20:37:10.109	f
149	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzI4MDI0NjI5LCJleHAiOjE3MjgwMzkwMjl9.IgYOO1dWptD8dNyYuJFoHcvsSIbdlD7xHqLyXxz5dl0	8	2024-10-04 06:50:29.445	f
150	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzI4OTE1MDE1LCJleHAiOjE3Mjg5Mjk0MTV9.fdQcpTXvc_u-d60Ka-ZlQvvu_uBqA02f-6Z-zzZHyP0	8	2024-10-14 14:10:15.133	f
151	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzI4OTE3NTc0LCJleHAiOjE3Mjg5MzE5NzR9.ySH-Vg82f6JXkUFHPgzICg6vbsLqSdkosk8WUqINhsU	8	2024-10-14 14:52:54.767	f
152	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzI4OTI5MDYyLCJleHAiOjE3Mjg5NDM0NjJ9.kgTM2OjVg720iLaqZPu8A4F0L-WO9qi4pCNFFPy-8LU	8	2024-10-14 18:04:22.507	f
153	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzI4OTI5MTc2LCJleHAiOjE3Mjg5NDM1NzZ9.NIcTw0PK0PGel7OEJ1dGm5mqtc4pr_1Rj9T-KRh-ynk	8	2024-10-14 18:06:16.411	f
154	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzI4OTI5NTc5LCJleHAiOjE3Mjg5NDM5Nzl9.EaYzop3Fim1cB89b1cUMrqbLsxy-HVqg8YJBzuTAn78	8	2024-10-14 18:12:59.098	f
155	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzI4OTMxNzIyLCJleHAiOjE3Mjg5NDYxMjJ9.D81T5lo0qmi6CMv1WpYQneiAcQlpvZaqm9FyYPzIH4Q	8	2024-10-14 18:48:42.507	f
156	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIxLCJlbWFpbCI6ImFyZW1vcGlwZWxvbHV3YUBnbWFpbC5jb20iLCJpYXQiOjE3Mjg5MzMwNzAsImV4cCI6MTcyODk0NzQ3MH0.UEpll43TNcXZTku1YAqFxf4x0_C2fVNkYs3dOsILab0	21	2024-10-14 19:11:10.839	f
157	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIxLCJlbWFpbCI6ImFyZW1vcGlwZWxvbHV3YUBnbWFpbC5jb20iLCJpYXQiOjE3Mjg5MzMyMDIsImV4cCI6MTcyODk0NzYwMn0.IWZP-WzD6_-Dx4Z3uLj57EzhN6f1pP2x5ABdIWsIeQ8	21	2024-10-14 19:13:22.768	f
158	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIxLCJlbWFpbCI6ImFyZW1vcGlwZWxvbHV3YUBnbWFpbC5jb20iLCJpYXQiOjE3Mjg5MzMyNDYsImV4cCI6MTcyODk0NzY0Nn0.3GQhvAEk-DjZ9-m6jElsemT24vADm-4oyPwAu_metNk	21	2024-10-14 19:14:06.213	f
159	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIxLCJlbWFpbCI6ImFyZW1vcGlwZWxvbHV3YUBnbWFpbC5jb20iLCJpYXQiOjE3MjkwMTMwMzQsImV4cCI6MTcyOTAyNzQzNH0.kQmRh8f23zfnkXk3N_zw3kB_iZtWBgpSzbxJYisARNw	21	2024-10-15 17:23:54.19	f
160	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjgsImVtYWlsIjoiYWRlc2kubmFheW9iYW1pNjdAZ21haWwuY29tIiwiaWF0IjoxNzI5MDEzMzQyLCJleHAiOjE3MjkwMjc3NDJ9.JEfvgc7i4Md4ollaV_Uuqng63h-VLj9nNiTI1BGHAms	8	2024-10-15 17:29:02.006	f
161	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIxLCJlbWFpbCI6ImFyZW1vcGlwZWxvbHV3YUBnbWFpbC5jb20iLCJpYXQiOjE3MjkwMTMzNjYsImV4cCI6MTcyOTAyNzc2Nn0.jWg3__eM0PoNxvWHFAOZiL3oFB33XsO1LD3BnyvgwTI	21	2024-10-15 17:29:26.74	f
162	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIxLCJlbWFpbCI6ImFyZW1vcGlwZWxvbHV3YUBnbWFpbC5jb20iLCJpYXQiOjE3MjkxODgxMTYsImV4cCI6MTcyOTIwMjUxNn0.CWnGqpuGozUM_bmMIfHIleXtTIrFgsMt5gnbYCIXoSs	21	2024-10-17 18:01:56.492	f
163	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIxLCJlbWFpbCI6ImFyZW1vcGlwZWxvbHV3YUBnbWFpbC5jb20iLCJpYXQiOjE3MjkxOTA3NDUsImV4cCI6MTcyOTIwNTE0NX0.FN4rIc--eyRkqnT7CZUbI3umD4W8wkVAqYgi91bno8I	21	2024-10-17 18:45:45.343	f
164	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIxLCJlbWFpbCI6ImFyZW1vcGlwZWxvbHV3YUBnbWFpbC5jb20iLCJpYXQiOjE3MjkxOTM1MjgsImV4cCI6MTcyOTIwNzkyOH0.h2h1C-XwumMTi7ljl_X04Q-xz7ZLWRaJUOjqOQg56qo	21	2024-10-17 19:32:08.144	f
165	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIxLCJlbWFpbCI6ImFyZW1vcGlwZWxvbHV3YUBnbWFpbC5jb20iLCJpYXQiOjE3MjkxOTM2OTEsImV4cCI6MTcyOTIwODA5MX0.hH3lCE3BjWL5f6J3bM_x5HWvLahqisXNz095BFuUVm4	21	2024-10-17 19:34:51.923	f
166	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIxLCJlbWFpbCI6ImFyZW1vcGlwZWxvbHV3YUBnbWFpbC5jb20iLCJpYXQiOjE3MjkxOTM3ODMsImV4cCI6MTcyOTIwODE4M30.s3agwvhwzht6DfrgU3FTYXoDGpzkzg2xmte9FI8JEgg	21	2024-10-17 19:36:23.906	f
167	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIxLCJlbWFpbCI6ImFyZW1vcGlwZWxvbHV3YUBnbWFpbC5jb20iLCJpYXQiOjE3MjkyMDMzNzEsImV4cCI6MTcyOTIxNzc3MX0.P4F9Bfp16AT_-t68cbDRldCT458secgF3Jlav1NqJU8	21	2024-10-17 22:16:11.174	f
168	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIxLCJlbWFpbCI6ImFyZW1vcGlwZWxvbHV3YUBnbWFpbC5jb20iLCJpYXQiOjE3MjkyNDM5MzAsImV4cCI6MTcyOTI1ODMzMH0.AnDZi24WtpO3lQoNfQEQ5DIYf7hR0utuMizv_76mbR0	21	2024-10-18 09:32:10.8	f
169	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjQsImVtYWlsIjoiYWRlc2luYWFkaW80M0BnbWFpbC5jb20iLCJpYXQiOjE3MjkyNDQyOTIsImV4cCI6MTcyOTI1ODY5Mn0.7FQY-779bN-Uc3GzdpFqofjA7R-WGuUNVRSQq4PedOw	4	2024-10-18 09:38:12.917	f
170	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEyLCJlbWFpbCI6ImFkZXNpbmEuYWRpbzQzQGdtYWlsLmNvbSIsImlhdCI6MTcyOTI0NDM0MiwiZXhwIjoxNzI5MjU4NzQyfQ.rhWthIR-UpZByHAKgDIglGBQthybwtKOMzlwawXu4dI	12	2024-10-18 09:39:02.554	f
171	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEyLCJlbWFpbCI6ImFkZXNpbmEuYWRpbzQzQGdtYWlsLmNvbSIsImlhdCI6MTcyOTI2MDE1OSwiZXhwIjoxNzI5Mjc0NTU5fQ.f9dycDqI4VIkaHwcftBC3_BpOs73CYUub1Wv7A9K2Qc	12	2024-10-18 14:02:39.427	f
172	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEyLCJlbWFpbCI6ImFkZXNpbmEuYWRpbzQzQGdtYWlsLmNvbSIsImlhdCI6MTcyOTI2NTYyOSwiZXhwIjoxNzI5MjgwMDI5fQ.JI_GhJiMCeHXn4xOhtkOatihM3dy8_BDLLBeAG1Ps9w	12	2024-10-18 15:33:49.703	f
173	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEyLCJlbWFpbCI6ImFkZXNpbmEuYWRpbzQzQGdtYWlsLmNvbSIsImlhdCI6MTcyOTI2NTgzNSwiZXhwIjoxNzI5MjgwMjM1fQ.gKWqRsyg6PPOt_jD1TMxlUMBSlu8zOJXdoBPwYr_kD8	12	2024-10-18 15:37:15.066	f
174	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEyLCJlbWFpbCI6ImFkZXNpbmEuYWRpbzQzQGdtYWlsLmNvbSIsImlhdCI6MTcyOTI2NTg0NCwiZXhwIjoxNzI5MjgwMjQ0fQ.PO8CN6spA1y9UsHz7v9sKnMsWcNn930Db1f_03s9OcA	12	2024-10-18 15:37:24.554	f
175	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIzLCJlbWFpbCI6ImFkZXNpbi5hYWRpbzQzQGdtYWlsLmNvbSIsImlhdCI6MTcyOTI2NjY4NiwiZXhwIjoxNzI5MjgxMDg2fQ.Lk6yzKYY_hg62s5r3_c7WzeD5sZWn4A-VF9tIppKMuI	23	2024-10-18 15:51:26.606	f
176	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIzLCJlbWFpbCI6ImFkZXNpbi5hYWRpbzQzQGdtYWlsLmNvbSIsImlhdCI6MTcyOTI2NzU3NCwiZXhwIjoxNzI5MjgxOTc0fQ.1N2623UensViZ--PRfLQ1HBai2kEAg0gj2T1iKnZ4fs	23	2024-10-18 16:06:14.324	f
177	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIzLCJlbWFpbCI6ImFkZXNpbi5hYWRpbzQzQGdtYWlsLmNvbSIsImlhdCI6MTcyOTI2ODE2OCwiZXhwIjoxNzI5MjgyNTY4fQ.VligBh-P6T3q5SJWL76qsY_lxvNqwNCf7HPGiqTASc0	23	2024-10-18 16:16:08.296	f
178	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIzLCJlbWFpbCI6ImFkZXNpbi5hYWRpbzQzQGdtYWlsLmNvbSIsImlhdCI6MTcyOTM1OTgyNiwiZXhwIjoxNzI5Mzc0MjI2fQ.fZmQ7eAmzX9AEgjT39ujAL8b00dvqRsPqrF0ZnG5HtM	23	2024-10-19 17:43:46.792	f
179	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI1LCJlbWFpbCI6ImFkZXNpLm5hYWRpbzQzQGdtYWlsLmNvbSIsImlhdCI6MTcyOTM2MTI3NSwiZXhwIjoxNzI5Mzc1Njc1fQ.FMCK5OlVhSNk_vQ3YL3BAL79pzYwCoEKdIxIi9jZFJs	25	2024-10-19 18:07:55.527	f
180	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6ImFkZXMuaW5hYWRpbzQzQGdtYWlsLmNvbSIsImlhdCI6MTcyOTM2MjQwMCwiZXhwIjoxNzI5Mzc2ODAwfQ.7P0yYw1rlvVNOPMKXCh3ZyEYLlLjDmp-jIwaJc5WCdI	27	2024-10-19 18:26:40.213	f
181	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI1LCJlbWFpbCI6ImFkZXNpLm5hYWRpbzQzQGdtYWlsLmNvbSIsImlhdCI6MTcyOTM3MTU0OSwiZXhwIjoxNzI5Mzg1OTQ5fQ.YVZAgqcJ7dn4yNVa_oW2DMc4zRr9MfUzuTjbff9Jk_M	25	2024-10-19 20:59:09.696	f
182	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIzLCJlbWFpbCI6ImFkZXNpbi5hYWRpbzQzQGdtYWlsLmNvbSIsImlhdCI6MTcyOTM3MTk4OSwiZXhwIjoxNzI5Mzg2Mzg5fQ.uonbhUStMKK10eHN2OYMjjt_O3260Djy6xHSP3oORTI	23	2024-10-19 21:06:29.137	f
183	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEyLCJlbWFpbCI6ImFkZXNpbmEuYWRpbzQzQGdtYWlsLmNvbSIsImlhdCI6MTcyOTM3MjAxMSwiZXhwIjoxNzI5Mzg2NDExfQ.ZTFF6WjbUR1UCUw6LgjCYAT_w2b4HhCt_oZrgs24itA	12	2024-10-19 21:06:51.026	f
184	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjIxLCJlbWFpbCI6ImFyZW1vcGlwZWxvbHV3YUBnbWFpbC5jb20iLCJpYXQiOjE3Mjk3NzI0NTksImV4cCI6MTcyOTc4Njg1OX0.NhiKPj7CP0kdxOwqgKeuMqgEh0w7tlt8OkCoXe90CMs	21	2024-10-24 12:20:59.638	f
\.


--
-- Data for Name: Notification; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Notification" (id, "userId", "adminId", "merchantId", title, content, is_read, read_at, sent_by, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: Payment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Payment" (id, payment_ref, date_paid, amount_paid, payment_status, balance_amount, station_id, meter_number, payment_category, payment_type, biller, commission, energy_unit, energy_token, asset_request_id, user_id, merchant_id, "createdAt", "updatedAt", uuid, is_scheduled, schedule_end, schedule_freq, schedule_start) FROM stdin;
1	qTPereJoy9Bx	2024-06-09 15:29:05.76	28376250	successful	\N	\N	\N	asset	debit	\N	\N	\N	\N	5	26	\N	2024-06-04 15:29:05.762	2024-06-04 15:29:05.762	ad6ce2e0-4f37-4847-b9cb-7bd07d8d6ca6	f	\N	monthly	\N
2	IE_LCWGVNH	2024-06-28 10:26:53.783	100	pending	\N	\N	43901777128	bill	debit	Ikeja Electric Plc	10	\N	\N	\N	27	\N	2024-06-28 10:26:53.786	2024-06-28 10:26:53.786	3251e40a-8d2c-4554-95b0-2776f6e9fd4a	f	\N	monthly	\N
3	IE_0XWD0FX	2024-06-28 10:27:17.579	100	pending	\N	\N	43901777128	bill	debit	Ikeja Electric Plc	10	\N	\N	\N	27	\N	2024-06-28 10:27:17.58	2024-06-28 10:27:17.58	e4c97b0f-1bbc-4a71-8341-6675a0f6c980	f	\N	monthly	\N
4	IE_Q2V9LW0	2024-06-28 10:52:50.345	100	pending	\N	\N	43901777128	bill	debit	Ikeja Electric Plc	10	\N	\N	\N	27	\N	2024-06-28 10:52:50.346	2024-06-28 10:52:50.346	0862d09e-86f7-4c83-9530-7eec3da0a918	f	\N	monthly	\N
5	IE_GECN0JR	2024-06-28 10:53:08.526	500	pending	\N	\N	43901777128	bill	debit	Ikeja Electric Plc	10	\N	\N	\N	27	\N	2024-06-28 10:53:08.527	2024-06-28 10:53:08.527	2dcaae0b-167e-41e1-933f-bcc7eef30753	f	\N	monthly	\N
6	IE_V31V6HC	2024-06-28 10:58:36.915	500	pending	\N	\N	43901777128	bill	debit	Ikeja Electric Plc	10	\N	\N	\N	27	\N	2024-06-28 10:58:36.916	2024-06-28 10:58:36.916	fcc27d2a-e8cc-4276-84c9-b136e08f2f71	f	\N	monthly	\N
7	IE_9NLJ0KP	2024-06-28 17:20:24.61	600	pending	\N	\N	43901777128	bill	debit	Ikeja Electric Plc	10	\N	\N	\N	27	\N	2024-06-28 17:20:24.612	2024-06-28 17:20:24.612	039e2771-5308-4e08-9ebb-ba5b065a43f2	f	\N	monthly	\N
8	IE_DU9DZM9	2024-06-28 18:21:45.176	600	successful	\N	\N	02160254468	bill	debit	Abuja Electricity Distribution Company	10	2.7	token: 25348684603468011977	\N	27	\N	2024-06-28 18:21:45.178	2024-06-28 18:21:50.054	560044b3-d579-489a-a09b-82ecca059cac	f	\N	monthly	\N
9	IE_D1GIRXB	2024-06-28 19:30:19.227	600	successful	\N	\N	02160254468	bill	debit	Abuja Electricity Distribution Company	10	2.7	token: 06799811504310102501	\N	27	\N	2024-06-28 19:30:19.236	2024-06-28 19:30:23.256	bcb51526-f497-4307-96dd-976dbe8df080	f	\N	monthly	\N
10	IE_GXB1F9X	2024-06-28 19:31:20.688	510	successful	\N	\N	02160254468	bill	debit	Abuja Electricity Distribution Company	10	2.3	token: 72004465770947091917	\N	27	\N	2024-06-28 19:31:20.689	2024-06-28 19:31:24.386	b607f781-6dcd-45ea-a263-935905109c58	f	\N	monthly	\N
11	IE_NC5N5UL	2024-07-04 02:08:32.033	1000	pending	\N	\N	02160254468	bill	debit	Abuja Electricity Distribution Company	10	\N	\N	\N	27	\N	2024-07-04 02:08:32.034	2024-07-04 02:08:32.034	da4ae01b-cf7e-432a-ade9-cf60d20abb88	f	\N	monthly	\N
12	IE_MX5KMX2	2024-07-04 02:11:22.623	1000	pending	\N	\N	02160254468	bill	debit	Abuja Electricity Distribution Company	10	\N	\N	\N	27	\N	2024-07-04 02:11:22.625	2024-07-04 02:11:22.625	cc69dee4-80f2-465e-b7a5-07fdb7475073	f	\N	monthly	\N
13	IE_M2M6S4P	2024-07-04 02:13:34.797	1000	pending	\N	\N	02160254468	bill	debit	Abuja Electricity Distribution Company	10	\N	\N	\N	27	\N	2024-07-04 02:13:34.798	2024-07-04 02:13:34.798	aa307525-5cf4-4b10-b5b7-7f2eb59d8923	f	\N	monthly	\N
14	IE_VDLNBXH	2024-07-04 02:15:01.235	1000	pending	\N	\N	02160254468	bill	debit	Abuja Electricity Distribution Company	10	\N	\N	\N	27	\N	2024-07-04 02:15:01.236	2024-07-04 02:15:01.236	3304f2b5-81e7-481f-8895-7f5e87deb5b1	f	\N	monthly	\N
15	IE_3A0LNAA	2024-07-04 02:17:13.484	500	pending	\N	\N	02160254468	bill	debit	Abuja Electricity Distribution Company	10	\N	\N	\N	27	\N	2024-07-04 02:17:13.485	2024-07-04 02:17:13.485	87c8a2ac-0180-4496-b80c-e7f61d8c733b	f	\N	monthly	\N
16	IE_IRKK1R3	2024-07-04 02:17:32.331	500	pending	\N	\N	02160254468	bill	debit	Abuja Electricity Distribution Company	10	\N	\N	\N	27	\N	2024-07-04 02:17:32.331	2024-07-04 02:17:32.331	2aa9c84c-16e9-4cde-b1be-cb9c3a51fd29	f	\N	monthly	\N
17	IE_TMDGZLM	2024-07-04 02:19:21.847	1000	pending	\N	\N	02160254468	bill	debit	Abuja Electricity Distribution Company	10	\N	\N	\N	27	\N	2024-07-04 02:19:21.848	2024-07-04 02:19:21.848	9e326b8e-c583-475f-ac69-558e3654e828	f	\N	monthly	\N
18	IE_UXQ919I	2024-07-04 02:19:43.076	1000	pending	\N	\N	02160254468	bill	debit	Abuja Electricity Distribution Company	10	\N	\N	\N	27	\N	2024-07-04 02:19:43.077	2024-07-04 02:19:43.077	8944301a-9692-41bc-a376-e3267a6e34a7	f	\N	monthly	\N
19	IE_T2V8OI5	2024-07-08 21:22:51.497	10000	successful	\N	\N	\N	deposit	credit	\N	\N	\N	\N	\N	27	\N	2024-07-08 21:22:51.498	2024-07-08 21:22:51.498	ffc69088-fa4a-44d2-a01d-a4b26ae79659	f	\N	monthly	\N
20	IE_41XRDE4	2024-07-08 21:33:19.46	10000	successful	\N	\N	\N	deposit	credit	\N	\N	\N	\N	\N	27	\N	2024-07-08 21:33:19.461	2024-07-08 21:33:19.461	0dbc2027-35b2-4d5c-bb27-84a0c8797588	f	\N	monthly	\N
21	IE_42XRDE4	2024-07-08 21:33:19.46	10000	successful	\N	\N	\N	merchant	credit	\N	\N	\N	\N	\N	\N	8	2024-07-08 21:33:19.461	2024-07-08 21:33:19.461	0db12027-35b2-4d5c-bb27-84a0c8797588	f	\N	monthly	\N
22	qTPereJoy9Bx	2024-07-20 11:10:57.637	10000000	successful	\N	\N	\N	asset	debit	\N	\N	\N	\N	72	27	\N	2024-07-20 11:10:57.638	2024-07-20 11:10:57.638	84c2c7a0-2a79-48ff-8194-14110a8817b0	f	\N	monthly	\N
23	qTPereJoy9Bx	2024-07-20 11:16:19.156	20570000	successful	\N	\N	\N	asset	debit	\N	\N	\N	\N	72	27	\N	2024-07-20 11:16:19.157	2024-07-20 11:16:19.157	a1cd1f22-c217-4518-8c9b-03edd8a9b710	f	\N	monthly	\N
24	IE_56FVW7C	2024-07-31 22:52:39.853	2000	pending	\N	\N	43901777128	bill	debit	Ikeja Electric Plc	10	\N	\N	\N	27	\N	2024-07-31 22:52:39.854	2024-07-31 22:52:39.854	8fa367da-db43-4349-a640-e6f60a485d06	f	\N	monthly	\N
25	IE_HJ410N7	2024-07-31 22:52:51.152	2000	pending	\N	\N	43901777128	bill	debit	Ikeja Electric Plc	10	\N	\N	\N	27	\N	2024-07-31 22:52:51.153	2024-07-31 22:52:51.153	c6a52b66-9dce-4e16-8b8e-390d077c80f2	f	\N	monthly	\N
26	IE_L3JSIZ9	2024-08-01 22:50:25.683	1000	successful	\N	\N	02160254468	bill	debit	Abuja Electricity Distribution Company	10	4.4	token: 73271824864470485609	\N	27	\N	2024-08-01 22:50:25.685	2024-08-01 22:50:29.991	d5802b3b-f0c3-4d16-b531-57c08c1628ba	f	\N	monthly	\N
27	IE_5AGN7R0	2024-09-25 08:34:19.27	2000	pending	\N	\N	43901777128	bill	debit	Ikeja Electric Plc	10	\N	\N	\N	27	\N	2024-09-25 08:34:19.272	2024-09-25 08:34:19.272	c6564e58-0feb-4919-966f-201fa73c6ce6	f	\N	monthly	\N
28	IE_YG3AB1L	2024-09-25 08:35:08.312	2000	pending	\N	\N	43901777128	bill	debit	Ikeja Electric Plc	10	\N	\N	\N	27	\N	2024-09-25 08:35:08.313	2024-09-25 08:35:08.313	62cf368d-5b5f-40e6-b2ba-9ba3143a18cd	f	\N	monthly	\N
29	IE_TX6ZJZ9	2024-11-30 17:53:28.758	20000	pending	\N	\N	43901777128	bill	debit	Ikeja Electric Plc	10	\N	\N	\N	27	\N	2024-11-30 17:53:28.759	2024-11-30 17:53:28.759	f96abc5b-7d50-4579-9cda-6e2ee653e96a	f	\N	monthly	\N
30	IE_SJPXR32	2024-11-30 17:53:50.316	20000	pending	\N	\N	43901777128	bill	debit	Ikeja Electric Plc	10	\N	\N	\N	27	\N	2024-11-30 17:53:50.317	2024-11-30 17:53:50.317	9f447065-3520-4887-ab29-9e878f02ca22	f	\N	monthly	\N
\.


--
-- Data for Name: Repayment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Repayment" (id, asset_loan_id, payment_ref, date_paid, amount_paid, user_id, "createdAt", "updatedAt", uuid) FROM stdin;
4	4	IE_0KEY2QX	2024-04-29 00:15:30.698	2837625	14	2024-04-29 00:15:30.749	2024-04-29 00:15:30.749	\N
5	4	IE_3NXXN1V	2024-04-29 21:39:57.367	1064109.375	14	2024-04-29 21:39:57.369	2024-04-29 21:39:57.369	\N
6	4	IE_EYIKPTZ	2024-04-29 21:40:06.039	1064109.375	14	2024-04-29 21:40:06.044	2024-04-29 21:40:06.044	\N
7	4	IE_TXMLU1B	2024-04-29 21:40:13.284	1064109.375	14	2024-04-29 21:40:13.301	2024-04-29 21:40:13.301	\N
3	3	IE_0RU2YHA	2024-04-29 00:14:54.671	2837625	15	2024-04-29 00:14:54.71	2024-04-29 00:14:54.71	\N
8	3	IE_RC3U0VV	2024-04-29 21:42:31.39	1064109.375	15	2024-04-29 21:42:31.391	2024-04-29 21:42:31.391	\N
9	3	IE_3RP0HHX	2024-04-29 21:42:33.441	1064109.375	15	2024-04-29 21:42:33.443	2024-04-29 21:42:33.443	\N
10	3	IE_HBZZRYB	2024-04-29 21:42:34.878	1064109.375	15	2024-04-29 21:42:34.879	2024-04-29 21:42:34.879	\N
2	2	IE_REI7G8V	2024-04-29 00:14:30.728	2837625	26	2024-04-29 00:14:30.768	2024-04-29 00:14:30.768	\N
14	2	IE_RC1U0VV	2024-04-29 21:42:31.39	1064109.375	26	2024-04-29 21:42:31.391	2024-04-29 21:42:31.391	\N
15	2	IE_3RP1HHX	2024-04-29 21:42:33.441	1064109.375	26	2024-04-29 21:42:33.443	2024-04-29 21:42:33.443	\N
16	2	IE_HBZFRYB	2024-04-29 21:42:34.878	1064109.375	26	2024-04-29 21:42:34.879	2024-04-29 21:42:34.879	\N
1	1	IE_HEB05V6	2024-04-29 00:10:40.955	2837625	27	2024-04-29 00:10:40.995	2024-04-29 00:10:40.995	\N
17	1	IE_RC3U0VV	2024-04-29 21:42:31.39	1064109.375	27	2024-04-29 21:42:31.391	2024-04-29 21:42:31.391	\N
18	1	IE_3RP2HHX	2024-04-29 21:42:33.441	1064109.375	27	2024-04-29 21:42:33.443	2024-04-29 21:42:33.443	\N
19	1	IE_HBFZRYB	2024-04-29 21:42:34.878	1064109.375	27	2024-04-29 21:42:34.879	2024-04-29 21:42:34.879	\N
\.


--
-- Data for Name: SolarDevice; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."SolarDevice" (id, uuid, asset_request_id, device_id, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: SolarInverter; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."SolarInverter" (id, brand, model, "powerRating", "inverterCapacityWh", durability, voltage, efficiency, "outputVoltage", "maxCurrent", "batteryVoltage", "maxSolarPanelPower", weight, dimensions, "displayType", communication, "warrantyPeriod", "productFile", status, "unitPrice", "installationFee", "maintenanceFee", "deliveryFee", mppt, "modbusTelemetry", "loadShedding", "modbusAccessibility", "smartMonitoring", "batteryBackup", "merchantId", "createdAt", "updatedAt", uuid, description, depth, images, length, title, width) FROM stdin;
8	Kairos	RJU34	1000	1	3	10	1	10	10	10	250	2000	10x20x200	LCD	REQ567	2	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1720202103/products/w44s6ysqxvnv6gzhnv6u	pending	100	100	100	100	f	t	f	t	t	t	8	2024-07-05 17:55:07.159	2024-07-05 17:55:07.159	f11e769f-97cc-4287-8649-77246d4dd030	<p>TEST PRODUCT</p>	100	{"main": "https://res.cloudinary.com/dqt98b4gg/image/upload/v1720201517/products/gcmnn0r7ery1tgxsmzsh.png", "thumbnails": ["https://res.cloudinary.com/dqt98b4gg/image/upload/v1720201522/products/fcbsjbt1kzpmuzr8k65h.png"]}	100	Test Create	100
7	Life's Good	string234	100	100	10	10	10	10	10	10	10	10	10x10	LED	stringrj45	10	https://www.rto.co	pending	0	0	0	0	t	t	t	t	t	t	8	2024-07-04 21:12:17.408	2024-07-04 21:12:17.408	e2f7308a-b74a-4b70-b214-294d06b99338	string is stringing	0	{"main": "https://example.com/main.jpg", "thumbnails": ["https://example.com/thumb1.jpg", "https://example.com/thumb2.jpg"]}	0	string	0
3	Kairos	10 KVA Solar System	11	8.5	90	2000	85	900	200	200	545	200	400x400	LED	RTU-458	2	https://product-file.pdf	approved	20000000	20000	500000	50000	t	t	t	t	t	t	3	2024-04-28 17:24:47.107	2024-06-23 20:52:45.973	994eb437-d0f3-4fc0-883b-ee2c82f04424	Overview:\nThe SolarEdge SE5000H-US HD-Wave Inverter is a high-efficiency, reliable solar inverter perfect for residential and commercial use. With HD-Wave technology, it offers exceptional energy conversion and a compact design.\n\nKey Features:\n\nHigh Efficiency: 99% weighted efficiency for maximum energy yield.\nHD-Wave Technology: Compact and lightweight design with superior performance.\nSafety: Integrated arc fault protection and rapid shutdown.\nMonitoring: Built-in module-level monitoring, accessible via the SolarEdge portal and mobile app.\nDurability: IP65-rated for outdoor and indoor installations, with a 12-year extendable warranty.\nSpecifications:\n\nAC Power Output: 5000 W\nMax Input Voltage: 480 VDC\nDimensions: 17.7 x 14.6 x 6.8 inches\nWeight: 25.3 lbs\nOperating Temperature: -13°F to 140°F\nCommunications: RS485, Ethernet, Wi-Fi (optional), Cellular (optional)\nApplications:\nSuitable for residential and small commercial systems, compatible with various solar modules.	\N	{"main": "https://res.cloudinary.com/dqt98b4gg/image/upload/v1720201517/products/gcmnn0r7ery1tgxsmzsh.png", "thumbnails": ["https://res.cloudinary.com/dqt98b4gg/image/upload/v1720201522/products/fcbsjbt1kzpmuzr8k65h.png"]}	\N	\N	\N
9	IE	RJU34	0	10	4	10	1	10	10	10	10	1000	10x20x200	LCD	REQ567	2	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1720250180/products/kav1qc2nuytn8djes0ii	pending	1000000	100000	120000	99998	f	f	f	f	f	f	8	2024-07-06 07:16:28.606	2024-07-06 07:16:28.606	9b3acbc6-ce0b-4624-9e0c-919404fd490f	<p>TESTING PRODUCT 3</p>	200	{"main": "https://res.cloudinary.com/dqt98b4gg/image/upload/v1720249998/products/vlmbovngzo7wzne6be92.png", "thumbnails": ["https://res.cloudinary.com/dqt98b4gg/image/upload/v1720250040/products/tdnjfoplsxalbpocagkx.png"]}	200	Test Product	200
1	Kairos	10 KVA Solar System	10	8.5	90	2000	85	900	200	200	545	200	400x400	LED	RTU-458	2	https://product-file.pdf	approved	200125000	20000000	500000	50000	t	t	t	t	t	t	3	2024-04-28 17:23:31.079	2024-04-28 19:56:08.225	994eb437-d0f3-4fc0-883b-ee2c82f04404	Overview:\nThe SolarEdge SE5000H-US HD-Wave Inverter is a high-efficiency, reliable solar inverter perfect for residential and commercial use. With HD-Wave technology, it offers exceptional energy conversion and a compact design.\n\nKey Features:\n\nHigh Efficiency: 99% weighted efficiency for maximum energy yield.\nHD-Wave Technology: Compact and lightweight design with superior performance.\nSafety: Integrated arc fault protection and rapid shutdown.\nMonitoring: Built-in module-level monitoring, accessible via the SolarEdge portal and mobile app.\nDurability: IP65-rated for outdoor and indoor installations, with a 12-year extendable warranty.\nSpecifications:\n\nAC Power Output: 5000 W\nMax Input Voltage: 480 VDC\nDimensions: 17.7 x 14.6 x 6.8 inches\nWeight: 25.3 lbs\nOperating Temperature: -13°F to 140°F\nCommunications: RS485, Ethernet, Wi-Fi (optional), Cellular (optional)\nApplications:\nSuitable for residential and small commercial systems, compatible with various solar modules.	\N	{"main": "https://res.cloudinary.com/dqt98b4gg/image/upload/v1720201517/products/gcmnn0r7ery1tgxsmzsh.png", "thumbnails": ["https://res.cloudinary.com/dqt98b4gg/image/upload/v1720201522/products/fcbsjbt1kzpmuzr8k65h.png"]}	\N	\N	\N
2	Kairos	10 KVA Solar System	10	8.5	90	2000	85	900	200	200	545	200	400x400	LED	RTU-458	2	https://product-file.pdf	approved	20000000	20000	500000	50000	t	t	t	t	t	t	3	2024-04-28 17:24:38.658	2024-06-13 16:44:15.843	994eb437-d0f3-4fc0-883b-ee2c82f04414	Overview:\nThe SolarEdge SE5000H-US HD-Wave Inverter is a high-efficiency, reliable solar inverter perfect for residential and commercial use. With HD-Wave technology, it offers exceptional energy conversion and a compact design.\n\nKey Features:\n\nHigh Efficiency: 99% weighted efficiency for maximum energy yield.\nHD-Wave Technology: Compact and lightweight design with superior performance.\nSafety: Integrated arc fault protection and rapid shutdown.\nMonitoring: Built-in module-level monitoring, accessible via the SolarEdge portal and mobile app.\nDurability: IP65-rated for outdoor and indoor installations, with a 12-year extendable warranty.\nSpecifications:\n\nAC Power Output: 5000 W\nMax Input Voltage: 480 VDC\nDimensions: 17.7 x 14.6 x 6.8 inches\nWeight: 25.3 lbs\nOperating Temperature: -13°F to 140°F\nCommunications: RS485, Ethernet, Wi-Fi (optional), Cellular (optional)\nApplications:\nSuitable for residential and small commercial systems, compatible with various solar modules.	\N	{"main": "https://res.cloudinary.com/dqt98b4gg/image/upload/v1720201517/products/gcmnn0r7ery1tgxsmzsh.png", "thumbnails": ["https://res.cloudinary.com/dqt98b4gg/image/upload/v1720201522/products/fcbsjbt1kzpmuzr8k65h.png"]}	\N	\N	\N
4	Kairos	3.5 KVA Solar System	11	3.5	90	2000	85	900	200	200	545	200	400x400	LED	RTU-458	2	https://product-file.pdf	approved	20000000	20000	500000	50000	t	t	t	t	t	t	3	2024-04-28 17:24:47.107	2024-06-23 21:59:30.444	994eb437-d0f3-4fc0-883b-ee2c82f044224	Overview:\nThe SolarEdge SE5000H-US HD-Wave Inverter is a high-efficiency, reliable solar inverter perfect for residential and commercial use. With HD-Wave technology, it offers exceptional energy conversion and a compact design.\n\nKey Features:\n\nHigh Efficiency: 99% weighted efficiency for maximum energy yield.\nHD-Wave Technology: Compact and lightweight design with superior performance.\nSafety: Integrated arc fault protection and rapid shutdown.\nMonitoring: Built-in module-level monitoring, accessible via the SolarEdge portal and mobile app.\nDurability: IP65-rated for outdoor and indoor installations, with a 12-year extendable warranty.\nSpecifications:\n\nAC Power Output: 5000 W\nMax Input Voltage: 480 VDC\nDimensions: 17.7 x 14.6 x 6.8 inches\nWeight: 25.3 lbs\nOperating Temperature: -13°F to 140°F\nCommunications: RS485, Ethernet, Wi-Fi (optional), Cellular (optional)\nApplications:\nSuitable for residential and small commercial systems, compatible with various solar modules.	\N	{"main": "https://res.cloudinary.com/dqt98b4gg/image/upload/v1720201517/products/gcmnn0r7ery1tgxsmzsh.png", "thumbnails": ["https://res.cloudinary.com/dqt98b4gg/image/upload/v1720201522/products/fcbsjbt1kzpmuzr8k65h.png"]}	\N	\N	\N
5	Kairos	2.5 KVA Solar System	11	2.5	90	2000	85	900	200	200	545	200	400x400	LED	RTU-458	2	https://product-file.pdf	declined	20000000	20000	500000	50000	t	t	t	t	t	t	3	2024-04-28 17:24:47.107	2024-06-14 09:33:49.417	994eb437-d0f3-4fc0-883b-ee2c82f044274	Overview:\nThe SolarEdge SE5000H-US HD-Wave Inverter is a high-efficiency, reliable solar inverter perfect for residential and commercial use. With HD-Wave technology, it offers exceptional energy conversion and a compact design.\n\nKey Features:\n\nHigh Efficiency: 99% weighted efficiency for maximum energy yield.\nHD-Wave Technology: Compact and lightweight design with superior performance.\nSafety: Integrated arc fault protection and rapid shutdown.\nMonitoring: Built-in module-level monitoring, accessible via the SolarEdge portal and mobile app.\nDurability: IP65-rated for outdoor and indoor installations, with a 12-year extendable warranty.\nSpecifications:\n\nAC Power Output: 5000 W\nMax Input Voltage: 480 VDC\nDimensions: 17.7 x 14.6 x 6.8 inches\nWeight: 25.3 lbs\nOperating Temperature: -13°F to 140°F\nCommunications: RS485, Ethernet, Wi-Fi (optional), Cellular (optional)\nApplications:\nSuitable for residential and small commercial systems, compatible with various solar modules.	\N	{"main": "https://res.cloudinary.com/dqt98b4gg/image/upload/v1720201517/products/gcmnn0r7ery1tgxsmzsh.png", "thumbnails": ["https://res.cloudinary.com/dqt98b4gg/image/upload/v1720201522/products/fcbsjbt1kzpmuzr8k65h.png"]}	\N	\N	\N
6	Kairos	20 KVA Solar System	11	20	90	2000	85	900	200	200	545	200	400x400	LED	RTU-458	2	https://product-file.pdf	approved	20000000	20000	500000	50000	t	t	t	t	t	t	3	2024-04-28 17:24:47.107	2024-06-14 09:32:07.344	994eb437-d0f3-4fc0-883b-ee2c82f0445074	Overview:\nThe SolarEdge SE5000H-US HD-Wave Inverter is a high-efficiency, reliable solar inverter perfect for residential and commercial use. With HD-Wave technology, it offers exceptional energy conversion and a compact design.\n\nKey Features:\n\nHigh Efficiency: 99% weighted efficiency for maximum energy yield.\nHD-Wave Technology: Compact and lightweight design with superior performance.\nSafety: Integrated arc fault protection and rapid shutdown.\nMonitoring: Built-in module-level monitoring, accessible via the SolarEdge portal and mobile app.\nDurability: IP65-rated for outdoor and indoor installations, with a 12-year extendable warranty.\nSpecifications:\n\nAC Power Output: 5000 W\nMax Input Voltage: 480 VDC\nDimensions: 17.7 x 14.6 x 6.8 inches\nWeight: 25.3 lbs\nOperating Temperature: -13°F to 140°F\nCommunications: RS485, Ethernet, Wi-Fi (optional), Cellular (optional)\nApplications:\nSuitable for residential and small commercial systems, compatible with various solar modules.	\N	{"main": "https://res.cloudinary.com/dqt98b4gg/image/upload/v1720201517/products/gcmnn0r7ery1tgxsmzsh.png", "thumbnails": ["https://res.cloudinary.com/dqt98b4gg/image/upload/v1720201522/products/fcbsjbt1kzpmuzr8k65h.png"]}	\N	\N	\N
10	IE	RJU34	100	10	1	10	1	10	10	10	10	1000	10x20x200	LED	REQ567	2	https://res.cloudinary.com/dqt98b4gg/raw/upload/v1721595769/products/y6fxsqg9ucd2gyryubmk	pending	1000000	100000	120000	99998	t	t	f	f	t	t	8	2024-07-20 21:02:53.125	2024-07-20 21:02:53.125	409e8b19-d553-4a61-a666-d78e5aec6a06	<p>Testing Product</p>	200	{"main": "https://res.cloudinary.com/dqt98b4gg/image/upload/v1721595734/products/eumc33puypvopmorfthh.png", "thumbnails": []}	200	Test Product	200
\.


--
-- Data for Name: User; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."User" (id, uuid, firstname, lastname, fullname, email, phone, password, security_pin, "profileImage", "lastLogin", "lastLoginIp", "appVersion", platform, "walletBalance", "transactionPin", "regStep", "isEmailVerified", "isPhoneVerified", "isPinSet", "isTagSet", status, "isDeleted", "isCompleted", "createdAt", "updatedAt") FROM stdin;
1	65ace7f4-e36b-4fe9-801c-58b1688df3c5	Doe	John	\N	oloruntobaikeoluwa@gmail.com	2349034318666	\N	123456	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	completed	t	f	f	f	t	f	f	2024-03-06 12:03:17.681	2024-03-07 10:48:09.143
14	7933eaf3-f91b-4951-838d-64f1b04771a2	Adesua	Faith	\N	oloruntobaike.oluwa@gmail.com	2349034318667	\N	$2b$10$596KiH7T4pjZzeT6mRerI.8/ihvuLZEWGuiooNKNxNZSgF7cMtFmW	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-03-07 13:44:45.386	2024-03-07 13:44:45.386
15	4ade41c6-04e0-4949-a3f3-7c02e71eb69d	Earnest	Chimemzie	\N	oloruntobaikeo.luwa@gmail.com	2349034318668	\N	$2b$10$.IyBo08pBJt8DC/45J7om.tP4H7d22H7gW8Y/QbNAPof1FoWPDOHC	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	completed	f	f	f	f	t	f	f	2024-03-07 13:45:43.071	2024-03-07 14:06:27.233
26	e2bcde1a-2ea1-4990-876f-f1d912925739	Mr.	Kizito	\N	nsikak@gmail.com	234904318666	\N	$2b$10$596KiH7T4pjZzeT6mRerI.8/ihvuLZEWGuiooNKNxNZSgF7cMtFmW	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-04-28 14:01:14.436	2024-04-28 14:01:14.436
2	30235032-e5c7-451f-b3d1-d701c4617d6b	Qazeem	Abiodun 	\N	adelani@gmail.com	2348103963814	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-08 16:47:25.049	2024-06-08 16:47:25.049
3	a1a6ff4a-ec80-4810-946e-9c4281a39bf5	Qazeem	Abiodun 	\N	adelaniddddd@gmail.com	2348103963817	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-08 16:47:59.3	2024-06-08 16:47:59.3
4	8f1415c1-735d-4c15-b922-604f1e4d1e21	qazeem	qudus	\N	adelaniiiiii@gmail.com	2348012345678	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-08 16:49:39.237	2024-06-08 16:49:39.237
5	1565e08f-e60d-4bdc-8cb5-38f5995cf9a4	Adegoke	Qazeem	\N	qudusqazeem232@gmail.com	2344444444468	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-08 16:53:35.373	2024-06-08 16:53:35.373
6	e5124e0d-7ffa-4144-ad7b-d62e4965a693	Adegoke	Qazeem	\N	qudusqazeem290@gmail.com	2344444444445	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-08 17:09:59.997	2024-06-08 17:09:59.997
7	c97d2e56-9425-4ad4-acf2-b3cb96effd48	Mr.	Nsikak	\N	habe@haislot.com	2349045317666	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-08 17:28:46.302	2024-06-08 17:28:46.302
8	59f398e4-dcd2-43d2-84ca-940f3e812b8a	Mr.	Nsikak	\N	ikeoluwa@tryitoju.com	2349005318666	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-08 17:29:40.694	2024-06-08 17:29:40.694
9	4ef571e1-d82c-4565-8b2f-e98ab3f930c8	Mr.	Nsikak	\N	ikeoluw.a@tryitoju.com	2348005318666	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-08 17:31:45.494	2024-06-08 17:31:45.494
10	a6e6112a-558e-4a4d-83e4-38b713e8a436	Mr.	Nsikak	\N	ikeolu.wa@tryitoju.com	2348085318666	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-08 17:33:46.205	2024-06-08 17:33:46.205
11	dd7992d2-e978-4ffd-9ce5-90a9583905ee	Mr.	Nsikak	\N	ike.oluwa@tryitoju.com	2348185318666	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-08 17:36:31.609	2024-06-08 17:36:31.609
12	3add45e4-0010-4dc2-9236-837a4a1b7469	Mr.	Nsikak	\N	ikeo.luwa@tryitoju.com	2348985318666	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-08 17:37:31.997	2024-06-08 17:37:31.997
13	8f018ee0-4a5a-45ef-beba-6909c4e4940a	Mr.	Nsikak	\N	i.keoluwa@tryitoju.com	2358985318666	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-08 17:48:53.815	2024-06-08 17:48:53.815
16	84bdc69a-2a4f-4a9d-acaa-ba7b49cef6f1	Mr.	Nsikak	\N	ike@wano.app	23581666	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-08 18:00:41.917	2024-06-08 18:00:41.917
17	16d54f39-63ad-434a-bd0c-03bd6c1c220b	Adegoke	Qazeem	\N	qudusqazeem221@gmail.com	2344444444466	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-08 18:04:24.1	2024-06-08 18:04:24.1
18	0a2cc4ea-e3bb-4b6f-b721-8556a81f439c	Adegoke	Qazeem	\N	qudusqazeem51@gmail.com	2344444444470	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-08 18:17:37.464	2024-06-08 18:17:37.464
19	d534d196-76b7-4a0a-a633-e593164f0f35	Adegoke	Qazeem	\N	qudusqazeem5901@gmail.com	2344444444477	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-08 18:18:30.189	2024-06-08 18:18:30.189
20	b20eb0df-2fd9-4e42-abdd-04c4ab075a62	Adegoke	Qazeem	\N	qudusqazeem106@gmail.com	2344444444471	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-08 18:19:24.518	2024-06-08 18:19:24.518
21	9fa2bae0-6c32-413d-9d42-2eb900e6dcd7	Adegoke	Qazeem	\N	qudusqazeem1069@gmail.com	2344444324468	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-08 18:25:25.735	2024-06-08 18:25:25.735
22	61b1560f-3ca2-420a-a011-bda492d7ed4e	Adegoke	Qazeem	\N	qudusqazeem174@gmail.com	2344444444454	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	security_pin	t	f	f	f	t	f	f	2024-06-08 18:28:52.334	2024-06-08 18:29:53.041
23	abe9573a-9cf7-43dd-bc61-2689ff6d399e	Adegoke	Qazeem	\N	qudusqazeem204@gmail.com	2344444444442	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	security_pin	t	f	f	f	t	f	f	2024-06-08 18:46:59.317	2024-06-08 18:50:04.21
24	1ebf0785-81d0-4f2b-8d90-ee3bb93639cf	Adegoke	Qazeem	\N	qudusqazeem275@gmail.com	2344444444456	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-08 18:51:23.464	2024-06-08 18:51:23.464
25	6eb8ae3e-ae31-4380-9f47-4a17df813092	\N	\N	\N	qudusqazeem291@gmail.com	\N	\N	$2b$10$V5zR.5D5WkI8nh0ssgAmDOToyUC9XuVGWy5anILuXQjJTHeMyBSgO	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	completed	t	f	f	f	t	f	f	2024-06-08 18:51:58.83	2024-06-08 18:52:32.572
30	710791cb-7bb4-49aa-bca5-7c5f9f23a0c9	Adegoke	Qazeem	\N	qudusqazeem147@gmail.com	2344444444455	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-09 17:23:22.404	2024-06-09 17:23:22.404
28	fcd18179-0867-4d23-930c-916af9933262	\N	\N	\N	qudusqazeem156@gmail.com	\N	\N	$2b$10$znaLbeNl8L3stKXPm8ROd.m8ZIVhh1nmSXj4JxiW6Z4GU2eHNlsce	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	completed	t	f	f	f	t	f	f	2024-06-08 19:02:57.778	2024-06-08 19:03:29.048
27	a90a81d8-22a9-47c8-8a5c-95a1c14a8261	Willam	Banny	\N	pirojit579@haislot.com	2349045318663	\N	$2b$10$eq6y76VowzcWmXT9l5ol4eE.cCeG3H7VocP7RstlrP.WLvn8uRoPu	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	25490	\N	completed	t	f	f	f	t	f	f	2024-04-28 14:02:37.732	2024-08-01 22:50:29.812
31	f94c9062-6bdf-4a02-a562-13b6148fb3f1	Qazeem	Adelani	\N	jerry24@gmail.com	2348103963819	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	security_pin	t	f	f	f	t	f	f	2024-06-09 19:57:37.745	2024-06-09 19:58:39.181
32	04e5ecef-d488-4e50-91f6-9daf39a2125e	Adegoke	Qazeem	\N	qudusqazeem87@gmail.com	2348103983917	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-09 20:02:30.665	2024-06-09 20:02:30.665
45	23a06ce0-5f85-4963-91fd-c5af155106c6	Adegoke	Qazeem	\N	qudusqazeem176@gmail.com	2348103973913	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-25 17:25:07.205	2024-06-25 17:25:07.205
33	78413f6d-29c2-4508-9b89-8b30f24f07fd	\N	\N	\N	qudusqazeem144@gmail.com	\N	\N	$2b$10$MYSysL.0X.3MqVpYVkFv/.eiRH7ldpZ83pSqeHUmXm92aNpYPK6.u	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	completed	t	f	f	f	t	f	f	2024-06-09 20:03:21.739	2024-06-09 20:04:31.751
42	35c198db-3c4d-41eb-a430-0db7d03b6efe	Mr	Bari	Mr Bari	bari@ieapis.com	26482245323	$2b$10$xxj/WgI.e.Xgm1minJabO.b.64r0DKfl.rpjom2cmnGzLkDa6eKK2	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	basic_info	f	f	f	f	t	f	f	2024-06-13 07:43:33.105	2024-06-14 07:43:33.105
46	48579dce-46fb-496f-91a3-9a383b5f23da	Adegoke	Qazeem	\N	qudusqazeem277@gmail.com	2344444444451	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-28 12:17:42.453	2024-06-28 12:17:42.453
40	21ead945-477f-4214-a77a-1392dd4b8c70	Mr	Mustapha	Mr Mustapha	mustapha@ieapis.com	26472345323	$2b$10$tl.6KJ211gZGiNKctL2QKuJVrdQ/rlHyVpK1RZr8ZIZ8I8E0qGSd2	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	basic_info	f	f	f	f	t	f	f	2024-06-13 07:42:51.322	2024-06-14 07:42:51.322
39	0dbacae2-4919-4662-b558-d34fe51cf7e9	Mr	Bright	Mr Bright	bright@ieapis.com	26452345323	$2b$10$.NCVyJswHMZ7CPx2n9SZtO4w5eo2etVO4p1jfVRAyE92QNhbLgwR6	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	basic_info	f	f	f	f	t	f	f	2024-06-13 07:42:21.925	2024-06-14 07:42:21.925
38	c61dd817-df7a-4f57-9044-e7a386b45d85	Dr	Maurice	Dr Maurice	maurice@ieapis.com	23452345323	$2b$10$1rTgyv8tYwzdCaiCqQiQyOJxctDkAzNOp0bKu0yLyt0125VvHes6i	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	basic_info	f	f	f	f	t	f	f	2024-06-13 07:41:46.097	2024-06-14 07:41:46.097
37	eb92ad06-04b8-4d3d-98d3-8ccd3adfa77c	Mr	Garba	Mr Garba	garba@ieapis.com	23442345323	$2b$10$RykDiGCdnE4nasVa6nJEcOt7SIXg.QJmYoWMj4yY52BZg0ALRHrZm	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	basic_info	f	f	f	f	t	f	f	2024-06-13 07:41:12.026	2024-06-14 07:41:12.026
36	8739fdea-9450-4cda-94ea-873312426328	Preciso	Agro	Preciso Agro	agro@ieapis.com	23422345323	$2b$10$gBGZzeIhiQwfPWFC129FUeLE509j7SYvcuRg4pdQnU72kyu70ynci	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	basic_info	f	f	f	f	t	f	f	2024-06-13 07:40:19.449	2024-06-14 07:40:19.449
35	29ffd5d6-5758-4bd9-a1a6-b0e7d7e5eb8d	HOF	Kairos	HOF Kairos	kairos@ieapis.com	234212345323	$2b$10$BsyJkUjxN/XYwaaA3Vj4ROxy74N.OVvnpzOfMAw6qFvYCtWO5eC8.	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	basic_info	f	f	f	f	t	f	f	2024-06-13 07:03:24.659	2024-06-14 07:03:24.659
47	d0350196-5e95-43c9-85c3-31efe041e463	Adegoke	Qazeem	\N	qudusqazeem247@gmail.com	2344444444463	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-28 12:29:16.495	2024-06-28 12:29:16.495
41	69bb046b-75dd-4a6e-8ba8-25a10046abbe	Mr	Kelvin	Mr Kelvib	kelvin@ieapis.com	26472245323	$2b$10$HolbWSoBE0TCNR7ZDxsn3uXoMd.sSvDUHVAWKOvglIya.G4qtm/bu	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	basic_info	f	f	f	f	t	f	f	2024-06-13 07:43:05.665	2024-06-14 07:43:05.665
43	1d1361d7-d26e-4dec-9260-b8bc6b15eced	Adegoke	Qazeem	\N	qudusqazeem41@gmail.com	2344444444446	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-19 13:12:34.036	2024-06-19 13:12:34.036
44	905f92e7-52af-4fd6-b62d-2e0fa99b0b12	Adegoke	Qazeem	\N	qudusqazeem249@gmail.com	2344444444452	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-22 06:56:54.691	2024-06-22 06:56:54.691
48	1e356a44-6a6a-4869-b89d-c4167857ba83	Abiodun	Mr	\N	abiodungotfev@gmail.com	23409023444	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-06-28 13:50:45.576	2024-06-28 13:50:45.576
53	6cce43d3-01b5-42a9-9bbc-4a0a5ccb2dd3	Abiodun	Mr	\N	ayenibolaji05@gmail.com	2340903241235	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2024-07-23 17:33:04.266	2024-07-23 17:33:04.266
55	3d2bdea3-ec39-4dbb-bdd2-0cd859ed5ed3	\N	\N	\N	abiodun.dotdev@gmail.com	\N	\N	$2b$10$gJlAYWWJFZONjULco.euBu4ggQbYQlepJbtp7cXXQPLgKk93EeDaK	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	completed	t	f	f	f	t	f	f	2024-11-30 18:25:39.451	2024-11-30 18:26:22.936
54	7c5b8ab0-96c1-481b-9f30-48d0207008cf	Dev	Bee	\N	ayenibolaji06@gmail.com	23408085456053	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	security_pin	t	f	f	f	t	f	f	2024-07-24 22:51:48.466	2024-07-24 22:54:10.408
57	8f90f2a6-f4df-4834-a9fe-ba39706e5157	Abolaji	Ayeni	\N	ayenibolaji07@gmail.com	23409025570361	\N	$2b$10$1RCELE4Ai4YqNt.oWEttTO/9wPgd6TYUlJ/MHVYNXykcRKgVYoy7C	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	completed	t	f	f	f	t	f	f	2025-05-12 12:49:49.51	2025-05-12 13:16:43.78
59	3665dce4-a493-4074-95cc-12e2e407dc69	asdgasgas	asgasg	\N	fgasg@gmail.com	23423452354342333	\N	\N	https://res.cloudinary.com/dsyajgjhk/image/upload/v1702388298/UserImage/Avatar-17_xvnumi.png	\N	\N	\N	\N	0	\N	verify_email	f	f	f	f	t	f	f	2025-05-12 13:08:52.698	2025-05-12 13:08:52.698
\.


--
-- Data for Name: UserAccessToken; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."UserAccessToken" (id, "accessToken", "userId", "createdAt", revoked) FROM stdin;
1	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc4MzYxNTksImV4cCI6MTcxNzg1MDU1OX0.Fq4NbzjK17AFG-OPCAWiHzskAqZdY-y3g-BGhot31oo	27	2024-06-08 08:42:39.863	f
2	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc4MzYyMTUsImV4cCI6MTcxNzg1MDYxNX0.f-ZilKvCjxFtEg-1JfafTAxqpvrTIhGoUjthW1q7UnE	27	2024-06-08 08:43:35.14	f
3	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc4MzYzNjAsImV4cCI6MTcxNzg1MDc2MH0.j85irVuUOm5XK8kRo8kraKkaiUZ7SEtXBn_I3WlYz4w	27	2024-06-08 08:46:00.313	f
4	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc4MzY0MDQsImV4cCI6MTcxNzg1MDgwNH0.PM7XmQfpQVwSPfNHt8ADUwxeB6pZIN_9xuo5PUokx_4	27	2024-06-08 08:46:44.743	f
5	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc4Mzc3MzMsImV4cCI6MTcxNzg1MjEzM30.yLCZmjVnuka_uveB51vB53GBLWXwyEe4GQBu-Kel1IE	27	2024-06-08 09:08:53.397	f
6	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc4Mzg3MzcsImV4cCI6MTcxNzg1MzEzN30.BNKKArFo7nKw9sE9l1FJssvAZp65E-Z7YcGTkpWRtp0	27	2024-06-08 09:25:37.005	f
7	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc4MzkyOTIsImV4cCI6MTcxNzg1MzY5Mn0.vfAzFoHqaK-5zlhh8SMzJ7wxyjrXt_z9D04mAB5ZS5M	27	2024-06-08 09:34:52.908	f
8	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc4MzkzMDAsImV4cCI6MTcxNzg1MzcwMH0.4sfYs8eKtG3T3-AegBmAPJ0nKzQjE6S1gFBTgbHqdqY	27	2024-06-08 09:35:00.126	f
9	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc4Mzk0NTEsImV4cCI6MTcxNzg1Mzg1MX0.7Jm_EWeCxakutmd8BcNlMiprWvsWJ1QlVNcKKaOfgf4	27	2024-06-08 09:37:31.008	f
10	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc4Mzk0NzYsImV4cCI6MTcxNzg1Mzg3Nn0.gQ8h8bgT933UEI4zexF4SA1xKeLszhB_0rFLRb0aO58	27	2024-06-08 09:37:56.662	f
11	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc4Mzk1MzMsImV4cCI6MTcxNzg1MzkzM30.byx1jIyL_ICk5a61yx4DLWD-rCA7VVBbgCd2BBSxZQU	27	2024-06-08 09:38:53.414	f
12	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc4Mzk1NzQsImV4cCI6MTcxNzg1Mzk3NH0.Wk9-IDmmFJ_Zptyn2Qb-YhkvlHhp9cXZxET_JmyalFg	27	2024-06-08 09:39:34.834	f
13	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc4Mzk2NzQsImV4cCI6MTcxNzg1NDA3NH0.t4jMkqjdM51t2hclg7DuM99ndgB8fkKtJ-TsalP_P2M	27	2024-06-08 09:41:14.395	f
14	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc4Mzk4MzAsImV4cCI6MTcxNzg1NDIzMH0.rgq8ibvwAGvqYXLZV4-HZVTg6INsrxOTIxp9LIsJMIY	27	2024-06-08 09:43:50.831	f
15	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc4NjUwMjAsImV4cCI6MTcxNzg3OTQyMH0.7sZWbipYTwmd92WcYZiqfil4dZYexn3zxIVQZAORcNs	27	2024-06-08 16:43:40.195	f
16	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc4Njk4NTYsImV4cCI6MTcxNzg4NDI1Nn0._m18jZVtk-boUOrLyVu9MELAHeqpM0RhsQrquNCaNKA	27	2024-06-08 18:04:16.733	f
17	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI1LCJlbWFpbCI6InF1ZHVzcWF6ZWVtMjkxQGdtYWlsLmNvbSIsImlhdCI6MTcxNzg3Mjc1MiwiZXhwIjoxNzE3ODg3MTUyfQ.A_dECZEqfLOHhpsWc7tvZmILAX5Ax0vahYAtlUEJegU	25	2024-06-08 18:52:32.588	f
18	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI4LCJlbWFpbCI6InF1ZHVzcWF6ZWVtMTU2QGdtYWlsLmNvbSIsImlhdCI6MTcxNzg3MzQwOSwiZXhwIjoxNzE3ODg3ODA5fQ.iosC4omM20ELDPtDAWQOiAWJ_KyPvfMXoEK_fk85Dzw	28	2024-06-08 19:03:29.061	t
19	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc5MjUyNTAsImV4cCI6MTcxNzkzOTY1MH0.uq9QlrcelDPd9Y4Dmimnow9uF71dLH4a_VyWo9jS3I8	27	2024-06-09 09:27:30.965	f
20	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjE1LCJlbWFpbCI6Im9sb3J1bnRvYmFpa2VvLmx1d2FAZ21haWwuY29tIiwiaWF0IjoxNzE3OTI3MTYzLCJleHAiOjE3MTc5NDE1NjN9.ojJ_6v3FTiyv2onEF-40_LJBwYmOMGebCwxm1JmZ8w0	15	2024-06-09 09:59:23.775	f
21	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjE1LCJlbWFpbCI6Im9sb3J1bnRvYmFpa2VvLmx1d2FAZ21haWwuY29tIiwiaWF0IjoxNzE3OTI3MjE2LCJleHAiOjE3MTc5NDE2MTZ9.UDoqg-2iO2PKOyWhfWsSggUd4gqQ_CRi_SpQE0gtRIg	15	2024-06-09 10:00:16.622	f
22	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjE1LCJlbWFpbCI6Im9sb3J1bnRvYmFpa2VvLmx1d2FAZ21haWwuY29tIiwiaWF0IjoxNzE3OTI3MzIyLCJleHAiOjE3MTc5NDE3MjJ9.D0MsCpRRYcs_QNEQoygX-z1lpKrwNpOwcH_XJiHPIbQ	15	2024-06-09 10:02:02.159	f
23	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjE1LCJlbWFpbCI6Im9sb3J1bnRvYmFpa2VvLmx1d2FAZ21haWwuY29tIiwiaWF0IjoxNzE3OTI3MzIzLCJleHAiOjE3MTc5NDE3MjN9.lMl2QeAlTO0WQS760BH7M7BKC-Hamm7my-IKftQMYfw	15	2024-06-09 10:02:03.573	f
24	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjE1LCJlbWFpbCI6Im9sb3J1bnRvYmFpa2VvLmx1d2FAZ21haWwuY29tIiwiaWF0IjoxNzE3OTI3OTA0LCJleHAiOjE3MTc5NDIzMDR9.zg88U9zEpOSe_xLM2-1m_Ru_YiHSbckW8wZ1GPplnEs	15	2024-06-09 10:11:44.99	f
25	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjE1LCJlbWFpbCI6Im9sb3J1bnRvYmFpa2VvLmx1d2FAZ21haWwuY29tIiwiaWF0IjoxNzE3OTI5NjQyLCJleHAiOjE3MTc5NDQwNDJ9.6fZcTu3QYHWd_nOrlsE1k8W9XjtE4_-SP6xM9XZ4AfM	15	2024-06-09 10:40:42.509	f
26	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc5NDM2OTksImV4cCI6MTcxNzk1ODA5OX0.O0DYsXm8065cUu3a6olQad2gfiMp9-aR5CPE5zCSnl8	27	2024-06-09 14:34:59.454	f
27	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc5NDQwMjUsImV4cCI6MTcxNzk1ODQyNX0.eB1E8X6qr8r0kKyB8P1wUgaulv-qT4xqtmUq6Cj03eU	27	2024-06-09 14:40:25.648	f
28	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc5NDQzODAsImV4cCI6MTcxNzk1ODc4MH0.VWX73SKlC-DI-MHyKjlg7PoEdG3T38j2r9k52XjNR_Y	27	2024-06-09 14:46:20.174	f
29	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc5NTExNTYsImV4cCI6MTcxNzk2NTU1Nn0.RSrjoHcq3ucEBS36fWtYtF_L-kICKoSwKSAwRmmeZ38	27	2024-06-09 16:39:16.311	f
30	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc5NTE4NjEsImV4cCI6MTcxNzk2NjI2MX0.h0K25x1GaTAAv8neXbbyWDb_vCQQDiG5rD28EubRmvw	27	2024-06-09 16:51:01.598	f
31	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc5NTMzOTIsImV4cCI6MTcxNzk2Nzc5Mn0.kIxFVykLv2u20Amgb-1I3w2NBzNcNHNWLelnh232IeQ	27	2024-06-09 17:16:32.457	f
32	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc5NTM4MTgsImV4cCI6MTcxNzk2ODIxOH0.Yxt-Jr6h_G8QRYhZpGmFpWssT9Ko0JJp55I7yJSj2Bc	27	2024-06-09 17:23:38.406	f
33	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc5NTk0NTMsImV4cCI6MTcxNzk3Mzg1M30.3TOYHb8k0mWzUeYDGN4eue3eJiwrZds3bHRaFAC2MB0	27	2024-06-09 18:57:33.863	f
34	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc5NjAxMzgsImV4cCI6MTcxNzk3NDUzOH0.L2BoB7DHq7gE-CI4i9X82CTrk8eJHeTuWMJ9YxRuMHk	27	2024-06-09 19:08:58.311	f
35	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc5NjExNjksImV4cCI6MTcxNzk3NTU2OX0.RenELcdqWEfwSK87HTdRQ3x4sLKXezxlGwah1_Cdf54	27	2024-06-09 19:26:09.092	f
36	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc5NjE1NzcsImV4cCI6MTcxNzk3NTk3N30.oTO-nD8sL1zzzFzDeLI7OySLR7jq_x5aH4hYGHyio1Q	27	2024-06-09 19:32:57.958	t
37	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjMzLCJlbWFpbCI6InF1ZHVzcWF6ZWVtMTQ0QGdtYWlsLmNvbSIsImlhdCI6MTcxNzk2MzQ3MSwiZXhwIjoxNzE3OTc3ODcxfQ.cmmCH8u7uxPG4IPVXR5UAYzC2L2-vt0Vq3vRbz4jvGs	33	2024-06-09 20:04:31.799	f
38	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc5NjU1OTUsImV4cCI6MTcxNzk3OTk5NX0.PZJkvh0qksiIG_WoVu2WVXPHHO88PZQ1GtyuTRcCiDk	27	2024-06-09 20:39:55.784	f
39	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTc5NjU4NjEsImV4cCI6MTcxNzk4MDI2MX0.ktZ-tOEiOvY0FH-mC63MY164W_xy_96JuOa__QOPNcc	27	2024-06-09 20:44:21.947	f
40	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTgwMjE3NjksImV4cCI6MTcxODAzNjE2OX0.58iRoBoF3kQoPmA1Hmvycv5Tzoc6RoqjLY1PRL-Y8gA	27	2024-06-10 12:16:09.758	f
41	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTgwMzA0NzAsImV4cCI6MTcxODA0NDg3MH0.i8K7JCoXbBNxs-_iLPI2Ai_eZYp84VSqWULV2RGtFMM	27	2024-06-10 14:41:10.618	f
42	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTgwMzA3NDYsImV4cCI6MTcxODA0NTE0Nn0.a5w6mgcl6pxl7ZWkXg2eBzVsYmIB366JAJU2GUN3xc0	27	2024-06-10 14:45:46.114	f
43	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTgyMjI1MzksImV4cCI6MTcxODIzNjkzOX0.2c_H-D0D69NAdZaXEOuSw2GoO8yvZ7XHxSPnEIR5CgA	27	2024-06-12 20:02:19.42	f
44	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTgyNzU5MjgsImV4cCI6MTcxODI5MDMyOH0.uUp6wq8W-lCfDiyIvIa_K-UJL9im6iO3Bd0x4pF82wc	27	2024-06-13 10:52:08.012	f
45	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTgyNzcwODEsImV4cCI6MTcxODI5MTQ4MX0.xqvOtHZ2mkF4AaPizZG6im50gxSRhR7S5Jd84BaIJVw	27	2024-06-13 11:11:21.864	f
46	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTg0MTQxNTEsImV4cCI6MTcxODQyODU1MX0.IWyB23z89JtAAvH2Vkuu3_OCPGpxBD3hesnoI0ORhoY	27	2024-06-15 01:15:51.374	f
47	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTg0MTU5MjYsImV4cCI6MTcxODQzMDMyNn0.cch-vR1OQ55KPIK_2qCILUHI3-EE_hu3dDyhNITYjEM	27	2024-06-15 01:45:26.436	f
48	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTg0MzI4MzAsImV4cCI6MTcxODQ0NzIzMH0.qA1eYHbMfDPnQGuWHLnKmKAY44zVz2K9Si5zWQw_SeY	27	2024-06-15 06:27:10.062	f
49	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTg0MzMxNTAsImV4cCI6MTcxODQ0NzU1MH0.2dOkBGl3rZqL1cs2XPHuoPK_QxvAZlKnCtOeWw-ybQM	27	2024-06-15 06:32:30.475	f
50	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTg0MzM1OTYsImV4cCI6MTcxODQ0Nzk5Nn0.TNhCLxiizlnZ_Re9EerUL25nLQLirU_we0g3MTmE4H0	27	2024-06-15 06:39:56.119	f
51	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTg0MzUxNjksImV4cCI6MTcxODQ0OTU2OX0.YaowIsPQzHAXjfu6f8uLrfPmNIHfnyg6ZO0ZgwP4sRA	27	2024-06-15 07:06:09.921	f
52	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTg0Mzg1MzUsImV4cCI6MTcxODQ1MjkzNX0.H7kUat4XGHOTZeFqdHDyMsULMy2Ga5DJ382nzTFOOK4	27	2024-06-15 08:02:15.612	f
53	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTg1NDU0MzUsImV4cCI6MTcxODU1OTgzNX0.WoUIvOWVa3rGNRrIAEeAAxi498VyFXLUzVkk8hYh0Z0	27	2024-06-16 13:43:55.501	f
54	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTg2MjM3MTQsImV4cCI6MTcxODYzODExNH0.YnWxBsqWVg3Atg_N0O1dcOYg9v1fSiPB8r1dn4dzofY	27	2024-06-17 11:28:34.861	f
55	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTg2MjYzNTYsImV4cCI6MTcxODY0MDc1Nn0.a4are5VYQu50Mh1jVP1mqYwQwAKgNdBfXSVZ6DMA0CM	27	2024-06-17 12:12:36.711	f
56	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTg3MDc3NDIsImV4cCI6MTcxODcyMjE0Mn0.ypdV1bkpLOLFjO1-L2N8bSRv0d4aUb8uQWKquAU6Hto	27	2024-06-18 10:49:02.51	f
57	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTg3MTM1ODksImV4cCI6MTcxODcyNzk4OX0.lyHv2FboVEfDoz_t0aC8k4bcJphtGo4Q39TNVO0KiYQ	27	2024-06-18 12:26:29.034	f
58	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTg3MTc2OTYsImV4cCI6MTcxODczMjA5Nn0.1pnxs0GyyyRP8wzZjn4yvvDSA75Am0jhgnjrQ0hltuk	27	2024-06-18 13:34:56.682	f
59	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTg4MDI3OTksImV4cCI6MTcxODgxNzE5OX0.1l_TzoaJfygKYBivjj4vM2Lr71KYllLI7Wzuic5zglU	27	2024-06-19 13:13:19.237	t
60	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTg4MDI5MzQsImV4cCI6MTcxODgxNzMzNH0.sxuxczc2DW5vTjENsJ3eAAENI7RsYGlyfdzyToPj_L4	27	2024-06-19 13:15:34.737	f
61	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTg4MjY1NjQsImV4cCI6MTcxODg0MDk2NH0.5NSEq6evDiwnXqAmXnTW012hk7180ghMjRoI0Iu8WEo	27	2024-06-19 19:49:24.772	f
62	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTg4MzE5NDYsImV4cCI6MTcxODg0NjM0Nn0.iZ2rYeyuhfVSg4YGS0mf0SvzAxEC_4VfiQTvtW43s8k	27	2024-06-19 21:19:06.545	f
63	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTg4MzM4NzYsImV4cCI6MTcxODg0ODI3Nn0.V2nE_4dIM8mb-4Rjs8fqa4zU12rnCKkHboaI1_OZnTY	27	2024-06-19 21:51:16.634	f
64	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTg4ODAzMDQsImV4cCI6MTcxODg5NDcwNH0.U3eNrrNOkTYK_-mn-YzNwk3GbzF23hb009GxHOHHRtw	27	2024-06-20 10:45:04.311	f
65	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTg4ODQ5OTksImV4cCI6MTcxODg5OTM5OX0.FXEx4ZvVhQqXxAP7Fa-H74ScUcCgCquxsD6kYyTcN-A	27	2024-06-20 12:03:19.582	f
66	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTg4ODUwNzMsImV4cCI6MTcxODg5OTQ3M30.B63nlXsCc6pMPQ0LyF3T9LSVAqzmCqAl5fm3A8vX3rU	27	2024-06-20 12:04:33.374	f
67	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTg5MDEwMjEsImV4cCI6MTcxODkxNTQyMX0.8VOLS039OLcsFr0Y0QoglIFpwI1tD1BJSIfwilspm5s	27	2024-06-20 16:30:21.851	f
68	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkwMDI0ODMsImV4cCI6MTcxOTAxNjg4M30.PaF5D_9CJlsxSkfuVMYtxH7vpjoZjM7AzbxE-ZoW39U	27	2024-06-21 20:41:23.841	f
69	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkwMzk0MzIsImV4cCI6MTcxOTA1MzgzMn0.64QNmES2FUvsvIP80wYXzPUXcxrucib_imjuUsw7lDE	27	2024-06-22 06:57:12.869	f
70	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkwMzk0NTAsImV4cCI6MTcxOTA1Mzg1MH0.Jgz8o6xbsXrH93abGhAgeh_d4UT2yzQi2bkHHzSXz4I	27	2024-06-22 06:57:30.7	f
71	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkwMzk3MzcsImV4cCI6MTcxOTA1NDEzN30.IphszJhAjt7cXtWc1xty5LPTTHxEHW3saPn05fM86bs	27	2024-06-22 07:02:17.212	f
72	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkwNDI3MDksImV4cCI6MTcxOTA1NzEwOX0.SN_qPCuf16K2zpORb0imzUb4AFsV4_pO7TKFqzFsJ0Q	27	2024-06-22 07:51:49.311	f
73	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkwODE4MjUsImV4cCI6MTcxOTA5NjIyNX0.TSYLGXE5HEkPf5rM9Df1bIk5trwdjj2OElgZo34iVSU	27	2024-06-22 18:43:45.9	f
74	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkxNDA1NzAsImV4cCI6MTcxOTE1NDk3MH0.6RWz4VmsEkICSLEdjgbE5BsclnwUhlcXtVmLvzKlXgA	27	2024-06-23 11:02:50.051	f
75	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkxNDcyODgsImV4cCI6MTcxOTE2MTY4OH0.C3kPYawqK3tD2ky0eS5-G0gAebWvLqQjDCmNNNW-GEE	27	2024-06-23 12:54:48.759	f
76	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkxNDkxNjYsImV4cCI6MTcxOTE2MzU2Nn0.TssXmak5FCx8rgDxWcfKmj6S1p8aPgFWsVS9YxA189E	27	2024-06-23 13:26:06.241	f
77	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkxNDkyMTYsImV4cCI6MTcxOTE2MzYxNn0.eta-u6DtupWBHhb6dIoqSbD1sgp-Myk8fBbxi58nm8o	27	2024-06-23 13:26:56.423	f
78	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkxNTAxMTYsImV4cCI6MTcxOTE2NDUxNn0.FsH70yNmVDoLc_MjsnRn8cniGdX_pZrVBqjVjvJ7R4w	27	2024-06-23 13:41:56.401	f
79	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkxNTA3MjQsImV4cCI6MTcxOTE2NTEyNH0.rTxZN_WWzmxBLBnHx7mPkFyRVvts3rQRR5ASQ7dpOOM	27	2024-06-23 13:52:04.78	f
80	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkxNTE5ODYsImV4cCI6MTcxOTE2NjM4Nn0.Kytkek94Cv1BEe5xBbdRV1QaOEraguQ6EUoU76FvSrE	27	2024-06-23 14:13:06.338	f
81	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkxNTI2MDIsImV4cCI6MTcxOTE2NzAwMn0.lFqDEBAAHOCvUparBYwL2gk84FO1VmNG8lwcTusdGFs	27	2024-06-23 14:23:22.781	f
82	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkxNTI4NjQsImV4cCI6MTcxOTE2NzI2NH0.DNlIjAGbCstpQwvEUJUkeIk39j7EwxrtMY_JBXMqKck	27	2024-06-23 14:27:44.334	f
83	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkxNTQ1ODUsImV4cCI6MTcxOTE2ODk4NX0.UWJv3l1y7F2-4SECq_4xfEgPTZ6C1W4F92KfoaG8KfM	27	2024-06-23 14:56:25.119	f
84	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkxNTYxMTcsImV4cCI6MTcxOTE3MDUxN30.zQXKYzfyZg8QqKu_yn1WsJVAnhWf7RDRd4tr_KmgP7M	27	2024-06-23 15:21:57.794	f
85	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkxNjE4NTQsImV4cCI6MTcxOTE3NjI1NH0.51Qp-SjqMldAwhRWBhZBlqHNP5eqiWt0fqKo1-T37Zc	27	2024-06-23 16:57:34.42	f
86	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkxNjIyNzUsImV4cCI6MTcxOTE3NjY3NX0.HwCUo6gmwjAzrLDt9LylNcp7E2lbtW3JeOcGpQhgE-E	27	2024-06-23 17:04:35.672	f
87	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkxNjU3MTcsImV4cCI6MTcxOTE4MDExN30.2y3x9QJ_ZR8YUXQxjdIggqMoiwzH3ulbB0ImFy4u5vw	27	2024-06-23 18:01:57.783	f
88	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkxNzAyNzEsImV4cCI6MTcxOTE4NDY3MX0.mequEq5GT51vJEQtRxNL57RjL_WgVI1Fg_89CD4ocSU	27	2024-06-23 19:17:51.398	f
89	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkxNzE2NjksImV4cCI6MTcxOTE4NjA2OX0.1-VQp8Bagh9PSGn4lPDg6cHDGHmId7yPPTEDz-DbZVs	27	2024-06-23 19:41:09.853	f
90	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkxNzMzMjAsImV4cCI6MTcxOTE4NzcyMH0.nMRHjpxkGZNL0M576m0uN9eRRHBruvbFr5TUlEYUw3M	27	2024-06-23 20:08:40.773	f
91	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkxNzQ0MjcsImV4cCI6MTcxOTE4ODgyN30.F6MtOP8XDf_mMZKcOxxW9iXvbDveaLDYewZVcc8xlhw	27	2024-06-23 20:27:07.827	f
92	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkxNzc4NzIsImV4cCI6MTcxOTE5MjI3Mn0.AiDfsxRNxeIWfkmKmFliD2p6hBlYHjyi2GdU52kxE8Q	27	2024-06-23 21:24:32.178	f
93	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkyMTk0NjUsImV4cCI6MTcxOTIzMzg2NX0.uf2t7Jy3Qyewi4Wl8YvaFkHMU_y0vO7ToMn4BilAAXc	27	2024-06-24 08:57:45.366	f
94	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkyMjM4NzUsImV4cCI6MTcxOTIzODI3NX0.cVvl0PLomGrps4IakOdvvEmBoLpvELjmI9CbEMW-NeU	27	2024-06-24 10:11:15.729	f
95	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkyNTIzMjQsImV4cCI6MTcxOTI2NjcyNH0.U9Q2_g0ksIalFQFXUfVNJl-M7h4IhSUG0cAQ1IdLyyk	27	2024-06-24 18:05:24.443	f
96	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkyNTM3NjUsImV4cCI6MTcxOTI2ODE2NX0.flzrpcNupVchekZLKbn6EgmvGaHRoFPNz9slBNYaYjE	27	2024-06-24 18:29:25.229	f
97	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkzMDgyNjYsImV4cCI6MTcxOTMyMjY2Nn0.PbieMH9Gn89nWy0yBQVmhYeLTc7bhtM3omRsEFSLLak	27	2024-06-25 09:37:46.891	f
98	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkzMTIxODcsImV4cCI6MTcxOTMyNjU4N30.Wvf4cVwj1TQ3oAHykmUe9vwDdyoaEjxsRaC5I2RVxD8	27	2024-06-25 10:43:07.842	f
99	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkzMTIyMTAsImV4cCI6MTcxOTMyNjYxMH0.VTn4gh4Aqd4W_1rM3bIeDRWuG312p3Sgz3nyDiu64a8	27	2024-06-25 10:43:30.155	f
100	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkzMTU2NDksImV4cCI6MTcxOTMzMDA0OX0.0HKkQt3K-y8nj6tN45A2rCKomg5-1cdok7l5zxv8Mgs	27	2024-06-25 11:40:49.267	f
101	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkzMTcxNDYsImV4cCI6MTcxOTMzMTU0Nn0.M_celgcd-Rw2gN8C-QdcatYt_8Y5nSY0LbUDfx6NrDU	27	2024-06-25 12:05:46.641	f
102	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkzMTczMDUsImV4cCI6MTcxOTMzMTcwNX0.llDr9S6ZovAbMtkMW5qo-b5zNBG6IoWqcY7rGMBHtyY	27	2024-06-25 12:08:25.671	f
103	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkzMTczNDYsImV4cCI6MTcxOTMzMTc0Nn0.SBm_QgBVQx9K_39eC9dn1cMKMpSyChkwBhKmQBvTDLI	27	2024-06-25 12:09:06.618	f
104	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkzMTk4NzksImV4cCI6MTcxOTMzNDI3OX0.uQIMyUXqLpNLWEdo51qEa5HfJeIXksSUqMBZUK-k33E	27	2024-06-25 12:51:19.859	f
105	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkzMjczNjIsImV4cCI6MTcxOTM0MTc2Mn0.wtWTbCGyVSHGjMh6pz1A858cEydY7by5uZEjFNhK-6U	27	2024-06-25 14:56:02.69	f
106	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkzMzUxNDUsImV4cCI6MTcxOTM0OTU0NX0.lOX-4AVLcMSWQtYx4SSfkA0tjHlcL1w8UnWdS7u_tsU	27	2024-06-25 17:05:45.051	f
107	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkzMzYzMjQsImV4cCI6MTcxOTM1MDcyNH0.IO4wsweX6sYYX3XNgsBZE0vzeJR_4MP5RivVi2tND4o	27	2024-06-25 17:25:24.594	f
108	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkzMzY0MDgsImV4cCI6MTcxOTM1MDgwOH0.eIFo34-3ZgNrni0czskh6eeVWP6Fr8s3QJ4ELU8lfeM	27	2024-06-25 17:26:48.977	f
109	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkzMzY5MDMsImV4cCI6MTcxOTM1MTMwM30.5Qb065b3Lm7kNy0vAlB4QxZ1Spia0hAPnOPXtdTLOgY	27	2024-06-25 17:35:03.764	f
110	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkzNTQ1MTIsImV4cCI6MTcxOTM2ODkxMn0.v_NdCHtXGrEKN7bq-_2ipzvfBoObRuHZPHkSm2ySSrM	27	2024-06-25 22:28:32.302	f
111	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkzOTEwMTMsImV4cCI6MTcxOTQwNTQxM30.Oma9yoDrsFwVOsXQWzTakNU7hvlUpY2B7KbbiYWtUvE	27	2024-06-26 08:36:53.745	f
112	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTkzOTExNjEsImV4cCI6MTcxOTQwNTU2MX0.wPsJtONG5IOgQ6oYfISkqVsi-Zhr1IHRTvbb56wOWYY	27	2024-06-26 08:39:21.752	f
113	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk0MjE2NDgsImV4cCI6MTcxOTQzNjA0OH0.paXN-j1g4YAsjNpaXBPixGV0D5ny_9N9YVh4F1AJpRw	27	2024-06-26 17:07:28.666	f
114	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk0MjE3ODcsImV4cCI6MTcxOTQzNjE4N30.fLclpza-SCOPdZtZozkb8TIa4Y5orIDyTH9Mzkv9EG8	27	2024-06-26 17:09:47.018	f
115	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk0MjE4NDIsImV4cCI6MTcxOTQzNjI0Mn0.W3vMRreKoJLmHhKAjuRSLvxBVoM5iUJP81zcbcmb7d0	27	2024-06-26 17:10:42.114	f
116	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk0MjI1MjAsImV4cCI6MTcxOTQzNjkyMH0.fJzn2yW6id6Ep62aehbV84Y2mgsViqUdTm9yYaITIco	27	2024-06-26 17:22:00.401	f
117	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk0OTU4ODUsImV4cCI6MTcxOTUxMDI4NX0.R-S8gZhJV7W0B5LBXdpfwtYKHrHt9IE2_T3hmbsdnoo	27	2024-06-27 13:44:46.004	f
118	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk0OTYzMTAsImV4cCI6MTcxOTUxMDcxMH0.BgS3nLrYOGb034WNEGZm2J5H929W8Lqqzv9Qcs5qJV8	27	2024-06-27 13:51:50.238	f
119	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk0OTc0NjUsImV4cCI6MTcxOTUxMTg2NX0.DKEqdKzW_MAQ74YnD5LMBiL7B191gLEQrV8mzyJBtfA	27	2024-06-27 14:11:05.397	f
120	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk0OTk1MzksImV4cCI6MTcxOTUxMzkzOX0.XDRrbZs6zL4zUMX13B-Pd4LVpYu1kYPEcGH9f51wd6c	27	2024-06-27 14:45:39.25	f
121	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1MDIxODcsImV4cCI6MTcxOTUxNjU4N30.aBY1QhrnuLfjLNWwesmqn_Bl_ny0wgOsSiqvElX7LuE	27	2024-06-27 15:29:47.312	f
122	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1MDQxNDcsImV4cCI6MTcxOTUxODU0N30.o31_Z1A1NeOg9XlRnbjZKRzZWhaqu3NWgimi0tupbdc	27	2024-06-27 16:02:27.7	f
123	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1MDUxNDYsImV4cCI6MTcxOTUxOTU0Nn0.W0egEOq8PxtbU-TKA9Gd1Opg2yc3gs1MQuJhESTw8Vw	27	2024-06-27 16:19:06.105	f
124	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1MDU3MzksImV4cCI6MTcxOTUyMDEzOX0.YjXSfM0VXkn2rO08fGAhDXhDetXd9E9-WAZzZauMWMM	27	2024-06-27 16:28:59.194	f
125	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1MDU4NTksImV4cCI6MTcxOTUyMDI1OX0.T62RgxXrWi2NryhymkosLMsqbMcADRV4ylkOYfSu8Vg	27	2024-06-27 16:30:59.857	f
126	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1MDYxNDQsImV4cCI6MTcxOTUyMDU0NH0.gmA1Xi4RkKfIKubqEI3tHm3vxekiN3YFoEP79roL3ic	27	2024-06-27 16:35:44.191	f
127	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1MDY1NzksImV4cCI6MTcxOTUyMDk3OX0.cMcp8Vm-1GoedBdccOWwqkWr3R3sEJkjtOOsAekVfxY	27	2024-06-27 16:42:59.441	f
128	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1MDkyODYsImV4cCI6MTcxOTUyMzY4Nn0.6eumFvZBbmKA3q2C72lQbX-gmEmWeKV3G12NdFxo6IU	27	2024-06-27 17:28:06.579	f
130	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1MDkzMTAsImV4cCI6MTcxOTUyMzcxMH0.KLQ8BXPyYGGD2A8BIiZpOBS4ZYVHY5fps75NPNRqH5s	27	2024-06-27 17:28:30.859	f
131	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1MTA3NDgsImV4cCI6MTcxOTUyNTE0OH0.48jJ6IFMXLI7ZPOnIodySgY-0aZRRYpxs_HxNqjCsko	27	2024-06-27 17:52:28.693	f
132	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1MTI0NzgsImV4cCI6MTcxOTUyNjg3OH0.9TlQEXeq3FIRAWD3nYTqGx7FqZKvTSAyAcb_d6yQFbc	27	2024-06-27 18:21:18.172	f
133	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1NTMyMTIsImV4cCI6MTcxOTU2NzYxMn0.ftOyrzr8AXQZbFe3tEFHG-PjKcAwMVBkAP9ZrFKa-s4	27	2024-06-28 05:40:12.653	f
134	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1NTMzNjAsImV4cCI6MTcxOTU2Nzc2MH0.9bc2hW5v7hkKxEY096q4_Ynl3DmCh7wASW4ht-JnIjc	27	2024-06-28 05:42:40.915	f
135	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1NTM5MzMsImV4cCI6MTcxOTU2ODMzM30._7mEkmpXv5fFiLtl9whCTTPA_vx9rTT50LIcJmZbGH0	27	2024-06-28 05:52:13.275	f
136	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1NTQ5NDEsImV4cCI6MTcxOTU2OTM0MX0.AK2_eFXL7q-nyKkLrAN7Y5dnG1P_HaG-aGwxDudORAU	27	2024-06-28 06:09:01.124	f
137	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1NTU1MDQsImV4cCI6MTcxOTU2OTkwNH0.mWR7HWhnvvG9ExP7plwOWj_wglZajLnxQhFyU0PAS60	27	2024-06-28 06:18:24.906	f
138	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1NTYyNTUsImV4cCI6MTcxOTU3MDY1NX0.RT_Pvnxfnua3aCSJ2tShaV0CX8FUPDsc5mqvoqaW4Eg	27	2024-06-28 06:30:55.937	f
139	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1NTg3MjIsImV4cCI6MTcxOTU3MzEyMn0.Zid3ucjaFqDeqrLaFiRfma1IPFL2aQJTl7oQVkO4bNM	27	2024-06-28 07:12:02.044	f
140	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1NTkyNjIsImV4cCI6MTcxOTU3MzY2Mn0.gkXGDxWO5RglN733ObTgdiWoUqOL2HZeeU1pUKGBxy0	27	2024-06-28 07:21:02.488	f
141	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1NTk4NjksImV4cCI6MTcxOTU3NDI2OX0.3V1VcRQZej5jd5HTIczQwhuA5YzOLzU-D6htuG8ZJd4	27	2024-06-28 07:31:09.322	f
142	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1NjM4MTIsImV4cCI6MTcxOTU3ODIxMn0.IYmv7pZc_NiDVQb0RGUcxGS4m4D_L3kvST9hBzVQ-pU	27	2024-06-28 08:36:52.017	f
143	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1NjQwODUsImV4cCI6MTcxOTU3ODQ4NX0.CLLwpsK6Nqn3U7g67rjR5-FvYV5S-FgeWwcNOU-3NuA	27	2024-06-28 08:41:25.504	f
144	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1Njk1NjcsImV4cCI6MTcxOTU4Mzk2N30.y2CdyPhk4Knx0S0NHvGweetEDtOMWv6YWz90lbwXIcA	27	2024-06-28 10:12:47.962	f
145	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1NzAyMzUsImV4cCI6MTcxOTU4NDYzNX0.6BHmUGhAmzcJfRPogFFwqqBNYqFN1kNw7YkTBh1FlxU	27	2024-06-28 10:23:55.287	f
146	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1NzcwMzgsImV4cCI6MTcxOTU5MTQzOH0.EnVarg9N8opV1zNOKxQdqVmlRQOL5DrJalh9U3IR59w	27	2024-06-28 12:17:18.366	f
147	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1Nzg2MzUsImV4cCI6MTcxOTU5MzAzNX0.9bRxgHu7RSj_qRzB0R-JN1aiLlcDXFlhepj9ANar-pk	27	2024-06-28 12:43:55.742	f
148	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1ODAxMzcsImV4cCI6MTcxOTU5NDUzN30.qFLC1E1TI_BhLIH3YwUnsm3JT18v9GKx_mEfi95WUJo	27	2024-06-28 13:08:57.826	f
149	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1ODAyODksImV4cCI6MTcxOTU5NDY4OX0._j4LsBXCC7pF_Zc3c9QFydo64RY84WYCEvXa63uFyCU	27	2024-06-28 13:11:29.948	f
150	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1ODA0NzMsImV4cCI6MTcxOTU5NDg3M30.FMRaU9V1ctpOocDY_ciX7bRKXTUga84_wMf-Ba1ecTo	27	2024-06-28 13:14:33.814	f
151	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1ODEzMDQsImV4cCI6MTcxOTU5NTcwNH0.EE17bBEuRqPWSiUUYU548E-nFJiKP-ZtojsCkLRgvZk	27	2024-06-28 13:28:24.986	f
152	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1ODIwNDYsImV4cCI6MTcxOTU5NjQ0Nn0.9H-N5lNqkj4yziDx1yGYeA9ihGuzT2kDZTdEI9oRXD8	27	2024-06-28 13:40:46.414	f
153	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1ODIzMjgsImV4cCI6MTcxOTU5NjcyOH0.ev5BLimx7uJOaDN1k4wI0Yd7UMHFia2UxKzqIgTtxdQ	27	2024-06-28 13:45:28.872	f
154	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1ODMwOTQsImV4cCI6MTcxOTU5NzQ5NH0.Jx6tORatL2rBDfDlnWphs4rYNBkKHVmizVQHTz2znTc	27	2024-06-28 13:58:14.847	f
155	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1ODMyNjQsImV4cCI6MTcxOTU5NzY2NH0.pJ0LFedCd9lHyPLz4Srj05p2K-UpzrszYXYCp1M6Upo	27	2024-06-28 14:01:04.538	f
156	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1ODQ0MTMsImV4cCI6MTcxOTU5ODgxM30.djekkM7H-H-YziQ8rxRoWKqy8wb8uifPQT4bNpaismw	27	2024-06-28 14:20:13.225	f
157	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1ODUyMDAsImV4cCI6MTcxOTU5OTYwMH0.Emzdl34L1CT-_5HTKdhaKtlb6Z_5Ea3LSezBYzL4K18	27	2024-06-28 14:33:20.261	f
158	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1ODY1NDIsImV4cCI6MTcxOTYwMDk0Mn0.nju_MNm750KDgFhN_w6xglNrX0bvnuUmvOCFq8phEOo	27	2024-06-28 14:55:42.838	f
159	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1ODg1OTAsImV4cCI6MTcxOTYwMjk5MH0.yhKMEIIWUD5AdBCHWl0xvNOaJCXwdIWKuu_OlxNdTYM	27	2024-06-28 15:29:50.692	f
160	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1ODkxNTYsImV4cCI6MTcxOTYwMzU1Nn0.vRxcom5kJz3z-PGIRc2AQgaiYSkotaWgSCRvoVBU2Sw	27	2024-06-28 15:39:16.161	f
161	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1OTQ4NzAsImV4cCI6MTcxOTYwOTI3MH0.fGjWriZ-CqTDPC7Xv3-A6Ieqt1unk5sDVO-R9KUV17E	27	2024-06-28 17:14:30.52	f
162	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk1OTU1MDgsImV4cCI6MTcxOTYwOTkwOH0.X7TuLtxIdnLOcF3A1Nsbsq8fLlBjkolyfoG6mERrXy0	27	2024-06-28 17:25:08.951	f
163	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk2MDMwNDgsImV4cCI6MTcxOTYxNzQ0OH0.WwkAkd_mu68L2kDE7y8qyxUSSqIp5oq-4J63hyZbMAs	27	2024-06-28 19:30:48.34	f
164	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk2NTUzNjcsImV4cCI6MTcxOTY2OTc2N30.0r_BtV-pxXtflkoPiT9HDlIONro8zlAvMGVr4NnkGnE	27	2024-06-29 10:02:47.239	f
165	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk2NTY3ODIsImV4cCI6MTcxOTY3MTE4Mn0.YuV0H23HjJ06o18OS2M2hq_O9NJqW55XOrXFwbR1xGU	27	2024-06-29 10:26:22.521	f
166	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk2NTc3NTksImV4cCI6MTcxOTY3MjE1OX0.la7ByrzsD8IxpNZX_LFyW6rVpOmCZVG-w5rKT_P6G6k	27	2024-06-29 10:42:39.842	f
167	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk2NjI0NDgsImV4cCI6MTcxOTY3Njg0OH0.9IN5A3Gisz5WNR8pjlUjQFT2fDKXPrY63Oh8SxiE3Lk	27	2024-06-29 12:00:48.597	f
168	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk2NjMwMDgsImV4cCI6MTcxOTY3NzQwOH0.NIlUDknjioXu6uQMeXBCP_lvGtqNJRu7p2sYrG0uOpU	27	2024-06-29 12:10:08.411	f
169	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk2NjkwMDAsImV4cCI6MTcxOTY4MzQwMH0.8_4N5Zg_BCcXR_LrU9ZC5wRoPiUHWbg0vIxIGdxQmIM	27	2024-06-29 13:50:00.483	f
170	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk2NjkxMjAsImV4cCI6MTcxOTY4MzUyMH0.YgwwF4t2vQjUgEVf3ULUBgmiqPS8FRnvrEpixDMLGDA	27	2024-06-29 13:52:00.124	f
171	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk2NzA2NTUsImV4cCI6MTcxOTY4NTA1NX0.vzyJ8GBdOXPpn34fPTEFf4C0xZ_RGNYqmmlVluaJZp0	27	2024-06-29 14:17:35.785	f
172	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk2NzI3MTAsImV4cCI6MTcxOTY4NzExMH0.vCygAdjOCiOLd3UidJDQseRaYHiCUc4UpPjdRBBTLbs	27	2024-06-29 14:51:50.969	f
173	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk2NzI4MjcsImV4cCI6MTcxOTY4NzIyN30.LCSCdP_6bQzcOIhlG71HHwpBXnMvhq-CDipJDeQPpu4	27	2024-06-29 14:53:47.815	f
174	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk2OTQzNjIsImV4cCI6MTcxOTcwODc2Mn0.79r3QqsuuHAumqsDXSYSel5F1lWOXm2InfxWYdjmTDA	27	2024-06-29 20:52:42.453	f
175	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk3MjAwNDMsImV4cCI6MTcxOTczNDQ0M30.zUVmnrZIL20tZTEU4bNyBg2kkXYQf-TlzJUKb4rario	27	2024-06-30 04:00:43.027	f
176	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk3MzIxMjYsImV4cCI6MTcxOTc0NjUyNn0.29Mst1u7C5-5raUeefHeDykzXMuR4kwBYv8ml4etXPE	27	2024-06-30 07:22:06.23	f
177	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk3MzMxMTIsImV4cCI6MTcxOTc0NzUxMn0._T8RFn18RqAB4MKbLqR-5duaghFZXozGlBsPFuNlCdY	27	2024-06-30 07:38:32.706	f
178	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk3NTE2MzMsImV4cCI6MTcxOTc2NjAzM30.Lsl96EyzkzDF1FKLM1Xv3cYDZpJ33vUDKCQU2bu-Nco	27	2024-06-30 12:47:13.189	f
179	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk3NTIxMDMsImV4cCI6MTcxOTc2NjUwM30.7ekxq1W0Bht_78Hq7ukedkUSWqVKREnwsACyYom5fys	27	2024-06-30 12:55:03.042	f
180	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk3NTIyMDUsImV4cCI6MTcxOTc2NjYwNX0.iDHwx4rhGCp7UsC8tCCTrL81keYn4Tm5x-qGoGELX4g	27	2024-06-30 12:56:45.613	f
181	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk3NTI0MzgsImV4cCI6MTcxOTc2NjgzOH0.6szUmznPVwRk286E8woA75_0TSf4JH62WO0UdvJopiA	27	2024-06-30 13:00:38.551	f
182	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk3NTQ3MzEsImV4cCI6MTcxOTc2OTEzMX0.pw48DS2jUez_egvhOT4sPmpSiYCIAzgOL7zjmIUld_E	27	2024-06-30 13:38:51.63	f
183	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk3NTQ4MTcsImV4cCI6MTcxOTc2OTIxN30.4xf1SUOPo2CUbR6dVC5Q9n1eIugR3wro0ocFEBeTG8c	27	2024-06-30 13:40:17.574	f
184	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk3NTUwMzMsImV4cCI6MTcxOTc2OTQzM30.6C4jkS9hZ6q6hdeO55qLVR4rWTeYPEFGlF7YQ3WsaGY	27	2024-06-30 13:43:53.097	f
185	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk3NTUxNTgsImV4cCI6MTcxOTc2OTU1OH0.4vDD99vcAD6Hjo3LeRExRjXoNQCbhMhladFWnP0NqqA	27	2024-06-30 13:45:58.631	f
186	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk3NTcwMzcsImV4cCI6MTcxOTc3MTQzN30.RNqpwkm3KpRWomN4gK0hKZcBQsUrs_TQQPMlcJJbHrk	27	2024-06-30 14:17:17.289	f
187	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk3NTkxMTYsImV4cCI6MTcxOTc3MzUxNn0.6QP6mppVsyfC6VH0fLoJf7KZQz5zR0x8arGxbNgeygg	27	2024-06-30 14:51:56.025	f
188	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk3NTkyMzMsImV4cCI6MTcxOTc3MzYzM30.Wrjkpfg2cSQbeRu3RXKkVjlNVG5z2RuZKcks1ptHoCg	27	2024-06-30 14:53:53.075	f
189	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk3NTk2MTIsImV4cCI6MTcxOTc3NDAxMn0.lprAIdOvbNscVOu08TltzLR6GAbMYouvX0udTg0hBUo	27	2024-06-30 15:00:12.515	f
191	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk3NTk2MjAsImV4cCI6MTcxOTc3NDAyMH0.EZMrGdggchUYR59qk_zf1Lfigo7GQrbbo1VQbUOi0bw	27	2024-06-30 15:00:20.711	f
192	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk3NTk5MDcsImV4cCI6MTcxOTc3NDMwN30.4R7-L4RzpcmvAezAqb1k7ABSiyUHWR2pwrh72n_KeNI	27	2024-06-30 15:05:07.978	f
193	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk3NTk5NzcsImV4cCI6MTcxOTc3NDM3N30.QcLKqjEeZl3-TG9xfRYKY_pRYJalovYosmKL7KAMwwg	27	2024-06-30 15:06:17.13	f
194	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk3NjA0NjEsImV4cCI6MTcxOTc3NDg2MX0.QRz-uCk7KtPk__iAMbDzsZ3sEqjwabUIO7bMLzJtK1s	27	2024-06-30 15:14:21.735	f
195	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk3NjE0NzYsImV4cCI6MTcxOTc3NTg3Nn0.jcwicrgGbPLuxjbDlIiCz2Lxs42NRxyZJfA_YI3xCPE	27	2024-06-30 15:31:16.221	f
196	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk3ODM3MTgsImV4cCI6MTcxOTc5ODExOH0.AWSSqdUN44b6ohqNVcAujy8Y7CcqEfgCo-I6zH5JC6w	27	2024-06-30 21:41:58.062	f
197	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk3ODM5OTYsImV4cCI6MTcxOTc5ODM5Nn0.EQcES2hzUJSfVFO77E4HoXITFSnxKbF0okCellKHkdo	27	2024-06-30 21:46:36.53	f
198	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk3ODc5NjIsImV4cCI6MTcxOTgwMjM2Mn0.Eqt1rY5Vt0IZBh05sB_PvJ1ovkxi9EzrjIUY7yiaPFk	27	2024-06-30 22:52:42.547	f
199	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk3OTYzODMsImV4cCI6MTcxOTgxMDc4M30.OVUDG9oNZhIzysUeWcyaeL2-ZeNk139ygd7GKGLwGwI	27	2024-07-01 01:13:03.029	f
200	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk4Mjg0MzgsImV4cCI6MTcxOTg0MjgzOH0.sGagP29UcA_fT32EpcVVH5P6IeHmWUCNsa-9otgbD1c	27	2024-07-01 10:07:18.276	f
201	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk4MzE0ODEsImV4cCI6MTcxOTg0NTg4MX0.F2VMHhd5JaFySrjTSYL0rTyo4ZlnLBKfpnZwaaOukoM	27	2024-07-01 10:58:01.553	f
202	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk4MzI1ODYsImV4cCI6MTcxOTg0Njk4Nn0.eWbdwvmUNBw07h88KyAF9Y-h8um982JCQk-GHeZ5uLM	27	2024-07-01 11:16:26.743	f
203	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk4MzI4MjMsImV4cCI6MTcxOTg0NzIyM30.F0KV492wh-eJH1LKV4WNbtTTpDryqbHrPCNCaj-lcno	27	2024-07-01 11:20:23.375	f
204	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk4MzMyODYsImV4cCI6MTcxOTg0NzY4Nn0.m3K2oTiN2qJohF-_q0RTn1YZQkW--Jr071ffhRs9ADA	27	2024-07-01 11:28:06.51	f
205	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk4MzQ4NjEsImV4cCI6MTcxOTg0OTI2MX0.X7Jeo1UW8RjIyljyCuvmrK4vdjvPNUdO2oEhAHHY_w0	27	2024-07-01 11:54:21.391	f
206	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk4NDI3MjMsImV4cCI6MTcxOTg1NzEyM30.elbDsXxvmw72CeCkOtJiPTvIOmr2ZbvGEeoiYeGTO9I	27	2024-07-01 14:05:23.618	f
207	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk4NDI5MTMsImV4cCI6MTcxOTg1NzMxM30.41I9PCGGSlfVVgxJIjxJJOx4nBLxE-I7FZH8EDCTrFs	27	2024-07-01 14:08:33.046	f
208	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk4NDI5NzUsImV4cCI6MTcxOTg1NzM3NX0.AH0_QmG-L5tW2dqj4hsuruxcBz0dVOspxSnT0dgwQ6g	27	2024-07-01 14:09:35.037	f
209	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk4NDMxOTAsImV4cCI6MTcxOTg1NzU5MH0.eMJSbKK9E-bEktpUHOjk6Pk1zOMqHnxg3ByR7XYb7e4	27	2024-07-01 14:13:10.242	f
210	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk4NDM2MjMsImV4cCI6MTcxOTg1ODAyM30.gKvsDIJFtZJlJynONDY5-VdueNxLKi9KDiqWsnHFa9o	27	2024-07-01 14:20:23.194	f
211	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk4NDQ0NjEsImV4cCI6MTcxOTg1ODg2MX0._8LrD1ZZPaHPOE_YGXL_excLo-YiIlEN06q8-QUHHqE	27	2024-07-01 14:34:21.966	f
212	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk4NTI3MzksImV4cCI6MTcxOTg2NzEzOX0.IJjojac9O7Z9xiEJ_9KM-cRfKiTXHmq1Zao-Eq5t8Ng	27	2024-07-01 16:52:19.456	f
213	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk4NTI4MjcsImV4cCI6MTcxOTg2NzIyN30.mkvZalb21uP5vhl96jiTSGuACqMPUt4m7nYT6lbQuPc	27	2024-07-01 16:53:47.144	f
214	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk4NTMxNzEsImV4cCI6MTcxOTg2NzU3MX0.hriXWFFFfIATQNqcbr8zeG59DQlErwq6pzl4NmbEH14	27	2024-07-01 16:59:31.819	f
215	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk4NTM3MDQsImV4cCI6MTcxOTg2ODEwNH0.Uvjxbw5wa3QiV-5Zt_dxa9YDmVK4iHEDZ13eEz-qQfQ	27	2024-07-01 17:08:24.181	f
216	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk4NTQ3NzksImV4cCI6MTcxOTg2OTE3OX0.xwMgkv_xkyK5-5au5iE83pItq5ziJehoxWn6_APAOyY	27	2024-07-01 17:26:19.745	f
217	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk4NTYwNDAsImV4cCI6MTcxOTg3MDQ0MH0.6VeT5tVYmobOxhuPG3QSBb9v0C_h56VQqOw8Vih-spA	27	2024-07-01 17:47:20.113	f
218	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk4NTY0NjIsImV4cCI6MTcxOTg3MDg2Mn0.AvVn5UWs93S2XoOxLGCZmkUyDed2AoUhIEgNij-DM8Y	27	2024-07-01 17:54:22.106	f
219	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk4NTcwNzIsImV4cCI6MTcxOTg3MTQ3Mn0.hv2ZqDECzcba4JtZypElpEWE1EcHaxbu24u0sV9hNmk	27	2024-07-01 18:04:32.715	f
220	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk4NTc5MDEsImV4cCI6MTcxOTg3MjMwMX0.HgEBIyOpIsbjzNIxdP-Mfx4KE9VUYPgcRR8KmqGEzqw	27	2024-07-01 18:18:21.106	f
221	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk4NTg0MzksImV4cCI6MTcxOTg3MjgzOX0.sTa9w_9DRoN2D4P5fuuAGWQTUwGGaWDby72V5G_Hv6Y	27	2024-07-01 18:27:19.129	f
222	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk4NTkyNDksImV4cCI6MTcxOTg3MzY0OX0.z75s314BdgHYyw9qilvSc12TIlBZ3_8NiEy80LCH3t0	27	2024-07-01 18:40:49.403	f
223	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk4NjA5MDIsImV4cCI6MTcxOTg3NTMwMn0.3HTUvoSylN4TrVexn-oziWoIr6OLc8xMlz7u9tdEugI	27	2024-07-01 19:08:22.732	f
224	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk4NjEyMTEsImV4cCI6MTcxOTg3NTYxMX0.w0itO2EiUVAvLhsjsa42Z8twRVW9kevAIAc265vLF8w	27	2024-07-01 19:13:31.417	f
225	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk5MTY5MDcsImV4cCI6MTcxOTkzMTMwN30.lWHxPTSzR8wBHTFqu8m5DZwY-R_UF_ygnxIXYqq7TJc	27	2024-07-02 10:41:47.886	f
226	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MTk5MTcxMDUsImV4cCI6MTcxOTkzMTUwNX0.Vuq6xRLMhs7Q9rY2qKR-6KTli28hNFatM9Sqpt7m4FU	27	2024-07-02 10:45:05.774	f
227	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAwNTIzNzAsImV4cCI6MTcyMDA2Njc3MH0.bg_YtRSn46cTRIhk2_Lzei1vhUfZiabk0sQMm3KZwB4	27	2024-07-04 00:19:30.816	f
228	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAwNTI0MzAsImV4cCI6MTcyMDA2NjgzMH0.vm7X6W63qjvAmmoJ9Cmq8V8CntJX3KUmc5NEenDFUK8	27	2024-07-04 00:20:30.272	f
229	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAwNTI0NjIsImV4cCI6MTcyMDA2Njg2Mn0.-DIE9UDn0wln3_UyyknZH69VG_MC9-P-4mo4q230oik	27	2024-07-04 00:21:02.303	f
230	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAwNTczMDUsImV4cCI6MTcyMDA3MTcwNX0.zDli16U0OrrZ5b1ZRCb5YvMfotrBiT59RYskAalVa24	27	2024-07-04 01:41:45.602	f
231	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAwNTgyMTYsImV4cCI6MTcyMDA3MjYxNn0.fgX1epJesjXKpfCMOdkuQFVfeInZRl-kAN6Z0QUvmu0	27	2024-07-04 01:56:56.193	f
232	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAwNTg4OTcsImV4cCI6MTcyMDA3MzI5N30.42TEeqofG9ItQaBBBRuyyT9ZXPVORQA_Dvaa-6rObiw	27	2024-07-04 02:08:17.915	f
233	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAwNTkzNjUsImV4cCI6MTcyMDA3Mzc2NX0.h1yxbpRoXB3r0NVD7enVWccLmTJBI9599rVGVaQdYkE	27	2024-07-04 02:16:05.386	f
234	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAxMDgyMTMsImV4cCI6MTcyMDEyMjYxM30.IRO70aOguNGxDFXS6zdZo5rhg9UpRg-md1kLpr5mhl0	27	2024-07-04 15:50:13.211	f
235	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAxMjA5NDMsImV4cCI6MTcyMDEzNTM0M30.KWZ6wecHrCcHVeMTp0w96ofELRlxORXJnNSHLJmjJeI	27	2024-07-04 19:22:23.431	f
236	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAyNTMyOTksImV4cCI6MTcyMDI2NzY5OX0.3QJbo7h3ZzYHN1OiMr-iFJ2pv7D-kt-MmsJrWSKGQQs	27	2024-07-06 08:08:19.382	f
237	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAyNTU0OTUsImV4cCI6MTcyMDI2OTg5NX0.wp4AJE6Bdk3FVchCm-steKnycx1xLmFdzKFmc14N-ak	27	2024-07-06 08:44:55.716	f
238	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAyNTY3NTcsImV4cCI6MTcyMDI3MTE1N30.rhj6Xb-7PST-eWJlfE2W6xF_-nj_YpnRqj9e8cDnXb8	27	2024-07-06 09:05:57.023	f
239	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAyNTY4MTksImV4cCI6MTcyMDI3MTIxOX0.OG7zImE3K9nPIQ5jRnXVgtBCzaKxhWdAFPKvMuaGcjE	27	2024-07-06 09:06:59.465	f
240	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAyNTc5MDksImV4cCI6MTcyMDI3MjMwOX0.01APjETgyzju4VPX7LHLqwXIWtOEYsUbGJGAJuQtg6M	27	2024-07-06 09:25:09.757	f
241	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAyNTkzMzksImV4cCI6MTcyMDI3MzczOX0.U0mulf36nv_aDyxXx4MNWBs9PCCYuf8BhpM0uTDy50A	27	2024-07-06 09:48:59.628	f
242	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAyNTkzOTUsImV4cCI6MTcyMDI3Mzc5NX0.oScmmjyN2srIRMU7HKe0e4hFLaZJtgH_4hQQy-URlKI	27	2024-07-06 09:49:55.299	f
243	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAyNTk0NTMsImV4cCI6MTcyMDI3Mzg1M30.rDoWBQTVtzpOMFqQA42La6GErTCwKETAS50FspwmV7Q	27	2024-07-06 09:50:53.257	f
244	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAyNTk2ODUsImV4cCI6MTcyMDI3NDA4NX0.NyTRStqLXA3p0f-dj5YK5g2Hgb9lkYiz2LzhBuvOegI	27	2024-07-06 09:54:45.744	f
245	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAyNjUwOTQsImV4cCI6MTcyMDI3OTQ5NH0.WQbdyqKbH4FvotF3E4KgmY35n6EA4hvWXWhb3vMysm4	27	2024-07-06 11:24:54.66	f
246	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAyNjYzNzIsImV4cCI6MTcyMDI4MDc3Mn0.boe7DmtBSPeg_tUMPXLXEItOlOWHAq0hfrxoOJ7ijzk	27	2024-07-06 11:46:12.878	f
247	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAyODA4NjgsImV4cCI6MTcyMDI5NTI2OH0.sbhMiZmXDj_uOuKIN94LxMilLXOgdLrLq3TlDEFTX5c	27	2024-07-06 15:47:48.655	f
248	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAyODEwNzYsImV4cCI6MTcyMDI5NTQ3Nn0.a4ZC5XzXu1cOt1ed0Dblrx_0cGd5rZB8Ev1XxZ8tMyA	27	2024-07-06 15:51:16.825	f
249	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAyODEyNzYsImV4cCI6MTcyMDI5NTY3Nn0.zFl_jD4bFt5G6jEyTrIrHotVkxcVNyWzIgwmVXe18wE	27	2024-07-06 15:54:36.818	f
250	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAyODE3OTcsImV4cCI6MTcyMDI5NjE5N30.e0r7Ei6hSdiqJsTEQn3sOWPlQz-PRlzxJSErnuKGbTQ	27	2024-07-06 16:03:17.355	f
251	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAyODI0OTMsImV4cCI6MTcyMDI5Njg5M30.Wut2FHuHp237UlKOJwQt8XZTEktzPjPDm4TG_T1Y-bA	27	2024-07-06 16:14:53.966	f
252	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAyODM3MTEsImV4cCI6MTcyMDI5ODExMX0.vXMFhkm3sCJdYAF58zwVfQfognM9vF2dlgrNneHTjcw	27	2024-07-06 16:35:11.138	f
253	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAzMjk1MTAsImV4cCI6MTcyMDM0MzkxMH0.CMGZ-Ax_JiPbFrNAdlOGxirfjTsVBk5Pafzuus7W7cY	27	2024-07-07 05:18:30.298	f
254	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAzMjk2NzcsImV4cCI6MTcyMDM0NDA3N30.CO71zlUFgQI9FUCwiNtIVjR7c4uXfr0I5fW2krVWNv0	27	2024-07-07 05:21:17.013	f
255	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAzNDM1MzYsImV4cCI6MTcyMDM1NzkzNn0.poBFoTZLizH3Mls4XxGMOHuuMrT7_YF2hS2M5j368mU	27	2024-07-07 09:12:16.671	f
256	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAzNDQ5MTgsImV4cCI6MTcyMDM1OTMxOH0.0WOxHhiXZUNOD1dxcEb8iKH1pa8I5WgmiJP29PC2bNM	27	2024-07-07 09:35:18.552	f
257	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAzNDc1OTQsImV4cCI6MTcyMDM2MTk5NH0.hff-5BUUDlakdEPvOnjesC0B47k0MOCUiWeDXJF1tgU	27	2024-07-07 10:19:54.937	f
258	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAzNDc4NzEsImV4cCI6MTcyMDM2MjI3MX0.luqo0F65Kw8be_iegsY5Rfhg1S9Vsh1UyzYdS36XE7s	27	2024-07-07 10:24:31.469	f
259	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAzNDc5MTQsImV4cCI6MTcyMDM2MjMxNH0.0TOz0-vu5-p9yDYTtg0ut6bLhOeOg8fGokgX6eYyi8w	27	2024-07-07 10:25:14.66	f
260	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAzNDgwMTAsImV4cCI6MTcyMDM2MjQxMH0.rvq7SHat2K6BI7cHXfkBrpkUvRuV0uN5-ENSxwyswco	27	2024-07-07 10:26:50.519	f
261	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAzNTIwNjksImV4cCI6MTcyMDM2NjQ2OX0.7pi98Ro7KUE8B_iEkkPqQcruzMpILrQcm-1KhSJrLWg	27	2024-07-07 11:34:29.089	f
262	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAzNTI5OTMsImV4cCI6MTcyMDM2NzM5M30.gby7kL93HtzWxYtQz_Kko--fBK2OHexSc9rt_npOn9Y	27	2024-07-07 11:49:53.184	f
263	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAzNzAxNzIsImV4cCI6MTcyMDM4NDU3Mn0.5xV_B0qSNRLDheYizTy83wvNhQYoI4zL-1v41TodNws	27	2024-07-07 16:36:12.734	f
264	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAzNzE2NTksImV4cCI6MTcyMDM4NjA1OX0.hwYUwRsfCglp2rZeRWD_4ewOm1ZvTrhG1KZcm-xryBI	27	2024-07-07 17:00:59.955	f
265	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAzNzQ0MTYsImV4cCI6MTcyMDM4ODgxNn0.JpFAL-LiKpi2UoTtbHla3rLb9BcjK2p0h0M-nZomhsQ	27	2024-07-07 17:46:56.085	f
266	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjAzNzcwMTgsImV4cCI6MTcyMDM5MTQxOH0.xhnolei7RblMs1RvOwsaUDavfXIbUqDPjJPvjTfN0mE	27	2024-07-07 18:30:18.93	f
267	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA0NDg3MzYsImV4cCI6MTcyMDQ2MzEzNn0.pZ-pl33XbZPsnthVGX9Dhy26XlLhmSFn-yq146LIIZ8	27	2024-07-08 14:25:36.522	f
268	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA0NDkzNjAsImV4cCI6MTcyMDQ2Mzc2MH0.jQraub01xnZBzFHU4QMx6Ae3IDXyQ6Ye4wZVkTEjo8E	27	2024-07-08 14:36:00.392	f
269	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA0NDk1MzksImV4cCI6MTcyMDQ2MzkzOX0.68P1G_1c2Uygb49pWRCBmBBodsj6ZuP_PDQsb6iJZz4	27	2024-07-08 14:38:59.317	f
270	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA0NTAzNjcsImV4cCI6MTcyMDQ2NDc2N30.ciuQalBn-w2JQGotyUFdzOVuc21uHB-4fkuGG-2TtRU	27	2024-07-08 14:52:47.457	f
271	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA0NTIzNDMsImV4cCI6MTcyMDQ2Njc0M30.J5udXgUAFi8P2PjP8DUy5thqq9AHlwd0xFZbKOOozRo	27	2024-07-08 15:25:43.909	f
272	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA0NTc2MjUsImV4cCI6MTcyMDQ3MjAyNX0.h3OiSOYqvii-F9KnOWz_sEoAZlLV9kfMcREpE2zzlSQ	27	2024-07-08 16:53:45.476	f
273	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA0NTc5MTEsImV4cCI6MTcyMDQ3MjMxMX0.DB6WkVR9ccwUneA5GBtg9FZpWdYb2TsK5E4_WyUII98	27	2024-07-08 16:58:31.291	f
274	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA0NzIxMjUsImV4cCI6MTcyMDQ4NjUyNX0.Aiy4cFfuxvVu1rSweBj3GeVKYzJU5PTc5wsIl_R3sAY	27	2024-07-08 20:55:25.483	f
275	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA0NzQxNzUsImV4cCI6MTcyMDQ4ODU3NX0.UoSNlf6vHD1vXujy6wDFoccZDH5yXwtRxLaX4IBK5CE	27	2024-07-08 21:29:35.824	f
276	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA0NzQ0MzIsImV4cCI6MTcyMDQ4ODgzMn0.qK8SMC3TonqNEknewDrEzvvMAfaEHDfQLO_-rSkvLSU	27	2024-07-08 21:33:52.269	f
277	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA1NTI3NzksImV4cCI6MTcyMDU2NzE3OX0.QoGxVTVp66-zOL-D3M2tBuosDZCQgeh88F6ZZPEIufE	27	2024-07-09 19:19:39.149	f
278	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA2MDM2NzYsImV4cCI6MTcyMDYxODA3Nn0.oSMW6muM49_CvqxEZgNd4ONshv3h-6cr_KUym3xD7Pk	27	2024-07-10 09:27:56.783	f
279	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA2MDQ3OTUsImV4cCI6MTcyMDYxOTE5NX0.WhSyF1hfihdlZCtZRqHHo5hPnv0b1l6ipMw49_MIkdw	27	2024-07-10 09:46:35.774	f
280	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA2MDc4MDYsImV4cCI6MTcyMDYyMjIwNn0.5FKmGDHcRhL6cykdRzzxeHrKPC3EXUV0JLU9HKuv124	27	2024-07-10 10:36:46.975	f
281	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA2MTI4MTUsImV4cCI6MTcyMDYyNzIxNX0.AZujYBUjvdYBxc8EANnbppPKPS-zSpELgPW-V2o3ctM	27	2024-07-10 12:00:15.662	f
282	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA2MTU1MTcsImV4cCI6MTcyMDYyOTkxN30.JsQhdAynPhz9Rze63lL76IRbq53_94euxTGFmqZS_1Q	27	2024-07-10 12:45:17.793	f
283	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA2MjAyMTYsImV4cCI6MTcyMDYzNDYxNn0.lL1GXONZajDN0Tinxk3udWsRNZisx2Tn4TjC2sLaT1o	27	2024-07-10 14:03:36.833	f
284	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA2MzAzNjcsImV4cCI6MTcyMDY0NDc2N30.qoZ6f6FwnalQf9Mi6OvXUkrw8J6gkocAFxGZfkZNZeY	27	2024-07-10 16:52:47.579	f
285	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA2MzA3NjksImV4cCI6MTcyMDY0NTE2OX0.oQvj0Gi6fby85N4t9Efd6nIICy4ZDY4XCfzVARySv4s	27	2024-07-10 16:59:29.772	f
286	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA2MzA4MjUsImV4cCI6MTcyMDY0NTIyNX0.njM-aiMRNLLIBSu9O4faQwd3jmOqavN233mqXNJA1mE	27	2024-07-10 17:00:25.192	f
287	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA2MzY5NDIsImV4cCI6MTcyMDY1MTM0Mn0.AJq5WSNNqMjbnVb3lDWI19mdmjaB_s6KwsBPB9aGnmU	27	2024-07-10 18:42:22.511	f
288	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA2NDMzOTIsImV4cCI6MTcyMDY1Nzc5Mn0.NMjwLwHAznbqASmSkz6rmd0ad3Gedgr_sQeKI8YO2_0	27	2024-07-10 20:29:52.958	f
289	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA2NDM2ODksImV4cCI6MTcyMDY1ODA4OX0.4YLdvFD5ry4wvXjL0BnteAfPjk_gAJRx1G-xLiL14z4	27	2024-07-10 20:34:49.072	f
290	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA2NDM3OTQsImV4cCI6MTcyMDY1ODE5NH0.JWBEgEOPvAitSTFnfKuY5gXpgNsxoUwaDWorggF135s	27	2024-07-10 20:36:34.005	f
291	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA2NDQ3NTAsImV4cCI6MTcyMDY1OTE1MH0.DYZxXa6Xpf5v1fp-m8G2jQJBwrWnCZxWNkVKrre2M4g	27	2024-07-10 20:52:30.539	f
292	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA2NDUxNDEsImV4cCI6MTcyMDY1OTU0MX0.lpG2CPY6ywUBN1Ev-DdOe1UeuuIOYvDiCNBMxnxe9No	27	2024-07-10 20:59:01.377	f
293	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA2ODcwOTksImV4cCI6MTcyMDcwMTQ5OX0.FLQmywm3M6tGZ7ry1yqkGtUb8p1HhXwA6nxD1otmpN8	27	2024-07-11 08:38:19.911	f
294	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA2ODc2MzcsImV4cCI6MTcyMDcwMjAzN30.UQQk5HWX6-AJVyo9RDv7Cdlv2DM0S7wpmGoEFTsUgTg	27	2024-07-11 08:47:17.932	f
295	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA2ODc5NzIsImV4cCI6MTcyMDcwMjM3Mn0.Met5J0cQ1bbQjXXbtMS1M5zZ6opb5AkBR6EcCt_vpeY	27	2024-07-11 08:52:52.133	f
296	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA2OTA3NjgsImV4cCI6MTcyMDcwNTE2OH0.8AnZaCNeY2JIsWnh0RlW9JNyCd9kvxPl3iNTjp3m48Q	27	2024-07-11 09:39:28.098	f
297	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA2OTkwOTgsImV4cCI6MTcyMDcxMzQ5OH0.zGIfbAcFckjmJDJTdvlSXsFOhKeOrUEPYSnBOseUUDo	27	2024-07-11 11:58:18.604	f
298	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA2OTk1NTIsImV4cCI6MTcyMDcxMzk1Mn0.IKy7riqQ3QxnmaEGB0aZ6Iewx7DxQJGktNs31v6VPVo	27	2024-07-11 12:05:52.54	f
299	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA2OTk3NjcsImV4cCI6MTcyMDcxNDE2N30.g_03ECheQFJZs-Qd_tyLZMb5v6IYIBYmtYjwxjBkPpg	27	2024-07-11 12:09:27.545	f
300	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA2OTk4OTQsImV4cCI6MTcyMDcxNDI5NH0._sZbL6vZUYU-aDpvBMv3w7J1z-ReT9gaTbK99e69-vM	27	2024-07-11 12:11:34.569	f
301	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3MDAxNDEsImV4cCI6MTcyMDcxNDU0MX0.4HeDzGWWzF8LvcksyrdS_SVAiZ9bNB1SxG_0OV1p1Lw	27	2024-07-11 12:15:41.689	f
302	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3MDAzNjUsImV4cCI6MTcyMDcxNDc2NX0.qiehUPZtOj2n_j6L2HOM4prtcA21mIsUotRSDgfiecc	27	2024-07-11 12:19:25.665	f
303	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3MDA5MDAsImV4cCI6MTcyMDcxNTMwMH0.sqTCRi7UfeizGy5dOZfM-otNjZt1_JOiweJn0JTivZw	27	2024-07-11 12:28:20.844	f
304	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3MDE4ODksImV4cCI6MTcyMDcxNjI4OX0.0YNFUO6Nx4gDbDX8qaoAnWZ7GeeEpWiC0TKvlCczKqc	27	2024-07-11 12:44:49.052	f
305	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3MDMxNjEsImV4cCI6MTcyMDcxNzU2MX0.0fIVSBLXEH57Dk_UnpUzUvoJ_gLiwTkBzzQdzraAGgw	27	2024-07-11 13:06:01.758	f
306	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3MTEwMzgsImV4cCI6MTcyMDcyNTQzOH0.iCMkTYLoB4M9ivY9wPROo4-Bo5r3iYs74D856WFusbA	27	2024-07-11 15:17:18.448	f
307	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3MTE3NjgsImV4cCI6MTcyMDcyNjE2OH0.83nMC_X78HA6YOS99eolkq-63mUCIkYxw7cNhy1Mj6c	27	2024-07-11 15:29:28.498	f
308	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3MTE4ODgsImV4cCI6MTcyMDcyNjI4OH0.9ikxaI-QERffAAaGyNzRFc_JGH5J-1wjGcBS3vFdkB0	27	2024-07-11 15:31:28.181	f
309	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3MTI2ODgsImV4cCI6MTcyMDcyNzA4OH0.9HM4ZpZGRk6RNfPQeYBWd7BGvW_NWHiQ2z5vpLIQPT0	27	2024-07-11 15:44:48.214	f
310	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3MTI3ODIsImV4cCI6MTcyMDcyNzE4Mn0.6wnY99Uw9Zq5Dheefg3eNbdv6NZDT4DcbOI6xEuYeNA	27	2024-07-11 15:46:22.197	f
311	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3MTM3NTMsImV4cCI6MTcyMDcyODE1M30.1JuldqerAmjwxHMWnSvzny2XuGcoLwd89BCY4sLNtGs	27	2024-07-11 16:02:33.766	f
312	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3MTQwNzgsImV4cCI6MTcyMDcyODQ3OH0.ftl88y6Q4nK7mziIENaI1Rb-Uo6znVGmfoq8ZwEYH6w	27	2024-07-11 16:07:58.891	f
313	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3MTQyNDUsImV4cCI6MTcyMDcyODY0NX0.ybHeLXseANgAEsYoK827kTtPHMQGdGn46r-zwJNRS2Q	27	2024-07-11 16:10:45.249	f
314	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3MTUxNjUsImV4cCI6MTcyMDcyOTU2NX0.mTu4siNZZoUpTJSv4VOUuydDU0ey6yBbwZYdj1MDT2k	27	2024-07-11 16:26:05.318	f
315	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3MTU0MDIsImV4cCI6MTcyMDcyOTgwMn0.MWEoIabR6laLEnrGSmDbjQzBuu9sdpzW_Jim9b1pz8c	27	2024-07-11 16:30:02.234	f
316	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3MTU0NzUsImV4cCI6MTcyMDcyOTg3NX0.EF-4iepBML26R_Qp1B-Y6TnKzrxsMdXRkE62UVN_l58	27	2024-07-11 16:31:15.327	f
317	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3MTU2MzcsImV4cCI6MTcyMDczMDAzN30.Oeshk_1ezwkliXcAD9B7qpl6-b8tSlThBr8aAnmTgJY	27	2024-07-11 16:33:57.611	f
318	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3MTYwNzAsImV4cCI6MTcyMDczMDQ3MH0.01vnzbTnsAT0Tyjyy2mfRQkXGXCDKdxVMUHSg0W-k_g	27	2024-07-11 16:41:10.672	f
319	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3MTY2NDgsImV4cCI6MTcyMDczMTA0OH0.splh6vNolaj9kejxQVxdrHyWvIwXQTMrShkODIbEAOM	27	2024-07-11 16:50:48.836	f
320	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3MTcwNzksImV4cCI6MTcyMDczMTQ3OX0.K7gMlXY6PfwMPtMM8uUav-ttWJROcevj8PxKbAKApEo	27	2024-07-11 16:57:59.518	f
321	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3MTczMjIsImV4cCI6MTcyMDczMTcyMn0.1WlEbq8uvXwH4t2XypImiq9_A3pF_nnUlWmB7iiuVtE	27	2024-07-11 17:02:02.056	f
322	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3MjU5OTksImV4cCI6MTcyMDc0MDM5OX0.A-k3wOxEUPgtOerZ4qrz-B1a9vW1uKgqHzzm37X_4gA	27	2024-07-11 19:26:39.834	f
323	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3Mjc5NTUsImV4cCI6MTcyMDc0MjM1NX0.FMl5mjiPCdxnhWyxwsb02d0shjrkS2LHfuIaJ7SdwAk	27	2024-07-11 19:59:15.108	f
324	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3MjgxODAsImV4cCI6MTcyMDc0MjU4MH0.Ex-Aw3YLUBwdi9C2km75Hi8jeE2R6bueEvySC5xm-kc	27	2024-07-11 20:03:00.263	f
325	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3Mjg0MDQsImV4cCI6MTcyMDc0MjgwNH0.cWL61OyNXIF0vKq0AFj0Q8U7T1pHmQ1ta4xFsFRvebU	27	2024-07-11 20:06:44.418	f
326	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3Mjg1MDcsImV4cCI6MTcyMDc0MjkwN30.evbEdp23O3xbR-qKj9Lo5H5ENnwZjPuinVOXr3jHu0E	27	2024-07-11 20:08:27.877	f
327	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3Mjg2MzksImV4cCI6MTcyMDc0MzAzOX0.OZuW1X7GMjikTvcUr0ynLgzBCOZDMA4X1PEPejEuR2s	27	2024-07-11 20:10:39.039	f
328	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA3Mjg4NDcsImV4cCI6MTcyMDc0MzI0N30.aThBW5Y0FyKB7X0CrKoyoGRyoXBUycTIx1swRhj30_k	27	2024-07-11 20:14:07.842	f
329	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA4NjY3MzgsImV4cCI6MTcyMDg4MTEzOH0.THnPvHiNHtFsSA78Q_7zfgIahJSMWmAJUOuo7f8rDao	27	2024-07-13 10:32:18.318	f
330	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA4NjcwMjMsImV4cCI6MTcyMDg4MTQyM30.nRApXXlRdgaB3AiFgM3_qkTUsD2gOxCbHk0ilvqMwk4	27	2024-07-13 10:37:03.415	f
331	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA4NjcxNzcsImV4cCI6MTcyMDg4MTU3N30.rt_5GxHebNf2S4wXDOKsj9ZYtVUVv0u_cxShlj_L98M	27	2024-07-13 10:39:37.291	f
332	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA4NzA1MzUsImV4cCI6MTcyMDg4NDkzNX0.XmBg6i2Gl2lsLp54p44tNzZgtEwYF1RBvdQYlSYgAog	27	2024-07-13 11:35:35.715	f
333	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA4Nzg2MDUsImV4cCI6MTcyMDg5MzAwNX0.vqv28h8a1A_hrVeiJ5cr9wSGDVrIKbY3zsP9IibwnMw	27	2024-07-13 13:50:05.814	f
334	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA4ODI0NjQsImV4cCI6MTcyMDg5Njg2NH0.S2aiPuI14g9ATOaPc7Ax30uefMPSVL3svlXtWgGqswc	27	2024-07-13 14:54:24.269	f
335	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA4ODI1NzAsImV4cCI6MTcyMDg5Njk3MH0.xMXjDw7debQa3UjIaIGnHQMoJaJ_bJyB-0Xz1XCJ7MY	27	2024-07-13 14:56:10.103	f
336	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA4ODI3OTQsImV4cCI6MTcyMDg5NzE5NH0.OEUnFj0-VbeVPgZwugwcTxR989CCoKnUiyP86mXMI4w	27	2024-07-13 14:59:54.013	f
337	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA4ODMxMzEsImV4cCI6MTcyMDg5NzUzMX0.2R8BlbraH1gBhxylFRg4gq-2cAe9bO5NLHFBsyIc6WY	27	2024-07-13 15:05:31.547	f
338	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA4ODMyODEsImV4cCI6MTcyMDg5NzY4MX0.GRrLhqShpR1ILBR-jvS7Xozs9DZfBRDYcaSw5zXeUvE	27	2024-07-13 15:08:01.075	f
339	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA4ODMzNTMsImV4cCI6MTcyMDg5Nzc1M30.w1jvzJaDAwGxfIbzezrCSLszdm2GXm2XANR1eakHu4w	27	2024-07-13 15:09:13.509	f
340	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA4ODM0MTgsImV4cCI6MTcyMDg5NzgxOH0.P7iagjjWRg4HWlWwvkAyq-CZb56hcN2ppCLViRDi-Fw	27	2024-07-13 15:10:18.601	f
341	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA4ODQwMTEsImV4cCI6MTcyMDg5ODQxMX0.o4-dgrUgzGmy0G-0NmwIg5ceofiD43zO4Fo-tzPDue8	27	2024-07-13 15:20:11.477	f
342	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA5MTAwMTksImV4cCI6MTcyMDkyNDQxOX0.8U4nZNlTC7QfMi9_HpR4LUYj8pQpV1KQDwrLf5oehPc	27	2024-07-13 22:33:39.045	f
343	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA5MTE3NzUsImV4cCI6MTcyMDkyNjE3NX0.rbnw-y34DVmQOH3h6LiQ80fAd5xsJbYs53ZStnWJ1Yg	27	2024-07-13 23:02:55.74	f
344	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA5MTI1MDksImV4cCI6MTcyMDkyNjkwOX0.Wl2oTg-3hDv-wqGJetu0bPx50XQnkpiqxsYvq8j1vZ4	27	2024-07-13 23:15:09.05	f
345	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA5MTM5NjIsImV4cCI6MTcyMDkyODM2Mn0.4bVR7uv9aN6yqehRM2O-E-dVBnJwMh8FJGHHguD4YBI	27	2024-07-13 23:39:22.717	f
346	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA5NTc4ODQsImV4cCI6MTcyMDk3MjI4NH0.-0cazwbCehzupDLnzsLhdzUTGVhB3xDHkaUXowBHmQE	27	2024-07-14 11:51:24.862	f
347	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA5NTgxNDIsImV4cCI6MTcyMDk3MjU0Mn0.mvb8yafW2Kh19f8tkW3UFnDofsm-FcO1xfDoqScDehk	27	2024-07-14 11:55:42.358	f
348	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA5NjQxOTksImV4cCI6MTcyMDk3ODU5OX0.IMfLa6-sWzJghQMAsXBcsic3hywf3mi7BUq5XRzQMrY	27	2024-07-14 13:36:39.28	f
349	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA5NjQ4MTUsImV4cCI6MTcyMDk3OTIxNX0.XZC3C8tAxxjBxRSYYwgCy6RhZmhr_hE69pVnzDXCBD0	27	2024-07-14 13:46:55.911	f
350	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA5ODczNDYsImV4cCI6MTcyMTAwMTc0Nn0.Eu0oppQLKYSuNf_v6HwxjpOLBfDNkCcHen12S6Fgzx4	27	2024-07-14 20:02:26.776	f
351	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjA5OTk2NzMsImV4cCI6MTcyMTAxNDA3M30.LvF_XuWlxRmFQC9FMQoEs1p_l6xCpTz4dSFHGN9-1MU	27	2024-07-14 23:27:53.013	f
352	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjEwMDAxNTcsImV4cCI6MTcyMTAxNDU1N30.YGguw_ebKC00cNUDcufdjaPUJQs2V7C9tiN223gC8aA	27	2024-07-14 23:35:57.553	f
353	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjEwMDE2MDcsImV4cCI6MTcyMTAxNjAwN30.WCjtbLijD1c-sXoknT3hn45Axtdrd047u5bPRHh8k7c	27	2024-07-15 00:00:07.583	f
354	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjEwMDIzMjYsImV4cCI6MTcyMTAxNjcyNn0.At4MlFlGoQGYlDFAQbm_wtl7LgSno388WM2ut5numv8	27	2024-07-15 00:12:06.989	f
355	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjEwMDI4MDYsImV4cCI6MTcyMTAxNzIwNn0.LjE8TTMY8v-nx2lh19_RbKNeGW1xrULiHOBv0jdnviY	27	2024-07-15 00:20:06.139	f
356	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjEwMzU1MTUsImV4cCI6MTcyMTA0OTkxNX0.Mjrn_FyrtQS5zmnjt4QWQGgvkHZm3FY-Tfbi85fuBBs	27	2024-07-15 09:25:15.978	f
357	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjEwMzgzMDAsImV4cCI6MTcyMTA1MjcwMH0.2mBU4s2zu_xHIOTqXJ3hAsIBORkTCaNymTzYkKPHC3w	27	2024-07-15 10:11:40.734	f
358	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjEwMzk0NjIsImV4cCI6MTcyMTA1Mzg2Mn0.eQoOv9YJRC_jpJiTYrfdeQK_-w4rZmpeIAYbI-r-Rw0	27	2024-07-15 10:31:02.283	f
359	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjEwNDM3MjEsImV4cCI6MTcyMTA1ODEyMX0.1hpqcXk28_apCq6DW9IIuDfftqOJ3EKgFjMETBkBmHE	27	2024-07-15 11:42:01.96	f
360	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjEwNTExNTAsImV4cCI6MTcyMTA2NTU1MH0.V8ks6uJur4nY9JxJPmkVUpSzbmcS8ruVq1Dc0-L6WaM	27	2024-07-15 13:45:50.426	f
361	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjEwNTI2MTAsImV4cCI6MTcyMTA2NzAxMH0.R-6eX9NfZ0ru7Joib5MMbpg-4YyWzYGfFc7eBUpFUDA	27	2024-07-15 14:10:10.637	f
362	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjEwNTM0OTMsImV4cCI6MTcyMTA2Nzg5M30.5Oi5gTGHyAt-jH6IZ8sxB9Z7HqBeK727eRNDRACTauE	27	2024-07-15 14:24:53.517	f
363	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjEwNTUyNDgsImV4cCI6MTcyMTA2OTY0OH0.hhEDPZnDS751gPtvSszNdOTw0NALXZGAAmeFCMK36GI	27	2024-07-15 14:54:08.934	f
364	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjEwNTY0MDUsImV4cCI6MTcyMTA3MDgwNX0.omPsLvCqli7K44N8v42TwKxAZFkGfmKWU1eZJc4Q4e8	27	2024-07-15 15:13:25.521	f
365	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjEwNjE4NzMsImV4cCI6MTcyMTA3NjI3M30.jJ9DwJCl-XrD8oDILshkt9R3hyZYO5hF20geWhuKxbE	27	2024-07-15 16:44:33.677	f
366	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjEwODEzMzEsImV4cCI6MTcyMTA5NTczMX0.xsGV6QeOszdojXaPg3P79Cc6AVwLpkfJ4n_vs66RfsA	27	2024-07-15 22:08:51.247	f
367	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjExNjU0NjYsImV4cCI6MTcyMTE3OTg2Nn0.ng8bQ7VewMJHbN7tOLtTnlxM7GzaKjHZJzhgXLo6n-s	27	2024-07-16 21:31:06.959	f
368	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjEyNDkyNzgsImV4cCI6MTcyMTI2MzY3OH0.koanZEvHBqCRhZKv5ecnkbzY2eYA3B9nmuRs9vvv5RY	27	2024-07-17 20:47:58.351	f
369	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjEyNTE2OTcsImV4cCI6MTcyMTI2NjA5N30.XXgPam1YtuG2BQm-BwNUpEhTo9PBGBYUIf0PE7NIGeI	27	2024-07-17 21:28:17.327	f
370	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjEyNTIwOTUsImV4cCI6MTcyMTI2NjQ5NX0.-WCo6emnEZTOzgToWq6XxuEvfE-Pptim8iD75QKEPNs	27	2024-07-17 21:34:55.992	f
371	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjEyNTI0NzQsImV4cCI6MTcyMTI2Njg3NH0.5LvHSegHb7sh9G1zv3fy1AoWfhbbKLJWe8quekxj5ys	27	2024-07-17 21:41:14.059	f
372	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjEyOTk2ODUsImV4cCI6MTcyMTMxNDA4NX0.NbNvKK4JP5AhtsiPwNoESOwSJ6WBDEKDrtW7Cn9JzNY	27	2024-07-18 10:48:05.235	f
373	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjEzMTYwMTAsImV4cCI6MTcyMTMzMDQxMH0.7nMnHwLdU2u57DgGf7RcEtCJezXvMnuqjRw6EUL48ZY	27	2024-07-18 15:20:10.707	f
374	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjEzMzM5MDcsImV4cCI6MTcyMTM0ODMwN30.QRzHikUrDLPX3pvt2oje4fJfyXG6QIOkKIV-WhZbWlE	27	2024-07-18 20:18:27.575	f
375	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjEzMzQ5NzAsImV4cCI6MTcyMTM0OTM3MH0.TeeI-adlQlPoh7YolvgR7r1WR5-wL-9tLaAIwoH2kn4	27	2024-07-18 20:36:10.848	f
376	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjEzMzU4NDAsImV4cCI6MTcyMTM1MDI0MH0.m_-I4-LoGPBtgc2UWfrPjZZbjqj6xL7eZV5Vfq6g4d8	27	2024-07-18 20:50:40.435	f
377	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjEzMzkyNDQsImV4cCI6MTcyMTM1MzY0NH0.A1Pw_dzDQSnvBOCXiIfpyVp4rz_UjDP7o3PrsTRDQwA	27	2024-07-18 21:47:24.496	f
378	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjE0MTkzNTAsImV4cCI6MTcyMTQzMzc1MH0.wEhDgsibsOGmtYiRC1534IHqAmfk-iSU3qllh4CHMMc	27	2024-07-19 20:02:30.616	f
379	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjE0Njg5NjgsImV4cCI6MTcyMTQ4MzM2OH0.-ewv6cVzzvhj8vV-teozquScyt1_-dzf3A6lRFJYBHg	27	2024-07-20 09:49:28.622	f
380	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjE0Njk0MjIsImV4cCI6MTcyMTQ4MzgyMn0.vAhm2wILrw78AbsxFr6tF_-AU-VTXnVqRyTuoWQHZjg	27	2024-07-20 09:57:02.308	f
381	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjE0Njk0NzMsImV4cCI6MTcyMTQ4Mzg3M30.Fbk6xxrVuPcgvTZif3cDH5H5yQ3naeDan_vCMEp237Y	27	2024-07-20 09:57:53.891	f
382	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjE0NzAwMTYsImV4cCI6MTcyMTQ4NDQxNn0.qGFs8qSSQNGpyW656KjqNiFWl1kp7pSFt-uXIDcwu4k	27	2024-07-20 10:06:56.859	f
383	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjE0NzI4MDQsImV4cCI6MTcyMTQ4NzIwNH0.V4QMTqqDCf1ZhCEruAMozGcfI_7zbJdjnaCyPrBjei8	27	2024-07-20 10:53:24.866	f
384	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjE1NzM3NjIsImV4cCI6MTcyMTU4ODE2Mn0.PN3FlhdBHc91u0MUK7U8l2enFJoZ_V4slHeKx6agoGc	27	2024-07-21 14:56:02.615	f
385	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjE1OTAwMDQsImV4cCI6MTcyMTYwNDQwNH0.adCieR6ayEr-DJezP16qhKPsxaeRAmDVdMZHUuk5DNU	27	2024-07-21 19:26:44.533	f
386	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjE1OTI0MjAsImV4cCI6MTcyMTYwNjgyMH0.eFK3jB2KBL5BlCuVEl1e3xszP2FFT2dMXzKJ6_DcpJs	27	2024-07-21 20:07:00.985	f
387	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjE1OTQ3MzUsImV4cCI6MTcyMTYwOTEzNX0.dkLD3zQjNc8FsvNS9n3XShYIFONeemluXiZktHB6KKU	27	2024-07-21 20:45:35.227	f
388	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjE2MDQyMTcsImV4cCI6MTcyMTYxODYxN30.6d5SpUKS9c5VyhbIvxPJY_blU_udQ5tfqLBWC9q9Hc8	27	2024-07-21 23:23:37.047	f
389	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjE2MzU2NjksImV4cCI6MTcyMTY1MDA2OX0.YwAy2LNQjH0P-YNifLIPvdVF5a944sXcV2hN2_05JKc	27	2024-07-22 08:07:49.585	t
390	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjE2NDUwMTIsImV4cCI6MTcyMTY1OTQxMn0.O7SoL4yaXTI_ykcRKHjiTCTZxN3RTkZ3W9O53TYe_dk	27	2024-07-22 10:43:32.614	f
391	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjE2ODI1MDAsImV4cCI6MTcyMTY5NjkwMH0.4SMiq7hrvfqjZlUu133EVDpYoKkVeBcqIto_uNKI_zU	27	2024-07-22 21:08:20.776	f
392	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjE2ODMwMDIsImV4cCI6MTcyMTY5NzQwMn0.ywovAgMr7cOm8UWZ0W61Azuh4rJAHQNcyoEjNsRi-vA	27	2024-07-22 21:16:42.416	t
395	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjE2ODc1MTIsImV4cCI6MTcyMTcwMTkxMn0.5Wu6qQbOnxH_Qc7WClYGoUcFD4OiO4w30c1u38Z1J5M	27	2024-07-22 22:31:52.433	f
397	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjE2ODc4NzcsImV4cCI6MTcyMTcwMjI3N30.5EEK337F3-BMx338DJO5aEDmuju6gywD4YRRiRLWOvc	27	2024-07-22 22:37:57.315	f
398	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjE3MzUwODksImV4cCI6MTcyMTc0OTQ4OX0.7-fdfCq8FLMW88MFuLC3QRaNe7NQ4zTd9gYMd2atTvU	27	2024-07-23 11:44:49.991	f
399	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjE3NDE5MDYsImV4cCI6MTcyMTc1NjMwNn0.i-uJBgbKsbIC6ExxQCHK26vawHaCTmUYII5dpbHhd-E	27	2024-07-23 13:38:26.205	t
423	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjUxMTQ0NDUsImV4cCI6MTcyNTEyODg0NX0.pjdOyCj0ViQcNJDkXIW-WEp3InbNkpxGLQ1VpV2_XMI	27	2024-08-31 14:27:25.163	f
424	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjUxMTU1NDcsImV4cCI6MTcyNTEyOTk0N30.6Em0BfpSP2fpHJO47Zkyrhkx9iLss-3h_bMQZQbGcGo	27	2024-08-31 14:45:47.755	f
403	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjE4MTYzNzEsImV4cCI6MTcyMTgzMDc3MX0.Fzk5XgfDUHQPeKy9QZ4ZTcKs3QuseuXtcQvhgCoyPBA	27	2024-07-24 10:19:31.626	f
404	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjE4MTg0MzQsImV4cCI6MTcyMTgzMjgzNH0.T3yslTJvsut5ZPvD85oqL0_uekFuNlDFZkq15FmrpQM	27	2024-07-24 10:53:55.003	f
405	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjE4MTg2ODcsImV4cCI6MTcyMTgzMzA4N30.X5O5cdQZjj4H2RRoH6kdI24eNxs7pxzxr4dEavY9VmU	27	2024-07-24 10:58:07.696	f
406	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjE4MjM0ODksImV4cCI6MTcyMTgzNzg4OX0.OxS2zEQ_Wd24ODwCDTfQz_qR6bVy8swkCzvpCRr4H9U	27	2024-07-24 12:18:09.644	f
407	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjE4MzI5NzcsImV4cCI6MTcyMTg0NzM3N30.obaPj0xM7vdGHU4R36ozmqDyMnh2YkZmquCXUhekHqg	27	2024-07-24 14:56:17.105	f
408	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjE4Mzc2NzUsImV4cCI6MTcyMTg1MjA3NX0.hRnEpgL058oTvtDP_UgTwMc0BvGyrO_n80xstT0wTUg	27	2024-07-24 16:14:35.907	f
409	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjIxODczODMsImV4cCI6MTcyMjIwMTc4M30.qVAASgAwfbLwB45bRuHVqQWDg9d7AJJkBE3ICUruyqk	27	2024-07-28 17:23:03.585	f
410	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjI0NjU3MzAsImV4cCI6MTcyMjQ4MDEzMH0.frbcq4xPvU27bzbOr1BvvtgqCKZi3tkr8NpgoSevE5Q	27	2024-07-31 22:42:10.537	t
411	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjI1NTExNjEsImV4cCI6MTcyMjU2NTU2MX0.mcQhg49mR7ErancQsGsKvpmqFpwmpcpdpRLPHZgk9Fg	27	2024-08-01 22:26:01.438	t
412	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjI1NTEzMTAsImV4cCI6MTcyMjU2NTcxMH0.lWWzG6WwbaUJNnIKmo0_jqo3kUdfoABBaS0FIo4M7Sw	27	2024-08-01 22:28:30.797	f
413	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjI1NTI1NjEsImV4cCI6MTcyMjU2Njk2MX0.b765o_MDRZ-LpkHjdnVsOuNkKdumrPGF6lv47Czb5gY	27	2024-08-01 22:49:21.409	f
414	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjI1NTQyNTMsImV4cCI6MTcyMjU2ODY1M30.s1ZrwUzOtsccygFMROV7KVm0x-sEHs-mP71CvuMbs9E	27	2024-08-01 23:17:33.47	f
415	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjI1ODEwNTksImV4cCI6MTcyMjU5NTQ1OX0.DCybspkUa816ogbHCQgi6IALd5EUye8VoZR7gDgdvtU	27	2024-08-02 06:44:19.601	f
416	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjI2ODgxMDMsImV4cCI6MTcyMjcwMjUwM30.wMaCrrweFHCVea3Jc9TiFaKvrwPzOmmcHemukmAGNTQ	27	2024-08-03 12:28:23.756	f
417	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjI4NjgyMTksImV4cCI6MTcyMjg4MjYxOX0.X06BArERysSdnHptX5mZmbPgFrPvhKAGlCgQ5Vv_o6o	27	2024-08-05 14:30:19.349	f
418	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjI4OTI3MjUsImV4cCI6MTcyMjkwNzEyNX0.P3IJ2y3UudFY2C8A58Upxag0hGEAqYF6kNUJPj644xE	27	2024-08-05 21:18:45.424	f
419	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjI4OTI3ODYsImV4cCI6MTcyMjkwNzE4Nn0.iWwN_RMUcz-BocQ382mA4fimJGGFKgW0q-hDx3arkF8	27	2024-08-05 21:19:46.891	f
420	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjUxMTE4MzYsImV4cCI6MTcyNTEyNjIzNn0._LnglrG82vMI0ZbKRH6WkXn3crvv8hXnzVe7TpzwaLI	27	2024-08-31 13:43:56.561	f
421	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjUxMTIxNDcsImV4cCI6MTcyNTEyNjU0N30.sauBxA8-QNGIGFdNi3Z_I7vUCI87Vbw8RrxhzLV1Whc	27	2024-08-31 13:49:07.796	f
422	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjUxMTIyNzgsImV4cCI6MTcyNTEyNjY3OH0.oHYhA5np09Gl0OCcbcstOVYYv7viqqcb8sevnDUhHoE	27	2024-08-31 13:51:18.554	f
425	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjUxMTU2NzUsImV4cCI6MTcyNTEzMDA3NX0.8um0H8JZkk2kEidv7I7QGD2ShX76-shUDGprRkz6VeQ	27	2024-08-31 14:47:55.619	f
426	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjUzMDMwODQsImV4cCI6MTcyNTMxNzQ4NH0._gS9huagClHj-c4bq8OtEj636D24YuHyQLpVI6AAzJs	27	2024-09-02 18:51:24.535	f
427	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjU1NDA0NTgsImV4cCI6MTcyNTU1NDg1OH0.qgFK6CqyA7UPGM_scG2TD2a3QMAwmqfITmErGD_xoDI	27	2024-09-05 12:47:38.17	f
428	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjU1NDA1ODAsImV4cCI6MTcyNTU1NDk4MH0.AzH_JDeA8iPm3qk8RB0lIujQX4oj8Ur7BjWlvxtS8as	27	2024-09-05 12:49:40.424	f
429	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjU5Njc3MzcsImV4cCI6MTcyNTk4MjEzN30.b7WhJ6avi6w4p3KI64D1QN4ZHQGIAKn1eQPTySnCMaU	27	2024-09-10 11:28:57.024	f
430	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjYwOTQyMTIsImV4cCI6MTcyNjEwODYxMn0.b1Ymgs3FwGAv3lQ4sk9uJlrZPbzThY0uosvat-27Vdc	27	2024-09-11 22:36:52.241	f
431	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MjcyNTMyMjUsImV4cCI6MTcyNzI2NzYyNX0.EMECSi7568hmIzTQzkkzLpEsUhRHu3U7dJovjFsAYlg	27	2024-09-25 08:33:45.989	f
432	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MzE3NTA4NzYsImV4cCI6MTczMTc2NTI3Nn0.jclK2DknOFGO5n2lzvfj5OpkY2nGLBygfo3Hge_GjbI	27	2024-11-16 09:54:36.021	f
433	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MzIzNzkyOTUsImV4cCI6MTczMjM5MzY5NX0.fGN9EsigkHQRbZPUDPkguR_nyZsyEIykMWEjJOO_NLI	27	2024-11-23 16:28:15.505	f
434	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MzIzNzkzMzEsImV4cCI6MTczMjM5MzczMX0.wWQLruggumRRC8LjdDDD2XpzDfhFgL09P9CzRKQSYSI	27	2024-11-23 16:28:51.345	f
435	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MzIzNzk0NTMsImV4cCI6MTczMjM5Mzg1M30.f4lJ6S9Kh-HA8SFzvk2ffeHgTJYtm_Rl-hNAw29HEgQ	27	2024-11-23 16:30:53.846	f
436	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MzI5ODgxMjgsImV4cCI6MTczMzAwMjUyOH0.1s8CM687U89HupZ6Hsykz49WunlC29tmBUTdWtdwW44	27	2024-11-30 17:35:28.366	f
437	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjU1LCJlbWFpbCI6ImFiaW9kdW4uZG90ZGV2QGdtYWlsLmNvbSIsImlhdCI6MTczMjk5MTE4MiwiZXhwIjoxNzMzMDA1NTgyfQ.vAyqNBV16_RS4bwvxN05LAOuV6CQTtaaIFfULXXgHzE	55	2024-11-30 18:26:22.94	f
438	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MzM0MzkxMjEsImV4cCI6MTczMzQ1MzUyMX0.AGE-nEer27FJkuU1sPK7t2pOgYT1xMDSHQdhSKJP28Y	27	2024-12-05 22:52:01.901	f
439	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MzM0MzkzNTcsImV4cCI6MTczMzQ1Mzc1N30.gL4rY9VZdqf54fV_EktX7zZbtFfSpr3ojk7BbmoQNlY	27	2024-12-05 22:55:57.6	f
440	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3MzQwODQzMjIsImV4cCI6MTczNDA5ODcyMn0.YHM1QyTRUTZCnKB11aVVwzOoql-xp40U0nt3hKev57Q	27	2024-12-13 10:05:22.289	f
441	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3NDcwNTE4NjksImV4cCI6MTc0NzA2NjI2OX0.ZC_aLg4CO613mO5qkl4zGkoEgOm5BqCq_Qh0EW_41wk	27	2025-05-12 12:11:09.543	f
442	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3NDcwNTI1MDYsImV4cCI6MTc0NzA2NjkwNn0.lUq0R4ocmn93TOEIPttDp5zRVKGaPCNr7ie5I-mshAs	27	2025-05-12 12:21:46.708	f
443	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjU3LCJlbWFpbCI6ImF5ZW5pYm9sYWppMDdAZ21haWwuY29tIiwiaWF0IjoxNzQ3MDU0Mjc3LCJleHAiOjE3NDcwNjg2Nzd9.RFQwaLGbSmWj7zuVAbkHz90s3bYZ0VzDsgcnkf9TC0w	57	2025-05-12 12:51:17.34	f
444	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3NDcwNTUxNDQsImV4cCI6MTc0NzA2OTU0NH0.UOsu6jAufHtRbCP7WF7Uu1Oc_ohvRGK10PSGxseBj4I	27	2025-05-12 13:05:44.689	f
445	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjU3LCJlbWFpbCI6ImF5ZW5pYm9sYWppMDdAZ21haWwuY29tIiwiaWF0IjoxNzQ3MDU1Mzg4LCJleHAiOjE3NDcwNjk3ODh9.LbrwKBia_guu6SsVEk2br6488rIXQZ8mX-IlXtOt6uA	57	2025-05-12 13:09:48.299	t
446	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjU3LCJlbWFpbCI6ImF5ZW5pYm9sYWppMDdAZ21haWwuY29tIiwiaWF0IjoxNzQ3MDU2MDAzLCJleHAiOjE3NDcwNzA0MDN9.lxeisOeky4gYfOtp-ode1CVxBcUE-q8kTY1RbuJCx5A	57	2025-05-12 13:20:03.679	t
447	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjU3LCJlbWFpbCI6ImF5ZW5pYm9sYWppMDdAZ21haWwuY29tIiwiaWF0IjoxNzQ3MDU2MDc4LCJleHAiOjE3NDcwNzA0Nzh9.sIcqzRPqOjqh-MnRHR24D5CKJPDb0E0Gbh7_KRbnSxI	57	2025-05-12 13:21:18.143	f
448	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjU3LCJlbWFpbCI6ImF5ZW5pYm9sYWppMDdAZ21haWwuY29tIiwiaWF0IjoxNzQ3MTY4NTMyLCJleHAiOjE3NDcxODI5MzJ9.4yy6b4vS3XIIWLnjraCs4tisTJFVJrnfwHhrMJRU-a4	57	2025-05-13 20:35:32.314	f
449	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3NDcyMDIxNDgsImV4cCI6MTc0NzIxNjU0OH0.iR5Iz8sHHHINS42x7jlcvtzT6R2b3GIqahsrpm0l1hs	27	2025-05-14 05:55:48.75	f
450	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjI3LCJlbWFpbCI6InBpcm9qaXQ1NzlAaGFpc2xvdC5jb20iLCJpYXQiOjE3NTI1NjM5MzcsImV4cCI6MTc1MjU3ODMzN30.UnIRschIZwQPzvQWaV6dWcNqzlJgFsSqWFKTtSmBx28	27	2025-07-15 07:18:57.681	f
\.


--
-- Data for Name: _prisma_migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public._prisma_migrations (id, checksum, finished_at, migration_name, logs, rolled_back_at, started_at, applied_steps_count) FROM stdin;
5a02d06b-0a01-4935-914d-64aba6dc6461	95fbf2c27cc3f5424f1f9d730057ff8f743be08d129cbeea1d5641b560adcfaf	2024-06-04 19:19:49.699995+00	20240408101526_init	\N	\N	2024-06-04 19:19:49.564364+00	1
7a297411-8734-40c7-a54c-2de347ec817e	cce5996786cb6308f1652fb77bb0bf2b63019660959c44fc24226f415dd19550	2024-06-04 19:19:49.717435+00	20240508101210_init	\N	\N	2024-06-04 19:19:49.700826+00	1
449838f7-beeb-4329-8b15-2222a63ee272	dd86220ec19fdb72c4f1749c9e40cdb3a0daa783fac1b4783d37bea3648cf89a	2024-06-04 19:19:49.739225+00	20240508105657_init	\N	\N	2024-06-04 19:19:49.718354+00	1
c31b599b-5e8c-4973-bacb-5172cbc67aa1	678a7c25a3700d7bb069c798a7698578f3515768b642d392ad6fcb2d71dc6258	2024-06-09 13:08:22.50452+00	20240609130810_nee	\N	\N	2024-06-09 13:08:22.463776+00	1
a0cc3bf1-332d-4010-9ed2-2aeb0841a62c	5d3d17441d94d0c78efba1c9f92d8cfa5b2468af2c778ed6f642f7255eb6ff02	2024-06-13 14:34:44.302588+00	20240613143444_init	\N	\N	2024-06-13 14:34:44.295755+00	1
23fce3c8-8cca-4d36-a647-31a26e950c42	15147a05bc5319afe290503f4c72a1fea3af1ae195535f351c29984a8470c478	2024-06-14 13:04:10.586465+00	20240614130359_new	\N	\N	2024-06-14 13:04:10.580334+00	1
d2e4e014-1ded-47e7-9b25-8b8062cd691a	5ecd72bf6d084370c3d39ada2ace31b770bf59e653c7e7ebdea2ae6017e9974f	2024-06-15 21:09:09.703297+00	20240615210909_int	\N	\N	2024-06-15 21:09:09.667712+00	1
24bbba6a-d58c-426b-9f1f-6500b44f3fd6	98d6218cfb94454545bc4986a77cb0be711bd1586b29d998ca8323b0bd530df1	2024-06-19 10:18:34.347403+00	20240619101834_init	\N	\N	2024-06-19 10:18:34.340942+00	1
b1ec4160-d665-48d9-8c5f-8bfcb992cfc7	81e2ce3cf6c5d072908eb3a16389ae0566427b5acb2cd15f4f3044a3fcceded3	2024-06-28 10:07:20.82704+00	20240628100720_init	\N	\N	2024-06-28 10:07:20.797891+00	1
ffe88fed-117f-42ca-92ad-c1eba3085642	52a3faa0958b0d42d80555185b4981a13125d1fc9b54630da1f7073d24eaa461	2024-07-04 20:24:39.49758+00	20240704202439_int	\N	\N	2024-07-04 20:24:39.492157+00	1
\.


--
-- Data for Name: cards; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cards (id, user_id, last_four, authorization_code, type, expiry, bank, reference, is_default, status, provider, created_at, updated_at, uuid) FROM stdin;
1	27	X011	AUTH_0ozsafcpdf	\N	01-2020	First City Monument Bank	qTPereJoy9Bx	f	SUCCESSFUL	PAYSTACK	2024-07-08 21:33:19.47	2024-07-08 21:33:19.47	b708cdef-9d27-4924-b657-796cee65cd27
\.


--
-- Name: ActivityLog_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."ActivityLog_id_seq"', 5, true);


--
-- Name: AdminAccessToken_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."AdminAccessToken_id_seq"', 167, true);


--
-- Name: AdminRole_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."AdminRole_id_seq"', 6, true);


--
-- Name: Admin_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Admin_id_seq"', 14, true);


--
-- Name: Appliance_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Appliance_id_seq"', 183, true);


--
-- Name: AssetLoan_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."AssetLoan_id_seq"', 1, true);


--
-- Name: AssetRequest_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."AssetRequest_id_seq"', 83, true);


--
-- Name: Code_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Code_id_seq"', 53, true);


--
-- Name: EMeter_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."EMeter_id_seq"', 7, true);


--
-- Name: EnergyProfile_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."EnergyProfile_id_seq"', 72, true);


--
-- Name: ExploreContent_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."ExploreContent_id_seq"', 23, true);


--
-- Name: MerchantAccessToken_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."MerchantAccessToken_id_seq"', 184, true);


--
-- Name: Merchant_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Merchant_id_seq"', 28, true);


--
-- Name: Notification_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Notification_id_seq"', 1, false);


--
-- Name: Payment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Payment_id_seq"', 30, true);


--
-- Name: Repayment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Repayment_id_seq"', 19, true);


--
-- Name: SolarDevice_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."SolarDevice_id_seq"', 1, false);


--
-- Name: SolarInverter_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."SolarInverter_id_seq"', 10, true);


--
-- Name: UserAccessToken_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."UserAccessToken_id_seq"', 450, true);


--
-- Name: User_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."User_id_seq"', 59, true);


--
-- Name: cards_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cards_id_seq', 1, true);


--
-- Name: ActivityLog ActivityLog_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."ActivityLog"
    ADD CONSTRAINT "ActivityLog_pkey" PRIMARY KEY (id);


--
-- Name: AdminAccessToken AdminAccessToken_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."AdminAccessToken"
    ADD CONSTRAINT "AdminAccessToken_pkey" PRIMARY KEY (id);


--
-- Name: AdminRole AdminRole_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."AdminRole"
    ADD CONSTRAINT "AdminRole_pkey" PRIMARY KEY (id);


--
-- Name: Admin Admin_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Admin"
    ADD CONSTRAINT "Admin_pkey" PRIMARY KEY (id);


--
-- Name: Appliance Appliance_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Appliance"
    ADD CONSTRAINT "Appliance_pkey" PRIMARY KEY (id);


--
-- Name: AssetLoan AssetLoan_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."AssetLoan"
    ADD CONSTRAINT "AssetLoan_pkey" PRIMARY KEY (id);


--
-- Name: AssetRequest AssetRequest_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."AssetRequest"
    ADD CONSTRAINT "AssetRequest_pkey" PRIMARY KEY (id);


--
-- Name: Code Code_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Code"
    ADD CONSTRAINT "Code_pkey" PRIMARY KEY (id);


--
-- Name: EMeter EMeter_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."EMeter"
    ADD CONSTRAINT "EMeter_pkey" PRIMARY KEY (id);


--
-- Name: EnergyProfile EnergyProfile_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."EnergyProfile"
    ADD CONSTRAINT "EnergyProfile_pkey" PRIMARY KEY (id);


--
-- Name: ExploreContent ExploreContent_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."ExploreContent"
    ADD CONSTRAINT "ExploreContent_pkey" PRIMARY KEY (id);


--
-- Name: MerchantAccessToken MerchantAccessToken_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."MerchantAccessToken"
    ADD CONSTRAINT "MerchantAccessToken_pkey" PRIMARY KEY (id);


--
-- Name: Merchant Merchant_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Merchant"
    ADD CONSTRAINT "Merchant_pkey" PRIMARY KEY (id);


--
-- Name: Notification Notification_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Notification"
    ADD CONSTRAINT "Notification_pkey" PRIMARY KEY (id);


--
-- Name: Payment Payment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Payment"
    ADD CONSTRAINT "Payment_pkey" PRIMARY KEY (id);


--
-- Name: Repayment Repayment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Repayment"
    ADD CONSTRAINT "Repayment_pkey" PRIMARY KEY (id);


--
-- Name: SolarDevice SolarDevice_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."SolarDevice"
    ADD CONSTRAINT "SolarDevice_pkey" PRIMARY KEY (id);


--
-- Name: SolarInverter SolarInverter_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."SolarInverter"
    ADD CONSTRAINT "SolarInverter_pkey" PRIMARY KEY (id);


--
-- Name: UserAccessToken UserAccessToken_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."UserAccessToken"
    ADD CONSTRAINT "UserAccessToken_pkey" PRIMARY KEY (id);


--
-- Name: User User_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."User"
    ADD CONSTRAINT "User_pkey" PRIMARY KEY (id);


--
-- Name: _prisma_migrations _prisma_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public._prisma_migrations
    ADD CONSTRAINT _prisma_migrations_pkey PRIMARY KEY (id);


--
-- Name: cards cards_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cards
    ADD CONSTRAINT cards_pkey PRIMARY KEY (id);


--
-- Name: AdminAccessToken_accessToken_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "AdminAccessToken_accessToken_key" ON public."AdminAccessToken" USING btree ("accessToken");


--
-- Name: Admin_email_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Admin_email_key" ON public."Admin" USING btree (email);


--
-- Name: Admin_phone_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Admin_phone_key" ON public."Admin" USING btree (phone);


--
-- Name: Admin_uuid_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Admin_uuid_key" ON public."Admin" USING btree (uuid);


--
-- Name: Appliance_uuid_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Appliance_uuid_key" ON public."Appliance" USING btree (uuid);


--
-- Name: AssetLoan_asset_request_id_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "AssetLoan_asset_request_id_key" ON public."AssetLoan" USING btree (asset_request_id);


--
-- Name: AssetLoan_uuid_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "AssetLoan_uuid_key" ON public."AssetLoan" USING btree (uuid);


--
-- Name: AssetRequest_uuid_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "AssetRequest_uuid_key" ON public."AssetRequest" USING btree (uuid);


--
-- Name: EMeter_uuid_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "EMeter_uuid_key" ON public."EMeter" USING btree (uuid);


--
-- Name: EnergyProfile_uuid_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "EnergyProfile_uuid_key" ON public."EnergyProfile" USING btree (uuid);


--
-- Name: MerchantAccessToken_accessToken_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "MerchantAccessToken_accessToken_key" ON public."MerchantAccessToken" USING btree ("accessToken");


--
-- Name: Merchant_businessEmail_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Merchant_businessEmail_key" ON public."Merchant" USING btree ("businessEmail");


--
-- Name: Merchant_uuid_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Merchant_uuid_key" ON public."Merchant" USING btree (uuid);


--
-- Name: Payment_uuid_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Payment_uuid_key" ON public."Payment" USING btree (uuid);


--
-- Name: Repayment_uuid_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Repayment_uuid_key" ON public."Repayment" USING btree (uuid);


--
-- Name: SolarDevice_asset_request_id_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "SolarDevice_asset_request_id_key" ON public."SolarDevice" USING btree (asset_request_id);


--
-- Name: SolarDevice_uuid_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "SolarDevice_uuid_key" ON public."SolarDevice" USING btree (uuid);


--
-- Name: SolarInverter_uuid_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "SolarInverter_uuid_key" ON public."SolarInverter" USING btree (uuid);


--
-- Name: UserAccessToken_accessToken_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "UserAccessToken_accessToken_key" ON public."UserAccessToken" USING btree ("accessToken");


--
-- Name: User_email_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "User_email_key" ON public."User" USING btree (email);


--
-- Name: User_phone_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "User_phone_key" ON public."User" USING btree (phone);


--
-- Name: User_uuid_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "User_uuid_key" ON public."User" USING btree (uuid);


--
-- Name: cards_uuid_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX cards_uuid_key ON public.cards USING btree (uuid);


--
-- Name: AdminAccessToken AdminAccessToken_adminId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."AdminAccessToken"
    ADD CONSTRAINT "AdminAccessToken_adminId_fkey" FOREIGN KEY ("adminId") REFERENCES public."Admin"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Admin Admin_roleId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Admin"
    ADD CONSTRAINT "Admin_roleId_fkey" FOREIGN KEY ("roleId") REFERENCES public."AdminRole"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Appliance Appliance_energy_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Appliance"
    ADD CONSTRAINT "Appliance_energy_profile_id_fkey" FOREIGN KEY (energy_profile_id) REFERENCES public."EnergyProfile"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: AssetLoan AssetLoan_asset_request_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."AssetLoan"
    ADD CONSTRAINT "AssetLoan_asset_request_id_fkey" FOREIGN KEY (asset_request_id) REFERENCES public."AssetRequest"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: AssetLoan AssetLoan_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."AssetLoan"
    ADD CONSTRAINT "AssetLoan_user_id_fkey" FOREIGN KEY (user_id) REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: AssetRequest AssetRequest_energy_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."AssetRequest"
    ADD CONSTRAINT "AssetRequest_energy_profile_id_fkey" FOREIGN KEY (energy_profile_id) REFERENCES public."EnergyProfile"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: AssetRequest AssetRequest_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."AssetRequest"
    ADD CONSTRAINT "AssetRequest_product_id_fkey" FOREIGN KEY (product_id) REFERENCES public."SolarInverter"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: AssetRequest AssetRequest_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."AssetRequest"
    ADD CONSTRAINT "AssetRequest_user_id_fkey" FOREIGN KEY (user_id) REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: EMeter EMeter_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."EMeter"
    ADD CONSTRAINT "EMeter_user_id_fkey" FOREIGN KEY (user_id) REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: EnergyProfile EnergyProfile_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."EnergyProfile"
    ADD CONSTRAINT "EnergyProfile_user_id_fkey" FOREIGN KEY (user_id) REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: MerchantAccessToken MerchantAccessToken_merchantId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."MerchantAccessToken"
    ADD CONSTRAINT "MerchantAccessToken_merchantId_fkey" FOREIGN KEY ("merchantId") REFERENCES public."Merchant"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Notification Notification_adminId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Notification"
    ADD CONSTRAINT "Notification_adminId_fkey" FOREIGN KEY ("adminId") REFERENCES public."Admin"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Notification Notification_merchantId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Notification"
    ADD CONSTRAINT "Notification_merchantId_fkey" FOREIGN KEY ("merchantId") REFERENCES public."Merchant"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Notification Notification_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Notification"
    ADD CONSTRAINT "Notification_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Payment Payment_asset_request_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Payment"
    ADD CONSTRAINT "Payment_asset_request_id_fkey" FOREIGN KEY (asset_request_id) REFERENCES public."AssetRequest"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Payment Payment_merchant_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Payment"
    ADD CONSTRAINT "Payment_merchant_id_fkey" FOREIGN KEY (merchant_id) REFERENCES public."Merchant"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Payment Payment_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Payment"
    ADD CONSTRAINT "Payment_user_id_fkey" FOREIGN KEY (user_id) REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Repayment Repayment_asset_loan_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Repayment"
    ADD CONSTRAINT "Repayment_asset_loan_id_fkey" FOREIGN KEY (asset_loan_id) REFERENCES public."AssetLoan"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: SolarDevice SolarDevice_asset_request_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."SolarDevice"
    ADD CONSTRAINT "SolarDevice_asset_request_id_fkey" FOREIGN KEY (asset_request_id) REFERENCES public."AssetRequest"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: SolarInverter SolarInverter_merchantId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."SolarInverter"
    ADD CONSTRAINT "SolarInverter_merchantId_fkey" FOREIGN KEY ("merchantId") REFERENCES public."Merchant"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: UserAccessToken UserAccessToken_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."UserAccessToken"
    ADD CONSTRAINT "UserAccessToken_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: cards cards_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cards
    ADD CONSTRAINT cards_user_id_fkey FOREIGN KEY (user_id) REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

