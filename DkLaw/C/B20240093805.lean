import DkLaw.Basic
import DkLaw.D.A20260064129
import DkLaw.D.A20260097029

namespace DkLaw.C.B20240093805
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 48, stk. 1", "A20260064129", "61", 0⟩, ⟨"§ 48, stk. 1", "A20260064129", "62", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 48, stk. 1", "A20260064129 § 61", "missing_para"⟩, ⟨"§ 48, stk. 1", "A20260064129 § 62", "missing_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 4", "A20260097029", "26 i", 0⟩, ⟨"§ 4", "A20260097029", "26 p", 0⟩, ⟨"§ 6, stk. 7", "A20260097029", "26 h", 1⟩, ⟨"§ 6, stk. 7", "A20260097029", "26 h", 2⟩, ⟨"§ 8, stk. 3", "A20260097029", "26 n", 0⟩, ⟨"§ 12, stk. 1", "A20260097029", "26 j", 0⟩, ⟨"§ 16, stk. 1", "A20260097029", "26 l", 0⟩, ⟨"§ 19, stk. 6", "A20260097029", "26 o", 0⟩, ⟨"§ 33, stk. 2", "A20260097029", "26 h", 1⟩, ⟨"§ 33, stk. 2", "A20260097029", "26 h", 2⟩, ⟨"§ 36, stk. 2", "A20260097029", "26 h", 1⟩, ⟨"§ 36, stk. 2", "A20260097029", "26 h", 2⟩, ⟨"§ 51, stk. 1", "A20260097029", "26 n", 1⟩, ⟨"§ 63, stk. 1", "A20260097029", "26 j", 0⟩, ⟨"§ 64, stk. 1", "A20260097029", "26 j", 0⟩, ⟨"§ 64, stk. 1", "A20260097029", "26 l", 0⟩, ⟨"§ 64, stk. 1", "A20260097029", "26 n", 0⟩, ⟨"§ 65, stk. 4", "A20260097029", "26 h", 0⟩, ⟨"Indledning (hjemmel)", "A20260097029", "26 q", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20240093805
