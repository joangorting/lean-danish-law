import DkLaw.Basic
import DkLaw.D.A20120054730
import DkLaw.D.A20210006429
import DkLaw.D.A20250103129

namespace DkLaw.C.B20250150905
open DkLaw

def extRefs_A20120054730_0 : List ExtParaRef := [⟨"§ 3, stk. 6", "A20120054730", "11", 0⟩, ⟨"§ 3, stk. 7", "A20120054730", "11", 0⟩]
def expectedExtFaults_A20120054730_0 : List ParaFault := []
theorem ext_verified_A20120054730_0 : checkExtParaRefsTo DkLaw.D.A20120054730.law extRefs_A20120054730_0 = expectedExtFaults_A20120054730_0 := by decide +kernel

def extRefs_A20210006429_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20210006429", "7", 0⟩, ⟨"§ 3, stk. 1", "A20210006429", "1", 0⟩]
def expectedExtFaults_A20210006429_0 : List ParaFault := []
theorem ext_verified_A20210006429_0 : checkExtParaRefsTo DkLaw.D.A20210006429.law extRefs_A20210006429_0 = expectedExtFaults_A20210006429_0 := by decide +kernel

def extRefs_A20250103129_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20250103129", "28", 0⟩, ⟨"§ 6, stk. 1", "A20250103129", "29", 0⟩, ⟨"§ 6, stk. 1", "A20250103129", "42", 4⟩, ⟨"§ 6, stk. 2", "A20250103129", "29", 0⟩, ⟨"§ 6, stk. 2", "A20250103129", "42 b", 0⟩, ⟨"§ 7, stk. 1", "A20250103129", "28", 2⟩, ⟨"Indledning (hjemmel)", "A20250103129", "18", 1⟩, ⟨"Indledning (hjemmel)", "A20250103129", "18", 2⟩, ⟨"Indledning (hjemmel)", "A20250103129", "19", 2⟩, ⟨"Indledning (hjemmel)", "A20250103129", "21", 4⟩, ⟨"Indledning (hjemmel)", "A20250103129", "23", 1⟩, ⟨"Indledning (hjemmel)", "A20250103129", "24", 0⟩, ⟨"Indledning (hjemmel)", "A20250103129", "25", 1⟩, ⟨"Indledning (hjemmel)", "A20250103129", "25", 2⟩]
def expectedExtFaults_A20250103129_0 : List ParaFault := [⟨"§ 6, stk. 1", "A20250103129 § 42", "missing_para"⟩, ⟨"§ 6, stk. 2", "A20250103129 § 42 b", "missing_para"⟩]
theorem ext_verified_A20250103129_0 : checkExtParaRefsTo DkLaw.D.A20250103129.law extRefs_A20250103129_0 = expectedExtFaults_A20250103129_0 := by decide +kernel

end DkLaw.C.B20250150905
