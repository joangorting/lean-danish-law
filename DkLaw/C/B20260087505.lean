import DkLaw.Basic
import DkLaw.D.A20060066729
import DkLaw.D.A20240039129

namespace DkLaw.C.B20260087505
open DkLaw

def extRefs_A20060066729_0 : List ExtParaRef := [⟨"§ 67, stk. 3", "A20060066729", "13 b", 0⟩]
def expectedExtFaults_A20060066729_0 : List ParaFault := [⟨"§ 67, stk. 3", "A20060066729 § 13 b", "missing_para"⟩]
theorem ext_verified_A20060066729_0 : checkExtParaRefsTo DkLaw.D.A20060066729.law extRefs_A20060066729_0 = expectedExtFaults_A20060066729_0 := by decide +kernel

def extRefs_A20240039129_0 : List ExtParaRef := [⟨"§ 31, stk. 3", "A20240039129", "4 b", 5⟩, ⟨"§ 77", "A20240039129", "14", 9⟩, ⟨"Indledning (hjemmel)", "A20240039129", "3", 4⟩, ⟨"Indledning (hjemmel)", "A20240039129", "4 b", 5⟩, ⟨"Indledning (hjemmel)", "A20240039129", "8", 1⟩, ⟨"Indledning (hjemmel)", "A20240039129", "8", 3⟩, ⟨"Indledning (hjemmel)", "A20240039129", "8", 4⟩, ⟨"Indledning (hjemmel)", "A20240039129", "8", 6⟩, ⟨"Indledning (hjemmel)", "A20240039129", "8", 7⟩, ⟨"Indledning (hjemmel)", "A20240039129", "9", 4⟩, ⟨"Indledning (hjemmel)", "A20240039129", "34", 1⟩]
def expectedExtFaults_A20240039129_0 : List ParaFault := []
theorem ext_verified_A20240039129_0 : checkExtParaRefsTo DkLaw.D.A20240039129.law extRefs_A20240039129_0 = expectedExtFaults_A20240039129_0 := by decide +kernel

end DkLaw.C.B20260087505
