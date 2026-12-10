import DkLaw.Basic
import DkLaw.D.A20260044229
import DkLaw.D.A20260087029
import DkLaw.D.B20250171305

namespace DkLaw.C.B20250057205
open DkLaw

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 7", "A20260044229", "60", 7⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 1", "A20260087029", "3", 4⟩, ⟨"§ 1", "A20260087029", "16 c", 1⟩, ⟨"§ 1", "A20260087029", "9", 3⟩, ⟨"§ 1", "A20260087029", "9", 4⟩, ⟨"§ 1", "A20260087029", "9 a", 4⟩, ⟨"§ 1", "A20260087029", "19 c", 1⟩, ⟨"§ 1", "A20260087029", "19 c", 4⟩, ⟨"§ 1", "A20260087029", "19 d", 1⟩, ⟨"§ 1", "A20260087029", "19 d", 6⟩, ⟨"§ 1", "A20260087029", "19 e", 2⟩, ⟨"§ 1", "A20260087029", "33", 5⟩, ⟨"Indledning (hjemmel)", "A20260087029", "9", 12⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260087029 § 9, stk. 12", "stk_out_of_range"⟩]
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

def extRefs_B20250171305_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "B20250171305", "6", 0⟩]
def expectedExtFaults_B20250171305_0 : List ParaFault := []
theorem ext_verified_B20250171305_0 : checkExtParaRefsTo DkLaw.D.B20250171305.law extRefs_B20250171305_0 = expectedExtFaults_B20250171305_0 := by decide +kernel

end DkLaw.C.B20250057205
