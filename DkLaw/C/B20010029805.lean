import DkLaw.Basic
import DkLaw.D.A20240104029
import DkLaw.D.A20250150029

namespace DkLaw.C.B20010029805
open DkLaw

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240104029", "2", 3⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250150029", "28 a", 1⟩, ⟨"§ 1, stk. 1", "A20250150029", "28 a", 3⟩, ⟨"§ 1, stk. 1", "A20250150029", "28 b", 1⟩, ⟨"§ 1, stk. 2", "A20250150029", "28 c", 2⟩, ⟨"§ 2, stk. 1", "A20250150029", "28 a", 3⟩, ⟨"§ 2, stk. 2", "A20250150029", "28 a", 3⟩, ⟨"§ 3, stk. 1", "A20250150029", "28 a", 4⟩, ⟨"§ 4, stk. 1", "A20250150029", "28 c", 2⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20250150029 § 28 a", "repealed_para"⟩, ⟨"§ 1, stk. 1", "A20250150029 § 28 a", "repealed_para"⟩, ⟨"§ 1, stk. 1", "A20250150029 § 28 b", "repealed_para"⟩, ⟨"§ 1, stk. 2", "A20250150029 § 28 c", "repealed_para"⟩, ⟨"§ 2, stk. 1", "A20250150029 § 28 a", "repealed_para"⟩, ⟨"§ 2, stk. 2", "A20250150029 § 28 a", "repealed_para"⟩, ⟨"§ 3, stk. 1", "A20250150029 § 28 a", "repealed_para"⟩, ⟨"§ 4, stk. 1", "A20250150029 § 28 c", "repealed_para"⟩]
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.B20010029805
