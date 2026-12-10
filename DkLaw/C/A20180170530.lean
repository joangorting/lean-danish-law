import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260064129

namespace DkLaw.C.A20180170530
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 20, stk. 2", "A20250129429", "74 a", 0⟩, ⟨"§ 45, stk. 4", "A20250129429", "152", 0⟩, ⟨"§ 50, stk. 2", "A20250129429", "57", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 13, stk. 5", "A20260064129", "57 a", 0⟩, ⟨"§ 15, stk. 2", "A20260064129", "63 a", 3⟩, ⟨"§ 16, stk. 2", "A20260064129", "63 b", 4⟩, ⟨"§ 17, stk. 2", "A20260064129", "63 c", 4⟩, ⟨"§ 18, stk. 2", "A20260064129", "71", 3⟩, ⟨"§ 18, stk. 2", "A20260064129", "71", 4⟩, ⟨"§ 21, stk. 5", "A20260064129", "64", 0⟩, ⟨"§ 22, stk. 2", "A20260064129", "68", 4⟩, ⟨"§ 24, stk. 2", "A20260064129", "48", 0⟩, ⟨"§ 32, stk. 2", "A20260064129", "71", 5⟩, ⟨"§ 32, stk. 2", "A20260064129", "71", 3⟩, ⟨"§ 32, stk. 2", "A20260064129", "71", 4⟩, ⟨"§ 33", "A20260064129", "52", 0⟩, ⟨"§ 36, stk. 1", "A20260064129", "52", 0⟩, ⟨"§ 51, stk. 2", "A20260064129", "64", 0⟩, ⟨"§ 53, stk. 2", "A20260064129", "64", 0⟩, ⟨"§ 54, stk. 3", "A20260064129", "52", 3⟩, ⟨"§ 55, stk. 6", "A20260064129", "168", 5⟩, ⟨"§ 56, stk. 3", "A20260064129", "170", 0⟩, ⟨"§ 56, stk. 3", "A20260064129", "172", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 13, stk. 5", "A20260064129 § 57 a", "missing_para"⟩, ⟨"§ 15, stk. 2", "A20260064129 § 63 a", "missing_para"⟩, ⟨"§ 16, stk. 2", "A20260064129 § 63 b", "missing_para"⟩, ⟨"§ 17, stk. 2", "A20260064129 § 63 c", "missing_para"⟩, ⟨"§ 18, stk. 2", "A20260064129 § 71", "missing_para"⟩, ⟨"§ 18, stk. 2", "A20260064129 § 71", "missing_para"⟩, ⟨"§ 21, stk. 5", "A20260064129 § 64", "missing_para"⟩, ⟨"§ 22, stk. 2", "A20260064129 § 68", "missing_para"⟩, ⟨"§ 24, stk. 2", "A20260064129 § 48", "missing_para"⟩, ⟨"§ 32, stk. 2", "A20260064129 § 71", "missing_para"⟩, ⟨"§ 32, stk. 2", "A20260064129 § 71", "missing_para"⟩, ⟨"§ 32, stk. 2", "A20260064129 § 71", "missing_para"⟩, ⟨"§ 33", "A20260064129 § 52", "missing_para"⟩, ⟨"§ 36, stk. 1", "A20260064129 § 52", "missing_para"⟩, ⟨"§ 51, stk. 2", "A20260064129 § 64", "missing_para"⟩, ⟨"§ 53, stk. 2", "A20260064129 § 64", "missing_para"⟩, ⟨"§ 54, stk. 3", "A20260064129 § 52", "missing_para"⟩, ⟨"§ 55, stk. 6", "A20260064129 § 168", "repealed_para"⟩, ⟨"§ 56, stk. 3", "A20260064129 § 170", "repealed_para"⟩, ⟨"§ 56, stk. 3", "A20260064129 § 172", "repealed_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.A20180170530
