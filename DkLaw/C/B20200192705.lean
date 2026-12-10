import DkLaw.Basic
import DkLaw.D.A20250103829
import DkLaw.D.A20260064129
import DkLaw.D.A20260087029

namespace DkLaw.C.B20200192705
open DkLaw

def extRefs_A20250103829_0 : List ExtParaRef := [⟨"§ 2, stk. 5", "A20250103829", "8", 4⟩]
def expectedExtFaults_A20250103829_0 : List ParaFault := []
theorem ext_verified_A20250103829_0 : checkExtParaRefsTo DkLaw.D.A20250103829.law extRefs_A20250103829_0 = expectedExtFaults_A20250103829_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260064129", "19", 2⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 2, stk. 1", "A20260064129 § 19", "missing_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20260087029", "15", 2⟩, ⟨"§ 2, stk. 5", "A20260087029", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20260087029", "40", 4⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := [⟨"§ 2, stk. 3", "A20260087029 § 15", "repealed_para"⟩]
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20200192705
