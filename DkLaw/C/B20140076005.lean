import DkLaw.Basic
import DkLaw.D.A20140063230
import DkLaw.D.A20250011829
import DkLaw.D.A20260087029

namespace DkLaw.C.B20140076005
open DkLaw

def extRefs_A20140063230_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20140063230", "1", 1⟩, ⟨"§ 1, stk. 1", "A20140063230", "1", 2⟩, ⟨"§ 5, stk. 2", "A20140063230", "1", 1⟩, ⟨"§ 5, stk. 2", "A20140063230", "1", 2⟩, ⟨"§ 12", "A20140063230", "1", 1⟩, ⟨"§ 12", "A20140063230", "1", 2⟩]
def expectedExtFaults_A20140063230_0 : List ParaFault := []
theorem ext_verified_A20140063230_0 : checkExtParaRefsTo DkLaw.D.A20140063230.law extRefs_A20140063230_0 = expectedExtFaults_A20140063230_0 := by decide +kernel

def extRefs_A20250011829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250011829", "1", 3⟩, ⟨"§ 5, stk. 2", "A20250011829", "7 d", 2⟩, ⟨"Indledning (hjemmel)", "A20250011829", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20250011829", "6 h", 6⟩, ⟨"Indledning (hjemmel)", "A20250011829", "7 d", 2⟩]
def expectedExtFaults_A20250011829_0 : List ParaFault := []
theorem ext_verified_A20250011829_0 : checkExtParaRefsTo DkLaw.D.A20250011829.law extRefs_A20250011829_0 = expectedExtFaults_A20250011829_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260087029", "20", 3⟩, ⟨"§ 2, stk. 1", "A20260087029", "47", 3⟩, ⟨"§ 2, stk. 1", "A20260087029", "6 h", 3⟩, ⟨"§ 9, stk. 1", "A20260087029", "47", 3⟩, ⟨"§ 9, stk. 1", "A20260087029", "6 h", 3⟩, ⟨"Indledning (hjemmel)", "A20260087029", "47", 6⟩, ⟨"Indledning (hjemmel)", "A20260087029", "49", 2⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := [⟨"§ 2, stk. 1", "A20260087029 § 6 h", "missing_para"⟩, ⟨"§ 9, stk. 1", "A20260087029 § 6 h", "missing_para"⟩]
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20140076005
