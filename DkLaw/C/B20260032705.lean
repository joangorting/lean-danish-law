import DkLaw.Basic
import DkLaw.D.A20240025429
import DkLaw.D.A20240028029
import DkLaw.D.A20260097029

namespace DkLaw.C.B20260032705
open DkLaw

def extRefs_A20240025429_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20240025429", "15", 1⟩, ⟨"§ 7, stk. 1", "A20240025429", "15 a", 1⟩, ⟨"§ 8, stk. 1", "A20240025429", "15 a", 2⟩, ⟨"§ 10, stk. 2", "A20240025429", "15", 2⟩, ⟨"Indledning (hjemmel)", "A20240025429", "17", 1⟩, ⟨"Indledning (hjemmel)", "A20240025429", "17", 2⟩]
def expectedExtFaults_A20240025429_0 : List ParaFault := [⟨"§ 7, stk. 1", "A20240025429 § 15 a", "missing_para"⟩, ⟨"§ 8, stk. 1", "A20240025429 § 15 a", "missing_para"⟩, ⟨"§ 10, stk. 2", "A20240025429 § 15, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20240025429_0 : checkExtParaRefsTo DkLaw.D.A20240025429.law extRefs_A20240025429_0 = expectedExtFaults_A20240025429_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20240028029", "43", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260097029", "19", 0⟩, ⟨"§ 4, stk. 1", "A20260097029", "26 c", 0⟩, ⟨"§ 7, stk. 1", "A20260097029", "18", 2⟩, ⟨"Indledning (hjemmel)", "A20260097029", "19", 3⟩, ⟨"Indledning (hjemmel)", "A20260097029", "26 c", 3⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20260032705
