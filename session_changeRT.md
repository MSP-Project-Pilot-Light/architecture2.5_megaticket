# 🕒 최근 12시간 상호작용 변경 사항 상세 리포트 (Session Change Log)

이 리포트는 최근 12시간 동안 시스템에서 변경된 모든 파일, 폴더 및 코드 내용을 요약 없이 정리한 것입니다.

---

## 1. 🏗️ 대규모 리전 마이그레이션 (Refactoring: Seoul/Tokyo to Osaka/Mumbai)

**변경 목적**: 기존 서울(Seoul)/도쿄(Tokyo) 리전 설정을 오사카(Osaka)/뭄바이(Mumbai)로 완전히 전환.

### 📂 A. 폴더명 변경 (Directory Renaming)
기존 Terraform 폴더의 이름을 실제 타겟 리전에 맞춰 변경했습니다.
| 변경 전 (Old Path) | 변경 후 (New Path) |
|---|---|
| `terraform/seoul-test` | 👉 **`terraform/osaka-test`** |
| `terraform/tokyo-dr-test` | 👉 **`terraform/mumbai-dr-test`** |

### 📝 B. 텍스트 및 코드 일괄 변경 (Content Replacement)
다음 패턴이 프로젝트 내 **모든 파일**에서 일괄적으로 치환되었습니다.
- **`Seoul` / `서울`** ➡️ **`Osaka`** / **`오사카`**
- **`ap-northeast-2`** ➡️ **`ap-northeast-3`**
- **`Tokyo` / `도쿄`** ➡️ **`Mumbai`** / **`뭄바이`**
- **`ap-northeast-1`** ➡️ **`ap-south-1`**

**영향을 받은 파일 목록 (Modified Files):**
1.  **Terraform Configuration (`*.tf`)**:
    -   `terraform/osaka-test/main.tf`, `variables.tf`, `backend.tf`, `iam.tf`, `alb.tf`, `security-groups.tf` 등
    -   `terraform/mumbai-dr-test/main.tf`, `variables.tf`, `backend.tf`, `iam.tf` 등
    -   *변경 내용*: AWS Provider 리전 설정, 백엔드 키 경로(`osaka/terraform.tfstate`), IAM Role 이름, 주석 등.

2.  **Documentation (`docs/*.md`)**:
    -   `docs/Guide.md`
    -   `docs/Terraform_Test_Guide.md`
    -   `docs/Bedrock_Technical_Guide.md`
    -   `docs/Instance_Deployment_Guide.md`
    -   `docs/Project_Structure.md`
    -   `docs/GoldenAMI_Deployment_Guide.md`
    -   `docs/DR_Local_Test_Guide.md`
    -   *변경 내용*: 가이드 문서 내 리전 명칭 및 코드, 아키텍처 다이어그램 설명 텍스트 수정.

3.  **Application Code**:
    -   `apps/web/components/region-indicator.tsx`: 웹 UI 상단에 표시되는 리전 이름(Osaka/Mumbai) 및 감지 로직(`ap-northeast-3`) 수정.
    -   `docs/StepFunction_NLB_Code.py`: 파이썬 람다/StepFunction 코드 내 `REGION` 상수 값 수정.

---

## 2. ⚙️ 배포 워크플로우 수정 (Workflow Logic Updates)

**파일**: `.github/workflows/terraform-deploy.yml`

**주요 변경 사항**:
1.  **경로 수정**: 작업 디렉토리 경로를 변경된 폴더명(`terraform/osaka-test` 등)으로 업데이트.
2.  **리전 로직 수정**:
    -   Input 선택지: `Main (Osaka)`, `DR (Mumbai)`로 변경.
    -   AWS Credentials 설정: `aws-region`이 `ap-northeast-3` (Main 선택 시) 또는 `ap-south-1` (DR 선택 시)로 설정되도록 조건문 수정.
3.  **프로필 오버라이드**: CI 환경에서 로컬용 `aws_profile` 설정을 무시하도록 `_ci.auto.tfvars` 생성 스텝 추가.

---

## 3. ☢️ NUKE (청소용) 워크플로우 신규 생성

**파일**: `.github/workflows/nuke-regions.yml` **(NEW)**

**기능 및 구현 사항**:
1.  **독립 실행**: 기존 배포 파이프라인과 섞이지 않도록 별도 파일로 분리.
2.  **타겟팅**:
    -   `Osaka (ap-northeast-3) ONLY`
    -   `Mumbai (ap-south-1) ONLY`
    -   `ALl (Both)`
3.  **명령어**: `terraform destroy -auto-approve` 실행.
4.  **권한 수정 (Troubleshooting)**:
    -   초기 생성 시 OIDC 토큰 권한 누락으로 에러 발생.
    -   수정: `permissions: id-token: write` 블록 추가하여 AWS 인증 문제 해결 완료.

---

## 4. 📄 설정 예제 파일 업데이트

**파일**:
-   `terraform/osaka-test/terraform.tfvars.example`
-   `terraform/mumbai-dr-test/terraform.tfvars.example`

**변경 내용**:
-   `aws_region`: `ap-northeast-3` / `ap-south-1`로 변경.
-   `key_pair_name`: `seungwan_osaka` / `seungwan_mumbai`로 변경.
-   주석 설명 수정 (GoldenAMI 복사 가이드 등).

---

## 5. ✅ 작업 관리 및 요약

**파일**:
-   `task.md`: 완료된 작업(리전 리팩토링, 워크플로우 수정 등) 체크리스트 업데이트.
-   `walkthrough.md`: 리팩토링 내역 및 NUKE 워크플로우 설명 섹션 추가.
