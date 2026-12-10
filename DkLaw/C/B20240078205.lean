import DkLaw.Basic
import DkLaw.D.A20230071930
import DkLaw.D.A20250129429
import DkLaw.D.A20260098229

namespace DkLaw.C.B20240078205
open DkLaw

def extRefs_A20230071930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230071930", "85", 0⟩, ⟨"Indledning (hjemmel)", "A20230071930", "98", 0⟩, ⟨"Indledning (hjemmel)", "A20230071930", "102", 0⟩, ⟨"Indledning (hjemmel)", "A20230071930", "105", 2⟩]
def expectedExtFaults_A20230071930_0 : List ParaFault := []
theorem ext_verified_A20230071930_0 : checkExtParaRefsTo DkLaw.D.A20230071930.law extRefs_A20230071930_0 = expectedExtFaults_A20230071930_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129429", "43", 0⟩, ⟨"§ 1, stk. 1", "A20250129429", "63", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "79 d", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "48", 2⟩, ⟨"§ 1, stk. 2", "A20260098229", "50 a", 0⟩, ⟨"§ 2, stk. 3", "A20260098229", "82", 1⟩, ⟨"§ 2, stk. 3", "A20260098229", "95", 1⟩, ⟨"§ 5, stk. 1", "A20260098229", "82", 2⟩, ⟨"§ 5, stk. 1", "A20260098229", "95", 2⟩, ⟨"§ 8, stk. 1", "A20260098229", "101", 3⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20260098229 § 79 d", "missing_para"⟩]
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20240078205
