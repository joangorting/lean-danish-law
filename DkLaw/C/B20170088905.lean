import DkLaw.Basic
import DkLaw.D.A20040035130
import DkLaw.D.A20250125029

namespace DkLaw.C.B20170088905
open DkLaw

def extRefs_A20040035130_0 : List ExtParaRef := [⟨"§ 1", "A20040035130", "3 a", 1⟩, ⟨"§ 2, stk. 1", "A20040035130", "3 a", 1⟩, ⟨"§ 5, stk. 1", "A20040035130", "3 b", 1⟩, ⟨"Indledning (hjemmel)", "A20040035130", "3 b", 4⟩]
def expectedExtFaults_A20040035130_0 : List ParaFault := [⟨"§ 1", "A20040035130 § 3 a", "missing_para"⟩, ⟨"§ 2, stk. 1", "A20040035130 § 3 a", "missing_para"⟩, ⟨"§ 5, stk. 1", "A20040035130 § 3 b", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20040035130 § 3 b", "missing_para"⟩]
theorem ext_verified_A20040035130_0 : checkExtParaRefsTo DkLaw.D.A20040035130.law extRefs_A20040035130_0 = expectedExtFaults_A20040035130_0 := by decide +kernel

def extRefs_A20250125029_0 : List ExtParaRef := [⟨"§ 1", "A20250125029", "19", 0⟩]
def expectedExtFaults_A20250125029_0 : List ParaFault := []
theorem ext_verified_A20250125029_0 : checkExtParaRefsTo DkLaw.D.A20250125029.law extRefs_A20250125029_0 = expectedExtFaults_A20250125029_0 := by decide +kernel

end DkLaw.C.B20170088905
