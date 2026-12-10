import DkLaw.Basic
import DkLaw.D.A20240015129
import DkLaw.D.A20250129429
import DkLaw.D.A20260064129

namespace DkLaw.C.B20250181805
open DkLaw

def extRefs_A20240015129_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240015129", "3", 2⟩, ⟨"§ 4, stk. 1", "A20240015129", "6", 1⟩, ⟨"§ 5, stk. 1", "A20240015129", "6", 4⟩, ⟨"§ 6, stk. 1", "A20240015129", "12", 0⟩, ⟨"§ 8, stk. 1", "A20240015129", "7", 0⟩, ⟨"§ 9, stk. 1", "A20240015129", "8", 0⟩, ⟨"§ 12, stk. 1", "A20240015129", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20240015129", "3", 6⟩, ⟨"Indledning (hjemmel)", "A20240015129", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20240015129", "8", 5⟩, ⟨"Indledning (hjemmel)", "A20240015129", "8", 6⟩, ⟨"Indledning (hjemmel)", "A20240015129", "8", 7⟩, ⟨"Indledning (hjemmel)", "A20240015129", "9", 2⟩, ⟨"Indledning (hjemmel)", "A20240015129", "12", 2⟩, ⟨"Indledning (hjemmel)", "A20240015129", "22", 0⟩, ⟨"Indledning (hjemmel)", "A20240015129", "25", 2⟩, ⟨"Indledning (hjemmel)", "A20240015129", "29", 0⟩]
def expectedExtFaults_A20240015129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240015129 § 3, stk. 6", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20240015129 § 8, stk. 7", "stk_out_of_range"⟩]
theorem ext_verified_A20240015129_0 : checkExtParaRefsTo DkLaw.D.A20240015129.law extRefs_A20240015129_0 = expectedExtFaults_A20240015129_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250129429", "78", 2⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 9, stk. 7", "A20260064129", "109", 0⟩, ⟨"§ 9, stk. 7", "A20260064129", "110", 0⟩, ⟨"§ 11, stk. 2", "A20260064129", "109", 0⟩, ⟨"§ 11, stk. 2", "A20260064129", "110", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20250181805
