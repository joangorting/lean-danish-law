import DkLaw.Basic
import DkLaw.D.A20230071930
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229

namespace DkLaw.C.B20240078305
open DkLaw

def extRefs_A20230071930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230071930", "86", 4⟩, ⟨"Indledning (hjemmel)", "A20230071930", "99", 4⟩, ⟨"Indledning (hjemmel)", "A20230071930", "103", 3⟩, ⟨"Indledning (hjemmel)", "A20230071930", "105", 2⟩, ⟨"Indledning (hjemmel)", "A20230071930", "111", 3⟩]
def expectedExtFaults_A20230071930_0 : List ParaFault := []
theorem ext_verified_A20230071930_0 : checkExtParaRefsTo DkLaw.D.A20230071930.law extRefs_A20230071930_0 = expectedExtFaults_A20230071930_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20250129829", "781", 0⟩, ⟨"§ 7, stk. 2", "A20250129829", "788", 0⟩, ⟨"§ 8, stk. 2", "A20250129829", "781", 0⟩, ⟨"§ 16, stk. 1", "A20250129829", "781", 0⟩, ⟨"§ 16, stk. 2", "A20250129829", "788", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1", "A20260098229", "79 g", 0⟩, ⟨"§ 1", "A20260098229", "48", 2⟩, ⟨"§ 1", "A20260098229", "50 a", 0⟩, ⟨"§ 2, stk. 1", "A20260098229", "79 c", 2⟩, ⟨"§ 2, stk. 1", "A20260098229", "79 c", 3⟩, ⟨"§ 5", "A20260098229", "86", 2⟩, ⟨"§ 8, stk. 3", "A20260098229", "112", 0⟩, ⟨"§ 13", "A20260098229", "99", 3⟩, ⟨"§ 20", "A20260098229", "79 d", 7⟩, ⟨"§ 20", "A20260098229", "79 c", 2⟩, ⟨"§ 21, stk. 1", "A20260098229", "79 c", 2⟩, ⟨"§ 21, stk. 2", "A20260098229", "79 c", 2⟩, ⟨"§ 21, stk. 2", "A20260098229", "79 c", 3⟩, ⟨"§ 21, stk. 2", "A20260098229", "79 d", 7⟩, ⟨"§ 21, stk. 2", "A20260098229", "79 f", 2⟩, ⟨"§ 21, stk. 2", "A20260098229", "79 g", 0⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := [⟨"§ 1", "A20260098229 § 79 g", "missing_para"⟩, ⟨"§ 2, stk. 1", "A20260098229 § 79 c", "missing_para"⟩, ⟨"§ 2, stk. 1", "A20260098229 § 79 c", "missing_para"⟩, ⟨"§ 20", "A20260098229 § 79 d", "missing_para"⟩, ⟨"§ 20", "A20260098229 § 79 c", "missing_para"⟩, ⟨"§ 21, stk. 1", "A20260098229 § 79 c", "missing_para"⟩, ⟨"§ 21, stk. 2", "A20260098229 § 79 c", "missing_para"⟩, ⟨"§ 21, stk. 2", "A20260098229 § 79 c", "missing_para"⟩, ⟨"§ 21, stk. 2", "A20260098229 § 79 d", "missing_para"⟩, ⟨"§ 21, stk. 2", "A20260098229 § 79 f", "missing_para"⟩, ⟨"§ 21, stk. 2", "A20260098229 § 79 g", "missing_para"⟩]
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20240078305
